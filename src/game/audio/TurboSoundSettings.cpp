// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
void *VoxAlloc(unsigned int size);
void VoxFree(void *memory);

namespace vox {

// The members sit in a base so that they are set before the virtual table pointer, as in retail.
// The base name is inferred.
class DataHandleState {
protected:
    DataHandleState() : id(-1), unknown_10(0), unknown_14(0), unknown_18(0), unknown_1c(0), unknown_20(0) {}

    long long id;
    int unknown_10;
    int unknown_14;
    int unknown_18;
    int unknown_1c;
    int unknown_20;
};

class DataHandle : public DataHandleState {
public:
    DataHandle() {}
    virtual ~DataHandle();
};

}

class TurboSoundSettings {
public:
    TurboSoundSettings(int gearCount);
    ~TurboSoundSettings();

private:
    int unknown_00;
    vox::DataHandle turbo; // both handle names inferred
    float unknown_30;
    unsigned char unknown_34[16];
    bool unknown_44;
    vox::DataHandle release;
    unsigned char unknown_70[12];
    int gearCount; // name inferred
    vox::DataHandle samples[3];
    float *gears; // name inferred
    int unknown_fc;
    float unknown_100;
};

TurboSoundSettings::TurboSoundSettings(int gearCount)
{
    this->gearCount = gearCount;
    unknown_30 = 1.0f;
    if (gearCount > 0) {
        gears = static_cast<float *>(VoxAlloc((gearCount + 1) * sizeof(float)));
        unknown_100 = 0.5f;
    } else {
        gears = 0;
    }
    unknown_44 = false;
}

TurboSoundSettings::~TurboSoundSettings()
{
    if (gearCount > 0)
        VoxFree(gears);
}
