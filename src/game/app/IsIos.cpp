// FLAGS: -fno-strict-aliasing
extern "C" char *strstr(const char *text, const char *pattern);

struct PhonePerf {
    unsigned char unknown_00[196];
    const char *m_platform; // name inferred from the comparison below
};

extern PhonePerf *gPhonePerf;

bool IsIos()
{
    return strstr(gPhonePerf->m_platform, "ios") != 0;
}
