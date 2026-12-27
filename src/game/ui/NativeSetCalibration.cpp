// FLAGS: -O3 -fno-strict-aliasing
namespace gameswf {

class ASValue {
public:
    double toNumber() const;

private:
    unsigned char unknown_00[12];
};

struct FunctionCall {
    ASValue &arg(int index) const { return values->data[firstArg + index]; }

    struct ValueArray {
        ASValue *data;
    };

    unsigned char unknown_00[12];
    ValueArray *values;
    unsigned char unknown_10[4];
    int firstArg;
};

}

class Vehicle {
public:
    static int accelerometerLeanCenter;
};

class Preferences {
public:
    Preferences();
    ~Preferences();
    static const char *GetDefaultFilename();
    void SampleAndSave(const char *filename);

private:
    unsigned char unknown_00[8];
};

extern bool IsPopupShow;

void NativeSetCalibration(const gameswf::FunctionCall &call)
{
    Vehicle::accelerometerLeanCenter = (int)call.arg(0).toNumber();

    Preferences preferences;
    preferences.SampleAndSave(Preferences::GetDefaultFilename());
    IsPopupShow = false;
}
