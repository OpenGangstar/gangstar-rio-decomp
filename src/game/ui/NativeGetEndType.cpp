// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
// Virtual functions carry the names and parameters of retail's vtables. Return types are not part of those names: they
// are inferred, and void may also stand for an unknown one.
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

class LevelObject;
class Rtti;
class Vector3;
class b2Body;
namespace glitch {
namespace core {
class quaternion;
template <class T> class vector3d;
}
namespace scene {
class ISceneNode;
}
}

// Slots 0-37 are not observed here; the names of the flags are provisional.
class Player {
public:
    virtual const Rtti *GetRtti() const;
    virtual glitch::scene::ISceneNode *grabSceneNode(int id, void ***parameters, bool unknown);
    virtual void dropSceneNode();
    virtual void setupSceneNode(int id, glitch::scene::ISceneNode *node, int unknown, void **parameters);
    virtual void enable();
    virtual void disable();
    virtual ~Player();
    virtual void Release();
    virtual int getProperty(int property) const;
    virtual void setProperty(int property, int value);
    virtual bool isTaggedForKill() const;
    virtual void notify(int event, LevelObject *source);
    virtual int getTargetingOffset() const;
    virtual void loadSceneNode(bool unknown);
    virtual void WarmUp();
    virtual void OnSpawn();
    virtual void OnDespawn();
    virtual void setSpawnType(int type);
    virtual int getSpawnType();
    virtual int getReputationReward() const;
    virtual int getHighlightOffset() const;
    virtual unsigned short GetMeshID() const;
    virtual unsigned short GetMatID() const;
    virtual unsigned short GetTriID() const;
    virtual int GetTriUID() const;
    virtual bool IsVisible() const;
    virtual Vector3 GetPosition() const;
    virtual const glitch::core::quaternion &GetRotation() const;
    virtual glitch::core::vector3d<float> GetRight() const;
    virtual glitch::core::vector3d<float> GetFront() const;
    virtual void SetPosition(const glitch::core::vector3d<float> &);
    virtual void SetRotation(const glitch::core::vector3d<float> &direction);
    virtual void SetRotation(const glitch::core::quaternion &rotation);
    virtual void moveTo(LevelObject *other);
    virtual b2Body *getBody() const;
    virtual int getMaxHealth() const;
    virtual int getHealth() const;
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
