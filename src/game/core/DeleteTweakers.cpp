// FLAGS: -O3 -fno-strict-aliasing
class ITweaker {
public:
    virtual ~ITweaker();
};

struct TweakerEntry {
    unsigned char unknown_00[12];
    ITweaker *tweaker;
    unsigned char unknown_10[4];
};

extern TweakerEntry gTweakers[64]; // 1280 bytes in the retail symbol table
extern unsigned int gNumTweakers;

void DeleteTweakers()
{
    for (unsigned int i = 0; i < gNumTweakers; ++i) {
        delete gTweakers[i].tweaker;
        gTweakers[i].tweaker = 0;
    }
}
