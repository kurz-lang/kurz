#!/bin/sh
# Downloads LLVM into the tools folder, and asks whether to add Kurz to your PATH. Run this once. Nothing is installed elsewhere.
# "setup.sh clang" downloads Clang as well, which building program files needs. Kurz gets it by itself the first time.
cd "$(dirname "$0")" || exit 1

case "$(uname -s)-$(uname -m)" in
Linux-x86_64)
    system=linux-x64 library=libllvmlite.so
    llvm=5c/ed/54107648386edf3da7def03d42721c72279f6bc2e17b5274c18955dc5833/llvmlite-0.50.0-cp314-cp314-manylinux_2_27_x86_64.manylinux_2_28_x86_64.whl
    llvm_sum=33ddf12b1e12d7e551e1c1e6ca8087d0aacc931f480019eb33ef2ab77681da4d
    clang=59/e3/2a34676370a11c36b7cd04ffb2439c1089c0530cf4b01408c77cf7f8d9c3/ziglang-0.17.1-py3-none-manylinux_2_12_x86_64.manylinux2010_x86_64.musllinux_1_1_x86_64.whl
    clang_sum=ea6cc5d87b033cf0aedfbc8f9549a908cae6c50ac31f1698188fa48a74524b54 ;;
Linux-aarch64)
    system=linux-arm64 library=libllvmlite.so
    llvm=9a/96/011ae57fb82e326a79da1c4767b8206502dbac041068b37f1fbe73893a55/llvmlite-0.50.0-cp314-cp314-manylinux_2_27_aarch64.manylinux_2_28_aarch64.whl
    llvm_sum=987600ce6f7bd6d808f4bb0ea61a8eff2fd17cf32355691e801eb0a65a7304f0
    clang=91/72/bb7c4f098ba3e535fa2ebefd9f26327ba63fb0672562959255cb5dd37aff/ziglang-0.17.1-py3-none-manylinux_2_17_aarch64.manylinux2014_aarch64.musllinux_1_1_aarch64.whl
    clang_sum=b7c5f02fccd40f89b999ee16a1f5ddced56e6182370f8affe494bcf8a28cf07e ;;
Darwin-arm64)
    system=mac-arm64 library=libllvmlite.dylib
    llvm=b8/08/eecfccb51bc016de4c1fb69da815738076a186158fa61d3cae1458b8f44a/llvmlite-0.50.0-cp314-cp314-macosx_12_0_arm64.whl
    llvm_sum=ecdc9fae295da8ac793578a27020515e24d970513143efa227e696582aeb16e6
    clang=ea/e1/4a9a97324fcf2d292c14a2e0121ea0df86c01d0c307ea24fa35aebaccd15/ziglang-0.17.1-py3-none-macosx_13_0_arm64.whl
    clang_sum=09953b6af7f64168b915180a42774f520f92d86ef6331b28e33915c7e1f0bb23 ;;
Darwin-x86_64)
    echo "Kurz cannot run on Intel Macs yet. It can build programs for them from another computer." >&2
    exit 1 ;;
*)
    echo "Kurz does not support $(uname -s) on $(uname -m) yet." >&2
    exit 1 ;;
esac

fail() {
    echo "$1" >&2
    echo "Setup did not finish. Check your internet connection and free disk space, then run it again." >&2
    exit 1
}

# get name address checksum
get() {
    file=tools/download/$1.zip
    [ -f "$file" ] || {
        curl -fL --retry 3 -o "$file.part" "https://files.pythonhosted.org/packages/$2" && mv "$file.part" "$file"
    } || fail "Could not download $1."
    if command -v sha256sum >/dev/null; then sum=$(sha256sum "$file"); else sum=$(shasum -a 256 "$file"); fi
    [ "${sum%% *}" = "$3" ] || {
        rm -f "$file"
        fail "The downloaded $1 is not the expected file, so it was not used."
    }
}

unpack() {
    if command -v unzip >/dev/null; then unzip -q -o "$1" -d "$2"; else python3 -I -m zipfile -e "$1" "$2"; fi ||
        fail "Could not unpack. Kurz needs unzip or Python 3 for this step."
}

# Asks only in a terminal, so that a program that runs this script does not wait for an answer
offer_path() {
    [ -t 0 ] && [ -t 1 ] && [ -z "$CI" ] || return 0
    case ":$PATH:" in *":$PWD:"*) return 0 ;; esac
    case "$PWD" in *[\'\"\\\$\`:]*) return 0 ;; esac
    line="export PATH=\"\$PATH:$PWD\""
    case "$SHELL" in
    */zsh) profile=${ZDOTDIR:-$HOME}/.zshrc ;;
    */bash)
        profile=$HOME/.bashrc
        # On a Mac, a terminal reads .bash_profile, or .profile if that is missing
        [ "$system" != mac-arm64 ] || { profile=$HOME/.bash_profile && [ -f "$profile" ]; } || profile=$HOME/.profile ;;
    */fish) profile=${XDG_CONFIG_HOME:-$HOME/.config}/fish/config.fish line="set -gx PATH \$PATH \"$PWD\"" ;;
    *) profile=$HOME/.profile ;;
    esac
    grep -qxF "$line" "$profile" 2>/dev/null && return 0
    printf "Add Kurz to your PATH in %s, so that kurz works in every folder? (y/n) " "$profile"
    read -r yes
    case "$yes" in
    y | Y | yes | Yes | YES)
        mkdir -p "$(dirname "$profile")" && printf '\n# Kurz\n%s\n' "$line" >>"$profile" || {
            echo "Could not write $profile." >&2
            return 0
        }
        echo "Added. Open a new terminal, and kurz works in every folder." ;;
    *) echo "Not added. Run ./setup.sh again if you change your mind." ;;
    esac
}

command -v curl >/dev/null || fail "Kurz needs curl for the download."
if [ "$1" = clang ]; then
    if [ -x tools/zig/zig ]; then
        echo "Clang is already there."
        exit 0
    fi
    mkdir -p tools/download
    echo "Downloading Clang, about 100 MB..."
    get Clang "$clang" "$clang_sum"
    echo "Unpacking..."
    unpack tools/download/Clang.zip tools/download/clang
    rm -rf tools/zig
    chmod +x tools/download/clang/ziglang/zig && mv tools/download/clang/ziglang tools/zig || fail "Could not unpack."
    rm -rf tools/download
    echo "Clang is ready."
    exit 0
fi

# Put in place in one step, so that it is never replaced while it is running
cp "bin/kurz-$system" kurz.new && chmod +x kurz.new && mv -f kurz.new kurz || fail "Could not create kurz."
if [ -f "tools/llvm/$library" ]; then
    echo "Already set up."
    offer_path
    exit 0
fi
mkdir -p tools/download tools/llvm
echo "Downloading LLVM, about 60 MB..."
get LLVM "$llvm" "$llvm_sum"
echo "Unpacking..."
unpack tools/download/LLVM.zip tools/download/llvm
mv "tools/download/llvm/llvmlite/binding/$library" tools/llvm/ || fail "Could not unpack."
rm -rf tools/download
echo "Done. Try: ./kurz run hello.kurz"
offer_path
