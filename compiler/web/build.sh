#!/bin/sh
# A trial: builds a Kurz program for browsers. Run it in the folder of Kurz:
#   sh compiler/web/build.sh game.kurz folder [C files of the libraries that the program uses]
# The folder then holds a page that any web server can offer. python -m http.server --directory folder is one for tests.
set -e
KURZ=${KURZ:-./kurz.exe}; ZIG=${ZIG:-tools/zig/zig.exe}; WORK=cache/web_build
[ $# -ge 2 ] || { sed -n 2,5p "$0"; exit 1; }
PROGRAM=$1; FOLDER=$2; shift 2
mkdir -p "$WORK" "$FOLDER"
WEB="-target wasm32-wasi -fno-sanitize=undefined -mexception-handling -mllvm -wasm-enable-sjlj"
quiet() { "$@" 2>"$WORK/said.txt" || { cat "$WORK/said.txt"; exit 1; }; }

# The support code and the pass that keeps values findable are made once, and again when they change
if [ compiler/runtime.c -nt "$WORK/support.ll" ] || [ compiler/web/web.h -nt "$WORK/support.ll" ]; then
    quiet "$ZIG" cc $WEB -std=gnu17 -O2 -g0 -DEXTRAS -S -emit-llvm compiler/runtime.c -o "$WORK/extras.ll" &
    quiet "$ZIG" cc $WEB -std=gnu17 -O2 -g0 -S -emit-llvm compiler/runtime.c -o "$WORK/runtime.ll"
    wait
    for part in runtime extras; do sed -E -i 's/^define (dso_local |hidden )*/define /; /^define internal|web_stack_full/!s/^define /define internal /' "$WORK/$part.ll"; done
    touch "$WORK/support.ll"
fi
if [ compiler/web/keep.kurz -nt "$WORK/keep.exe" ]; then
    quiet "$KURZ" build compiler/web/keep.kurz
    mv compiler/web/keep.exe "$WORK/keep.exe"
fi

"$KURZ" llvm "$PROGRAM" > "$WORK/own.ll" || { cat "$WORK/own.ll"; exit 1; }
# Dividing 64 bits is slow in many processors, so numbers that fit in 31 bits are divided as such
sed -E -i 's/= ([su]rem|[su]div) i64 ([^,]+), (%.*)$/= call i64 @web_\1(i64 \2, i64 \3)/' "$WORK/own.ll"
for way in srem sdiv urem udiv; do cat >> "$WORK/own.ll" <<END
define internal i64 @web_$way(i64 %a, i64 %b) alwaysinline {
    %both = or i64 %a, %b
    %high = lshr i64 %both, 31
    %is_small = icmp eq i64 %high, 0
    br i1 %is_small, label %small, label %large, !prof !{!"branch_weights", i32 100, i32 1}
small:
    %a32 = trunc i64 %a to i32
    %b32 = trunc i64 %b to i32
    %c32 = u${way#?} i32 %a32, %b32
    %c = zext i32 %c32 to i64
    ret i64 %c
large:
    %d = $way i64 %a, %b
    ret i64 %d
}
END
done
make_program() {
    { cat "$WORK/$1.ll" "$WORK/own.ll"
      printf 'define i32 @__main_argc_argv(i32 %%count, ptr %%values) {\n    %%result = call i32 @rt_main(i32 %%count, ptr %%values, ptr @kurz_main)\n    ret i32 %%result\n}\n'
    } > "$WORK/all.ll"
    "$ZIG" cc $WEB -O2 -S -emit-llvm "$WORK/all.ll" -o "$WORK/better.ll" 2>"$WORK/said.txt"
}
make_program runtime || make_program extras || { cat "$WORK/said.txt"; exit 1; }
"$WORK/keep.exe" "$WORK/better.ll" "$WORK/kept.ll"
OBJECTS=
for file in "$@"; do
    object=$WORK/c_$(basename "$file" .c).o
    quiet "$ZIG" cc -target wasm32-wasi -O2 -c "$file" -o "$object"
    OBJECTS="$OBJECTS $object"
done
quiet "$ZIG" cc $WEB -O2 -Xclang -disable-llvm-passes "$WORK/kept.ll" $OBJECTS compiler/web/tag.s -o "$FOLDER/program.wasm" -Wl,-z,stack-size=8388608 -Wl,--export=web_stack_full -Wl,--export=__stack_pointer -s
cp compiler/web/web.js compiler/web/sw.js compiler/web/index.html "$FOLDER/"
echo "created $FOLDER: $(wc -c < "$FOLDER/program.wasm") bytes"
