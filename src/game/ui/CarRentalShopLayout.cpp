// FLAGS: -O3 -fno-strict-aliasing -fsigned-char -fstack-protector
namespace glitch {
namespace core {

template <typename T>
struct vector3d {
    vector3d() {}
    vector3d(T x, T y, T z) : X(x), Y(y), Z(z) {}
    vector3d(const vector3d &other) : X(other.X), Y(other.Y), Z(other.Z) {}
    vector3d operator+(const vector3d &other) const { return vector3d(X + other.X, Y + other.Y, Z + other.Z); }
    vector3d operator-(const vector3d &other) const { return vector3d(X - other.X, Y - other.Y, Z - other.Z); }
    T getLengthSQ() const { return X * X + Y * Y + Z * Z; }

    T X, Y, Z;
};

template <typename T>
class CMatrix4;

}

namespace scene {

// Slot names of the scene node and camera follow from their use; those that this file
// does not call are left unnamed.
class ISceneNode {
public:
    virtual void unknown_00();
    virtual void unknown_04();
    virtual void unknown_08();
    virtual void unknown_0c();
    virtual void unknown_10();
    virtual void unknown_14();
    virtual void unknown_18();
    virtual void unknown_1c();
    virtual void unknown_20();
    virtual void unknown_24();
    virtual void unknown_28();
    virtual void unknown_2c();
    virtual void unknown_30();
    virtual void unknown_34();
    virtual void unknown_38();
    virtual void unknown_3c();
    virtual void unknown_40();
    virtual void unknown_44();
    virtual void unknown_48();
    virtual void unknown_4c();
    virtual const core::CMatrix4<float> &getAbsoluteTransformation() const;
    virtual void unknown_54();
    virtual void unknown_58();
    virtual void unknown_5c();
    virtual void unknown_60();
    virtual void unknown_64();
    virtual void unknown_68();
    virtual void unknown_6c();
    virtual void unknown_70();
    virtual void unknown_74();
    virtual void unknown_78();
    virtual void unknown_7c();
    virtual void unknown_80();
    virtual void unknown_84();
    virtual void unknown_88();
    virtual void unknown_8c();
    virtual void unknown_90();
    virtual void unknown_94();
    virtual void unknown_98();
    virtual void unknown_9c();
    virtual void unknown_a0();
    virtual void unknown_a4();
    virtual void setPosition(const core::vector3d<float> &position);
    virtual void unknown_ac();
    virtual void unknown_b0();
    virtual void unknown_b4();
    virtual void unknown_b8();
    virtual void unknown_bc();
    virtual void unknown_c0();
    virtual void unknown_c4();
    virtual void unknown_c8();
    virtual void unknown_cc();
    virtual void unknown_d0();
    virtual void unknown_d4();
    virtual void unknown_d8();
    virtual void unknown_dc();
    virtual void unknown_e0();
    virtual void unknown_e4();
    virtual void unknown_e8();
    virtual void unknown_ec();
    virtual void unknown_f0();
    virtual void unknown_f4();
    virtual void unknown_f8();
    virtual void unknown_fc();
    void setAbsoluteTransformation(const core::CMatrix4<float> &matrix);
};

class CCameraSceneNode : public ISceneNode {
public:
    virtual void setTarget(const core::vector3d<float> &target);
    virtual void unknown_104();
    virtual void unknown_108();
    virtual void setUpVector(const core::vector3d<float> &up);
    virtual void unknown_110();
    virtual float getNearValue() const;
    virtual float getFarValue() const;
    virtual float getFOV() const;
    virtual float getAspectRatio() const;
    virtual void unknown_124();
    virtual void setNearValue(float value);
    virtual void setFarValue(float value);
    virtual void setFOV(float value);
    virtual void setAspectRatio(float value);
    virtual void unknown_138();
    virtual void unknown_13c();
    virtual void unknown_140();
    virtual void unknown_144();
    virtual void unknown_148();
    virtual void unknown_14c();
    virtual int unknown_150() const;
    virtual void unknown_154(int value);
    void recalculateMatrices();
};

}
}

namespace gameswf {

struct PlayerContext;
class ASValue;

void clearFonts(PlayerContext *context);
void clearGlyphTextureCaches(PlayerContext *context);

// The size and the character buffer follow from the retail stack frame.
class CharacterHandle {
public:
    ~CharacterHandle();
    void invokeMethod(const char *name, const ASValue *arguments, int count);

private:
    char unknown_00[36];
};

class RenderFX {
public:
    CharacterHandle getRootHandle() const;
};

}

