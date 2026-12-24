$ErrorActionPreference = 'Stop'
$testExe = Join-Path ([System.IO.Path]::GetTempPath()) ('palindrome-' + [guid]::NewGuid() + '.exe')

try {
    & g++ (Join-Path $PSScriptRoot 'Palindrome_Ncheck.cpp') -o $testExe
    if ($LASTEXITCODE -ne 0) { throw 'Compilation failed.' }

    $cases = @(
        @{ Input = 121; Expected = 'Palindrome' }
        @{ Input = 123; Expected = 'Not Palindrome' }
        @{ Input = 1221; Expected = 'Palindrome' }
        @{ Input = 0; Expected = 'Palindrome' }
        @{ Input = -121; Expected = 'Not Palindrome' }
        @{ Input = 7; Expected = 'Palindrome' }
        @{ Input = 10; Expected = 'Not Palindrome' }
        @{ Input = 1001; Expected = 'Palindrome' }
    )

    foreach ($case in $cases) {
        $output = @("$($case.Input)" | & $testExe)
        if ($LASTEXITCODE -ne 0) { throw "Program failed for $($case.Input)." }
        $actual = $output[-1].Trim()
        if ($actual -ne $case.Expected) {
            throw "Input $($case.Input): expected '$($case.Expected)', got '$actual'."
        }
        Write-Output "PASS: $($case.Input) -> $actual"
    }
    Write-Output 'All 8 tests passed.'
}
finally {
    if (Test-Path -LiteralPath $testExe) { Remove-Item -LiteralPath $testExe }
}
