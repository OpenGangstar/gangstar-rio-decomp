// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
//
// GPSManager::drawGPS alone, because its material views differ from those of GPSManager.cpp.
// Virtual functions carry the names and parameters of retail's vtables. Return types are not part of those names: they
// are inferred, and void may also stand for an unknown one.
// An empty enum stands for one whose values this file does not need.
extern "C" float cosf(float x);
extern "C" float sinf(float x);
extern "C" void __assert2(const char *file, int line, const char *function, const char *condition);


namespace glitch {

namespace core {

template<class T> class vector2d {
public:
    vector2d() : X(0), Y(0) {}
    vector2d &operator=(const vector2d &other)
    {
        X = other.X;
        Y = other.Y;
        return *this;
    }

    T X;
    T Y;
};

template<class T> class dimension2d {
public:
    T Width;
    T Height;
};

template<class T> class vector3d;

template<class T> class rect {
public:
    vector2d<T> UpperLeftCorner;
    vector2d<T> LowerRightCorner;
};

template<class T> class CMatrix4 {
public:
    CMatrix4(const CMatrix4 &other) : definitelyIdentityMatrix(false) { *this = other; }

    T &operator[](unsigned int index)
    {
        definitelyIdentityMatrix = false;
        return M[index];
    }

private:
    T M[16];
    bool definitelyIdentityMatrix;
};

extern const CMatrix4<float> IdentityMatrix;

}

namespace video {

class CMaterial;
class CVertexAttributeMap;

int raiseReferences(const CMaterial *material, int amount); // unnamed in retail; name inferred
inline void intrusive_ptr_add_ref(const CMaterial *material) { raiseReferences(material, 1); }
void intrusive_ptr_release(const CMaterial *material);

}

}

namespace boost {

template<class T> class intrusive_ptr {
public:
    intrusive_ptr(const intrusive_ptr &other) : px(other.px)
    {
        if (px)
            intrusive_ptr_add_ref(px);
    }
    template<class U> intrusive_ptr(const intrusive_ptr<U> &other) : px(other.get())
    {
        if (px)
            intrusive_ptr_add_ref(px);
    }
    ~intrusive_ptr()
    {
        if (px)
            intrusive_ptr_release(px);
    }

    T *get() const { return px; }
    T *operator->() const
    {
        if (!(px != 0))
            __assert2("../../lib/glitch/include/boost/smart_ptr/intrusive_ptr.hpp", 166, __PRETTY_FUNCTION__,
                      "px != 0");
        return px;
    }

private:
    T *px;
};

}

namespace glitch {
namespace video {
enum E_ANTIALIASING_SETTING {};
enum E_BLEND_EQUATION {};
enum E_BLEND_FACTOR {};
enum E_BUFFER_TYPE {};
enum E_BUFFER_USAGE {};
enum E_COMPARE_FUNC {};
enum E_FACE_SIDE {};
enum E_FACE_WINDING {};
enum E_PIXEL_FORMAT { EPF_12 = 12, EPF_43 = 43 };
enum E_POLYGON_MODE {};
enum E_TEXTURE_CUBE_MAP_FACE {};
enum E_TRANSFORMATION_STATE { ETS_WORLD = 0 };
}
}
namespace glitch {
class IReferenceCounted;
}
namespace glitch {
namespace core {
template <class T> class aabbox3d;
template <class T> class triangle3d;
}
namespace scene {
class CMeshBuffer;
}
namespace video {
class CDriverBinding;
class CPrimitiveStream;
class CVertexStreams;
class IRenderBuffer;
class IRenderTarget;
class ITexture;
class SColor;
}
}

namespace glitch {

namespace video {

class IVideoDriver {
public:
    void setMaterial(const boost::intrusive_ptr<CMaterial> &material, unsigned char technique,
                     const boost::intrusive_ptr<CVertexAttributeMap> *attributes);

