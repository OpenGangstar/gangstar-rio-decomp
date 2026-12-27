// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
namespace boost {
template <typename T>
class intrusive_ptr {
public:
    intrusive_ptr() : px(0) {}
    ~intrusive_ptr();

private:
    T *px;
};
}

namespace glitch {
namespace video {
class ITexture;
class IVideoDriver;
}
}

glitch::video::IVideoDriver *GetVideoDriver();

namespace gameswf {

class HostInterface;

// The unnamed fields are cleared by the constructor; their meaning is unknown.
struct InitializationParameters {
    InitializationParameters(HostInterface *host_)
        : driver(0), unknown_04(0), unknown_0c(0), host(host_), unknown_18(0), unknown_1c(0),
          unknown_20(0), unknown_24(0), scale(1.0f)
    {
    }

    glitch::video::IVideoDriver *driver;
    int unknown_04;
    boost::intrusive_ptr<glitch::video::ITexture> texture_08;
    int unknown_0c;
    boost::intrusive_ptr<glitch::video::ITexture> texture_10;
    HostInterface *host;
    int unknown_18;
    int unknown_1c;
    int unknown_20;
    int unknown_24;
    float scale;
};

void initialize(const InitializationParameters &parameters);

}

extern gameswf::HostInterface s_hostInterface;
extern const char *gSwfFile;

struct SwfInfo {
    const char *name;
    const char *file;
};

class MenuMgr {
public:
    static MenuMgr *getInstance();
    void LoadFlash(unsigned int count, SwfInfo *files);
    void Render();
    void Update(int elapsed);
};

class StateMachine {
public:
    double getTimeStamp() const;
};

namespace glf {
struct Rtti;
}

class StateBase {
public:
    virtual ~StateBase() {}
    virtual const glf::Rtti *GetRtti() const = 0;
    virtual void ctor(const StateMachine *machine);
    virtual void dtor(const StateMachine *machine);
    virtual void pause(const StateMachine *machine);
    virtual void resume(const StateMachine *machine);
    virtual void update(StateMachine *machine);
    virtual void draw(const StateMachine *machine);
    virtual void draw2d(const StateMachine *machine);
    virtual void sleep(const StateMachine *machine);
    virtual void wakeup(const StateMachine *machine);
    virtual bool isDrawable();
};

class GSTestSwf : public StateBase {
public:
    static const glf::Rtti sRtti;

    GSTestSwf();
    virtual ~GSTestSwf();
    __attribute__((used)) virtual const glf::Rtti *GetRtti() const { return &sRtti; }
    virtual void ctor(const StateMachine *machine);
    virtual void dtor(const StateMachine *machine);
    virtual void update(StateMachine *machine);
    virtual void draw(const StateMachine *machine);
    virtual void draw2d(const StateMachine *machine);

private:
    MenuMgr *menu;
};

GSTestSwf::GSTestSwf() : menu(MenuMgr::getInstance())
{
}

GSTestSwf::~GSTestSwf()
{
}

void GSTestSwf::ctor(const StateMachine *)
{
    gameswf::InitializationParameters parameters(&s_hostInterface);
    parameters.driver = GetVideoDriver();
    parameters.unknown_1c = 0;
    parameters.unknown_18 = 0;
    gameswf::initialize(parameters);

    SwfInfo file = { "default", gSwfFile };
    menu->LoadFlash(1, &file);
}

void GSTestSwf::dtor(const StateMachine *)
{
}

void GSTestSwf::draw(const StateMachine *)
{
    menu->Render();
}

void GSTestSwf::draw2d(const StateMachine *)
{
    menu->Render();
}

void GSTestSwf::update(StateMachine *machine)
{
    menu->Update(static_cast<int>(machine->getTimeStamp()));
}
