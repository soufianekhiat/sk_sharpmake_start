@echo off
setlocal enabledelayedexpansion

echo ===============================================
echo Building Sharpmake in Release configuration
echo ===============================================

cd extern\Sharpmake

echo Building Sharpmake.sln...
dotnet build Sharpmake.sln -c Release /p:Platform="Any CPU" -nologo -v m

if %ERRORLEVEL% neq 0 (
    echo Error: Failed to build Sharpmake
    cd ..\..
    exit /b %ERRORLEVEL%
)

echo.
echo ===============================================
echo Copying binaries to .\sharpmake
echo ===============================================

cd ..\..

:: Create sharpmake directory if it doesn't exist
if not exist "sharpmake" mkdir sharpmake

:: Copy all executables and DLLs from Release build output
xcopy /Y /I "extern\Sharpmake\Sharpmake.Application\bin\Release\net8.0\*.exe" "sharpmake\"
xcopy /Y /I "extern\Sharpmake\Sharpmake.Application\bin\Release\net8.0\*.dll" "sharpmake\"
xcopy /Y /I "extern\Sharpmake\Sharpmake.Application\bin\Release\net8.0\*.json" "sharpmake\"

echo.
echo ===============================================
echo Sharpmake setup complete!
echo ===============================================
echo Binaries are available in .\sharpmake
echo.

endlocal
