// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
// Debug command: writes to a null pointer to make the game crash.
void genCrashReport(bool)
{
    *(volatile int *)0 = 0;
}
