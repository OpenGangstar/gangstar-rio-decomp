// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
// MoveBip01Position, a callback for the root bone of an animation.
// Z is assigned a second time after the sums, as in retail: GCC drops that store, but keeps the register of Z occupied.
// Virtual functions carry the names and parameters of retail's vtables. Return types are not part of those names: they
// are inferred, and void may also stand for an unknown one.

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
class quaternion;
template <class T, glitch::memory::E_MEMORY_HINT Hint> class SAllocator;
template <class T> class CMatrix4;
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
struct vector3d {
    vector3d() {}
    vector3d(const vector3d &other) : X(other.X), Y(other.Y), Z(other.Z) {}
    vector3d &operator=(const vector3d &other) { X = other.X; Y = other.Y; Z = other.Z; return *this; }
    float X;
    float Y;
    float Z;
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
    virtual const core::CMatrix4<float> &getAbsoluteTransformation() const;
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
    virtual void slot_98();
    virtual const core::quaternion &getRotation() const;
    virtual void setRotation(const core::quaternion &rotation);
    virtual const core::vector3d &getPosition() const;
    virtual void setPosition(const core::vector3d &position);
};
}

namespace collada {
class CAnimationTrackEx;

namespace animation_track {
struct CApplicatorInfo;
}

struct SAnimationTrackHandlingType {
    int unknown_00;
};
}

}
// Moves a node horizontally by the animated translation; the height is taken from the animation alone. The names of the last three parameters are inferred.
void MoveBip01Position(const glitch::collada::CAnimationTrackEx *, void *target,
                       glitch::collada::animation_track::CApplicatorInfo *,
                       glitch::collada::SAnimationTrackHandlingType, void *value, void *)
{
    glitch::scene::ISceneNode *node = static_cast<glitch::scene::ISceneNode *>(target);
    const glitch::core::vector3d &translation = *static_cast<const glitch::core::vector3d *>(value);
    const glitch::core::vector3d &current = node->getPosition();
    glitch::core::vector3d position(translation);
    position.X = translation.X + current.X;
    position.Y = translation.Y + current.Y;
    position.Z = translation.Z;
    node->setPosition(position);
}
