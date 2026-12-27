// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
// Empty in retail, like unregisterAllocation.
void registerAllocation(void *, unsigned int, const char *, int)
{
}
