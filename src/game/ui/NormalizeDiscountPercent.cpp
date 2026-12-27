// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
// Rounds a discount to the nearest multiple of five percent.
int NormalizeDiscountPercent(double percent)
{
    int rounded = static_cast<int>(percent) / 5 * 5;
    if (!(percent <= rounded + 2))
        rounded += 5;
    return rounded;
}
