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
    cout << "Enter string: ";
    getline(cin, s); // Read the bracket string, including an empty line.
    stack<char> st;
    bool valid = true;

    for (char ch : s)
    {
        if (ch == '(' || ch == '{' || ch == '[')
        {
            // Save opening brackets so the most recent one is matched first.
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

            char opening = st.top(); // Most recent unmatched opening bracket.
            if ((ch == ')' && opening == '(') ||
                (ch == '}' && opening == '{') ||
                (ch == ']' && opening == '['))
            {
                // This pair matched, so remove its opening bracket.
                st.pop();
            }
            else
            {
                // A wrong pair makes the whole string invalid; stop checking.
                valid = false;
                break;
            }
        }
    }

    // Every opening bracket must also have been closed.
    if (!valid || !st.empty())
    {
        cout << "Invalid" << endl;
    }
    else
    {
        cout << "Valid" << endl;
    }

    return 0;
}
