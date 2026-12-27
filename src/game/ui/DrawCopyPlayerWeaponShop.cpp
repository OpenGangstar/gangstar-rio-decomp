// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
namespace glitch {
// Retail reaches the counter in one step from a virtual base, as for a second base class.
class ReferenceCounter {
public:
    void grab() const { __sync_add_and_fetch(&references, 1); }

private:
    mutable int references;
};

class IReferenceCountedBase {
public:
    virtual ~IReferenceCountedBase();
};

class IReferenceCounted : public IReferenceCountedBase, public ReferenceCounter {
};

void intrusive_ptr_release(const IReferenceCounted *object);
}

namespace boost {
template <class T> class intrusive_ptr {
public:
    intrusive_ptr(const intrusive_ptr &other) : px(other.px)
    {
        if (px != 0)
            intrusive_ptr_add_ref(px);
    }
    ~intrusive_ptr()
    {
        if (px != 0)
            intrusive_ptr_release(px);
    }

private:
    T *px;
};
}

namespace glitch {
namespace scene {
class ISceneNode : public virtual IReferenceCounted {
};

inline void intrusive_ptr_add_ref(const ISceneNode *node) { node->grab(); }

// Views of the retail classes; the slots follow the retail virtual tables.
class CSceneManager {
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
    virtual void drawNode(boost::intrusive_ptr<ISceneNode> node, int unknown, bool unknown2); // Name inferred.
};
}

namespace video {
class IVideoDriver {
public:
    virtual void unknown_00();
    virtual void unknown_04();
    virtual void unknown_08();
    virtual void unknown_0c();
    virtual void unknown_10();
    virtual void endScene();   // Name inferred.
    virtual void beginScene(); // Name inferred.
};
}
}

namespace gameswf {
class RenderState;
}

class LevelObject {
public:
    unsigned char unknown_00[36];
    boost::intrusive_ptr<glitch::scene::ISceneNode> sceneNode;
};

struct WeaponShopView {
    unsigned char unknown_00[12];
    LevelObject *playerCopy;
};

class Application {
public:
    static glitch::scene::CSceneManager *s_sceneManagerMenu;
};

class Device;
Device *GetDevice();
glitch::video::IVideoDriver *GetVideoDriver();

// Draws the copy of the player that is shown in the weapon shop.
void DrawCopyPlayerWeaponShop(gameswf::RenderState &, void *data)
{
    GetDevice();
    glitch::video::IVideoDriver *driver = GetVideoDriver();
    driver->beginScene();
    Application::s_sceneManagerMenu->drawNode(static_cast<WeaponShopView *>(data)->playerCopy->sceneNode, 0, true);
    driver->endScene();
}
