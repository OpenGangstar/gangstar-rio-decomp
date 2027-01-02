// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
// Finds the smallest and largest of three values.
template <class T>
void find_minmax(T a, T b, T c, T &smallest, T &largest)
{
    smallest = largest = a;
    if (b < smallest)
        smallest = b;
    if (b > largest)
        largest = b;
    if (c < smallest)
        smallest = c;
    if (c > largest)
        largest = c;
}

// Retail has this instance as a separate function.
template void find_minmax<float>(float, float, float, float &, float &);
