# Create new structure
mkdir backend/src/config -Force
mkdir backend/src/controllers -Force
mkdir backend/src/models -Force
mkdir backend/src/routes -Force
mkdir backend/src/middlewares -Force
mkdir backend/src/utils -Force

# Move existing folders (if they exist)
if (Test-Path "backend/Controller") {
    Move-Item backend/Controller/* backend/src/controllers/
}

if (Test-Path "backend/Model") {
    Move-Item backend/Model/* backend/src/models/
}

if (Test-Path "backend/Routes") {
    Move-Item backend/Routes/* backend/src/routes/
}

if (Test-Path "backend/Middleware") {
    Move-Item backend/Middleware/* backend/src/middlewares/
}

# Move root backend files into src (except important ones)
Get-ChildItem backend -File | Where-Object {
    $_.Name -ne "server.js" -and $_.Name -ne "package.json"
} | Move-Item -Destination backend/src/

# Move frontend outside backend (if exists)
if (Test-Path "backend/frontend") {
    Move-Item backend/frontend ./frontend
}

Write-Host "✅ Project Restructured Successfully!" -ForegroundColor Green