#include <iostream>
using namespace std;

int main()
{
    int n;
    cout << "Enter number: ";
    cin >> n; // input number

    int temp = n; // copy of the number
    int rev = 0;  // reversed number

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