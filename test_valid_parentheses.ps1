$ErrorActionPreference = 'Stop'
$testExe = Join-Path ([System.IO.Path]::GetTempPath()) ('brackets-' + [guid]::NewGuid() + '.exe')

try {
    & g++ -std=c++17 -Wall -Wextra -Wpedantic (Join-Path $PSScriptRoot 'valid_parentheses.cpp') -o $testExe
    if ($LASTEXITCODE -ne 0) { throw 'Compilation failed.' }

    # Cover nesting, separate pairs, empty input, and each kind of mismatch.
    $cases = @(
        @{ Input = '({[]})'; Expected = 'Valid' }
        @{ Input = '()[]{}'; Expected = 'Valid' }
        @{ Input = ''; Expected = 'Valid' }
        @{ Input = '()'; Expected = 'Valid' }
        @{ Input = '({[})'; Expected = 'Invalid' }
        @{ Input = '([)]'; Expected = 'Invalid' }
        @{ Input = ')'; Expected = 'Invalid' }
        @{ Input = '(('; Expected = 'Invalid' }
        @{ Input = '())'; Expected = 'Invalid' }
        @{ Input = '(()'; Expected = 'Invalid' }
    )

    foreach ($case in $cases) {
        $output = @($case.Input | & $testExe)
        if ($LASTEXITCODE -ne 0) { throw "Program failed for '$($case.Input)'." }
        $actual = ($output -join "`n").Trim()
        $expected = 'Enter string: ' + $case.Expected
        if ($actual -ne $expected) {
            throw "Input '$($case.Input)': expected '$expected', got '$actual'."
        }
        Write-Output "PASS: '$($case.Input)' -> $($case.Expected)"
    }
    Write-Output 'All 10 tests passed.'
}
finally {
    if (Test-Path -LiteralPath $testExe) { Remove-Item -LiteralPath $testExe }
}
