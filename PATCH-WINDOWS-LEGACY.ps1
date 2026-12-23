# Patch the 2014 SQLiteCpp compatibility check for modern Microsoft Visual C++.
# Visual Studio 2015+ supports the C++11 noexcept keyword. The old fallback
# macro ("#define noexcept throw()") breaks the modern MSVC standard library.
$ErrorActionPreference = "Stop"

$header = Join-Path $PSScriptRoot "lib\SQLiteCpp\include\SQLiteCpp\Exception.h"
if (!(Test-Path -LiteralPath $header)) {
    throw "SQLiteCpp header not found: $header"
}

$content = Get-Content -LiteralPath $header -Raw
$old = "#elif defined(__clang__) && __has_feature(cxx_noexcept)"
$new = "#elif defined(_MSC_VER) || (defined(__clang__) && __has_feature(cxx_noexcept))"

if ($content.Contains($new)) {
    Write-Host "SQLiteCpp MSVC noexcept compatibility is already patched."
    exit 0
}
if (!$content.Contains($old)) {
    throw "Unexpected SQLiteCpp Exception.h contents; refusing to patch blindly."
}

$content = $content.Replace($old, $new)
Set-Content -LiteralPath $header -Value $content -Encoding UTF8 -NoNewline
Write-Host "Patched SQLiteCpp: MSVC now uses its native noexcept keyword."
