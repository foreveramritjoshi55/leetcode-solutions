$ErrorActionPreference = 'Stop'
$testExe = Join-Path ([System.IO.Path]::GetTempPath()) ('largest-' + [guid]::NewGuid() + '.exe')

try {
    & g++ -std=c++17 -Wall -Wextra -pedantic (Join-Path $PSScriptRoot '2ndlargestN.cpp') -o $testExe
    if ($LASTEXITCODE -ne 0) { throw 'Compilation failed.' }

    $cases = @(
        @{ Input = "5`n3 8 2 8 1"; Expected = 'Largest number in an array is 8 at index 1'; Code = 0 }
        @{ Input = "1`n42"; Expected = 'Largest number in an array is 42 at index 0'; Code = 0 }
        @{ Input = "4`n-9 -2 -7 -5"; Expected = 'Largest number in an array is -2 at index 1'; Code = 0 }
        @{ Input = "4`n6 6 6 6"; Expected = 'Largest number in an array is 6 at index 0'; Code = 0 }
        @{ Input = "4`n9 3 2 1"; Expected = 'Largest number in an array is 9 at index 0'; Code = 0 }
        @{ Input = "4`n1 2 3 9"; Expected = 'Largest number in an array is 9 at index 3'; Code = 0 }
        @{ Input = "3`n-1 0 -2"; Expected = 'Largest number in an array is 0 at index 1'; Code = 0 }
        @{ Input = "2`n-2147483648 2147483647"; Expected = 'Largest number in an array is 2147483647 at index 1'; Code = 0 }
        @{ Input = '0'; Expected = 'Size must be positive'; Code = 0 }
        @{ Input = '-3'; Expected = 'Size must be positive'; Code = 0 }
        @{ Input = 'abc'; Expected = 'Invalid input'; Code = 1 }
        @{ Input = "2`n1 abc"; Expected = 'Invalid input'; Code = 1 }
        @{ Input = "3`n1 2"; Expected = 'Invalid input'; Code = 1 }
    )

    foreach ($case in $cases) {
        $output = ($case.Input | & $testExe | Out-String).Trim()
        if ($LASTEXITCODE -ne $case.Code) { throw "Unexpected exit code for input $($case.Input)." }
        $prompts = 'Enter size: '
        if ($case.Input -match '^\d+\s' -and $case.Input -notmatch '^0\s') {
            $prompts += 'Enter numbers: '
        }
        if ($output -ne ($prompts + $case.Expected)) {
            throw "Expected '$($prompts + $case.Expected)', got '$output'."
        }
        Write-Output "PASS: $($case.Input.Replace("`n", ' / ')) -> $($case.Expected)"
    }
    Write-Output "All $($cases.Count) tests passed."
}
finally {
    if (Test-Path -LiteralPath $testExe) { Remove-Item -LiteralPath $testExe }
}

# Expected program failures must not become the test script's exit code in CI.
exit 0
