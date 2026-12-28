#include <iostream>
#include <vector>
using namespace std;

// Time: O(n). Space: O(n) for the input vector, O(1) for the search.
int main()
{
    vector<int> arr; // array to store elements
    int size;  // size of array
    cout << "Enter the size of an array :";
    if (!(cin >> size))
    {
        cout << "Invalid input" << endl;
        return 1;
    }
    if (size <= 0)  // check for invalid size
    {
        cout << "Invalid size" << endl;
        return 0;
    }
    arr.resize(size);  // resize array
    cout << "Enter the elements of an array :";
    for (int i = 0; i < size; i++)
    {
        if (!(cin >> arr[i]))
        {
            cout << "Invalid input" << endl;
            return 1;
        }
    }
    int smallest = arr[0]; // Positive size guarantees a first element.
    for (int i = 1; i < size; i++)   // check each element
    {
        if (arr[i] < smallest)   // update smallest
            smallest = arr[i];
    }
    cout << "Smallest is " << smallest << endl;
    return 0;
}
