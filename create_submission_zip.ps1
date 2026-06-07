param(
    [string]$GroupId = 'G038',

    [string]$PSCode = 'PS06',

    [string]$StudentId = '2025AA05593'
)

# Example usage:
# .\create_submission_zip.ps1
# .\create_submission_zip.ps1 -GroupId G038 -PSCode PS06 -StudentId 2025AA05593

$ErrorActionPreference = 'Stop'

$designFile = "design${PSCode}_${GroupId}.pdf"
$contributionFile = "${GroupId}_Contribution.xlsx"

$required = @(
    'Drone_Path_Planning_AStar.ipynb',
    'inputPSXX.txt',
    'outputPSXX.txt',
    $designFile,
    $contributionFile
)

foreach ($f in $required) {
    if (-not (Test-Path $f)) {
        throw "Missing required file: $f"
    }
}

$zipName = "${GroupId}_A1_${PSCode}_${StudentId}.zip"
if (Test-Path $zipName) {
    Remove-Item $zipName -Force
}

Compress-Archive -Path @(
    'Drone_Path_Planning_AStar.ipynb',
    'inputPSXX.txt',
    'outputPSXX.txt',
    $designFile,
    $contributionFile
) -DestinationPath $zipName -Force

Write-Host "Created zip: $zipName"
