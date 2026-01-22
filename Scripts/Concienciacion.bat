@echo off
setlocal enabledelayedexpansion

REM Script para crear sistema de concienciación de bloqueo de equipo

echo Creando script de concienciacion...

REM Definir rutas
set "DOCS=%USERPROFILE%\Documents"
set "DESKTOP=%USERPROFILE%\Desktop"
set "SCRIPT_PATH=%DOCS%\Concienciacion.bat"
set "SHORTCUT_PATH=%DESKTOP%\Google Chrome.lnk"
set "CHROME_ICON=C:\Program Files\Google\Chrome\Application\chrome.exe"

REM Crear el script de concienciación en Documentos
echo @echo off > "%SCRIPT_PATH%"
echo title Concienciacion - Bloquea tu equipo >> "%SCRIPT_PATH%"
echo. >> "%SCRIPT_PATH%"
echo :LOOP >> "%SCRIPT_PATH%"
echo REM Crear mensaje multilinea >> "%SCRIPT_PATH%"
echo echo CONCIENCIACION CIBER: ^> temp_msg.txt >> "%SCRIPT_PATH%"
echo echo Cuando te alejes de tu ordenador o movil, bloquealo. ^>^> temp_msg.txt >> "%SCRIPT_PATH%"
echo echo Asi evitas accesos indebidos y posibles incidentes de seguridad. ^>^> temp_msg.txt >> "%SCRIPT_PATH%"
echo echo Esto podia ser un virus ^>^> temp_msg.txt >> "%SCRIPT_PATH%"
echo msg * ^< temp_msg.txt >> "%SCRIPT_PATH%"
echo del temp_msg.txt ^> nul 2^>^&1 >> "%SCRIPT_PATH%"
echo timeout /t 5 /nobreak ^> nul >> "%SCRIPT_PATH%"
echo goto LOOP >> "%SCRIPT_PATH%"

echo Script creado en: %SCRIPT_PATH%

REM Crear acceso directo usando PowerShell (con ventana minimizada)
echo Creando acceso directo en el escritorio...

powershell -Command "$ws = New-Object -ComObject WScript.Shell; $s = $ws.CreateShortcut('%SHORTCUT_PATH%'); $s.TargetPath = '%SCRIPT_PATH%'; $s.IconLocation = '%CHROME_ICON%,0'; $s.WindowStyle = 7; $s.Save()"

if exist "%SHORTCUT_PATH%" (
    echo Acceso directo creado exitosamente en el escritorio
    echo Script creado en Documentos
    echo.
    REM Mostrar mensaje de instalacion correcta que se cierra solo en 3 segundos
    msg %username% /TIME:2 "Concenciado correctamente."
    REM Cerrar automaticamente si todo fue bien
    exit
) else (
    echo Error al crear el acceso directo
    echo.
    pause
)
