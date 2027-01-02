// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
// Camera::LookAt::getPosition needs the quaternion functions of the engine, so it has its own file. Partial layouts;
// most member names are inferred from their use.
// Virtual functions carry the names and parameters of retail's vtables. Return types are not part of those names: they
// are inferred, and void may also stand for an unknown one.

extern "C" float sqrtf(float value);

namespace glitch {
namespace memory {
enum E_MEMORY_HINT { EMH_DEFAULT = 0 };
}
}
namespace boost {
template <class T> class intrusive_ptr;
}
namespace glitch {
namespace core {
template <class T, glitch::memory::E_MEMORY_HINT Hint> class SAllocator;
template <class T> class aabbox3d;
}
namespace io {
class IAttributes;
class SAttributeReadWriteOptions;
}
namespace scene {
class ICullingDataConsumer;
class ISceneNode;
class ISceneNodeAnimator;
class SRenderTree;
}
}
namespace std {
template <class T, class Traits, class Allocator> class basic_string;
template <class T> class char_traits;
}

namespace glitch {
namespace core {

// Retail's block order shows that the compiler knew this function to have no side effects.
float reciprocal_squareroot(float value) __attribute__((const));

template <class T> struct vector3d {
    vector3d() {}
    vector3d(T x, T y, T z) : X(x), Y(y), Z(z) {}
    vector3d(const vector3d &other) : X(other.X), Y(other.Y), Z(other.Z) {}
    vector3d operator+(const vector3d &other) const
    {
        vector3d result(*this);
        result += other;
        return result;
    }
    vector3d &operator+=(const vector3d &other)
    {
        X += other.X;
        Y += other.Y;
        Z += other.Z;
        return *this;
    }

    T X, Y, Z;
};

template <class T> class CMatrix4 {
public:
    T operator[](int index) const { return M[index]; }

private:
    T M[16];
    bool definitelyIdentityMatrix;
};

class quaternion {
public:
    quaternion() : X(0.0f), Y(0.0f), Z(0.0f), W(1.0f) {}
    quaternion(float x, float y, float z, float w) : X(x), Y(y), Z(z), W(w) {}
    quaternion(const CMatrix4<float> &m)
    {
        const float trace = m[0] + m[5] + m[10];
        if (trace > 0.0f) {
            const float root = sqrtf(trace + 1.0f);
            const float scale = 0.5f / root;
            X = (m[9] - m[6]) * scale;
            Y = (m[2] - m[8]) * scale;
            Z = (m[4] - m[1]) * scale;
            W = 0.5f * root;
        } else if (m[0] > m[5] && m[0] > m[10]) {
            const float root = sqrtf(1.0f + m[0] - m[5] - m[10]);
            const float scale = 0.5f / root;
            X = 0.5f * root;
            Y = (m[1] + m[4]) * scale;
            Z = (m[8] + m[2]) * scale;
            W = (m[9] - m[6]) * scale;
        } else if (m[5] > m[10]) {
            const float root = sqrtf(1.0f + m[5] - m[0] - m[10]);
            const float scale = 0.5f / root;
            X = (m[1] + m[4]) * scale;
            Y = 0.5f * root;
            Z = (m[6] + m[9]) * scale;
            W = (m[2] - m[8]) * scale;
        } else {
            const float root = sqrtf(1.0f + m[10] - m[0] - m[5]);
            const float scale = 0.5f / root;
            X = (m[2] + m[8]) * scale;
            Y = (m[6] + m[9]) * scale;
            Z = 0.5f * root;
            W = (m[4] - m[1]) * scale;
        }
    }
    quaternion &makeInverse()
    {
        X = -X;
        Y = -Y;
        Z = -Z;
        return *this;
    }
    quaternion &normalize()
    {
        const float length = X * X + Y * Y + Z * Z + W * W;
        if (length != 0.0f) {
            const float scale = reciprocal_squareroot(length);
            X *= scale;
            Y *= scale;
            Z *= scale;
            W *= scale;
        }
        return *this;
    }
    quaternion &rotationFromTo(const vector3d<float> &from, const vector3d<float> &to);
    vector3d<float> operator*(const vector3d<float> &vector) const;
    quaternion operator*(const quaternion &other) const
    {
        return quaternion(W * other.X + X * other.W + Y * other.Z - Z * other.Y,
            W * other.Y + Y * other.W + Z * other.X - X * other.Z,
            W * other.Z + Z * other.W + X * other.Y - Y * other.X,
            W * other.W - other.X * X - Y * other.Y - other.Z * Z);
    }

private:
    float X, Y, Z, W;
};

}

namespace scene {
class ISceneNode {
public:
    virtual void serializeAttributes(io::IAttributes *, io::SAttributeReadWriteOptions *) const;
    virtual void deserializeAttributes(io::IAttributes *, io::SAttributeReadWriteOptions *);
    virtual ~ISceneNode();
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
    virtual const core::CMatrix4<float> &getRelativeTransformation() const;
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
    core::vector3d<float> getAbsolutePosition() const;

    unsigned char unknown_004[212];
    ISceneNode *parent;
};
}
}

typedef glitch::core::vector3d<float> vector3df;

class BoundingBox;
class Character;
class LevelObject;
class Rtti;
class Vector3;
class Vehicle;
class b2Body;
namespace Structs {
class GameObjectBasic;
}
namespace glitch {
namespace collada {
class CColladaFactory;
}
namespace video {
class IVideoDriver;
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
    virtual void *getVehicle() const;

    static Player *s_player;
};

class Camera {
public:
    // Scene node that follows the camera's point of interest.
    class LookAt {
    public:
        vector3df getPosition() const;

    private:
        glitch::scene::ISceneNode *node;
    };
};

// Returns the place of the node. For some states of the player the offset of the node turns only around the vertical axis,
// so that the camera does not follow the pitch of the parent node.
vector3df Camera::LookAt::getPosition() const
{
    if (!node)
        return vector3df(0.0f, 0.0f, 0.0f);
    if (node->parent && Player::s_player->getVehicle()) {
        const glitch::core::CMatrix4<float> &transform = node->parent->getRelativeTransformation();
        glitch::core::quaternion rotation;
        rotation = transform;
        rotation.makeInverse();
        rotation.normalize();
        glitch::core::quaternion level;
        level.rotationFromTo(vector3df(transform[0], transform[1], transform[2]),
                             vector3df(transform[0], transform[1], 0.0f));
        vector3df position = node->parent->getAbsolutePosition();
        return position + level * rotation * node->getPosition();
    }
    return node->getAbsolutePosition();
}
