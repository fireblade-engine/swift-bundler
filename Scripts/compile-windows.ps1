# Builds swift-bundler for Windows x86_64; it loads the Swift runtime DLLs from the toolchain.
$ErrorActionPreference = 'Stop'
$name = 'swift-bundler'; $out = Join-Path (Get-Location) "build/${name}_Windows"; $triple = 'x86_64-unknown-windows-msvc'
$upstream = Get-Content upstream.json -Raw | ConvertFrom-Json
$src = Join-Path (Get-Location) '.upstream/src'
if (Test-Path $src) { Remove-Item -Recurse -Force $src }
New-Item -ItemType Directory -Force -Path $src | Out-Null
git -C $src init -q
git -C $src fetch -q --depth 1 $upstream.repository "refs/tags/$($upstream.tag):refs/tags/$($upstream.tag)"
if ($LASTEXITCODE -ne 0) { throw 'git fetch failed' }
git -C $src checkout -q $upstream.tag
foreach ($patch in Get-ChildItem Patches/*.patch | Sort-Object Name) {
  git -C $src apply --whitespace=nowarn $patch.FullName
  if ($LASTEXITCODE -ne 0) { throw "patch $($patch.Name) failed" }
}
Push-Location $src
swift build -c release --product $name
if ($LASTEXITCODE -ne 0) { throw 'swift build failed' }
$bin = (swift build -c release --show-bin-path | Select-Object -Last 1).Trim()
Pop-Location
New-Item -ItemType Directory -Force -Path "$out/$triple" | Out-Null
Copy-Item "$bin/$name.exe" "$out/$triple/$name.exe"
