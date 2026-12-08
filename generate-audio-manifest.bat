@echo off
chcp 65001 >nul
setlocal enabledelayedexpansion

echo GÉNÉRATION DU MANIFEST AUDIO
echo ============================
echo.
echo Scan du dossier "Musiques ambiance" pour les fichiers MP3...

set "MUSIC_DIR=Musiques ambiance"
set "JS_FILE=audio-manifest.js"

if not exist "%MUSIC_DIR%" (
    echo ERREUR : Le dossier "%MUSIC_DIR%" est introuvable.
    echo Placez ce script dans le meme dossier que index.html et le dossier "%MUSIC_DIR%".
    pause
    exit /b 1
)

set "DEP_LIST="
set "NONDEP_LIST="
set "FIRST_DEP=1"
set "FIRST_NONDEP=1"

for %%f in ("%MUSIC_DIR%\*.mp3") do (
    set "FNAME=%%~nxf"
    if "!FNAME:~0,3!"=="DEP" (
        if "!FIRST_DEP!"=="1" (
            set DEP_LIST="!FNAME!"
            set "FIRST_DEP=0"
        ) else (
            set DEP_LIST=!DEP_LIST!,"!FNAME!"
        )
    ) else (
        if "!FIRST_NONDEP!"=="1" (
            set NONDEP_LIST="!FNAME!"
            set "FIRST_NONDEP=0"
        ) else (
            set NONDEP_LIST=!NONDEP_LIST!,"!FNAME!"
        )
    )
)

echo.
echo Fichiers DEP trouves : %DEP_LIST%
echo Fichiers non-DEP trouves : %NONDEP_LIST%

(
    echo // Fichier genere automatiquement par generate-audio-manifest.bat
    echo // Regenerez ce fichier apres avoir ajoute/modifie/supprime des MP3
    echo var AUDIO_MANIFEST = {
    echo   dep: [%DEP_LIST%],
    echo   nonDep: [%NONDEP_LIST%]
    echo };
) > "%JS_FILE%"

echo.
echo Fichier "%JS_FILE%" genere avec succes !
pause