// FLAGS: -O3 -fno-strict-aliasing -fsigned-char

// Converts a weapon type saved by the first release into the numbering of the first update.
int translateWeaponTypeFromGoldToUpdate1(int type)
{
    switch (type) {
    case 1: return 1;
    case 2: return 2;
    case 3: return 3;
    case 4: return 4;
    case 5: return 5;
    case 6: return 8;
    case 7: return 9;
    case 8: return 10;
    case 9: return 11;
    case 10: return 14;
    case 11: return 15;
    case 12: return 19;
    case 13: return 22;
    case 14: return 24;
    case 15: return 28;
    case 16: return 29;
    case 17: return 26;
    case 18: return 32;
    case 19: return 33;
    case 20: return 35;
    case 21: return 30;
    case 22: return 36;
    case 23: return 37;
    case 24: return 38;
    case 25: return 39;
    case 26: return 40;
    case 27: return 41;
    case 28: return 42;
    default: return -1;
    }
}
