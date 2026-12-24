# C++ Problem-Solving Practice

My practice repository for learning C++ and problem solving as a computer science student preparing for internships.

## Solutions

| Problem | Approach | Time | Extra space | Source |
| --- | --- | --- | --- | --- |
| Two Sum | Check each pair of values | O(n^2) | O(n), because the vector is copied | [C++](two_sum.cpp) |
| Palindrome Number | Reverse digits and compare | O(d), for d digits | O(1) | [C++](Palindrome_Ncheck.cpp) |

These are standalone console programs rather than ready-to-submit LeetCode classes.

## Build and run

Install g++, then compile from this folder:

```sh
g++ -std=c++17 -Wall -Wextra two_sum.cpp -o two_sum
g++ -std=c++17 -Wall -Wextra Palindrome_Ncheck.cpp -o palindrome
```

On Windows PowerShell, run `./two_sum.exe` or `./palindrome.exe`. On Linux or macOS, run `./two_sum` or `./palindrome`.

## Two Sum

Checks each pair once and prints matching values. The current example uses `[2, 7, 11, 15]` and target `100`, so it prints that no pair was found. Change the target to `22` to find `7` and `15`.

LeetCode requests indices; this version practices finding values.

## Palindrome Number

Saves the original input, extracts each digit with `% 10`, and builds the reverse. It compares the reverse with the original number.

```text
Enter number: 121
user input value :121
rev :121
Palindrome
```

### Test cases

| Input | Expected result |
| --- | --- |
| 121 | Palindrome |
| 123 | Not Palindrome |
| 1221 | Palindrome |
| 0 | Palindrome |
| -121 | Not Palindrome |
| 7 | Palindrome |
| 10 | Not Palindrome |
| 1001 | Palindrome |

Run all eight tests in PowerShell with g++ installed:

```powershell
powershell -ExecutionPolicy Bypass -File ./test_palindrome.ps1
```

GitHub Actions compiles both programs and runs the palindrome tests on pushes and pull requests.

### Limitations

Input must be a valid integer, and the reversed number must fit within `int`. Negative numbers are classified as non-palindromes; their digits are not reversed because the loop only processes positive values.

## Learning goals

- Explain each solution and its time and space complexity.
- Practice arrays, loops, digit manipulation, and edge cases.
- Learn hash maps and two pointers after understanding the basic approaches.
- Add tests as new solutions are added.
