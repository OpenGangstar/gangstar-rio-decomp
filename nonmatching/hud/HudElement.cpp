// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
// Not matching: both functions have the retail size (256 bytes) but 10 of 64 words differ, first
// at +0x5c. Retail tests the digit limit before the character and updates the count with
// conditional instructions; this source gives a separate block for the update.
#include "../../src/game/hud/HudElement.h"

extern "C" int sprintf(char *text, const char *format, ...);

// Draws a number from its last digit to its first; x is the right edge.
void HudElement::drawNumber(int number, int x, int y, int spacing) const
{
    if (number < -9999 || number > 99999)
        return;
    char text[8];
    sprintf(text, "%i", number);
    int count = 0;
    while (true) {
        if (text[count] == 0 || count >= 5)
            break;
        count++;
    }
    for (int i = count - 1; i >= 0; i--) {
        const int digitFrame = text[i] + 4;
        x -= sprite->GetFrameWidth(digitFrame) + spacing;
        sprite->PaintFrame(digitFrame, x, y, 0);
    }
}

void HudElement::drawBigNumber(int number, int x, int y, int spacing) const
{
    if (number < -9999 || number > 99999)
        return;
    char text[8];
    sprintf(text, "%i", number);
    int count = 0;
    while (true) {
        if (text[count] == 0 || count >= 5)
            break;
        count++;
    }
    for (int i = count - 1; i >= 0; i--) {
        const int digitFrame = text[i] + 17;
        x -= sprite->GetFrameWidth(digitFrame) + spacing;
        sprite->PaintFrame(digitFrame, x, y, 0);
    }
}
