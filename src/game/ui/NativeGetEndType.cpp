// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
extern "C" void *memcpy(void *destination, const void *source, unsigned int size);

namespace gameswf {

class ASValue {
public:
    explicit ASValue(bool value) : type(TYPE_BOOL), flags(0) { data.boolean = value; }
    explicit ASValue(double value) : type(TYPE_NUMBER), flags(0) { memcpy(data.number, &value, sizeof value); }
    explicit ASValue(int value) : type(TYPE_NUMBER), flags(0)
    {
        double number = value;
        memcpy(data.number, &number, sizeof number);
    }
    ~ASValue() { dropRefs(); }
    ASValue &operator=(const ASValue &other);
    void dropRefs();
    double toNumber() const;
    int toInt() const { return static_cast<int>(toNumber()); }

private:
    enum { TYPE_BOOL = 1, TYPE_NUMBER = 2 };

    signed char type;
    unsigned char flags;
    union {
        bool boolean;
        unsigned char number[8]; // an unaligned double
        void *object;
    } data;
};

struct FunctionCall {
    const ASValue &arg(int index) const { return (*stack)[firstArgument + index]; }

    ASValue *result;
    void *thisPointer;
    void *environment;
    ASValue **stack;
    int argumentCount;
    int firstArgument;
};

}

class SoundManager {
public:
    static SoundManager *getInstance();
    void beginCutscene();
    void playPriorityAudio(const char *name, bool loop);
    void stop(const char *name, float fadeTime);
};

// Slots 0-37 are not observed here; the names of the flags are provisional.
class Player {
public:
    virtual void unknownSlot00();
    virtual void unknownSlot01();
    virtual void unknownSlot02();
    virtual void unknownSlot03();
    virtual void unknownSlot04();
    virtual void unknownSlot05();
    virtual void unknownSlot06();
    virtual void unknownSlot07();
    virtual void unknownSlot08();
    virtual void unknownSlot09();
    virtual void unknownSlot10();
    virtual void unknownSlot11();
    virtual void unknownSlot12();
    virtual void unknownSlot13();
    virtual void unknownSlot14();
    virtual void unknownSlot15();
    virtual void unknownSlot16();
    virtual void unknownSlot17();
    virtual void unknownSlot18();
    virtual void unknownSlot19();
    virtual void unknownSlot20();
    virtual void unknownSlot21();
    virtual void unknownSlot22();
    virtual void unknownSlot23();
    virtual void unknownSlot24();
    virtual void unknownSlot25();
    virtual void unknownSlot26();
    virtual void unknownSlot27();
    virtual void unknownSlot28();
    virtual void unknownSlot29();
    virtual void unknownSlot30();
    virtual void unknownSlot31();
    virtual void unknownSlot32();
    virtual void unknownSlot33();
    virtual void unknownSlot34();
    virtual void unknownSlot35();
    virtual void unknownSlot36();
    virtual void unknownSlot37();
    virtual bool isDead() const;

    static Player *s_player;

    unsigned char unknown_004[2298 - 4];
    bool unknown_8fa;
    unsigned char unknown_8fb[2800 - 2299];
    bool unknown_af0;
    unsigned char unknown_af1;
    bool busted;
};

void NativeGetEndType(const gameswf::FunctionCall &call)
{
    enum { WASTED = 0, BUSTED = 1, FAILED = 2, WASTED_IN_VEHICLE = -1 };

    SoundManager::getInstance()->beginCutscene();
    if (Player::s_player->isDead()) {
        SoundManager::getInstance()->stop("car_fire", 0.0f);
        SoundManager::getInstance()->playPriorityAudio("mission_die", false);
        *call.result = gameswf::ASValue(0);
    } else if (Player::s_player->busted) {
        *call.result = gameswf::ASValue(1.0);
    } else {
        const bool inVehicle = Player::s_player->unknown_8fa && Player::s_player->unknown_af0;
        if (inVehicle) {
            SoundManager::getInstance()->stop("car_fire", 0.0f);
            SoundManager::getInstance()->playPriorityAudio("mission_die", false);
            *call.result = gameswf::ASValue(-1.0);
        } else {
            SoundManager::getInstance()->playPriorityAudio("mission_failed", false);
            *call.result = gameswf::ASValue(2.0);
        }
    }
}
