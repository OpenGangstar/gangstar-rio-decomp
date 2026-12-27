// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
//
// The Collada factory of the game. The class views are partial; members
// without a name in the binary are named after their use.

extern "C" char *strstr(const char *text, const char *pattern);

namespace glf {
class Console {
public:
    static void Println(const char *format, ...);
};
}

namespace boost {
template <class T>
class intrusive_ptr {
public:
    ~intrusive_ptr();

private:
    T *object;
};
}

namespace glitch {
namespace video {
class IVideoDriver;
class CMaterialRenderer;
}

namespace collada {
class CColladaDatabase;
class CRootSceneNode;

struct SEffectParameter {
    unsigned char unknown_00[8];
    int type;
    unsigned char unknown_0c[24 - 12];
};

struct SEffectState {
    bool isBlended() const { return (flags >> 19) & 1; } // name inferred

    unsigned char unknown_00[152];
    unsigned int flags; // name inferred
};

struct SEffectTechnique {
    unsigned char unknown_00[8];
    SEffectState *state;
};

struct SEffect {
    int getParameterCount() const { return parameterCount; }

    int unknown_00;
    const char *name;
    int unknown_08;
    SEffectTechnique *technique;
    int parameterCount;
    SEffectParameter *parameters;
};

class CColladaFactory {
public:
    virtual ~CColladaFactory();
    boost::intrusive_ptr<video::CMaterialRenderer> createMaterialRenderer(
        const CColladaDatabase &database, video::IVideoDriver *driver, SEffect *effect, const char *technique,
        const char *profile, CRootSceneNode *root);
};
}
}

class CGameFactory : public glitch::collada::CColladaFactory {
public:
    virtual __attribute__((used)) ~CGameFactory() {}
    boost::intrusive_ptr<glitch::video::CMaterialRenderer> createMaterialRenderer(
        const glitch::collada::CColladaDatabase &database, glitch::video::IVideoDriver *driver,
        glitch::collada::SEffect *effect, const char *technique, const char *profile,
        glitch::collada::CRootSceneNode *root);
};

extern bool g_isLoadingBatch;
