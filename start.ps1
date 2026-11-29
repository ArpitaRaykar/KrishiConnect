# KrishiConnect - start (or restart) the server on Windows without Docker for the backend.
# Run from this folder in PowerShell:   .\start.ps1
# If Windows blocks the script, run once:   Set-ExecutionPolicy -Scope CurrentUser RemoteSigned
Set-Location $PSScriptRoot

Write-Host "1/4  Stopping the OLD KrishiConnect server on port 8000 (it keeps old code in memory)..." -ForegroundColor Green
$ids = Get-NetTCPConnection -LocalPort 8000 -State Listen -ErrorAction SilentlyContinue | Select-Object -ExpandProperty OwningProcess -Unique
foreach ($id in $ids) {
  $p = Get-Process -Id $id -ErrorAction SilentlyContinue
  if (-not $p) { continue }
  if ($p.ProcessName -match 'docker|wslrelay|vpnkit') { docker compose stop web | Out-Null; Write-Host "     stopped the Docker web container" }
  else { Stop-Process -Id $id -Force; Write-Host "     stopped $($p.ProcessName) (pid $id)" }
}
Start-Sleep -Seconds 1

Write-Host "2/4  Checking the database (PostgreSQL on localhost:5432 unless DATABASE_URL is set in .env)..." -ForegroundColor Green
$dbUp = Test-NetConnection localhost -Port 5432 -InformationLevel Quiet -WarningAction SilentlyContinue
if (-not $dbUp -and (Get-Command docker -ErrorAction SilentlyContinue)) {
  Write-Host "     starting the database container"; docker compose up -d db | Out-Null; Start-Sleep -Seconds 6
}

Write-Host "     Checking your API keys in .env ..." -ForegroundColor Green
if (-not (Test-Path .env) -and (Test-Path .env.txt)) { Rename-Item .env.txt .env; Write-Host "     fixed: Notepad had saved the file as .env.txt - renamed it to .env" -ForegroundColor Yellow }
if (-not (Test-Path .env) -and (Test-Path .env.example)) { Copy-Item .env.example .env; Write-Host "     created .env from .env.example - open it and paste your keys" -ForegroundColor Yellow }
function Show-Key($k) { if ($k.Length -ge 10) { return $k.Substring(0,4) + "..." + $k.Substring($k.Length-4) + " (" + $k.Length + " characters)" } else { return "(too short)" } }
$envKey = ""
if (Test-Path .env) {
  $line = Select-String -Path .env -Pattern '^\s*GEMINI_API_KEY\s*=\s*(.*)$' | Select-Object -First 1
  if ($line) { $envKey = (($line.Matches[0].Groups[1].Value -split '\s+#')[0]).Trim().Trim('"').Trim("'") }
}
$oldKeys = @(@([Environment]::GetEnvironmentVariable("GEMINI_API_KEY","User"), [Environment]::GetEnvironmentVariable("GEMINI_API_KEY","Machine")) | Where-Object { $_ })
if ($envKey) {
  Write-Host ("     Gemini key from .env: " + (Show-Key $envKey))
  $env:GEMINI_API_KEY = $envKey
  foreach ($o in $oldKeys) { if ($o -ne $envKey) { Write-Host ("     note: an OLD Gemini key " + (Show-Key $o) + " is saved in Windows. It is ignored. To delete it run:  [Environment]::SetEnvironmentVariable('GEMINI_API_KEY',`$null,'User')") -ForegroundColor Yellow } }
} else {
  Write-Host "     .env has NO filled GEMINI_API_KEY line - smart AI answers stay off (the voice guide still works offline)." -ForegroundColor Yellow
  Write-Host "     Add this line to .env:   GEMINI_API_KEY=your-key-from-https://aistudio.google.com/apikey" -ForegroundColor Yellow
  if ($oldKeys) { Write-Host ("     An old key " + (Show-Key $oldKeys[0]) + " saved in Windows would be used instead - Google rejects it.") -ForegroundColor Yellow }
}

Write-Host "3/4  Installing / updating Python packages..." -ForegroundColor Green
python -m pip install -q -r backend\requirements.txt

Write-Host "4/4  Starting the NEW server at http://localhost:8000   (press Ctrl+C here to stop it)" -ForegroundColor Green
Start-Process "http://localhost:8000"
Set-Location backend
python -m uvicorn app.main:app --host 0.0.0.0 --port 8000
