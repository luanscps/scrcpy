@echo off
echo ============================================
echo   Scrcpy - Configuracao Wi-Fi para Camera
echo ============================================

echo.
echo [1/3] Verificando dispositivos conectados via USB...
adb devices

echo.
echo [2/3] Ativando modo TCP/IP na porta 5555...
adb tcpip 5555

echo.
set /p IP="[3/3] Digite o IP do celular (ex: 192.168.1.100): "
adb connect %IP%:5555

echo.
echo Conectado! Iniciando camera traseira em alta qualidade...
scrcpy --video-source=camera --camera-facing=back --camera-ar=16:9 --video-bit-rate=16M --max-fps=60

pause
