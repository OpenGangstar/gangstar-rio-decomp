// FLAGS: -fno-strict-aliasing
// Adapted from gangstar-mv-decomp, src/game/app/GSGameloftLogo.cpp.
void operator delete(void *memory);

class StateMachine;

// Run-time type record; the parent link is followed by glf::DynamicCast.
struct Rtti {
    const char *name;
    const Rtti *parent;
};

class StateBase {
public:
    virtual ~StateBase() {}
    virtual const Rtti &GetRtti() const;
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

    static Rtti sRtti;
};

void *CustomAlloc(unsigned int size, const char *file, int line, int type);
inline void *operator new(unsigned int size, const char *file, int line, int type)
{
    return CustomAlloc(size, file, line, type);
}

namespace glf {
class Console {
public:
    static void Println(const char *format, ...);
};
}

class IFileStream;

class FileSystemBase {
public:
    virtual void unknown_00();
    virtual void unknown_04();
    virtual void unknown_08();
    virtual void unknown_0c();
    virtual void unknown_10();
    virtual void close(IFileStream *&stream);
    virtual void unknown_18();
    virtual IFileStream *open(const char *name);

    static FileSystemBase *s_fileSystemBase;
};

struct SpriteData {
    unsigned char unknown_00[20];
    int animationCount;
};

// Sprite tables are unaligned.
struct SpriteAnimation {
    short frameCount;
} __attribute__((packed));

class ASprite {
public:
    ASprite(IFileStream *stream);
    virtual ~ASprite();
    void MakeImage(int module, unsigned int palette);
    const SpriteAnimation *GetAnim(int index) const;

    SpriteData *data;
    unsigned char unknown_08[48];
};

class GSGameloftLogo : public StateBase {
public:
    GSGameloftLogo();
    virtual ~GSGameloftLogo();
    __attribute__((used)) virtual const Rtti &GetRtti() const { return sRtti; }
    virtual void ctor(const StateMachine *machine);
    virtual void dtor(const StateMachine *machine);
    virtual void update(StateMachine *machine);
    virtual void draw(const StateMachine *machine);

    static Rtti sRtti;

private:
    ASprite *sprite;
};

GSGameloftLogo::GSGameloftLogo()
    : sprite(0)
{
}

GSGameloftLogo::~GSGameloftLogo()
{
}

// Reset here; the name follows Miami's drawOnce and is inferred.
static bool drawOnce;

void GSGameloftLogo::ctor(const StateMachine *)
{
    if (!sprite) {
        IFileStream *stream = FileSystemBase::s_fileSystemBase->open("drugs.sprite");
        if (stream) {
            sprite = new ("e:\\HRP\\GangstarRio\\project_vs2008/../sources/Game/States/GSGameloftLogo.cpp", 37, 1)
                ASprite(stream);
            FileSystemBase::s_fileSystemBase->close(stream);
            sprite->MakeImage(0, 0);
            glf::Console::Println("GetNumberOfAnims(0) %i\n", sprite->data->animationCount);
            glf::Console::Println("GetNumberOfAFrames(0) %i\n", sprite->GetAnim(0)->frameCount);
        }
    }
    drawOnce = false;
}

void GSGameloftLogo::dtor(const StateMachine *)
{
    delete sprite;
    sprite = 0;
}

void GSGameloftLogo::update(StateMachine *)
{
}

void GSGameloftLogo::draw(const StateMachine *)
{
}
