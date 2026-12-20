@echo off
rem Downloads LLVM and Clang into the tools folder. Run this once. Nothing is installed elsewhere.
setlocal
cd /d "%~dp0"
set SYS=%SystemRoot%\System32
set LLVM=https://files.pythonhosted.org/packages/d1/af/b2e5f9ee84f05a794e62626d83a934e6fccc7a83740918a90cec85df2d6f/llvmlite-0.50.0-cp314-cp314-win_amd64.whl
set LLVM_SUM=7ae211012c6849528a5f7cd17a78d8b2421a2813c7b4184d6c0b2ffa89a7d296
set CLANG=https://files.pythonhosted.org/packages/c8/6c/2013114fa780f0cf490cdc98bdd5bf7dce706a5dbd86e50ec4132cf7d4b1/ziglang-0.17.1-py3-none-win_amd64.whl
set CLANG_SUM=69c3dfc3aff6a297ec4017aa904782c0e450eb988982d7f675d83edce27526fb

if exist tools\llvm\llvmlite.dll if exist tools\zig\zig.exe (
    echo Already set up.
    exit /b 0
)
if not exist tools\download mkdir tools\download || goto failed
if not exist tools\download\ready (
    echo Downloading LLVM and Clang, about 140 MB...
    "%SYS%\curl.exe" -fL --retry 3 --parallel -o tools\download\llvm.zip %LLVM% -o tools\download\clang.zip %CLANG% || goto failed
)
"%SYS%\certutil.exe" -hashfile tools\download\llvm.zip SHA256 | "%SYS%\findstr.exe" /i %LLVM_SUM% >nul || goto changed
"%SYS%\certutil.exe" -hashfile tools\download\clang.zip SHA256 | "%SYS%\findstr.exe" /i %CLANG_SUM% >nul || goto changed
echo ready> tools\download\ready
echo Unpacking...
if exist tools\llvm rmdir /s /q tools\llvm
if exist tools\zig rmdir /s /q tools\zig
mkdir tools\llvm tools\zig || goto failed
"%SYS%\tar.exe" -xf tools\download\clang.zip -C tools\zig --strip-components 1 ziglang || goto failed
"%SYS%\tar.exe" -xf tools\download\llvm.zip -C tools\llvm --strip-components 1 llvmlite.libs || goto failed
"%SYS%\tar.exe" -xf tools\download\llvm.zip -C tools\llvm --strip-components 2 llvmlite/binding/llvmlite.dll || goto failed
rmdir /s /q tools\download
echo Done. Try: .\aipl run examples\game.aipl
exit /b 0

:changed
echo A downloaded file is not the expected one, so it was not used.
rmdir /s /q tools\download
:failed
echo Setup did not finish. Check your internet connection and free disk space, then run it again.
exit /b 1
