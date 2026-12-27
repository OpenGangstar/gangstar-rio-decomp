// FLAGS: -O3 -fno-strict-aliasing
void operator delete(void *) throw();

class GameObject;

namespace glitch {
namespace video {
class IVideoDriver;
}
namespace scene {
class ISceneManager;
}
class IDevice {
public:
    unsigned char unknown_00[8];
    video::IVideoDriver *videoDriver;   // +0x08
    unsigned char unknown_0c[0x0c];
    scene::ISceneManager *sceneManager; // +0x18
};
}

class Application {
public:
    static Application *s_application;

    unsigned char unknown_00[0x17abc];
    glitch::IDevice *device;
};

class RenderObject {
public:
    explicit RenderObject(GameObject *owner);
    virtual ~RenderObject();
    virtual void Render() const;

private:
    GameObject *owner;
    glitch::scene::ISceneManager *sceneManager;
    glitch::video::IVideoDriver *videoDriver;
};

void RenderObject::Render() const
{
}

RenderObject::RenderObject(GameObject *owner)
    : owner(owner)
{
    Application *application = Application::s_application;
    sceneManager = application->device->sceneManager;
    videoDriver = application->device->videoDriver;
}

RenderObject::~RenderObject()
{
}
