$root = $PSScriptRoot
$dist = Join-Path $root "dist"

# Read source files
$manifest = Get-Content (Join-Path $root "manifest.json") -Raw -Encoding UTF8 | ConvertFrom-Json
$content = Get-Content (Join-Path $root "content.js") -Raw -Encoding UTF8

# Create output directory
New-Item -ItemType Directory -Force -Path $dist | Out-Null

# Generate userscript metadata
$header = @(
    "// ==UserScript=="
    "// @name         $($manifest.name)"
    "// @namespace    https://github.com/JackMa222/hockey-data-enhancer"
    "// @version      $($manifest.version)"
    "// @description  $($manifest.description)"
)

# Add website matching rules from manifest
foreach ($pattern in $manifest.content_scripts[0].matches) {
    $header += "// @match        $pattern"
}

$header += @(
    "// @run-at       $($manifest.content_scripts[0].run_at)"
    "// @inject-into  content"
    "// @grant        none"
    "// @noframes"
    "// ==/UserScript=="
)

# Generate userscript
$userscript = ($header -join "`n") + "`n`n" + $content

$userscriptPath = Join-Path $dist "hockey-data-enhancer.user.js"

[System.IO.File]::WriteAllText(
    $userscriptPath,
    $userscript,
    [System.Text.UTF8Encoding]::new($false)
)

# Generate extension ZIP
Compress-Archive -Path @(
    (Join-Path $root "manifest.json"),
    (Join-Path $root "content.js")
) -DestinationPath (Join-Path $dist "hockey-data-enhancer.zip") -Force

Write-Host "Built Hockey Data Enhancer v$($manifest.version)"
Write-Host "Distribution files saved to dist/"