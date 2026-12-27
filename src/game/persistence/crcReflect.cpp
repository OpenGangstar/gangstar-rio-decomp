// FLAGS: -fsigned-char
unsigned int crcReflect(unsigned int value, char bitCount)
{
    unsigned int reflected = 0;
    for (int bit = 1; bit <= bitCount; bit++) {
        if (value & 1)
            reflected |= 1 << (bitCount - bit);
        value >>= 1;
    }
    return reflected;
}
