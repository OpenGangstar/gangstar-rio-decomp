// FLAGS: -O3 -fno-strict-aliasing -fsigned-char -fstack-protector
extern "C" void *memcpy(void *target, const void *source, __SIZE_TYPE__ size);

// The Tiny Encryption Algorithm with its usual constants, on eight bytes at a time.
static const unsigned int DELTA = 0x9e3779b9;

union Key {
    unsigned char bytes[16];
    unsigned int words[4];
};

void Decrypt(char *data, int size, int, unsigned char *keyBytes)
{
    Key key;
    memcpy(key.bytes, keyBytes, sizeof(key));
    int remaining = size;
    while (remaining > 0) {
        unsigned int block[2];
        memcpy(block, data, remaining < 8 ? remaining : 8);
        remaining -= 8;
        unsigned int v0 = block[0];
        unsigned int v1 = block[1];
        unsigned int sum = DELTA * 32;
        for (int i = 0; i < 32; ++i) {
            v1 -= ((v0 << 4) + key.words[2]) ^ (v0 + sum) ^ ((v0 >> 5) + key.words[3]);
            v0 -= ((v1 << 4) + key.words[0]) ^ (v1 + sum) ^ ((v1 >> 5) + key.words[1]);
            sum -= DELTA;
        }
        block[0] = v0;
        block[1] = v1;
        memcpy(data, block, sizeof(block));
        data += 8;
    }
}
