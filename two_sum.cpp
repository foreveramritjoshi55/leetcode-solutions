#include <iostream>
#include <vector>
using namespace std;

void twoSum(vector<int> nums, int target)
{
    int size = nums.size();
    bool found = false;
    for (int i = 0; i < size; i++)
    {
        for (int j = i + 1; j < size; j++)
        {
            if (nums[i] + nums[j] == target)
            {
                cout << "The two numbers are: " << nums[i] << " and " << nums[j] << endl;
                found = true;
            }
        }
    }
    if (!found)
    {
        cout << "No two numbers found that add up to the target." << endl;
    }
}

int main()
{
    vector<int> nums = {2, 7, 11, 15};
    int target = 100 ;
    twoSum(nums, target);
    cout << "The target is: " << target << endl;

    return 0;
}
