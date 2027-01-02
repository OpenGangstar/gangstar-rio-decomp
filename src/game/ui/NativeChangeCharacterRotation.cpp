// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
// Virtual functions carry the names and parameters of retail's vtables. Return types are not part of those names: they
// are inferred, and void may also stand for an unknown one.

extern "C" double sin(double value);
extern "C" double cos(double value);
extern "C" float sqrtf(float value);

namespace gameswf {

class ASValue {
public:
    double toNumber() const;

private:
    unsigned char unknown_00[12];
};

struct ArgumentStack {
    ASValue *values;
};

struct FunctionCall {
    const ASValue &arg(int index) const { return stack->values[first_argument - index]; }

    ASValue *result;
    void *unknown_04;
    void *unknown_08;
    ArgumentStack *stack;
    int argument_count;
    int first_argument;
};

}

namespace glitch {

namespace core {

const float PI = 3.14159274f;

class quaternion {
public:
    quaternion() {}
    // Sets the rotation from Euler angles in radians.
    quaternion(float x, float y, float z)
    {
        double angle = x * 0.5;
        const double sr = sin(angle);
        const double cr = cos(angle);
        angle = y * 0.5;
        const double sp = sin(angle);
        const double cp = cos(angle);
        angle = z * 0.5;
        const double sy = sin(angle);
        const double cy = cos(angle);

        const double cpcy = cp * cy;
        const double spcy = sp * cy;
        const double cpsy = cp * sy;
        const double spsy = sp * sy;

        X = static_cast<float>(sr * cpcy - cr * spsy);
        Y = static_cast<float>(cr * spcy + sr * cpsy);
        Z = static_cast<float>(cr * cpsy - sr * spcy);
        W = static_cast<float>(cr * cpcy + sr * spsy);
        normalize();
    }
    quaternion &normalize()
    {
        const float length = X * X + Y * Y + Z * Z + W * W;
        if (length != 0.0f) {
            const float scale = 1.0f / sqrtf(length);
            X *= scale;
            Y *= scale;
            Z *= scale;
            W *= scale;
        }
        return *this;
    }
    quaternion operator*(const quaternion &other) const;

    float X;
    float Y;
    float Z;
    float W;
};

}

}

class Character;
class LevelObject;
namespace glf {
class Rtti;
}
namespace glitch {
namespace core {
template <class T> class aabbox3d;
template <class T> class vector3d;
}
namespace scene {
class ISceneNode;
}
}

// The object on display in a shop or a menu.
class LevelObject {
public:
    virtual const glf::Rtti *GetRtti() const;
    virtual glitch::scene::ISceneNode *grabSceneNode(int id, void ***parameters, bool unknown);
    virtual void dropSceneNode();
    virtual void setupSceneNode(int id, glitch::scene::ISceneNode *node, int unknown, void **parameters);
    virtual void enable();
    virtual void disable();
    virtual ~LevelObject();
    virtual void Release();
    virtual int getProperty(int property) const;
    virtual void setProperty(int property, int value);
    virtual bool isTaggedForKill() const;
    virtual void notify(int event, LevelObject *source);
    virtual float getTargetingOffset() const;
    virtual void loadSceneNode(bool forced);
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
    virtual glitch::core::vector3d<float> GetPosition() const;
    virtual const glitch::core::quaternion &GetRotation() const;
    virtual glitch::core::vector3d<float> GetRight() const;
    virtual glitch::core::vector3d<float> GetFront() const;
    virtual void SetPosition(const glitch::core::vector3d<float> &value);
    virtual void SetRotation(const glitch::core::vector3d<float> &direction);
    virtual void SetRotation(const glitch::core::quaternion &value);
    virtual void moveTo(LevelObject *target);
    virtual const void *getBody() const;
    virtual int getMaxHealth() const;
    virtual int getHealth() const;
    virtual bool isDead() const;
    virtual bool isAlive() const;
    virtual float getSpeed() const;
    virtual glitch::core::vector3d<float> getLinearVelocity() const;
    virtual float getHeight() const;
    virtual float getLockScale() const;
    virtual float getLockOffset() const;
    virtual void notifyTargeted(bool targeted, Character *character);
    virtual glitch::scene::ISceneNode *getSkinMesh();
    virtual const glitch::core::aabbox3d<float> &getBoundingBox();
    virtual void Update(int elapsed);
};

struct ShopLayout {
    int unknown_00[3];
    LevelObject *preview;
};

class MenuMgr {
public:
    static MenuMgr *getInstance();

    int unknown_00[5];
    ShopLayout *customShop;
    ShopLayout *inGameMenu;
    ShopLayout *carShop;
};

class StateMachine {
public:
    static bool s_isInInGameMenu;
    static bool s_isInCarRentalMenu;
    static bool s_isInClothesShop;
};

struct Shop {
    int unknown_00[2];
    int type;
    int unknown_0c[3];
    LevelObject *preview;
};

struct ShopManager {
    int unknown_00[4];
    Shop *currentShop;
};

class Application {
public:
    static Application *s_application;

    unsigned char unknown_00000[97008];
    ShopManager *shopManager;
};

// Turns the object on display by a number of degrees.
void NativeChangeCharacterRotation(const gameswf::FunctionCall &call)
{
    const float angle = call.arg(0).toNumber() * glitch::core::PI / 180.0;
    const glitch::core::quaternion rotation(0.0f, 0.0f, angle);
    if (StateMachine::s_isInInGameMenu && !StateMachine::s_isInCarRentalMenu && !StateMachine::s_isInClothesShop) {
        LevelObject *object = MenuMgr::getInstance()->inGameMenu->preview;
        const glitch::core::quaternion current = object->GetRotation();
        object->SetRotation(rotation * current);
        return;
    }
    switch (Application::s_application->shopManager->currentShop->type) {
    case 5: {
        LevelObject *object = Application::s_application->shopManager->currentShop->preview;
        if (object) {
            const glitch::core::quaternion current = object->GetRotation();
            object->SetRotation(rotation * current);
            object->Update(15);
        }
        break;
    }
    case 3:
    case 4: {
        LevelObject *object = MenuMgr::getInstance()->customShop->preview;
        const glitch::core::quaternion current = object->GetRotation();
        object->SetRotation(rotation * current);
        break;
    }
    case 1:
    case 2: {
        LevelObject *object = MenuMgr::getInstance()->carShop->preview;
        const glitch::core::quaternion current = object->GetRotation();
        object->SetRotation(rotation * current);
        break;
    }
    }
}
