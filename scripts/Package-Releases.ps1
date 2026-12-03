[CmdletBinding()]
param(
    [string]$Workspace = (Join-Path $PSScriptRoot '../..')
)

$ErrorActionPreference = 'Stop'
Add-Type -AssemblyName System.IO.Compression.FileSystem
$repo = Join-Path $PSScriptRoot '..'
$manifest = Get-Content -LiteralPath (Join-Path $repo 'releases.json') -Raw | ConvertFrom-Json
$dist = Join-Path $repo 'dist'
New-Item -ItemType Directory -Force -Path $dist | Out-Null

foreach ($release in $manifest) {
    $name = $release.name
    $version = $release.version
    if ($name -cnotmatch '^[A-Za-z][A-Za-z0-9]*$' -or $version -notmatch '^\d+\.\d+\.\d+$') {
        throw 'Invalid mod name or version in releases.json.'
    }
    if ("$name.dll" -cnotin $release.files -or
        ($release.files | Where-Object { $_ -cnotin @("$name.dll", "$name.ini") })) {
        throw "Invalid file list for $name."
    }
    $project = Join-Path $Workspace $name
    $program = Get-Content -LiteralPath (Join-Path $project 'Program.cs') -Raw
    $expected = [regex]::Escape($version)
    if ($program -notmatch ('\bVersion\s*=>\s*"' + $expected + '"\s*;')) {
        throw "Runtime version mismatch for $name."
    }

    $zipName = "$name-v$version.zip"
    $zipPath = Join-Path $dist $zipName
    $checksumPath = "$zipPath.sha256"
    $sources = foreach ($file in $release.files) {
        Get-Item -LiteralPath (Join-Path $project "bin/Release/net472/$file")
    }
    $archive = [IO.Compression.ZipFile]::Open($zipPath, [IO.Compression.ZipArchiveMode]::Create)
    try {
        foreach ($source in $sources) {
            [IO.Compression.ZipFileExtensions]::CreateEntryFromFile(
                $archive, $source.FullName, "Mods/$name/$($source.Name)"
            ) | Out-Null
        }
    }
    finally {
        $archive.Dispose()
    }

    $archive = [IO.Compression.ZipFile]::OpenRead($zipPath)
    try {
        if ($archive.Entries.Count -ne $sources.Count) { throw "Unexpected ZIP entry count in $zipName." }
        foreach ($source in $sources) {
            $entry = $archive.GetEntry("Mods/$name/$($source.Name)")
            if (!$entry -or $entry.Length -ne $source.Length) { throw "Invalid ZIP entry for $source." }
            $stream = $entry.Open()
            try {
                $hash = (Get-FileHash -InputStream $stream -Algorithm SHA256).Hash
                if ($hash -ne (Get-FileHash -LiteralPath $source.FullName -Algorithm SHA256).Hash) {
                    throw "ZIP hash mismatch for $source."
                }
            }
            finally {
                $stream.Dispose()
            }
        }
    }
    finally {
        $archive.Dispose()
    }

    $zipHash = (Get-FileHash -LiteralPath $zipPath -Algorithm SHA256).Hash.ToLowerInvariant()
    "$zipHash  $zipName" | Set-Content -LiteralPath $checksumPath -Encoding ascii
    Get-Item -LiteralPath $zipPath, $checksumPath
}
