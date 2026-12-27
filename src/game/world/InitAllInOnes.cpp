// FLAGS: -fno-strict-aliasing
struct PhonePerf {
    unsigned char unknown_00[132];
    int unknown_84;
    int unknown_88;
    unsigned char unknown_8c[24];
    int unknown_a4;
    int unknown_a8;
};

class AllInOneDefinition {
public:
    void Init();

    unsigned char unknown_00[8];
    int unknown_08;
    int unknown_0c;
    unsigned char unknown_10[48];
};

extern PhonePerf *gPhonePerf;
extern AllInOneDefinition gAllInOneDefinitions[16];
extern bool gTempFirstTime;

void InitAllInOnes()
{
    if (!gTempFirstTime)
        return;

    gAllInOneDefinitions[0].unknown_08 = gPhonePerf->unknown_a8;
    gAllInOneDefinitions[1].unknown_08 = gPhonePerf->unknown_a4;
    gAllInOneDefinitions[0].unknown_0c = gPhonePerf->unknown_88;
    gAllInOneDefinitions[1].unknown_0c = gPhonePerf->unknown_84;
    gTempFirstTime = false;

    for (int i = 0; i < 16; ++i)
        gAllInOneDefinitions[i].Init();
}
