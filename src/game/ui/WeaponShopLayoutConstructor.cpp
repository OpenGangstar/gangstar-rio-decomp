// FLAGS: -O3 -fno-strict-aliasing -fsigned-char -fstack-protector
//
// The constructor of WeaponShopLayout. Member names and the names of the virtual functions
// are inferred from their use; unknown_ members are named after their offset.

extern "C" void __assert2(const char *file, int line, const char *function, const char *expression);

namespace boost {

template <class T>
class intrusive_ptr {
public:
    intrusive_ptr(T *object) : px(object)
    {
        if (px)
            intrusive_ptr_add_ref(px);
    }
    ~intrusive_ptr()
    {
        if (px)
            intrusive_ptr_release(px);
    }

    T *operator->() const
    {
        if (!px)
            __assert2("../../lib/glitch/include/boost/smart_ptr/intrusive_ptr.hpp", 166, __PRETTY_FUNCTION__,
                      "px != 0");
        return px;
    }

private:
    T *px;
};

}

namespace glitch {

// Retail reaches the counter in one step from a virtual base, as for a second base class.
class ReferenceCounter {
public:
    void grab() const { __sync_add_and_fetch(&references, 1); }

private:
    mutable int references;
};

class IReferenceCounted : public ReferenceCounter {
public:
    virtual ~IReferenceCounted();
    virtual void onDelete();
};

template <class T>
inline void intrusive_ptr_add_ref(const T *object)
{
    object->grab();
}
void intrusive_ptr_release(const IReferenceCounted *object);

namespace core {

template <class T>
class vector3d {
public:
    vector3d(T x, T y, T z) : X(x), Y(y), Z(z) {}
    vector3d(const vector3d &other) : X(other.X), Y(other.Y), Z(other.Z) {}

    vector3d &operator+=(const vector3d &other)
    {
        X += other.X;
        Y += other.Y;
        Z += other.Z;
        return *this;
    }
    vector3d operator+(const vector3d &other) const
    {
        vector3d sum(*this);
        sum += other;
        return sum;
    }

    T X, Y, Z;
};

template <class T>
class CMatrix4;

}

namespace scene {

class ISceneNode : public virtual IReferenceCounted {
public:
    virtual void unknown_v000(); virtual void unknown_v004(); virtual void unknown_v008();
    virtual void unknown_v00c(); virtual void unknown_v010(); virtual void unknown_v014();
    virtual void unknown_v018(); virtual void unknown_v01c(); virtual void unknown_v020();
    virtual void unknown_v024(); virtual void unknown_v028(); virtual void unknown_v02c();
    virtual void unknown_v030(); virtual void unknown_v034(); virtual void unknown_v038();
    virtual void unknown_v03c(); virtual void unknown_v040(); virtual void unknown_v044();
    virtual void unknown_v048(); virtual void unknown_v04c();
    virtual const core::CMatrix4<float> &getAbsoluteTransformation() const;
    virtual void unknown_v054(); virtual void unknown_v058(); virtual void unknown_v05c();
    virtual void unknown_v060(); virtual void unknown_v064(); virtual void unknown_v068();
    virtual void unknown_v06c();
    virtual void addChild(const boost::intrusive_ptr<ISceneNode> &child);
    virtual void unknown_v074(); virtual void unknown_v078(); virtual void unknown_v07c();
    virtual void unknown_v080(); virtual void unknown_v084(); virtual void unknown_v088();
    virtual void unknown_v08c(); virtual void unknown_v090(); virtual void unknown_v094();
    virtual void unknown_v098(); virtual void unknown_v09c(); virtual void unknown_v0a0();
    virtual void unknown_v0a4();
    virtual void setPosition(const core::vector3d<float> &position);
    virtual ~ISceneNode();

