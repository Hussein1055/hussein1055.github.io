# Copies the resume master into this site and strips what shouldn't be public:
# the phone number and the %% internal-note lines. Run it from this folder after the master changes:
#   powershell -ExecutionPolicy Bypass -File .\sync_resume.ps1
$master = Join-Path $PSScriptRoot "..\Job_Finding\00_Master\Resume_Master_1page.tex"
$target = Join-Path $PSScriptRoot "resume\resume.tex"

if (-not (Test-Path $master)) { Write-Error "Master not found: $master"; exit 1 }

$lines = Get-Content -Path $master -Encoding UTF8 | Where-Object { $_ -notmatch '^\s*%%' }
$text  = ($lines -join "`n") -replace '\\href\{tel:[^}]*\}\{[^}]*\}\s*\\textbullet\{\}\s*', ''

$header = "% Web copy of Resume_Master_1page.tex: phone number and internal notes removed.`n% Regenerate with sync_resume.ps1; do not edit by hand.`n"
$utf8NoBom = New-Object System.Text.UTF8Encoding($false)
[System.IO.File]::WriteAllText($target, $header + $text + "`n", $utf8NoBom)

if (Select-String -Path $target -Pattern 'tel:|\d{3}[-. )]+\d{3}[-. ]\d{4}' -Quiet) {
  Write-Warning "A phone number is still in resume\resume.tex. Remove it before pushing."
} else {
  Write-Host "resume\resume.tex updated from the master. Commit and push to publish."
}