    virtual ~IVideoDriver();
    virtual void onDelete();
    virtual bool beginScene();
    virtual bool endScene();
    virtual void beginScene2D();
    virtual void endScene2D();
    virtual void draw3DLine(const core::vector3d<float> &, const core::vector3d<float> &, SColor);
    virtual void draw3DLines(core::vector3d<float> *, unsigned short *, SColor *, unsigned int, unsigned int);
    virtual void draw3DTriangle(const core::triangle3d<float> &, SColor);
    virtual void draw3DBox(const core::aabbox3d<float> &, SColor);
    virtual void draw2DLine(const core::vector2d<int> &, const core::vector2d<int> &, SColor);
    virtual void draw2DLines(core::vector2d<int> *, unsigned short *, SColor *, unsigned int, unsigned int);
    virtual void draw2DRectangle(const core::rect<int> &, const core::rect<int> &, const SColor *,
                                 const core::rect<int> *);
    virtual void draw(const boost::intrusive_ptr<const CVertexStreams> &streams, const CPrimitiveStream &primitives,
                      CDriverBinding **binding, const boost::intrusive_ptr<const scene::CMeshBuffer> &meshBuffer);
    virtual unsigned int getDriverType() const;
    virtual void getMaximalPrimitiveCount() const;
    virtual void checkDriverReset();
    virtual void getColorFormat() const;
    virtual void setTransform(int state, const core::CMatrix4<float> &matrix);
    virtual void getTransform(E_TRANSFORMATION_STATE) const;
    virtual void restoreShadowState();
    virtual void createBuffer(E_BUFFER_TYPE, E_BUFFER_USAGE, unsigned int, void *, bool);
    virtual void setMaxTextureSize(const core::dimension2d<int> &);
    virtual void createFrameBuffer(const core::dimension2d<int> &, void *);
    virtual boost::intrusive_ptr<IRenderBuffer> createRenderBuffer(const core::dimension2d<int> &size,
                                                                   E_PIXEL_FORMAT format);
    virtual void createRenderTarget(const boost::intrusive_ptr<ITexture> &, unsigned int, E_ANTIALIASING_SETTING);
    virtual void createMultipleRenderTarget(E_ANTIALIASING_SETTING);
    virtual bool pushRenderTarget(const boost::intrusive_ptr<IRenderTarget> &target);
    virtual boost::intrusive_ptr<IReferenceCounted> popRenderTarget();
    virtual void onResize(const core::dimension2d<int> &);
    virtual void createScreenShot();
    virtual void captureFramebufferImpl(const boost::intrusive_ptr<ITexture> &, const core::vector2d<int> &,
                                        const core::rect<int> &, unsigned char, E_TEXTURE_CUBE_MAP_FACE, bool);
    virtual void setOption(unsigned int, bool);
    virtual void swapBuffers(int);
    virtual void clearBuffers(int buffers);
    virtual void removeUnused();
    virtual void getBlendEnable() const;
    virtual void setBlendEnable(bool);
    virtual void getBlendColor() const;
    virtual void setBlendColor(SColor);
    virtual void getBlendEquation() const;
    virtual void setBlendEquation(E_BLEND_EQUATION);
    virtual void getBlendFunc(E_BLEND_FACTOR &, E_BLEND_FACTOR &) const;
    virtual void setBlendFunc(E_BLEND_FACTOR, E_BLEND_FACTOR);
    virtual void getColorMask(bool &, bool &, bool &, bool &) const;
    virtual void setColorMask(bool, bool, bool, bool);
    virtual void getClearColor() const;
    virtual unsigned int setClearColor(SColor color);
    virtual void getCullFaceEnable() const;
    virtual void setCullFaceEnable(bool);
    virtual void getCullFace() const;
    virtual void setCullFace(E_FACE_SIDE);
    virtual void getFrontFace() const;
    virtual void setFrontFace(E_FACE_WINDING);
    virtual void getDepthTestEnable() const;
    virtual void setDepthTestEnable(bool);
    virtual void getDepthFunc() const;
    virtual void setDepthFunc(E_COMPARE_FUNC);
    virtual void getDepthMask() const;
    virtual void setDepthMask(bool);
    virtual void getClearDepth() const;
    virtual void setClearDepth(float);
    virtual void getDepthRange(float &, float &) const;
    virtual void setDepthRange(float nearValue, float farValue);
    virtual void getDitherEnable() const;
    virtual void setDitherEnable(bool);
    virtual void getLineWidth() const;
    virtual void setLineWidth(float);
    virtual void getPointSize() const;
    virtual void setPointSize(float);
    virtual void getPolygonModeFront() const;
    virtual void setPolygonModeFront(E_POLYGON_MODE);
    virtual void getPolygonModeBack() const;
    virtual void setPolygonModeBack(E_POLYGON_MODE);
    virtual void getPolygonOffsetFillEnable() const;
    virtual void setPolygonOffsetFillEnable(bool);
    virtual void getPolygonOffsetLineEnable() const;
    virtual void setPolygonOffsetLineEnable(bool);
    virtual void getPolygonOffsetPointEnable() const;
    virtual void setPolygonOffsetPointEnable(bool);
    virtual void getPolygonOffset(float &, float &) const;
    virtual void setPolygonOffset(float, float);
    virtual void getSampleAlphaToCoverageEnable() const;
    virtual void setSampleAlphaToCoverageEnable(bool);
    virtual void getSampleCoverageEnable() const;
    virtual void setSampleCoverageEnable(bool);
    virtual void getSampleCoverageInvert() const;
    virtual void setSampleCoverageInvert(bool);
    virtual void getSampleCoverageValue() const;
    virtual void setSampleCoverageValue(float);
    virtual bool getScissorEnable() const;
    virtual void setScissorEnable(bool);
    virtual const core::rect<int> &getScissor() const;
};

class CMaterialRenderer {
public:
    IVideoDriver *getDriver() const { return driver; }

private:
    int references;
    IVideoDriver *driver;
};

class CMaterial {
public:
    unsigned char getTechnique() const;
    const boost::intrusive_ptr<CMaterialRenderer> &getMaterialRenderer() const { return renderer; }

private:
    int references;
    boost::intrusive_ptr<CMaterialRenderer> renderer;
};

void setScissor(const boost::intrusive_ptr<CMaterial> &material, const core::rect<int> &area);
void setScissorEnable(const boost::intrusive_ptr<CMaterial> &material, bool enable);

// The two getters and their unused getTechnique() call are inferred from GPSManager::drawGPS.
inline const core::rect<int> &getScissor(const boost::intrusive_ptr<const CMaterial> &material)
{
    material->getTechnique();
    return material->getMaterialRenderer()->getDriver()->getScissor();
}

inline bool getScissorEnable(const boost::intrusive_ptr<const CMaterial> &material)
{
    material->getTechnique();
    return material->getMaterialRenderer()->getDriver()->getScissorEnable();
}

}

}

