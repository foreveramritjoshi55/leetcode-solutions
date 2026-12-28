# C++ Practice

My C++ problem-solving practice for internship interviews.

[![C++ checks](https://github.com/foreveramritjoshi55/leetcode-solutions/actions/workflows/cpp.yml/badge.svg)](https://github.com/foreveramritjoshi55/leetcode-solutions/actions/workflows/cpp.yml)

These solutions document my current approaches, including their limitations. Improvements will be added as I learn and can explain them.

| Program | Approach | Time | Extra space |
| --- | --- | --- | --- |
| [Two Sum](two_sum.cpp) | Check each pair | O(n²) | O(n), including the vector copy |
| [Palindrome Number](Palindrome_Ncheck.cpp) | Reverse the digits | O(d), where d is the number of digits | O(1) |
| [Valid Parentheses](valid_parentheses.cpp) | Stack of opening brackets | O(n) | O(n) |
| [Largest Number](2ndlargestN.cpp) | Scan a vector, keeping the first maximum's index | O(n) | O(n) for the input vector; O(1) for the search |
| [Smallest Number](SmallestN.cpp) | Scan a vector, keeping the first minimum's index | O(n) | O(n) for the input vector; O(1) for the search |

These are console programs. Two Sum prints matching values rather than indices.

Compile with g++:

```sh
g++ -std=c++17 -Wall -Wextra two_sum.cpp -o two_sum
g++ -std=c++17 -Wall -Wextra Palindrome_Ncheck.cpp -o palindrome
g++ -std=c++17 -Wall -Wextra valid_parentheses.cpp -o valid_parentheses
g++ -std=c++17 -Wall -Wextra 2ndlargestN.cpp -o largest_number
g++ -std=c++17 -Wall -Wextra SmallestN.cpp -o smallest_number
```

Two Sum currently uses target 100 (no match). Target 22 matches 7 and 15.

Valid Parentheses reads one line containing only `()[]{}` and prints `Valid` or `Invalid`. An empty line is valid. Examples: `({[]})` and `()[]{}` are valid; `({[})`, `)`, and `((` are invalid.

Run the 10 bracket-checking tests with PowerShell:

```powershell
./test_valid_parentheses.ps1
```

Palindrome examples: 121, 0, and 1221 are palindromes; 123, -121, and 10 are not. Input must fit in a 32-bit int; the reverse uses `long long` to avoid overflow. Invalid or missing integer input is rejected with exit code 1.

Run the palindrome tests with PowerShell:

```powershell
./test_palindrome.ps1
```

Largest Number reads a positive size followed by that many integers, then prints the largest value and its zero-based index. Despite its filename, `2ndlargestN.cpp` finds the largest value, not the second largest. Repeated maximums keep the first index. Nonpositive sizes are rejected; invalid or incomplete integer input prints `Invalid input` and exits with code 1.

Examples: `3 8 2 8 1` gives 8 at index 1; `-9 -2 -7 -5` gives -2 at index 1; a single value `42` gives 42 at index 0.

Run the largest-number tests with PowerShell:

```powershell
./test_largest_number.ps1
```

Smallest Number reads a positive size followed by that many integers and prints the minimum value and its zero-based index. Repeated minimums keep the first index. It resizes the vector before filling its elements by index. Nonpositive sizes print `Invalid size`; invalid or incomplete integer input prints `Invalid input` and exits with code 1.

Examples: size `5` with `3 8 2 8 1` gives `Smallest is 1 at index 4`; size `4` with `-9 -2 -7 -5` gives `Smallest is -9 at index 0`; size `1` with `42` gives `Smallest is 42 at index 0`.

Run its tests with `./test_smallest_number.ps1` in PowerShell.

## Demonstration

See the [sample inputs and outputs](DEMO.md) for the current console programs.

## Automated checks

GitHub Actions compiles and tests all five programs on pushes and pull requests. Each test script builds a temporary executable and removes it afterward. Use PowerShell with `g++` on your PATH:

```powershell
./test_two_sum.ps1
./test_palindrome.ps1
./test_valid_parentheses.ps1
./test_largest_number.ps1
./test_smallest_number.ps1
```

The tests cover matching and missing pairs, repeated values, negative numbers, bracket mismatches, empty inputs, invalid numeric inputs, and integer boundaries. Two Sum prints every matching pair of positions as values, so repeated values can produce repeated output lines.

## Next learning goals

- Learn a hash-map approach to Two Sum and compare its time and space costs with the current pair search.
- Practice recognizing integer overflow and choosing safe types for intermediate calculations.
- Explain each algorithm, its edge cases, and why its complexity follows from the implementation.
