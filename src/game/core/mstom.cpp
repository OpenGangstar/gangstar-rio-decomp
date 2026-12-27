// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
// Converts milliseconds to minutes, rounding up.
unsigned int mstom(unsigned int milliseconds)
{
    unsigned int minutes = milliseconds / 60000;
    if (minutes * 60000 < milliseconds)
        ++minutes;
    return minutes;
}

unsigned int mstom(double milliseconds)
{
    unsigned int minutes = (unsigned int)(milliseconds / 60000.0);
    if (minutes * 60000 < milliseconds)
        ++minutes;
    return minutes;
}
