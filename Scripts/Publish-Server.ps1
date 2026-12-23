param(
    [Parameter(Mandatory)]
    [ValidateSet('Debug', 'Release')]
    [string]$Configuration
)

$ErrorActionPreference = 'Stop'

$root = Split-Path -Parent $PSScriptRoot
$project = Join-Path $root 'Server\CM.MCP.Server\CM.MCP.Server.csproj'
$destination = Join-Path $root 'Deploy\Server'
$executable = Join-Path $destination 'CM.MCP.Server.exe'
$staging = Join-Path $root "Deploy\.publish-$Configuration"

# Finish building before disconnecting any clients.
dotnet publish $project -c $Configuration -o $staging
if ($LASTEXITCODE -ne 0 -or !(Test-Path -LiteralPath "$staging\CM.MCP.Server.exe")) {
    throw 'Publish failed. The running server was left unchanged.'
}

# Leave Visual Studio and other checkouts running.
Get-Process -Name 'CM.MCP.Server' -ErrorAction SilentlyContinue |
    Where-Object { $_.Path -eq $executable } |
    ForEach-Object {
        Write-Host "Stopping deployed server (PID $($_.Id))..."
        Stop-Process -InputObject $_ -ErrorAction Stop
        if (!$_.WaitForExit(10000)) {
            throw "Server process $($_.Id) did not exit."
        }
    }

New-Item -ItemType Directory -Path $destination -Force | Out-Null
Get-ChildItem -LiteralPath $staging -Force |
    Copy-Item -Destination $destination -Recurse -Force
Write-Host "Deployed $Configuration to $destination. Reconnect your MCP client to load the update."