    void setAbsoluteTransformation(const core::CMatrix4<float> &transformation);
};

class CCameraSceneNode : public ISceneNode {
public:
    virtual void unknown_v0b4(); virtual void unknown_v0b8(); virtual void unknown_v0bc();
    virtual void unknown_v0c0(); virtual void unknown_v0c4(); virtual void unknown_v0c8();
    virtual void unknown_v0cc(); virtual void unknown_v0d0(); virtual void unknown_v0d4();
    virtual void unknown_v0d8(); virtual void unknown_v0dc(); virtual void unknown_v0e0();
    virtual void unknown_v0e4(); virtual void unknown_v0e8(); virtual void unknown_v0ec();
    virtual void unknown_v0f0(); virtual void unknown_v0f4(); virtual void unknown_v0f8();
    virtual void unknown_v0fc();
    virtual void setTarget(const core::vector3d<float> &target);
    virtual void unknown_v104(); virtual void unknown_v108();
    virtual void setUpVector(const core::vector3d<float> &up);
    virtual void unknown_v110();
    virtual float getNearValue() const;
    virtual float getFarValue() const;
    virtual float getFOV() const;
    virtual float getAspectRatio() const;
    virtual void unknown_v124();
    virtual void setNearValue(float value);
    virtual void setFarValue(float value);
    virtual void setFOV(float value);
    virtual void setAspectRatio(float value);
    virtual void unknown_v138(); virtual void unknown_v13c(); virtual void unknown_v140();
    virtual void unknown_v144(); virtual void unknown_v148(); virtual void unknown_v14c();
    virtual bool isOrthogonal() const;
    virtual void setOrthogonal(bool value);

    void recalculateMatrices();
};

}

}

namespace gameswf {

struct RenderState;
class Character;

// Shares ownership of a character; layout is not known.
class CharacterHandle {
public:
    CharacterHandle(Character *character);
    ~CharacterHandle();
    void registerDisplayCallback(void (*callback)(RenderState &, void *), void *data);

private:
    int unknown_00;
    unsigned char unknown_04[32];
};

class RenderFX {
public:
    CharacterHandle find(const char *name, CharacterHandle parent);
};

}

void DrawCopyPlayerWeaponShop(gameswf::RenderState &state, void *layout);

class MenuMgr {
public:
    static MenuMgr *getInstance();
    gameswf::RenderFX *GetShopsFlash();
};

class Script {
public:
    enum eType { TYPE_0 };

    void run();
    void update(int time);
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
    glitch::core::vector3d<float> getPosition() const { return m_position; }
    glitch::core::vector3d<float> getTarget() const { return m_target; }

private:

    unsigned char unknown_00[80];
    glitch::core::vector3d<float> m_position;
    unsigned char unknown_5c[40];
    glitch::core::vector3d<float> m_target;
};

class WeaponInfos;

class WeaponManager {
public:
    static WeaponManager *getInstance();
    WeaponInfos *grabWeaponInfos();
    void addWeapon(WeaponInfos &infos, int weapon, bool equip);
};

class CustomItem;

class PlayerCustoms {
public:
    void Equip(CustomItem *item);

    unsigned char unknown_00[16];
    CustomItem *m_equipped[3];
};

class GameObject {
public:
    virtual void unknown_v000(); virtual void unknown_v004(); virtual void unknown_v008();
    virtual void unknown_v00c(); virtual void unknown_v010(); virtual void unknown_v014();
    virtual void unknown_v018(); virtual void unknown_v01c(); virtual void unknown_v020();
    virtual void unknown_v024(); virtual void unknown_v028(); virtual void unknown_v02c();
    virtual void unknown_v030(); virtual void unknown_v034(); virtual void unknown_v038();
    virtual void unknown_v03c(); virtual void unknown_v040(); virtual void unknown_v044();
    virtual void unknown_v048(); virtual void unknown_v04c(); virtual void unknown_v050();
    virtual void unknown_v054(); virtual void unknown_v058(); virtual void unknown_v05c();
    virtual void unknown_v060(); virtual void unknown_v064(); virtual void unknown_v068();
    virtual glitch::core::vector3d<float> getPosition() const;
    virtual void unknown_v070(); virtual void unknown_v074(); virtual void unknown_v078();
    virtual void setPosition(const glitch::core::vector3d<float> &position);

    unsigned char unknown_004[32];
    glitch::scene::ISceneNode *m_sceneNode;
};

class Player : public GameObject {
public:
    PlayerCustoms *getCustoms() const;

    static Player *s_player;

    unsigned char unknown_028[1752];
    WeaponInfos *m_weaponInfos;
};

class GameObjectManager {
public:
    GameObject *GetGameObjectByName(const char *name, bool unknown) const;

    static GameObjectManager sGom;
};

class ShopItemManager {
public:
    void MarkNewItemsUpdate3();
};