class MenuFlash : public gameswf::RenderFX {
};

class MenuMgr {
public:
    static MenuMgr *getInstance();
    MenuFlash *GetShopsFlash();
};

class Script {
public:
    enum eType { TYPE_0 };

    void run();
    void update(int elapsed);
};

class ScriptManager {
public:
    static ScriptManager *getInstance();
    Script *getScriptFromName(const char *name, Script::eType type) const;
};

class CameraManager {
public:
    static CameraManager *getInstance();
    glitch::scene::CCameraSceneNode *getCamera() const;
    glitch::core::vector3d<float> getPosition() const { return position; }
    glitch::core::vector3d<float> getLookAt() const { return look_at; }

private:
    unsigned char unknown_00[80];
    glitch::core::vector3d<float> position;
    unsigned char unknown_5c[40];
    glitch::core::vector3d<float> look_at;
};

class Application {
public:
    static glitch::scene::CCameraSceneNode *s_sceneManagerMenuCamera;
};

extern bool g_openWithIgm;

class SpecialFlashLayout {
public:
    SpecialFlashLayout(MenuFlash *flash_, bool owns_flash_) : flash(flash_), owns_flash(owns_flash_) {}
    virtual ~SpecialFlashLayout()
    {
        if (owns_flash)
            Release();
    }
    virtual void Update(int elapsed);
    virtual void Render();
    void Release();

protected:
    MenuFlash *flash;
    bool owns_flash;
};

class CarRentalShopLayout : public SpecialFlashLayout {
public:
    CarRentalShopLayout();
    virtual ~CarRentalShopLayout();
    virtual void Update(int elapsed);
    virtual void Render();
    void NativeBackKeyinCarShop();
};

// Copies the game camera to the menu camera and moves it for the shop view.
CarRentalShopLayout::CarRentalShopLayout() : SpecialFlashLayout(MenuMgr::getInstance()->GetShopsFlash(), false)
{
    typedef glitch::core::vector3d<float> vector3df;

    Script *script = ScriptManager::getInstance()->getScriptFromName("ShopCarRentalFromIGM", Script::TYPE_0);
    script->run();
    script->update(0);

    glitch::scene::CCameraSceneNode *camera = CameraManager::getInstance()->getCamera();
    Application::s_sceneManagerMenuCamera->unknown_154(camera->unknown_150());
    Application::s_sceneManagerMenuCamera->setAspectRatio(camera->getAspectRatio());
    Application::s_sceneManagerMenuCamera->setFarValue(camera->getFarValue());
    Application::s_sceneManagerMenuCamera->setNearValue(camera->getNearValue());
    Application::s_sceneManagerMenuCamera->setFOV(camera->getFOV());
    Application::s_sceneManagerMenuCamera->setUpVector(vector3df(0.0f, 0.0f, 1.0f));
    Application::s_sceneManagerMenuCamera->setAbsoluteTransformation(camera->getAbsoluteTransformation());

    const float offset = (camera->getFOV() - 1.5f) * 50.0f;
    Application::s_sceneManagerMenuCamera->setPosition(
        CameraManager::getInstance()->getPosition() + vector3df(offset + 20.0f, offset, 0.0f));
    Application::s_sceneManagerMenuCamera->setTarget(
        CameraManager::getInstance()->getLookAt() + vector3df(0.0f, 20.0f, 0.0f));
    Application::s_sceneManagerMenuCamera->recalculateMatrices();
}

CarRentalShopLayout::~CarRentalShopLayout()
{
    // Retail keeps this call on the fall-through path.
    if (__builtin_expect(!g_openWithIgm, true))
        gameswf::clearFonts(0);
    gameswf::clearGlyphTextureCaches(0);
}

void CarRentalShopLayout::NativeBackKeyinCarShop()
{
    flash->getRootHandle().invokeMethod("NativebackKeyinweaponshop", 0, 0);
}

void CarRentalShopLayout::Update(int elapsed)
{
    flash = MenuMgr::getInstance()->GetShopsFlash();
    SpecialFlashLayout::Update(elapsed);
}

void CarRentalShopLayout::Render()
{
    SpecialFlashLayout::Render();
}
