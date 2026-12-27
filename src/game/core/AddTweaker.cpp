namespace glf {
namespace debugger {
class Tweakable;
}
}

namespace glitch {
class IDevice;
namespace debugger {
class CTweakable;
}
}

typedef glf::debugger::Tweakable *(*CreateGlfTweakable)();
typedef glitch::debugger::CTweakable *(*CreateGlitchTweakable)(glitch::IDevice *);

struct Tweaker {
    const char *name;
    CreateGlfTweakable createGlf;
    CreateGlitchTweakable createGlitch;
    glf::debugger::Tweakable *glfTweakable;       // inferred from the constructors above
    glitch::debugger::CTweakable *glitchTweakable; // inferred likewise
};

extern int gNumTweakers;
extern Tweaker gTweakers[];

void AddTweaker(const char *name, CreateGlfTweakable create)
{
    Tweaker &tweaker = gTweakers[gNumTweakers++];
    tweaker.name = name;
    tweaker.createGlf = create;
    tweaker.createGlitch = 0;
    tweaker.glfTweakable = 0;
    tweaker.glitchTweakable = 0;
}

void AddTweaker(const char *name, CreateGlitchTweakable create)
{
    Tweaker &tweaker = gTweakers[gNumTweakers++];
    tweaker.name = name;
    tweaker.createGlf = 0;
    tweaker.createGlitch = create;
    tweaker.glfTweakable = 0;
    tweaker.glitchTweakable = 0;
}
