@echo off
REM Ejecuta el buscador en Windows. Sin argumentos: modo interactivo.
REM Ejemplos:  ejecutar-windows.bat --buscar huertas
REM            ejecutar-windows.bat --listar --tipo persona
setlocal
cd /d "%~dp0"
if not exist publish\BuscadorPolNacPoz.exe (
  call compilar-windows.bat
)
publish\BuscadorPolNacPoz.exe --datos "%~dp0..\datos\contactos.csv" %*
endlocal