template<class T> class GameAllocator;

namespace std {

template<class T, class Allocator> class vector {
    T *first;
    T *last;
    T *limit;
};

}

typedef glitch::core::vector3d<float> Vector3;

glitch::video::IVideoDriver *GetVideoDriver();

class Map;

class GPS {
public:
    bool isGPSEnabled() const;
    void drawGPS();
};

class LevelObject {
public:
    unsigned char unknown_00[80];
    int metatype;
};

struct MetatypeInfo {
    unsigned char unknown_00[16];
    int type;
    unsigned char unknown_14[36];
};

class GameObjectManager {
public:
    // Both names are inferred from the tests in GPSManager::update.
    bool isCar(int metatype) const { return metatypes[metatype].type == 4; }
    bool isMotorcycle(int metatype) const { return metatypes[metatype].type == 5; }

    static GameObjectManager sGom;

private:
    unsigned char unknown_00[16];
    MetatypeInfo *metatypes;
};

class BoundingBox;
class Character;
class Rtti;
class Vehicle;
class b2Body;
namespace Structs {
class GameObjectBasic;
}
namespace glitch {
namespace collada {
class CColladaFactory;
}
namespace core {
class quaternion;
}
namespace scene {
class ISceneNode;
}
}

class Player {
public:
    virtual const Rtti *GetRtti() const;
    virtual glitch::scene::ISceneNode *grabSceneNode(int id, void ***parameters, bool unknown);
    virtual void dropSceneNode();
    virtual void setupSceneNode(int id, glitch::scene::ISceneNode *node, int unknown, void **parameters);
    virtual void enable();
    virtual void disable();
    virtual ~Player();
    virtual void Release();
    virtual int getProperty(int property) const;
    virtual void setProperty(int property, int value);
    virtual bool isTaggedForKill() const;
    virtual void notify(int event, LevelObject *source);
    virtual int getTargetingOffset() const;
    virtual void loadSceneNode(bool unknown);
    virtual void WarmUp();
    virtual void OnSpawn();
    virtual void OnDespawn();
    virtual void setSpawnType(int type);
    virtual int getSpawnType();
    virtual int getReputationReward() const;
    virtual int getHighlightOffset() const;
    virtual unsigned short GetMeshID() const;
    virtual unsigned short GetMatID() const;
    virtual unsigned short GetTriID() const;
    virtual int GetTriUID() const;
    virtual bool IsVisible() const;
    virtual Vector3 GetPosition() const;
    virtual const glitch::core::quaternion &GetRotation() const;
    virtual glitch::core::vector3d<float> GetRight() const;
    virtual glitch::core::vector3d<float> GetFront() const;
    virtual void SetPosition(const glitch::core::vector3d<float> &);
    virtual void SetRotation(const glitch::core::vector3d<float> &direction);
    virtual void SetRotation(const glitch::core::quaternion &rotation);
    virtual void moveTo(LevelObject *other);
    virtual b2Body *getBody() const;
    virtual int getMaxHealth() const;
    virtual int getHealth() const;
    virtual bool isDead() const;
    virtual bool isAlive() const;
    virtual float getSpeed() const;
    virtual Vector3 getLinearVelocity() const;
    virtual float getHeight() const;
    virtual float getLockScale() const;
    virtual float getLockOffset() const;
    virtual void notifyTargeted(bool targeted, Character *character);
    virtual glitch::scene::ISceneNode *getSkinMesh();
    virtual const BoundingBox &getBoundingBox();
    virtual void Update(int elapsed);
    virtual void Stop();
    virtual void init();
    virtual void clean();
    virtual int applyDamage(int damage, int type, LevelObject *attacker, int unknown);
    virtual void debug(glitch::video::IVideoDriver *driver);
    virtual bool playSFX(int sound);
    virtual void hide(bool update);
    virtual void show(bool update);
    virtual void notifyDespawned(LevelObject *object);
    virtual void *getSunOcclusion();
    virtual float updateSunOcclusion();
    virtual void onSetLod(unsigned char);
    virtual bool hasLod() const;
    virtual bool canDelete() const;
    virtual void addToDebugger();
    virtual void removeFromDebugger();
    virtual void Load(const Structs::GameObjectBasic &data, glitch::collada::CColladaFactory *factory);
    virtual void accelerate(float amount);
    virtual void brake(float amount) const;
    virtual void turn(bool right, float intensity);
    virtual void motionPitch(float pitch);
    virtual bool hasFinishedEnteringVehicle() const;
    virtual void die(bool unknown1, bool unknown2);
    virtual void setWeapon(int type);
    virtual LevelObject *getAttacker() const;
    virtual void updatePhysic(int elapsed);
    virtual void updateSceneNode(int);
    virtual void updateVisibility();
    virtual void render();
    virtual void updateState();
    virtual void setVehicle(Vehicle *newVehicle);
    virtual LevelObject *getVehicle();

