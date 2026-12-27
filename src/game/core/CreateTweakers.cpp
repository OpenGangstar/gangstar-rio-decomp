// FLAGS: -O3 -fno-strict-aliasing -fsigned-char

namespace glitch {
class IDevice;
}

class ITweaker;

struct TweakerEntry {
    const char *name; // Role inferred; this file does not read it.
    ITweaker *(*create)();
    ITweaker *(*createWithDevice)(glitch::IDevice *device);
    ITweaker *tweaker;
    ITweaker *deviceTweaker;
};

extern unsigned int gNumTweakers;
extern TweakerEntry gTweakers[];

void CreateTweakers(glitch::IDevice *device)
{
    for (unsigned int i = 0; i < gNumTweakers; ++i) {
        TweakerEntry &entry = gTweakers[i];
        if (entry.create) {
            entry.tweaker = entry.create();
            continue;
        }
        if (entry.createWithDevice)
            entry.deviceTweaker = entry.createWithDevice(device);
    }
}
