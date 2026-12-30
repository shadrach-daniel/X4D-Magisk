<# :
@echo off
setlocal
set "SELF=%~f0"
powershell -NoProfile -ExecutionPolicy Bypass -Command "iex (Get-Content -Raw -LiteralPath $env:SELF)"
echo.
pause
exit /b
#>
Set-Location -LiteralPath (Split-Path -Parent $env:SELF)
function Stop-Now($m) { Write-Host $m -ForegroundColor Red; exit 1 }
function Ask($q, $def) {
  if ($def) { $a = Read-Host "$q [$def]" } else { $a = Read-Host $q }
  if ([string]::IsNullOrWhiteSpace($a)) { $a = $def }
  if ([string]::IsNullOrWhiteSpace($a)) { Stop-Now "That value is required." }
  return $a.Trim()
}
if (-not (Get-Command git -ErrorAction SilentlyContinue)) { Stop-Now "Git is not installed: https://git-scm.com/download/win" }

$user  = Ask "GitHub username"
$repo  = Ask "Repository name" "X4D-Magisk"
$name  = Ask "Name to show on the commit" $user
$email = Ask "Commit email" "$user@users.noreply.github.com"
$msg   = Ask "Commit message" "X4D Magisk 5.0.0: recovered source and README"
$vis   = Ask "Visibility if the repo is new (private/public)" "private"
$sec   = Read-Host "GitHub personal access token (hidden)" -AsSecureString
$token = [Runtime.InteropServices.Marshal]::PtrToStringAuto([Runtime.InteropServices.Marshal]::SecureStringToBSTR($sec))
if (-not $token) { Stop-Now "A token is required." }

[Net.ServicePointManager]::SecurityProtocol = [Net.SecurityProtocolType]::Tls12
$head = @{ Authorization = "Bearer $token"; "User-Agent" = "x4d-push"; Accept = "application/vnd.github+json" }
try { $me = Invoke-RestMethod -Uri "https://api.github.com/user" -Headers $head }
catch { Stop-Now "GitHub rejected the token: $($_.Exception.Message)" }

try { Invoke-RestMethod -Uri "https://api.github.com/repos/$user/$repo" -Headers $head | Out-Null; Write-Host "Using existing repository." }
catch {
  if ($me.login -ne $user) { Stop-Now "Repository not found. Create it first, or use the token owner's username." }
  $body = @{ name = $repo; private = ($vis -ne "public") } | ConvertTo-Json
  try { Invoke-RestMethod -Method Post -Uri "https://api.github.com/user/repos" -Headers $head -Body $body | Out-Null; Write-Host "Repository created." }
  catch { Stop-Now "Could not create the repository: $($_.Exception.Message)" }
}

if (-not (Test-Path ".git")) { git init -q; if ($LASTEXITCODE) { Stop-Now "git init failed." } }
git config user.name "$name"
git config user.email "$email"
git config core.autocrlf false
git config core.longpaths true
git add -A
if ($LASTEXITCODE) { Stop-Now "git add failed." }
git diff --cached --quiet
if ($LASTEXITCODE) {
  git commit -q -m "$msg"
  if ($LASTEXITCODE) { Stop-Now "git commit failed." }
  Write-Host "Committed."
} else { Write-Host "Nothing new to commit." }
git branch -M main

$url = "https://github.com/$user/$repo.git"
git remote remove origin 2>$null
git remote add origin $url
$basic = [Convert]::ToBase64String([Text.Encoding]::ASCII.GetBytes("$($me.login):$token"))
git -c credential.helper= -c "http.extraHeader=Authorization: Basic $basic" push -u origin main
if ($LASTEXITCODE) { Stop-Now "Push failed. If the repository already has commits, use an empty one." }
Write-Host "Done: https://github.com/$user/$repo" -ForegroundColor Green
