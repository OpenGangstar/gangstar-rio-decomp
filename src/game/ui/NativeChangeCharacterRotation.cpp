// FLAGS: -O3 -fno-strict-aliasing -fsigned-char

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

// The object on display in a shop or a menu; only the slots used here have names, and the names are inferred.
class LevelObject {
public:
    virtual void slot_00();
    virtual void slot_04();
    virtual void slot_08();
    virtual void slot_0c();
    virtual void slot_10();
    virtual void slot_14();
    virtual void slot_18();
    virtual void slot_1c();
    virtual void slot_20();
    virtual void slot_24();
    virtual void slot_28();
    virtual void slot_2c();
    virtual void slot_30();
    virtual void slot_34();
    virtual void slot_38();
    virtual void slot_3c();
    virtual void slot_40();
    virtual void slot_44();
    virtual void slot_48();
    virtual void slot_4c();
    virtual void slot_50();
    virtual void slot_54();
    virtual void slot_58();
    virtual void slot_5c();
    virtual void slot_60();
    virtual void slot_64();
    virtual void slot_68();
    virtual void slot_6c();
    virtual const glitch::core::quaternion &GetRotation() const;
    virtual void slot_74();
    virtual void slot_78();
    virtual void slot_7c();
    virtual void slot_80();
    virtual void SetRotation(const glitch::core::quaternion &value);
    virtual void slot_88();
    virtual void slot_8c();
    virtual void slot_90();
    virtual void slot_94();
    virtual void slot_98();
    virtual void slot_9c();
    virtual void slot_a0();
    virtual void slot_a4();
    virtual void slot_a8();
    virtual void slot_ac();
    virtual void slot_b0();
    virtual void slot_b4();
    virtual void slot_b8();
    virtual void slot_bc();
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
