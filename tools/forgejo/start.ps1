param(
    [ValidateRange(1, 65535)]
    [int]$Port = 3000
)

$ErrorActionPreference = 'Stop'
$url = "http://localhost:$Port/"

# A running instance at the requested port already serves the demo.
try {
    $health = Invoke-RestMethod "http://127.0.0.1:$Port/api/healthz" -TimeoutSec 2
} catch {
    $health = $null
}
if ($health.status -eq 'pass') {
    Write-Host "Forgejo is running at $url"
    return
}

# Early local pilots used a standalone container with its own data volume.
$legacy = 'vnra-evidence-forgejo'
$existing = docker ps --all --filter "name=^/$legacy$" --format '{{.Names}}'
if ($LASTEXITCODE -ne 0) { throw 'Docker is unavailable. Start Docker Desktop and retry.' }
if ($existing -eq $legacy) {
    $bindingJson = docker inspect --format '{{json .HostConfig.PortBindings}}' $legacy
    if ($LASTEXITCODE -ne 0) { throw 'Could not inspect the existing Forgejo container.' }
    $binding = ($bindingJson | ConvertFrom-Json).'3000/tcp' | Where-Object {
        $_.HostIp -eq '127.0.0.1' -and $_.HostPort -eq [string]$Port
    }
    if ($binding) {
        docker start $legacy
        if ($LASTEXITCODE -ne 0) { throw 'Could not start the existing Forgejo container.' }
        Write-Host "Open Forgejo at $url"
        return
    }
}

$previousPort = $env:FORGEJO_PORT
try {
    $env:FORGEJO_PORT = [string]$Port
    docker compose -f (Join-Path $PSScriptRoot 'compose.yaml') up -d
    if ($LASTEXITCODE -ne 0) { throw 'Could not start Forgejo with Docker Compose.' }
    Write-Host "Open Forgejo at $url"
} finally {
    $env:FORGEJO_PORT = $previousPort
}
