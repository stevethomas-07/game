
Write-Host "Waiting for Docker Engine to start..."
$timeout = 120 # 2 minutes
$sw = [System.Diagnostics.Stopwatch]::StartNew()
$dockerRunning = $false

while ($sw.Elapsed.TotalSeconds -lt $timeout) {
    docker info 2>&1 | Out-Null
    if ($?) {
        $dockerRunning = $true
        break
    }
    Start-Sleep -Seconds 5
    Write-Host "Still waiting for Docker..."
}

if (-not $dockerRunning) {
    Write-Error "Docker Desktop did not start within $timeout seconds. Please start it manually and run this script again."
    exit 1
}

Write-Host "Docker is running! Starting application..."
docker-compose up -d --build
if ($LASTEXITCODE -ne 0) {
    Write-Error "Failed to start application with docker-compose."
    exit 1
}

Write-Host "Application started successfully!"
Write-Host "You can access the game at: http://localhost:3000"
