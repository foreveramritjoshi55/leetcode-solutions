#include <iostream>
using namespace std;

// Time: O(d) for d digits. Extra space: O(1).
int main()
{
    int n;
    cout << "Enter number: ";
    if (!(cin >> n))
    {
        cout << "Invalid input" << endl;
        return 1;
    }

    int temp = n; // copy of the number
    long long rev = 0; // Holds the reverse of any 32-bit int without overflow.

    while (temp > 0) // loop until temp is 0
    {
        int value = temp % 10;  // get last digit
        rev = rev * 10 + value; // add to rev
        temp /= 10; // remove the last digit
    }
    cout << "user input value :" << n << endl;
    cout << "rev :" << rev << endl;

    // check palindrome
    if (rev == n)
        cout << "Palindrome" << endl;
    else
        cout << "Not Palindrome" << endl;
    return 0;
}
