# Installs the built web interface (the dist folder) into the ActivityWatch
# that is installed for this Windows user. Run "npm run build" first.
# The first run keeps the original files in a folder named static.original.
$ErrorActionPreference = 'Stop'
$dist = Join-Path $PSScriptRoot 'dist'
$static = Join-Path $env:LOCALAPPDATA 'Programs\ActivityWatch\aw-server\aw_server\static'
if (-not (Test-Path (Join-Path $dist 'index.html'))) { throw "Build the web interface first: npm run build" }
if (-not (Test-Path "$static.original")) { Copy-Item $static "$static.original" -Recurse }
robocopy $dist $static /MIR /NP /NFL /NDL /NJH /NJS | Out-Null
if ($LASTEXITCODE -ge 8) { throw "robocopy failed with code $LASTEXITCODE" }
"installed into $static"