    static Player *s_player;
};

class GPSManager {
public:
    void drawGPS();
    bool isGPSEnabled() const { return missionGPS->isGPSEnabled() || manualGPS->isGPSEnabled(); }

private:
    GPS *missionGPS;
    GPS *manualGPS;
    Map *map;
    int unknown_0c;
    glitch::core::vector2d<float> center; // The names of these members are inferred from drawGPS.
    glitch::core::vector2d<float> position;
    glitch::core::vector2d<float> scale;
    float angle;
    bool useScissor;
    glitch::core::rect<int> scissor;
    boost::intrusive_ptr<glitch::video::CMaterial> material;
    std::vector<Vector3, GameAllocator<Vector3> > missionDestinations;
};

// Draws both routes on the map, inside the scissor area if there is one.
//
// Both GPS tests stand in the inline member isGPSEnabled(): GCC then threads the jumps so that the block of the matrix
// keeps its frequency, and the matrix gets its register before the material.
void GPSManager::drawGPS()
{
    LevelObject *vehicle = Player::s_player->getVehicle();
    if (!vehicle)
        return;
    const int metatype = vehicle->metatype;
    if (!(GameObjectManager::sGom.isCar(metatype) || GameObjectManager::sGom.isMotorcycle(metatype)
          || metatype == 5))
        return;
    if (isGPSEnabled()) {
        glitch::core::CMatrix4<float> matrix(glitch::core::IdentityMatrix);
        const float c = cosf(angle);
        const float s = sinf(angle);
        const float x = center.X;
        const float y = center.Y;
        matrix[0] = scale.X * c;
        matrix[1] = scale.Y * s;
        matrix[4] = -s * scale.X;
        matrix[5] = scale.Y * c;
        matrix[12] = position.X + (x - x * c + s * y) * scale.X;
        matrix[13] = position.Y + (y - s * x - y * c) * scale.Y;

        glitch::video::IVideoDriver *driver = GetVideoDriver();
        driver->setMaterial(material, material.get() ? material.get()->getTechnique() : 0xff, 0);
        driver->setTransform(0, matrix);

        glitch::core::rect<int> oldScissor;
        bool oldScissorEnable;
        if (useScissor) {
            oldScissor = glitch::video::getScissor(material);
            glitch::video::setScissor(material, scissor);
            oldScissorEnable = glitch::video::getScissorEnable(material);
            glitch::video::setScissorEnable(material, true);
        }
        if (manualGPS->isGPSEnabled())
            manualGPS->drawGPS();
        // Fitted test: the driver is used above, so GCC removes it. It lowers the estimate of the second drawGPS() from 396,
        // the value of the first, and this gives the order of the two blocks at the end. Its place in the source is not known;
        // a test of the vehicle here gives the same code.
        if (driver) {
            if (missionGPS->isGPSEnabled())
                missionGPS->drawGPS();
        }
        if (useScissor) {
            glitch::video::setScissorEnable(material, oldScissorEnable);
            glitch::video::setScissor(material, oldScissor);
        }
    }
}
