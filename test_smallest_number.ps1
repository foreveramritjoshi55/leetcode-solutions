$ErrorActionPreference = 'Stop'
$testExe = Join-Path ([System.IO.Path]::GetTempPath()) ('smallest-' + [guid]::NewGuid() + '.exe')

try {
    & g++ -std=c++17 -Wall -Wextra -pedantic (Join-Path $PSScriptRoot 'SmallestN.cpp') -o $testExe
    if ($LASTEXITCODE -ne 0) { throw 'Compilation failed.' }

    $cases = @(
        @{ Input = "5`n8 2 7 2 9"; Expected = 'Smallest is 2 at index 1'; Code = 0; Elements = $true }
        @{ Input = "5`n3 8 2 8 1"; Expected = 'Smallest is 1 at index 4'; Code = 0; Elements = $true }
        @{ Input = "1`n42"; Expected = 'Smallest is 42 at index 0'; Code = 0; Elements = $true }
        @{ Input = "4`n-9 -2 -7 -5"; Expected = 'Smallest is -9 at index 0'; Code = 0; Elements = $true }
        @{ Input = "4`n6 6 6 6"; Expected = 'Smallest is 6 at index 0'; Code = 0; Elements = $true }
        @{ Input = "4`n1 3 2 9"; Expected = 'Smallest is 1 at index 0'; Code = 0; Elements = $true }
        @{ Input = "3`n0 2 1"; Expected = 'Smallest is 0 at index 0'; Code = 0; Elements = $true }
        @{ Input = "2`n2147483647 -2147483648"; Expected = 'Smallest is -2147483648 at index 1'; Code = 0; Elements = $true }
        @{ Input = '0'; Expected = 'Invalid size'; Code = 0 }
        @{ Input = '-3'; Expected = 'Invalid size'; Code = 0 }
        @{ Input = ''; Expected = 'Invalid input'; Code = 1 }
        @{ Input = 'abc'; Expected = 'Invalid input'; Code = 1 }
        @{ Input = '2147483648'; Expected = 'Invalid input'; Code = 1 }
        @{ Input = "2`n1 abc"; Expected = 'Invalid input'; Code = 1; Elements = $true }
        @{ Input = "3`n1 2"; Expected = 'Invalid input'; Code = 1; Elements = $true }
        @{ Input = "1`n2147483648"; Expected = 'Invalid input'; Code = 1; Elements = $true }
    )

    foreach ($case in $cases) {
        $output = ($case.Input | & $testExe | Out-String).Trim()
        if ($LASTEXITCODE -ne $case.Code) { throw "Unexpected exit code for input $($case.Input)." }
        $prompts = 'Enter the size of an array :'
        if ($case.Elements) { $prompts += 'Enter the elements of an array :' }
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
