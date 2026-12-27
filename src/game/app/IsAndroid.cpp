// FLAGS: -O3 -fno-strict-aliasing
extern "C" char *strstr(const char *text, const char *pattern);

struct PhonePerformance {
    unsigned char unknown_00[196];
    const char *platform; // name inferred from the comparison below
};

extern PhonePerformance *gPhonePerf;

bool IsAndroid()
{
    return strstr(gPhonePerf->platform, "android") != 0;
}
