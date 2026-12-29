# Tests kurz build ... bare-...: from the Kurz folder, sh tests/bare.sh
# Every kind of processor gets an object file. For the processor of this computer, Linux also links it and runs it.
kurz=./kurz
[ -e ./kurz.exe ] && [ ! -e ./kurz ] && kurz=./kurz.exe
rm -f tests/bare/chip.o
for kind in x64 arm64 arm32 riscv64 riscv32; do
    $kurz build tests/bare/chip.kurz bare-$kind || exit 1
    [ -s tests/bare/chip.o ] || { echo "no object file for $kind"; exit 1; }
    mv tests/bare/chip.o cache/chip-$kind.o
done
# a program that has kurz_stopped itself
printf "unsafe:\n    kurz_stopped(line: int32) =\n        while true: volatile_read(pointer(4096, uint32))\n    twice(x: int): int = x * 2\n" > cache/own_stop.kurz
$kurz build cache/own_stop.kurz bare-arm64 || exit 1
$kurz build tests/bare/interrupts_x64.kurz bare-x64 || exit 1
for kind in arm32 riscv32; do
    $kurz build tests/bare/interrupts.kurz bare-$kind || exit 1
done
rm tests/bare/interrupts.o tests/bare/interrupts_x64.o
zig=tools/zig/zig
[ -e $zig.exe ] && zig=$zig.exe
for system in x64:x86_64 arm64:aarch64; do
    $zig cc -w -target ${system#*:}-linux-gnu.2.28 tests/bare/main.c cache/chip-${system%:*}.o -o cache/chip-${system%:*} || exit 1
done
this=
[ "$(uname -s)" = Linux ] && case "$(uname -m)" in x86_64) this=x64 ;; aarch64) this=arm64 ;; esac
if [ -n "$this" ]; then
    ./cache/chip-$this > cache/chip.txt
    echo "exit $?" >> cache/chip.txt
    diff tests/bare/chip.out cache/chip.txt || { echo "a bare program gives something else"; exit 1; }
fi
echo "Bare programs work"
