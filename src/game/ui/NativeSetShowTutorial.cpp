// FLAGS: -O3 -fno-strict-aliasing
namespace gameswf {

class ASValue {
public:
    bool toBool() const;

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

class StoryManager {
public:
    static StoryManager *getInstance();

    void setShowTutorial(bool show)
    {
        if (show)
            flags |= 1;
        else
            flags &= ~1;
    }

private:
    unsigned int flags;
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

void NativeSetShowTutorial(const gameswf::FunctionCall &call)
{
    StoryManager::getInstance()->setShowTutorial(call.arg(0).toBool());

    Preferences preferences;
    preferences.SampleAndSave(Preferences::GetDefaultFilename());
}
