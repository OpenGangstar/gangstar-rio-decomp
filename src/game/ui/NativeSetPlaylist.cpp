// FLAGS: -fno-strict-aliasing -fsigned-char
namespace gameswf {

class ASValue {
public:
    double toNumber() const;

private:
    enum Type { BOOLEAN = 1, NUMBER = 2 };

    unsigned char type;
    unsigned char flags;
    union {
        bool boolean;
        unsigned char number[8]; // An unaligned double.
        void *object;
    } data;
};

struct Environment {
    ASValue *stack;
};

struct FunctionCall {
    const ASValue &arg(int index) const { return environment->stack[firstArgument - index]; }

    ASValue *result;
    unsigned char unknown_04[8];
    Environment *environment;
    int argumentCount;
    int firstArgument;
};

}

class SoundManager {
public:
    static SoundManager *getInstance();
    void setPlaylist(int playlist);
    void changeRadioStation(int station, bool unknown);
};

class Vehicle {
public:
    unsigned char unknown_000[0x4f0];
    int radioStation;
};

// Only the slot used below is known.
class Player {
public:
    virtual void unknown_000();
    virtual void unknown_004();
    virtual void unknown_008();
    virtual void unknown_00c();
    virtual void unknown_010();
    virtual void unknown_014();
    virtual void unknown_018();
    virtual void unknown_01c();
    virtual void unknown_020();
    virtual void unknown_024();
    virtual void unknown_028();
    virtual void unknown_02c();
    virtual void unknown_030();
    virtual void unknown_034();
    virtual void unknown_038();
    virtual void unknown_03c();
    virtual void unknown_040();
    virtual void unknown_044();
    virtual void unknown_048();
    virtual void unknown_04c();
    virtual void unknown_050();
    virtual void unknown_054();
    virtual void unknown_058();
    virtual void unknown_05c();
    virtual void unknown_060();
    virtual void unknown_064();
    virtual void unknown_068();
    virtual void unknown_06c();
    virtual void unknown_070();
    virtual void unknown_074();
    virtual void unknown_078();
    virtual void unknown_07c();
    virtual void unknown_080();
    virtual void unknown_084();
    virtual void unknown_088();
    virtual void unknown_08c();
    virtual void unknown_090();
    virtual void unknown_094();
    virtual void unknown_098();
    virtual void unknown_09c();
    virtual void unknown_0a0();
    virtual void unknown_0a4();
    virtual void unknown_0a8();
    virtual void unknown_0ac();
    virtual void unknown_0b0();
    virtual void unknown_0b4();
    virtual void unknown_0b8();
    virtual void unknown_0bc();
    virtual void unknown_0c0();
    virtual void unknown_0c4();
    virtual void unknown_0c8();
    virtual void unknown_0cc();
    virtual void unknown_0d0();
    virtual void unknown_0d4();
    virtual void unknown_0d8();
    virtual void unknown_0dc();
    virtual void unknown_0e0();
    virtual void unknown_0e4();
    virtual void unknown_0e8();
    virtual void unknown_0ec();
    virtual void unknown_0f0();
    virtual void unknown_0f4();
    virtual void unknown_0f8();
    virtual void unknown_0fc();
    virtual void unknown_100();
    virtual void unknown_104();
    virtual void unknown_108();
    virtual void unknown_10c();
    virtual void unknown_110();
    virtual void unknown_114();
    virtual void unknown_118();
    virtual void unknown_11c();
    virtual void unknown_120();
    virtual void unknown_124();
    virtual void unknown_128();
    virtual void unknown_12c();
    virtual void unknown_130();
    virtual void unknown_134();
    virtual void unknown_138();
    virtual void unknown_13c();
    virtual Vehicle *getVehicle();

    static Player *s_player;
};

class Radio {
public:
    void setStation(int station);
};

class CHudManager {
public:
    static CHudManager *getInstance();

    unsigned char unknown_00[0xa4];
    Radio *radio;
};

class Preferences {
public:
    Preferences();
    ~Preferences();
    static const char *GetDefaultFilename();
    void SampleAndSave(const char *filename);

private:
    int unknown_00[2];
};

void NativeSetPlaylist(const gameswf::FunctionCall &call)
{
    double playlist = call.arg(0).toNumber();
    SoundManager::getInstance()->setPlaylist((int)(playlist - 2));
    if (Player::s_player && Player::s_player->getVehicle()) {
        Vehicle *vehicle = Player::s_player->getVehicle();
        CHudManager::getInstance()->radio->setStation(vehicle->radioStation);
        SoundManager::getInstance()->changeRadioStation(vehicle->radioStation, false);
    }
    Preferences preferences;
    preferences.SampleAndSave(Preferences::GetDefaultFilename());
}
