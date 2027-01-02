// FLAGS: -O3 -fno-strict-aliasing -fsigned-char -fstack-protector -fno-tree-ter
//
// -fno-tree-ter is fitted: without it one addition has its two operands swapped. There is no
// independent evidence that the original build used it.
// Virtual functions carry the names and parameters of retail's vtables. Return types are not part of those names: they
// are inferred, and void may also stand for an unknown one.
// ISceneNode also holds slots that retail adds in the derived classes.
extern "C" void __assert2(const char *file, int line, const char *function, const char *expression);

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
    virtual void onRelease() const;
};

template <class T> inline void intrusive_ptr_add_ref(const T *object) { object->grab(); }
void intrusive_ptr_release(const IReferenceCounted *object);
}

namespace boost {
template <class T> class intrusive_ptr {
public:
    intrusive_ptr(const intrusive_ptr &other) : px(other.px)
    {
        if (px)
            glitch::intrusive_ptr_add_ref(px);
    }
    ~intrusive_ptr()
    {
        if (px)
            intrusive_ptr_release(px);
    }
    T *operator->() const
    {
        px != 0 ? (void)0
                : __assert2("../../lib/glitch/include/boost/smart_ptr/intrusive_ptr.hpp", 166, __PRETTY_FUNCTION__, "px != 0");
        return px;
    }

private:
    T *px;
};
}

namespace glitch {
namespace memory {
enum E_MEMORY_HINT { EMH_DEFAULT = 0 };
}
namespace scene {
enum E_CULLING_TYPE { EAC_OFF = 0 };
}
}
namespace glf {
class CoreEvent;
}
namespace glitch {
namespace core {
class quaternion;
template <class T, glitch::memory::E_MEMORY_HINT Hint> class SAllocator;
template <class T> class aabbox3d;
}
namespace scene {
class CSceneManager;
class ICullingDataConsumer;
class ISceneNode;
class ISceneNodeAnimator;
class ITriangleSelector;
class SRenderTree;
class SViewFrustum;
}
}
namespace std {
template <class T, class Traits, class Allocator> class basic_string;
template <class T> class char_traits;
}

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
class ISceneNode : public virtual IReferenceCounted {
public:
    virtual ~ISceneNode();
    virtual void unknown_08();
    virtual void unknown_0c();
    virtual bool onRegisterSceneNode(const void *pass);
    virtual void onRegisterSceneNodeCompile(const void *pass);
    virtual void onAnimate(float time);
    virtual void onAnimate(unsigned int);
    virtual void onUpdateTime(float time);
    virtual void onUpdateTime(unsigned int);
    virtual void render(void *pass);
    virtual void renderCompile(void *pass);
    virtual void getRenderTree(SRenderTree *tree);
    virtual unsigned int getRenderVertexCount(void *pass) const;
    virtual const char *getName() const;
    virtual void setName(const char *name);
    virtual void setName(
        const std::basic_string<char, std::char_traits<char>, core::SAllocator<char, memory::EMH_DEFAULT> > &);
    virtual const core::aabbox3d<float> &getBoundingBox() const;
    virtual core::aabbox3d<float> getTransformedBoundingBox() const;
    virtual void getTransformedBoundingBox(const void *, core::aabbox3d<float> &) const;
    virtual const core::CMatrix4<float> &getAbsoluteTransformation() const;
    virtual void setVisible(bool visible);
    virtual bool isVisible(const void *pass) const;
    virtual void getCullingData(ICullingDataConsumer &consumer);
    virtual int getID() const;
    virtual void setID(int id);
    virtual const char *getUID() const;
    virtual unsigned int getScopeID() const;
    virtual void addChild(const boost::intrusive_ptr<ISceneNode> &child);
    virtual bool removeChild(const boost::intrusive_ptr<ISceneNode> &child);
    virtual void removeAll();
    virtual void remove();
    virtual void addAnimator(const boost::intrusive_ptr<ISceneNodeAnimator> &animator);
    virtual void removeAnimator(const boost::intrusive_ptr<ISceneNodeAnimator> &animator);
    virtual void removeAnimators();
    virtual void getMaterial(unsigned int) const;
    virtual unsigned int getMaterialCount() const;
    virtual void getScale() const;
    virtual void setScale(const core::vector3d<float> &scale);
    virtual const core::quaternion &getRotation() const;
    virtual void setRotation(const core::quaternion &rotation);
    virtual const core::vector3d<float> &getPosition() const;
    virtual void setPosition(const core::vector3d<float> &position);
    virtual void setAutomaticCulling(const void *, E_CULLING_TYPE);
    virtual E_CULLING_TYPE getAutomaticCulling(const void *pass) const;
    virtual void *getUserProperty() const;
    virtual const char *getUserPropertyStr() const;
    virtual void setTriangleSelector(const boost::intrusive_ptr<ITriangleSelector> &);
    virtual void updateAbsolutePositionInternal();
    virtual int getType() const;
    virtual void clone() const;
    virtual void setCameraOffset(float offset);
    virtual float getCameraOffset() const;
    virtual void setRenderingLayer(int layer);
    virtual int getRenderingLayer() const;
    virtual void resetTransform(bool);
    virtual void setAsShadowCaster(bool);
    virtual void onDelete();
    virtual void setSceneManager(CSceneManager *);
    virtual void onVisibilityChange(bool);
    virtual void onChangedSceneManager();
    virtual void setProjectionMatrix(const core::CMatrix4<float> &projection, bool orthogonal);
    virtual const core::CMatrix4<float> &getProjectionMatrix() const;
    virtual const core::CMatrix4<float> &getViewMatrix() const;
    void setAbsoluteTransformation(const core::CMatrix4<float> &matrix);
};

