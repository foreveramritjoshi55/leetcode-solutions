#include <iostream>
#include <string>
#include <stack>
using namespace std;

// Input: one line containing only ()[]{}; an empty line is valid.
// Time: O(n). Extra space: O(n) for unmatched opening brackets.
// Examples: "({[]})" -> Valid, "({[})" -> Invalid, "((" -> Invalid.
int main()
{
    string s;
    getline(cin, s);
    stack<char> st;
    bool valid = true;

    for (char ch : s)
    {
        if (ch == '(' || ch == '{' || ch == '[')
        {
            st.push(ch);
        }
        else
        {
            // A closing bracket needs an opening bracket to match.
            if (st.empty())
            {
                valid = false;
                break;
            }

            char opening = st.top();
            if ((ch == ')' && opening == '(') ||
                (ch == '}' && opening == '{') ||
                (ch == ']' && opening == '['))
            {
                st.pop();
            }
            else
            {
                valid = false;
                break;
            }
        }
    }

    // Every opening bracket must also have been closed.
    if (!valid || !st.empty())
        cout << "Invalid" << endl;
    else
        cout << "Valid" << endl;

    return 0;
}
