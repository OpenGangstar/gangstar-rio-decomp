// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
// File-local in retail, so the real name is not known; it adds to a counter.
extern int atomicAdd(int *value, int amount);

namespace glitch {
class IDevice;

class IReferenceCounted {
public:
    virtual ~IReferenceCounted();

private:
    mutable int referenceCount;
};

void intrusive_ptr_release(const IReferenceCounted *object);

namespace scene {
class ISceneNode : public virtual IReferenceCounted {
};
}
}

namespace boost {
template <class T>
class intrusive_ptr {
public:
    intrusive_ptr(const intrusive_ptr &other) : px(other.px)
    {
        if (px != 0)
            // The counter follows the vtable pointer. Retail adds the two offsets
            // first, which GCC does here but not for a member reference.
            atomicAdd(reinterpret_cast<int *>(static_cast<glitch::IReferenceCounted *>(px)) + 1, 1);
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
namespace video {
// Method names are inferred from the way drawing is bracketed.
class IVideoDriver {
public:
    virtual void unknown_00();
    virtual void unknown_04();
    virtual void unknown_08();
    virtual void unknown_0c();
    virtual void unknown_10();
    virtual void end();
    virtual void begin();
};
}

namespace scene {
class ISceneManager {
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
    virtual void draw(boost::intrusive_ptr<ISceneNode> node, int unknown_1, int unknown_2);
};
}
}

namespace gameswf {
class RenderState;
}

glitch::IDevice *GetDevice();
glitch::video::IVideoDriver *GetVideoDriver();

class Application {
public:
    static glitch::scene::ISceneManager *s_sceneManagerMenu;
};

struct CopyPlayer {
    unsigned char unknown_00[0x24];
    boost::intrusive_ptr<glitch::scene::ISceneNode> node;
};

struct CopyPlayerContext {
    unsigned char unknown_00[0x0c];
    CopyPlayer *player;
};

void DrawCopyPlayer(gameswf::RenderState &, void *userData)
{
    CopyPlayerContext *context = static_cast<CopyPlayerContext *>(userData);
    GetDevice();
    glitch::video::IVideoDriver *driver = GetVideoDriver();
    driver->begin();
    Application::s_sceneManagerMenu->draw(context->player->node, 0, 1);
    driver->end();
}
