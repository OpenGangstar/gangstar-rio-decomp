// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
#include "../core/LibraryContainers.h"

extern bool gDebugSpritePlayerPosition;

class InGameTextLayout {
public:
    void setDebugText(String text);
};

// Partial layout.
class MenuMgr {
public:
    static MenuMgr *getInstance();

    int unknown_00;
    InGameTextLayout *inGameText;
};

// Debug command: shows or hides the player's position.
void playerPosition(bool enabled)
{
    gDebugSpritePlayerPosition = enabled;
    if (!enabled && MenuMgr::getInstance()->inGameText)
        MenuMgr::getInstance()->inGameText->setDebugText("");
}
