@echo off
echo ======================================
echo MyGeneration x64 - COM Registration
echo ======================================
echo.
echo Registering MyMeta DLL...
echo.

:: Try 64-bit .NET first
if exist "%WINDIR%\Microsoft.NET\Framework64\v4.0.30319\regasm.exe" (
    "%WINDIR%\Microsoft.NET\Framework64\v4.0.30319\regasm.exe" "%~dp0MyMeta.dll" /codebase
    if errorlevel 1 (
        echo FAILED with 64-bit regasm
        goto :try32
    )
    echo SUCCESS - MyMeta registered!
    pause
    exit /b 0
)

:try32
:: Try 32-bit .NET
if exist "%WINDIR%\Microsoft.NET\Framework\v4.0.30319\regasm.exe" (
    "%WINDIR%\Microsoft.NET\Framework\v4.0.30319\regasm.exe" "%~dp0MyMeta.dll" /codebase
    if errorlevel 1 (
        echo FAILED
        pause
        exit /b 1
    )
    echo SUCCESS - MyMeta registered!
    pause
    exit /b 0
)

echo No .NET Framework regasm found!
pause
exit /b 1