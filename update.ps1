# KrishiConnect – update to the version in this folder (run in PowerShell from this folder:  .\update.ps1)
# Stops the old containers, rebuilds with the new code and starts again. Your database is kept.
docker compose down
docker compose up --build -d
Write-Host ""
Write-Host "KrishiConnect is starting at http://localhost:8000  - press Ctrl+F5 in the browser once." -ForegroundColor Green
docker compose logs -f --tail 20 backend
