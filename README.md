# C++ Practice

My C++ problem-solving practice for internship interviews.

These solutions document my current approaches, including their limitations. Improvements will be added as I learn and can explain them.

| Program | Approach | Time | Extra space |
| --- | --- | --- | --- |
| [Two Sum](two_sum.cpp) | Check each pair | O(n²) | O(n), including the vector copy |
| [Palindrome Number](Palindrome_Ncheck.cpp) | Reverse the digits | O(d), where d is the number of digits | O(1) |
| [Valid Parentheses](valid_parentheses.cpp) | Stack of opening brackets | O(n) | O(n) |

These are console programs. Two Sum prints matching values rather than indices.

Compile with g++:

```sh
g++ -std=c++17 -Wall -Wextra two_sum.cpp -o two_sum
g++ -std=c++17 -Wall -Wextra Palindrome_Ncheck.cpp -o palindrome
g++ -std=c++17 -Wall -Wextra valid_parentheses.cpp -o valid_parentheses
```

Two Sum currently uses target 100 (no match). Target 22 matches 7 and 15.

Valid Parentheses reads one line containing only `()[]{}` and prints `Valid` or `Invalid`. An empty line is valid. Examples: `({[]})` and `()[]{}` are valid; `({[})`, `)`, and `((` are invalid.

Run the 10 bracket-checking tests with PowerShell:

```powershell
./test_valid_parentheses.ps1
```

Palindrome examples: 121, 0, and 1221 are palindromes; 123, -121, and 10 are not. Input and its reverse must fit in an int.

Run the palindrome tests with PowerShell:

```powershell
./test_palindrome.ps1
```

## Demonstration

See the [sample inputs and outputs](DEMO.md) for the current console programs.

## Automated checks

The repository includes a GitHub Actions workflow that compiles Two Sum and runs the palindrome test script on pushes and pull requests. The bracket tests currently run separately using the command above.

## Next learning goals

- Learn a hash-map approach to Two Sum and compare its time and space costs with the current pair search.
- Handle integer overflow safely in digit-reversal exercises.
- Explain each algorithm, its edge cases, and why its complexity follows from the implementation.
