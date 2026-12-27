#include <climits>
#include <sstream>
#include <string>

// Test the existing function and console demo without changing their interface.
#define main twoSumDemo
#include "../two_sum.cpp"
#undef main

int main()
{
    struct TestCase
    {
        vector<int> nums;
        int target;
        string expected;
    };
    const string noMatch = "No two numbers found that add up to the target.\n";
    const vector<TestCase> cases = {
        {{2, 7, 11, 15}, 22, "The two numbers are: 7 and 15\n"},
        {{2, 7, 11, 15}, 100, noMatch},
        {{}, 0, noMatch},
        {{5}, 10, noMatch},
        {{3, 3}, 6, "The two numbers are: 3 and 3\n"},
        {{-4, 1, 3}, -1, "The two numbers are: -4 and 3\n"},
        {{0, 0}, 0, "The two numbers are: 0 and 0\n"},
        {{1, 4, 2, 3}, 5, "The two numbers are: 1 and 4\nThe two numbers are: 2 and 3\n"},
        {{INT_MAX, 1}, INT_MIN, noMatch},
        {{INT_MIN, -1}, INT_MAX, noMatch},
        {{INT_MIN, INT_MAX}, -1, "The two numbers are: " + to_string(INT_MIN) + " and " + to_string(INT_MAX) + "\n"}
    };
    for (size_t i = 0; i < cases.size(); i++)
    {
        ostringstream output;
        streambuf *original = cout.rdbuf(output.rdbuf());
        twoSum(cases[i].nums, cases[i].target);
        cout.rdbuf(original);
        if (output.str() != cases[i].expected)
        {
            cerr << "FAIL: Two Sum case " << i + 1 << endl;
            return 1;
        }
    }
    ostringstream output;
    streambuf *original = cout.rdbuf(output.rdbuf());
    int code = twoSumDemo();
    cout.rdbuf(original);
    if (code != 0 || output.str() != noMatch + "The target is: 100\n")
    {
        cerr << "FAIL: Two Sum console demo" << endl;
        return 1;
    }
    cout << "All " << cases.size() + 1 << " Two Sum tests passed." << endl;
    return 0;
}
