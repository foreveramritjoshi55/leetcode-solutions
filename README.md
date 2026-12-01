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
