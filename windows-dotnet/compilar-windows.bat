@echo off
REM Compila la version para Windows (.NET 8). Requiere el SDK de .NET:
REM   https://dotnet.microsoft.com/download
setlocal
cd /d "%~dp0"
dotnet publish BuscadorPolNacPoz\BuscadorPolNacPoz.csproj -c Release -o publish
if errorlevel 1 (
  echo.
  echo ERROR al compilar. Instala el SDK de .NET 8 ^(o superior^) y vuelve a intentarlo.
  pause
  exit /b 1
)
echo.
echo OK: ejecutable en publish\BuscadorPolNacPoz.exe
echo Prueba:  publish\BuscadorPolNacPoz.exe --buscar huertas
pause
