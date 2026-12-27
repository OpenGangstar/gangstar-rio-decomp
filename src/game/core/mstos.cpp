// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
// Converts milliseconds to seconds, rounding up.
unsigned int mstos(unsigned int milliseconds)
{
    unsigned int seconds = milliseconds / 1000;
    if (seconds * 1000 < milliseconds)
        ++seconds;
    return seconds;
}

unsigned int mstos(double milliseconds)
{
    unsigned int seconds = (unsigned int)(milliseconds / 1000.0);
    if (seconds * 1000 < milliseconds)
        ++seconds;
    return seconds;
}
