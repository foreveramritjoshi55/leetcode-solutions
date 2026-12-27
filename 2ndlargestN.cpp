#include <iostream>
using namespace std;

int main()
{
    int array[] = {33, 11, 66, 87, 90, 22, 33};  // read array
    int size = sizeof(array) / sizeof(array[0]); // get size
    int largest = array[0];                      // init largest
    int largestIndex = 0;                        // index of largest
    for (int i = 0; i < size; i++)
    {
        if (array[i] > largest) // check for new largest
        {
            largest = array[i]; // update largest
            largestIndex = i;   // update index
        }
    }
    cout << "Largest number in an array is " << largest << " at index " << largestIndex << endl;
    return 0;
}