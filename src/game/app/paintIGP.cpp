// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
// The in-game promotion screen is never drawn in this build. The result type is inferred.
bool paintIGP()
{
    return false;
}