struct SceneManager {
    int unknown_00;
    boost::intrusive_ptr<glitch::scene::ISceneNode> m_root;
};

class Application {
public:
    static Application *s_application;
    static SceneManager *s_sceneManagerMenu;
    static glitch::scene::CCameraSceneNode *s_sceneManagerMenuCamera;

    unsigned char unknown_00000[97004];
    ShopItemManager *m_shopItems;
};

// Set while the shop is opened from the in-game menu.
extern bool g_openWithIgm;

// Set once the items of the third update are marked as new; name inferred.
static bool s_newItemsMarked;

class SpecialFlashLayout {
public:
    SpecialFlashLayout(gameswf::RenderFX *flash) : m_flash(flash), m_isLoaded(false) {}
    virtual ~SpecialFlashLayout();
    virtual void Update(int time);
    virtual void Render();

protected:
    gameswf::RenderFX *m_flash;
    bool m_isLoaded;
};

class WeaponShopLayout : public SpecialFlashLayout {
public:
    WeaponShopLayout();
    virtual ~WeaponShopLayout();
    virtual void Update(int time);
    virtual void Render();

private:
    Player *m_player;
};

WeaponShopLayout::WeaponShopLayout() : SpecialFlashLayout(MenuMgr::getInstance()->GetShopsFlash())
{
    m_player = static_cast<Player *>(GameObjectManager::sGom.GetGameObjectByName("Angel_copy", false));

    Script *script = ScriptManager::getInstance()->getScriptFromName("ShopWeaponFromIGM", Script::TYPE_0);
    script->run();
    script->update(0);

    glitch::scene::CCameraSceneNode *camera = CameraManager::getInstance()->getCamera();
    Application::s_sceneManagerMenuCamera->setOrthogonal(camera->isOrthogonal());
    Application::s_sceneManagerMenuCamera->setAspectRatio(camera->getAspectRatio());
    Application::s_sceneManagerMenuCamera->setFarValue(camera->getFarValue());
    Application::s_sceneManagerMenuCamera->setNearValue(camera->getNearValue());
    Application::s_sceneManagerMenuCamera->setFOV(camera->getFOV());
    Application::s_sceneManagerMenuCamera->setUpVector(glitch::core::vector3d<float>(0.0f, 0.0f, 1.0f));
    Application::s_sceneManagerMenuCamera->setAbsoluteTransformation(camera->getAbsoluteTransformation());

    float zoom = camera->getFOV() - 1.5f;
    if (zoom < 0.0f)
        zoom = 0.0f;

    glitch::core::vector3d<float> positionOffset(5.0f + zoom * 120.0f, zoom * 400.0f, 0.0f);
    if (!g_openWithIgm)
        positionOffset.X += zoom * 40.0f;
    Application::s_sceneManagerMenuCamera->setPosition(CameraManager::getInstance()->getPosition() + positionOffset);

    glitch::core::vector3d<float> targetOffset(zoom * -60.0f, 10.0f + zoom * 350.0f, 0.0f);
    Application::s_sceneManagerMenuCamera->setTarget(CameraManager::getInstance()->getTarget() + targetOffset);
    Application::s_sceneManagerMenuCamera->recalculateMatrices();

    Application::s_sceneManagerMenu->m_root->addChild(m_player->m_sceneNode);

    if (!g_openWithIgm) {
        m_flash->find("mc_render_character_weapons", 0).registerDisplayCallback(DrawCopyPlayerWeaponShop, this);
        glitch::core::vector3d<float> playerOffset(zoom * -30.0f, zoom * -40.0f, 0.0f);
        m_player->setPosition(m_player->getPosition() + playerOffset);
        m_player->m_weaponInfos = WeaponManager::getInstance()->grabWeaponInfos();
        WeaponManager::getInstance()->addWeapon(*m_player->m_weaponInfos, 1, false);
        m_player->getCustoms()->Equip(Player::s_player->getCustoms()->m_equipped[0]);
        m_player->getCustoms()->Equip(Player::s_player->getCustoms()->m_equipped[1]);
        m_player->getCustoms()->Equip(Player::s_player->getCustoms()->m_equipped[2]);
    }

    if (!s_newItemsMarked)
        Application::s_application->m_shopItems->MarkNewItemsUpdate3();
    s_newItemsMarked = true;
}
