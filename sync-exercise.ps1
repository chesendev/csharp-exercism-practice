# sync-exercise.ps1
# Usage: .\sync-exercise.ps1 <exercise-name>
# Example: .\sync-exercise.ps1 leap

param(
    [Parameter(Mandatory=$true)]
    [string]$ExerciseName
)

$SourcePath = "C:\Users\Mehdi\Exercism\csharp\$ExerciseName"
$RepoPath = "C:\Users\Mehdi\csharp-exercism-practice"
$DestPath = "$RepoPath\$ExerciseName"

# 1. Check that the exercise folder actually exists
if (-not (Test-Path $SourcePath)) {
    Write-Host "ERROR: Could not find '$SourcePath'. Check the exercise name." -ForegroundColor Red
    exit 1
}

# 2. Check that the repo exists
if (-not (Test-Path $RepoPath)) {
    Write-Host "ERROR: Could not find repo at '$RepoPath'. Clone it first." -ForegroundColor Red
    exit 1
}

Write-Host "Copying '$ExerciseName' into the repo..." -ForegroundColor Cyan
xcopy $SourcePath $DestPath /E /I /Y | Out-Null

# 3. Move into repo, commit, push
Push-Location $RepoPath

git add .
$status = git status --porcelain

if ([string]::IsNullOrWhiteSpace($status)) {
    Write-Host "Nothing new to commit (this exercise may already be synced)." -ForegroundColor Yellow
    Pop-Location
    exit 0
}

git commit -m "Add $ExerciseName exercise"
git push

Pop-Location

Write-Host "Done. '$ExerciseName' synced and pushed." -ForegroundColor Green
