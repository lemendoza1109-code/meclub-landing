@echo off
echo Moviendo todas las imagenes a la carpeta assets/bonos...
echo.

set SRC=C:\Users\lemen\.gemini\antigravity\brain\b8237030-28c6-4be1-b459-11d68b6746a6
set DEST=%~dp0assets\bonos

:: Primeros 5 bonos
copy /Y "%SRC%\media__1776616980519.jpg" "%DEST%\bono1.png"
copy /Y "%SRC%\media__1776616980413.png" "%DEST%\bono2.png"
copy /Y "%SRC%\media__1776616980336.png" "%DEST%\bono3.png"
copy /Y "%SRC%\media__1776616980253.png" "%DEST%\bono4.png"
copy /Y "%SRC%\media__1776616980186.png" "%DEST%\bono5.png"

:: Nuevos bonos 6, 7 y 8
copy /Y "%SRC%\media__1776618261123.png" "%DEST%\bono6.png"
copy /Y "%SRC%\media__1776618261223.png" "%DEST%\bono7.png"
copy /Y "%SRC%\media__1776618261283.png" "%DEST%\bono8.png"

echo.
echo ¡Listo! Las 8 imagenes se han actualizado correctamente.
pause
