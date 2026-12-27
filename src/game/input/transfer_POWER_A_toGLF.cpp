// Translates an Android key code of the Moga POWER A controller to a glf key,
// or -1. The meaning of the numbers on both sides is not verified.
int transfer_POWER_A_toGLF(int keyCode)
{
    switch (keyCode) {
    case 19: return 36;
    case 20: return 38;
    case 21: return 39;
    case 22: return 37;
    case 23: return 32;
    case 99: return 15;
    case 100: return 14;
    case 102: return 33;
    case 103: return 12;
    case 108: return 16;
    case 109: return 82;
    case 123: return 86;
    default: return -1;
    }
}
