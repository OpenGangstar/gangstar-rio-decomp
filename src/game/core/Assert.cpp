// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
// Release builds only report the default answer. The meaning of 3 is unknown.
int Assert(const char *, int, const char *, ...)
{
    return 3;
}
