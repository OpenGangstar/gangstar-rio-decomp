// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
// Partial layout.
class MenuMgr {
public:
    static MenuMgr *getInstance();

    unsigned char unknown_00[0xde];
    bool reviewPopupPending;   // Name inferred.
    bool reviewPopupRequested; // Name inferred.
};

// Debug command: asks for the review popup.
void reviewPopup(bool)
{
    MenuMgr::getInstance()->reviewPopupRequested = true;
    MenuMgr::getInstance()->reviewPopupPending = true;
}
