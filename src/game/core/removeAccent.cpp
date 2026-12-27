// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
// Upper-case accented letters are encoded in UTF-8 with the lead byte 0xC3.
// Reused from Miami Vindication's StringManager.cpp.
extern "C" char* strcpy(char* destination, const char* source);

char* removeAccent(char* str)
{
    signed char* text = reinterpret_cast<signed char*>(str);
    for (int i = 0; text[i] != 0 && text[i + 1] != 0; i++) {
        if (text[i] == -61 && text[i + 1] == -126) {  // A circumflex
            text[i] = 'A';
            strcpy(reinterpret_cast<char*>(&text[i + 1]), reinterpret_cast<char*>(&text[i + 2]));
        }
        if (text[i] == -61 && text[i + 1] == -128) {  // A grave
            text[i] = 'A';
            strcpy(reinterpret_cast<char*>(&text[i + 1]), reinterpret_cast<char*>(&text[i + 2]));
        }
        if (text[i] == -61 && text[i + 1] == -119) {  // E acute
            text[i] = 'E';
            strcpy(reinterpret_cast<char*>(&text[i + 1]), reinterpret_cast<char*>(&text[i + 2]));
        }
        if (text[i] == -61 && text[i + 1] == -120) {  // E grave
            text[i] = 'E';
            strcpy(reinterpret_cast<char*>(&text[i + 1]), reinterpret_cast<char*>(&text[i + 2]));
        }
        if (text[i] == -61 && text[i + 1] == -117) {  // E diaeresis
            text[i] = 'E';
            strcpy(reinterpret_cast<char*>(&text[i + 1]), reinterpret_cast<char*>(&text[i + 2]));
        }
        if (text[i] == -61 && text[i + 1] == -118) {  // E circumflex
            text[i] = 'E';
            strcpy(reinterpret_cast<char*>(&text[i + 1]), reinterpret_cast<char*>(&text[i + 2]));
        }
        if (text[i] == -61 && text[i + 1] == -114) {  // I circumflex
            text[i] = 'I';
            strcpy(reinterpret_cast<char*>(&text[i + 1]), reinterpret_cast<char*>(&text[i + 2]));
        }
        if (text[i] == -61 && text[i + 1] == -113) {  // I diaeresis
            text[i] = 'I';
            strcpy(reinterpret_cast<char*>(&text[i + 1]), reinterpret_cast<char*>(&text[i + 2]));
        }
        if (text[i] == -61 && text[i + 1] == -108) {  // O circumflex
            text[i] = 'O';
            strcpy(reinterpret_cast<char*>(&text[i + 1]), reinterpret_cast<char*>(&text[i + 2]));
        }
        if (text[i] == -61 && text[i + 1] == -103) {  // U grave
            text[i] = 'U';
            strcpy(reinterpret_cast<char*>(&text[i + 1]), reinterpret_cast<char*>(&text[i + 2]));
        }
        if (text[i] == -61 && text[i + 1] == -101) {  // U circumflex
            text[i] = 'U';
            strcpy(reinterpret_cast<char*>(&text[i + 1]), reinterpret_cast<char*>(&text[i + 2]));
        }
        if (text[i] == -61 && text[i + 1] == -121) {  // C cedilla
            text[i] = 'C';
            strcpy(reinterpret_cast<char*>(&text[i + 1]), reinterpret_cast<char*>(&text[i + 2]));
        }
    }
    return str;
}
