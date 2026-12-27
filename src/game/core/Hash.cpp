extern unsigned int gCryptTable[];

void PrepareCryptTable();

// The string hash of the MPQ archive format; hashType selects one of the
// 256-entry sections of the crypt table.
unsigned int Hash(const void* data, int length, int hashType)
{
    PrepareCryptTable();

    const unsigned char* bytes = static_cast<const unsigned char*>(data);
    unsigned int seed1 = 0x7FED7FED;
    unsigned int seed2 = 0xEEEEEEEE;
    for (int i = 0; i < length; ++i) {
        int value = *bytes++;
        seed1 = gCryptTable[(hashType << 8) + value] ^ (seed1 + seed2);
        seed2 = value + seed1 + seed2 + (seed2 << 5) + 3;
    }
    return seed1;
}
