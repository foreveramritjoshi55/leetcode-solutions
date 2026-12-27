#include <iostream>
#include <vector>
using namespace std;

// Time: O(n). Space: O(n) for the input vector, O(1) for the search.
int main()
{
    vector<int> array;
    int size;
    cout << "Enter size: ";
    if (!(cin >> size))
    {
        cout << "Invalid input" << endl;
        return 1;
    }
    if (size <= 0)
    {
        cout << "Size must be positive" << endl;
        return 0;
    }
    cout << "Enter numbers: ";
    for (int i = 0; i < size; i++)
    {
        int number;
        if (!(cin >> number))
        {
            cout << "Invalid input" << endl;
            return 1;
        }
        array.push_back(number);
    }
    int largest = array[0]; // Positive size guarantees at least one element.
    int largestIndex = 0;
    for (int i = 1; i < size; i++)
    {
        if (array[i] > largest) // Keep the first index when maximums repeat.
        {
            largest = array[i]; // update largest
            largestIndex = i;   // update index
        }
    }
    cout << "Largest number in an array is " << largest << " at index " << largestIndex << endl;
    return 0;
}
