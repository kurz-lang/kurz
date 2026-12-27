@echo off
rem Downloads LLVM into the tools folder, and asks whether to add Kurz to your PATH. Run this once. Nothing is installed elsewhere.
rem "setup.cmd clang" downloads Clang as well, which building program files needs. Kurz gets it by itself the first time.
setlocal
cd /d "%~dp0"
set SYS=%SystemRoot%\System32
set LLVM=https://files.pythonhosted.org/packages/d1/af/b2e5f9ee84f05a794e62626d83a934e6fccc7a83740918a90cec85df2d6f/llvmlite-0.50.0-cp314-cp314-win_amd64.whl
set LLVM_SUM=7ae211012c6849528a5f7cd17a78d8b2421a2813c7b4184d6c0b2ffa89a7d296
set CLANG=https://files.pythonhosted.org/packages/c8/6c/2013114fa780f0cf490cdc98bdd5bf7dce706a5dbd86e50ec4132cf7d4b1/ziglang-0.17.1-py3-none-win_amd64.whl
set CLANG_SUM=69c3dfc3aff6a297ec4017aa904782c0e450eb988982d7f675d83edce27526fb
if /i "%~1"=="clang" goto clang

if exist tools\llvm\llvmlite.dll (
    echo Already set up.
    goto path
)
call :get llvm %LLVM% %LLVM_SUM% "LLVM, about 45 MB" || goto failed
echo Unpacking...
if exist tools\llvm rmdir /s /q tools\llvm
mkdir tools\llvm || goto failed
"%SYS%\tar.exe" -xf tools\download\llvm.zip -C tools\llvm --strip-components 1 llvmlite.libs || goto failed
"%SYS%\tar.exe" -xf tools\download\llvm.zip -C tools\llvm --strip-components 2 llvmlite/binding/llvmlite.dll || goto failed
rmdir /s /q tools\download
echo Done. Try: .\kurz run hello.kurz

rem Asks only in a terminal, so that a program that runs this script does not wait for an answer
:path
set KURZ_HOME=%CD%
set ASK=$k = [Microsoft.Win32.Registry]::CurrentUser.OpenSubKey('Environment', $true);
set ASK=%ASK% $old = [string]$k.GetValue('Path', '', 'DoNotExpandEnvironmentNames');
set ASK=%ASK% $all = $old + ';' + [Environment]::GetEnvironmentVariable('Path', 'Machine');
set ASK=%ASK% $have = [Environment]::ExpandEnvironmentVariables($all).Split(';').Trim().TrimEnd('\');
set ASK=%ASK% if ($have -contains $env:KURZ_HOME.TrimEnd('\')) { exit };
set ASK=%ASK% if ([Console]::IsInputRedirected -or [Console]::IsOutputRedirected -or $env:CI) { exit };
set ASK=%ASK% $yes = Read-Host 'Add Kurz to your PATH, so that kurz works in every folder? (y/n)';
set ASK=%ASK% if ($yes.Trim() -notin 'y', 'yes') { 'Not added. Run setup.cmd again if you change your mind.'; exit };
set ASK=%ASK% $k.SetValue('Path', ($old.TrimEnd(';') + ';' + $env:KURZ_HOME).TrimStart(';'), 'ExpandString');
rem Setting any variable tells Windows that the list has changed
set ASK=%ASK% [Environment]::SetEnvironmentVariable('KURZ_SETUP', $null, 'User');
set ASK=%ASK% 'Added. Open a new terminal, and kurz works in every folder.'
"%SYS%\WindowsPowerShell\v1.0\powershell.exe" -NoProfile -Command "%ASK%"
exit /b 0

:clang
if exist tools\zig\zig.exe (
    echo Clang is already there.
    exit /b 0
)
call :get clang %CLANG% %CLANG_SUM% "Clang, about 100 MB" || goto failed
echo Unpacking...
if exist tools\zig rmdir /s /q tools\zig
mkdir tools\zig || goto failed
"%SYS%\tar.exe" -xf tools\download\clang.zip -C tools\zig --strip-components 1 ziglang || goto failed
rmdir /s /q tools\download
echo Clang is ready.
exit /b 0

rem :get name address checksum description
:get
if not exist tools\download mkdir tools\download || exit /b 1
if not exist tools\download\%1.zip (
    echo Downloading %~4...
    "%SYS%\curl.exe" -fL --retry 3 -o tools\download\%1.part %2 || exit /b 1
    move /y tools\download\%1.part tools\download\%1.zip >nul || exit /b 1
)
"%SYS%\certutil.exe" -hashfile tools\download\%1.zip SHA256 | "%SYS%\findstr.exe" /i %3 >nul && exit /b 0
echo A downloaded file is not the expected one, so it was not used.
del tools\download\%1.zip
exit /b 1

:failed
echo Setup did not finish. Check your internet connection and free disk space, then run it again.
exit /b 1
