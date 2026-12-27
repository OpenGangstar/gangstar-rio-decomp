// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
// Separate from Boat.cpp: this file needs the smart pointer members out of line.
#include "Boat.h"
inline void *operator new[](size_t, void *place) { return place; }

namespace glitch {
namespace video {
class CMaterialRenderer;
}
namespace collada {
class CRootSceneNode : public virtual IReferenceCounted {
};
}
}

// GameObject.h defines these members of the smart pointer inline; retail calls them here.
namespace boost {
template <>
class intrusive_ptr<glitch::video::CMaterial> {
public:
    ~intrusive_ptr();
    intrusive_ptr &operator=(const intrusive_ptr &other);
    glitch::video::CMaterial *operator->() const;
    operator bool() const { return px != 0; }

private:
    glitch::video::CMaterial *px;
};

template <>
class intrusive_ptr<glitch::video::CMaterialRenderer> {
public:
    ~intrusive_ptr();
    glitch::video::CMaterialRenderer *operator->() const;

private:
    glitch::video::CMaterialRenderer *px;
};

template <>
class intrusive_ptr<glitch::collada::CRootSceneNode> {
public:
    intrusive_ptr(); // Unnamed in retail, at 0x51d348; it stores a null pointer.
    ~intrusive_ptr()
    {
        if (px)
            glitch::intrusive_ptr_release(px);
    }

private:
    glitch::collada::CRootSceneNode *px;
};
}
namespace glitch {
namespace video {
class CMaterialRenderer {
public:
    unsigned char getTechniqueID(const char *name) const;
};

class CMaterial {
public:
    static boost::intrusive_ptr<CMaterial> allocate(const boost::intrusive_ptr<CMaterialRenderer> &renderer,
                                                    const char *name, unsigned char unknown);
    void setTechnique(unsigned char value) { technique = value; }
    int unknown_00[2];
    unsigned char technique;
};
}
namespace collada {
class CColladaDatabase {
public:
    CColladaDatabase(const char *path, CColladaFactory *factory);
    ~CColladaDatabase();
    boost::intrusive_ptr<video::CMaterialRenderer>
    constructEffect(video::IVideoDriver *driver, const char *name, const boost::intrusive_ptr<CRootSceneNode> &root) const;
private:
    int unknown_00[5];
};
}
}
glitch::video::IVideoDriver *GetVideoDriver();

Boat::Boat(bool unknown) : Vehicle(unknown), maximumPropellerSpeed(0.03f), propellerState(PROPELLER_STOPPED), propellerSpeed(0.0f)
{
    if (!m_waterClippingMat) {
        glitch::collada::CColladaDatabase effects("./CustomNonTextured.bdae", 0);
        const boost::intrusive_ptr<glitch::video::CMaterialRenderer> renderer = effects.constructEffect(
            GetVideoDriver(), "Custom Non Textured No Color Mask", boost::intrusive_ptr<glitch::collada::CRootSceneNode>());
        m_waterClippingMat = glitch::video::CMaterial::allocate(renderer, 0, 0);
        m_waterClippingMat->setTechnique(renderer->getTechniqueID("default"));
    }
    wheelCount = 4;
    wheels = new (CustomAlloc(wheelCount * sizeof(VehicleWheel),
        "e:\\HRP\\GangstarRio\\project_vs2008/../sources/Game/Gangstar/Vehicle/Boat.cpp", 66, 2)) VehicleWheel[wheelCount];
    for (int i = 0; i < wheelCount; ++i)
        wheels[i].reset();
    unknown_795 = true;
}
