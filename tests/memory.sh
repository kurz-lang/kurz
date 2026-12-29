# Tests kurz memory and kurz build ... debug: from the Kurz folder, sh tests/memory.sh
kurz=./kurz
[ -e ./kurz.exe ] && [ ! -e ./kurz ] && kurz=./kurz.exe
mkdir -p cache
failed=0
for program in tests/memory/*.kurz; do
    $kurz memory $program > cache/memory.txt 2>&1
    echo "exit $?" >> cache/memory.txt
    tr -d '\r' < cache/memory.txt > cache/memory2.txt
    if [ "$1" = new ]; then cp cache/memory2.txt ${program%.kurz}.out; fi
    diff ${program%.kurz}.out cache/memory2.txt || { echo "FAILED $program"; failed=1; }
done
# a program for the debugger does the same as another, and gdb, where there is one, can follow it
$kurz build tests/memory/debugged.kurz debug || failed=1
program=tests/memory/debugged
[ -e $program.exe ] && program=$program.exe
$program > cache/debugged.txt 2>&1 || failed=1
$kurz run tests/memory/debugged.kurz | diff - cache/debugged.txt || { echo "FAILED debug"; failed=1; }
if command -v gdb > /dev/null && [ "$(uname -s)" != Darwin ]; then
printf 'break grow\nrun\nprint by\nprint player->name\nprint *p\nnext\nprint old\n' > cache/gdb_steps.txt
    gdb -batch -x cache/gdb_steps.txt $program > cache/gdb.txt 2>&1
    for words in "debugged.kurz:7" '= 7$' '"Anna"' "x = 1.5, y = 7" '= 10$'; do
        tr -d '\r' < cache/gdb.txt | grep -q -- "$words" || { echo "FAILED gdb does not show $words"; tail -20 cache/gdb.txt; failed=1; }
    done
fi
rm -f tests/memory/debugged tests/memory/debugged.exe tests/memory/debugged.pdb
[ $failed = 0 ] && echo "Memory checks and debugging work"
exit $failed
