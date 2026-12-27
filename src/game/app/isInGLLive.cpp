// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
// The Android build never opens Gameloft LIVE inside the game.
bool isInGLLive()
{
    return false;
}
