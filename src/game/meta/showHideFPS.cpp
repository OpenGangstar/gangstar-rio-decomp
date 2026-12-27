// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
extern bool gDebugSpriteFps;

// Debug command: shows or hides the frame rate.
void showHideFPS(bool active)
{
    gDebugSpriteFps = active;
}
