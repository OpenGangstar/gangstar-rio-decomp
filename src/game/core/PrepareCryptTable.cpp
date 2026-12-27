// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
extern "C" {
extern unsigned int gCryptTable[0x500];
extern bool gIsCryptTavbleInitialized; // Spelled like this in the library.
}

// Fills the table of the MPQ hash algorithm: five words for each of 256 indices.
void PrepareCryptTable()
{
    if (gIsCryptTavbleInitialized)
        return;
    unsigned int seed = 0x00100001;
    for (unsigned int index1 = 0; index1 < 0x100; ++index1) {
        for (unsigned int index2 = index1, i = 0; i < 5; ++i, index2 += 0x100) {
            seed = (seed * 125 + 3) % 0x2AAAAB;
            unsigned int high = (seed & 0xFFFF) << 16;
            seed = (seed * 125 + 3) % 0x2AAAAB;
            unsigned int low = seed & 0xFFFF;
            gCryptTable[index2] = high | low;
        }
    }
    gIsCryptTavbleInitialized = true;
}
