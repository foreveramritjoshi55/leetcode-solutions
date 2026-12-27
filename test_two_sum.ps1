$ErrorActionPreference = 'Stop'
$testExe = Join-Path ([System.IO.Path]::GetTempPath()) ('two-sum-' + [guid]::NewGuid() + '.exe')
try {
    & g++ -std=c++17 -Wall -Wextra -pedantic (Join-Path $PSScriptRoot 'tests/two_sum_test.cpp') -o $testExe
    if ($LASTEXITCODE -ne 0) { throw 'Compilation failed.' }
    & $testExe
    if ($LASTEXITCODE -ne 0) { throw 'Two Sum tests failed.' }
}
finally {
    if (Test-Path -LiteralPath $testExe) { Remove-Item -LiteralPath $testExe }
}
