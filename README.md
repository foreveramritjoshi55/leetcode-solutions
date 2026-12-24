# LeetCode Solutions

A collection of my practice solutions to LeetCode problems.

## Two Sum

The [Two Sum program](./two_sum.cpp) checks pairs of numbers and prints any pair that adds up to a target. If none does, it prints a message. The sample numbers and target can be changed in `main`.

The program checks each pair once, using O(n²) time and O(n) extra space for the copied vector.

To compile and run it with a C++ compiler:

```bash
g++ two_sum.cpp -o two_sum
./two_sum
```

This practice program prints the matching numbers; LeetCode's Two Sum submission asks for their indices.

## Palindrome number

[`Palindrome_Ncheck.cpp`](Palindrome_Ncheck.cpp) reverses the digits of an integer and compares the result with the original number.

Time: O(d), where d is the number of digits. Extra space: O(1).

Limitation: input must be a valid `int`, and the reversed number must also fit within `int`.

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

Run the automated tests in PowerShell with g++ installed:

```powershell
powershell -ExecutionPolicy Bypass -File .\test_palindrome.ps1
```
