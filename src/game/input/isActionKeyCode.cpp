// Android KeyEvent codes that the game treats as actions.
bool isActionKeyCode(int keyCode)
{
    switch (keyCode) {
    case 12:  // KEYCODE_5
    case 14:  // KEYCODE_7
    case 15:  // KEYCODE_8
    case 16:  // KEYCODE_9
    case 32:  // KEYCODE_D
    case 33:  // KEYCODE_E
    case 36:  // KEYCODE_H
    case 37:  // KEYCODE_I
    case 38:  // KEYCODE_J
    case 39:  // KEYCODE_K
    case 82:  // KEYCODE_MENU
    case 86:  // KEYCODE_MEDIA_STOP
        return true;
    default:
        return false;
    }
}
