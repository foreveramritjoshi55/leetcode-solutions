$ErrorActionPreference = 'Stop'
$testExe = Join-Path ([System.IO.Path]::GetTempPath()) ('palindrome-' + [guid]::NewGuid() + '.exe')

try {
    & g++ -std=c++17 -Wall -Wextra -pedantic (Join-Path $PSScriptRoot 'Palindrome_Ncheck.cpp') -o $testExe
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
        @{ Input = 2147447412; Expected = 'Palindrome' }
        @{ Input = 2147483647; Expected = 'Not Palindrome' }
        @{ Input = -2147483648; Expected = 'Not Palindrome' }
        @{ Input = 'abc'; Expected = 'Invalid input'; Code = 1 }
        @{ Input = '2147483648'; Expected = 'Invalid input'; Code = 1 }
        @{ Input = ''; Expected = 'Invalid input'; Code = 1 }
    )

    foreach ($case in $cases) {
        $output = @("$($case.Input)" | & $testExe)
        $expectedCode = 0
        if ($case.ContainsKey('Code')) { $expectedCode = $case.Code }
        if ($LASTEXITCODE -ne $expectedCode) { throw "Unexpected exit code for $($case.Input)." }
        $actual = $output[-1].Trim()
        if ($expectedCode -ne 0) { $actual = $actual.Replace('Enter number: ', '') }
        if ($actual -ne $case.Expected) {
            throw "Input $($case.Input): expected '$($case.Expected)', got '$actual'."
        }
        Write-Output "PASS: $($case.Input) -> $actual"
    }
    Write-Output "All $($cases.Count) tests passed."
}
finally {
    if (Test-Path -LiteralPath $testExe) { Remove-Item -LiteralPath $testExe }
}

# The final invalid-input case intentionally returns 1; the test suite succeeded.
exit 0