class CCameraSceneNode : public ISceneNode {
public:
    virtual void setTarget(const core::vector3d<float> &target);
    virtual const core::vector3d<float> &getTarget() const;
    virtual void getTargetNode() const;
    virtual void setUpVector(const core::vector3d<float> &up);
    virtual void getUpVector() const;
    virtual float getNearValue() const;
    virtual float getFarValue() const;
    virtual float getFOV() const;
    virtual float getAspectRatio() const;
    virtual void getFarToInifinity();
    virtual void setNearValue(float value);
    virtual void setFarValue(float value);
    virtual void setFOV(float value);
    virtual void setAspectRatio(float value);
    virtual void setFarToInifinity(bool);
    virtual const SViewFrustum *getViewFrustum() const;
    virtual void setInputReceiverEnabled(bool);
    virtual void isInputReceiverEnabled() const;
    virtual bool isOrthogonal() const;
    virtual void OnEvent(const glf::CoreEvent &);
    virtual int getMAG() const;
    virtual void unknown_154(int value);
    void recalculateMatrices();
};

class CSceneManager {
public:
    const boost::intrusive_ptr<ISceneNode> &getRootSceneNode() const { return root; }

private:
    unsigned char unknown_00[4];
    boost::intrusive_ptr<ISceneNode> root;
};

}
}

namespace gameswf {

struct PlayerContext;
class ASValue;

void clearFonts(PlayerContext *context);
void clearGlyphTextureCaches(PlayerContext *context);

class Character;
struct RenderState;

// The size and the character buffer follow from the retail stack frame.
class CharacterHandle {
public:
    CharacterHandle(Character *character);
    ~CharacterHandle();
    void registerDisplayCallback(void (*callback)(RenderState &state, void *data), void *data);
    void invokeMethod(const char *name, const ASValue *arguments, int count);

private:
    char unknown_00[36];
};

class RenderFX {
public:
    CharacterHandle getRootHandle() const;
    CharacterHandle find(const char *name, CharacterHandle parent);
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
    static glitch::scene::CSceneManager *s_sceneManagerMenu;
    static glitch::scene::CCameraSceneNode *s_sceneManagerMenuCamera;
};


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

template <class T> class GameAllocator;
namespace std {
template <class T, class Allocator> class vector;
}
typedef std::vector<int, GameAllocator<int> > BonusList;

class CustomItem;

class PlayerCustoms {
public:
    void CopyFrom(PlayerCustoms &other);
    void SetBonus(const BonusList &bonus);
    void Equip(CustomItem *item);
    const BonusList &getBonus() const { return reinterpret_cast<const BonusList &>(bonus); }

    unsigned char unknown_00[4];
    char bonus[12];  // BonusList
    CustomItem *items[3];
};

class Player {
public:
    PlayerCustoms *getCustoms() const;
    boost::intrusive_ptr<glitch::scene::ISceneNode> getSceneNode() const { return node; }

