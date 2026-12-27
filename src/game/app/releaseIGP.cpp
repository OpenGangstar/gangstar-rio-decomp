// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
// The Android build has nothing to release for the in-game promotion page. The return type is
// inferred from the zero that retail returns.
int releaseIGP()
{
    return 0;
}
