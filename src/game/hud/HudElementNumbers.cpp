// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
#include "HudElement.h"

extern "C" int sprintf(char *text, const char *format, ...);

// Draws a number from its last digit to its first; x is the right edge. The buffer has no room for the zero after five
// characters. Its size is certain: GCC derives the number of iterations of the counting loop from it, which decides the
// order of the blocks.
void HudElement::drawNumber(int number, int x, int y, int spacing) const
{
    if (number < -9999 || number > 99999)
        return;
    char text[5];
    sprintf(text, "%i", number);
    int count = 0;
    while (text[count] != 0 && count < 5)
        count++;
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
    char text[5];
    sprintf(text, "%i", number);
    int count = 0;
    while (text[count] != 0 && count < 5)
        count++;
    for (int i = count - 1; i >= 0; i--) {
        const int digitFrame = text[i] + 17;
        x -= sprite->GetFrameWidth(digitFrame) + spacing;
        sprite->PaintFrame(digitFrame, x, y, 0);
    }
}
