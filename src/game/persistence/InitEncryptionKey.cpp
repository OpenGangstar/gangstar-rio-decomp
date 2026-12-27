// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
extern "C" long lrand48();

extern unsigned char gEncryptionKey[16];

static bool s_keyInitialized;  // Name inferred.

// Fills the key with random bytes the first time.
void InitEncryptionKey()
{
    if (s_keyInitialized)
        return;
    for (int i = 0; i < 16; ++i)
        gEncryptionKey[i] = lrand48();
    s_keyInitialized = true;
}
