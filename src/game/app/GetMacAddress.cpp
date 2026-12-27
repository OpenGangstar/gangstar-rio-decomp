// FLAGS: -O3 -fno-strict-aliasing -fsigned-char

// The address is not available on this platform.
int GetMacAddress(unsigned char *)
{
    return 0;
}
