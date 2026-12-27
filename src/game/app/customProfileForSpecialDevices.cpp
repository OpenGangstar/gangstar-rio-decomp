// FLAGS: -fno-strict-aliasing
struct PhonePerf {
    unsigned char unknown_00[92];
    int unknown_5c;
    unsigned char unknown_60[156];
    int unknown_fc;
};

extern bool g_isHTCFlyer;
extern PhonePerf *gPhonePerf;

void customProfileForSpecialDevices()
{
    if (g_isHTCFlyer) {
        gPhonePerf->unknown_5c = 11000;
        gPhonePerf->unknown_fc = 3;
    }
}