    static Player *s_player;

    unsigned char unknown_00[0x24];
    boost::intrusive_ptr<glitch::scene::ISceneNode> node;
};

class GameObjectManager {
public:
    Player *GetGameObjectByName(const char *name, bool unknown) const;

    static GameObjectManager sGom;
};

typedef glitch::core::vector3d<float> vector3df;

struct Rtti {
    const char *name;
    const Rtti *parent;
};

class StateBase {
public:
    virtual ~StateBase();
    virtual const Rtti *GetRtti() const;

    bool isKindOf(const Rtti &type) const
    {
        for (const Rtti *current = GetRtti(); current; current = current->parent) {
            if (current == &type)
                return true;
        }
        return false;
    }
};

class GSCustomShopMenu : public StateBase {
public:
    static const Rtti sRtti;

    unsigned char unknown_04[76];
    bool isClothesShop;  // name inferred
};

template <class T> inline T *rtti_cast(StateBase *state)
{
    if (state && state->isKindOf(T::sRtti))
        return static_cast<T *>(state);
    return 0;
}

class StateMachine {
public:
    static StateMachine *getInstance();
    unsigned int getStateCount() const { return last - first; }
    StateBase *getCurrentState() const { return getStateCount() ? last[-1] : 0; }

private:
    unsigned char unknown_00[16];
    StateBase **first;
    StateBase **last;
};

void DrawPlayer(gameswf::RenderState &state, void *data);

class CustomShopLayout : public SpecialFlashLayout {
public:
    CustomShopLayout();
    virtual ~CustomShopLayout();
    virtual void Update(int elapsed);
    virtual void Render();

private:
    Player *preview;
};

// Dresses the preview character as the player, then copies the game camera to the menu camera and
// moves it for the shop view.
CustomShopLayout::CustomShopLayout() : SpecialFlashLayout(MenuMgr::getInstance()->GetShopsFlash(), false)
{
    preview = GameObjectManager::sGom.GetGameObjectByName("Angel_copy", false);
    flash->find("mc_render_character_clothes", 0).registerDisplayCallback(DrawPlayer, this);
    preview->getCustoms()->CopyFrom(*Player::s_player->getCustoms());
    preview->getCustoms()->SetBonus(Player::s_player->getCustoms()->getBonus());

    Script *script = ScriptManager::getInstance()->getScriptFromName("ShopClothesFromIGM", Script::TYPE_0);
    script->run();
    script->update(0);

    glitch::scene::CCameraSceneNode *camera = CameraManager::getInstance()->getCamera();
    Application::s_sceneManagerMenuCamera->unknown_154(camera->getMAG());
    Application::s_sceneManagerMenuCamera->setAspectRatio(camera->getAspectRatio());
    Application::s_sceneManagerMenuCamera->setFarValue(camera->getFarValue());
    Application::s_sceneManagerMenuCamera->setNearValue(camera->getNearValue());
    Application::s_sceneManagerMenuCamera->setFOV(camera->getFOV());
    Application::s_sceneManagerMenuCamera->setUpVector(vector3df(0.0f, 0.0f, 1.0f));
    Application::s_sceneManagerMenuCamera->setAbsoluteTransformation(camera->getAbsoluteTransformation());

    GSCustomShopMenu *shop = rtti_cast<GSCustomShopMenu>(StateMachine::getInstance()->getCurrentState());
    const float widening = camera->getFOV() - 1.5f;
    if (widening > 0.0f) {
        vector3df offset;
        if (!shop->isClothesShop)
            offset = vector3df(widening * 60.0f + 10.0f, widening * 60.0f + 30.0f, 0.0f);
        else
            offset = vector3df(widening * 70.0f + 10.0f, widening * 120.0f + 50.0f, 0.0f);
        Application::s_sceneManagerMenuCamera->setPosition(offset + CameraManager::getInstance()->getPosition());
    } else {
        Application::s_sceneManagerMenuCamera->setPosition(CameraManager::getInstance()->getPosition());
    }
    Application::s_sceneManagerMenuCamera->setTarget(CameraManager::getInstance()->getLookAt());
    Application::s_sceneManagerMenuCamera->recalculateMatrices();
    Application::s_sceneManagerMenu->getRootSceneNode()->addChild(preview->getSceneNode());
}
