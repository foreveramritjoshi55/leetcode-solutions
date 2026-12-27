#include <iostream>
#include <vector>
using namespace std;

// Print each pair of numbers whose sum equals the target.
// Time: O(n^2). Extra space: O(n), including the vector copy.
void twoSum(vector<int> nums, int target)
{
    int size = nums.size();
    bool found = false; // Tracks whether any pair matched.

    for (int i = 0; i < size; i++)
    {
        // Start after i so each pair is checked once.
        for (int j = i + 1; j < size; j++)
        {
            // Widen before addition so two 32-bit ints cannot overflow.
            if (static_cast<long long>(nums[i]) + nums[j] == target)
            {
                // Print the values at positions i and j.
                cout << "The two numbers are: " << nums[i] << " and " << nums[j] << endl;
                found = true;
            }
        }
    }

    // Only print this message after checking all pairs.
    if (!found)
    {
        cout << "No two numbers found that add up to the target." << endl;
    }
}

int main()
{
    vector<int> nums = {2, 7, 11, 15};
    int target = 100; // Use 22 to test a match with 7 and 15.

    twoSum(nums, target);
    cout << "The target is: " << target << endl;

    return 0;
}
