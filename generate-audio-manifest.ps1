# Génère le fichier audio-manifest.js à partir des MP3 du dossier "Musiques ambiance"
# Exécutez ce script après avoir ajouté/modifié/supprimé des fichiers MP3

$musicDir = Join-Path $PSScriptRoot "Musiques ambiance"
$jsFile = Join-Path $PSScriptRoot "audio-manifest.js"

if (-not (Test-Path $musicDir)) {
    Write-Host "ERREUR : Le dossier '$musicDir' est introuvable." -ForegroundColor Red
    Write-Host "Placez ce script dans le même dossier que index.html et le dossier 'Musiques ambiance'." -ForegroundColor Yellow
    pause
    exit 1
}

$mp3Files = Get-ChildItem -Path $musicDir -Filter "*.mp3" | Select-Object -ExpandProperty Name

if ($mp3Files.Count -eq 0) {
    Write-Host "AVERTISSEMENT : Aucun fichier MP3 trouvé dans '$musicDir'." -ForegroundColor Yellow
}

$depFiles = $mp3Files | Where-Object { $_ -like "DEP*" }
$nonDepFiles = $mp3Files | Where-Object { $_ -notlike "DEP*" }

Write-Host "GÉNÉRATION DU MANIFEST AUDIO" -ForegroundColor Cyan
Write-Host "============================" -ForegroundColor Cyan
Write-Host ""
Write-Host "Fichiers DEP trouvés : $($depFiles.Count)" -ForegroundColor Green
$depFiles | ForEach-Object { Write-Host "  - $_" -ForegroundColor Gray }
Write-Host "Fichiers non-DEP trouvés : $($nonDepFiles.Count)" -ForegroundColor Green
$nonDepFiles | ForEach-Object { Write-Host "  - $_" -ForegroundColor Gray }

$depJson = ($depFiles | ForEach-Object { "`"$_`"" }) -join ","
$nonDepJson = ($nonDepFiles | ForEach-Object { "`"$_`"" }) -join ","

$content = @"
// Fichier généré automatiquement par generate-audio-manifest.ps1
// Régénérez ce fichier après avoir ajouté/modifié/supprimé des MP3
var AUDIO_MANIFEST = {
  dep: [$depJson],
  nonDep: [$nonDepJson]
};
"@

Set-Content -Path $jsFile -Value $content -Encoding UTF8

Write-Host ""
Write-Host "Fichier '$jsFile' généré avec succès !" -ForegroundColor Green
pause