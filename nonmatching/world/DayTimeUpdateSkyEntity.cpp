// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
//
// Unfinished: DayTime::UpdateSkyEntity (0x5d26cc, 3268 bytes) has the retail size and
// differs in 21 of 817 words. Every difference is the same swap: retail keeps
// position.Y in s12 and position.Z in s13, and this source does the reverse, in the
// normalisation at the start, in the copy to MyBillboard::direction and in the sum
// with the camera position. The order of the vector operators, separate or combined
// normalisation, and the usual flags do not change it.
// The three values live in pseudo registers that the RTL pass gcse makes for the partly redundant loads of position.
// It numbers them in the order of its hash table, and the register allocator takes them in that order: first s14, then
// s13, then s12. Here X, Y and Z fall into buckets 0, 4 and 8 of 213. Retail's registers fit the order Z, X, Y, if X
// is preferred for s14. With the hash value 8520 of X, computed from the buckets of two table sizes, only a table
// of 203 buckets gives that order between 195 and 233. The table has a quarter as many buckets as the function has
// instructions at that point, so retail had about 40 fewer there, which later passes even out.
// Attempts in round 5: 1, a search of 32 forms. Compound or reversed addition of the camera position, a reference for the
// camera position, the product chained to normalize() and a constant sight either change nothing or are worse.
// Attempts in round 6: 2, searches of 32 forms of the vector operators and 16 of the statements and smart pointer. The
// table keeps 211 to 221 buckets in all of them; no form with fewer instructions keeps the size.
// Attempts in round 8: 1, 24 forms of the release, the vector operators, the scale, the camera position and the lens
// flare statements. GCC counts 844 instructions at gcse here. Retail needs 808 to 815 by the calculation above. All
// forms of the release keep 844; a helper for the lens flares gives 762, but it changes the whole function.
extern "C" void __assert2(const char *file, int line, const char *function, const char *expression);
extern "C" float sqrtf(float value);

namespace glitch {

class ReferenceCounter {
public:
    void grab() const { __sync_add_and_fetch(&references, 1); }

protected:
    mutable int references;
};

class IReferenceCounted : public ReferenceCounter {
public:
    virtual ~IReferenceCounted();
    virtual void onDelete();

    void drop() const
    {
        if (__sync_sub_and_fetch(&references, 1) == 0) {
            const_cast<IReferenceCounted *>(this)->onDelete();
            delete this;
        }
    }
};

inline void intrusive_ptr_add_ref(const ReferenceCounter *object) { object->grab(); }
inline void intrusive_ptr_release(const IReferenceCounted *object) { object->drop(); }

namespace core {

template <class T>
class vector3d {
public:
    vector3d() : X(0), Y(0), Z(0) {}
    vector3d(T x, T y, T z) : X(x), Y(y), Z(z) {}
    vector3d(const vector3d &other) : X(other.X), Y(other.Y), Z(other.Z) {}

    vector3d &operator=(const vector3d &other)
    {
        X = other.X;
        Y = other.Y;
        Z = other.Z;
        return *this;
    }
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
    vector3d operator-(const vector3d &other) const
    {
        vector3d result(*this);
        result -= other;
        return result;
    }
    vector3d &operator-=(const vector3d &other)
    {
        X -= other.X;
        Y -= other.Y;
        Z -= other.Z;
        return *this;
    }
    vector3d operator*(const T factor) const
    {
        vector3d result(*this);
        result *= factor;
        return result;
    }
    vector3d &operator*=(const T factor)
    {
        X *= factor;
        Y *= factor;
        Z *= factor;
        return *this;
    }
    T getLengthSQ() const { return X * X + Y * Y + Z * Z; }
    vector3d &normalize()
    {
        const T length = getLengthSQ();
        if (length != 0)
            return *this *= T(1) / sqrtf(length);
        return *this;
    }

    T X;
    T Y;
    T Z;
};

template <class T>
class dimension2d {
public:
    dimension2d &operator*=(const T factor)
    {
        Width *= factor;
        Height *= factor;
        return *this;
    }
    dimension2d operator*(const T factor) const
    {
        dimension2d result(*this);
        result *= factor;
        return result;
    }

    T Width;
    T Height;
};

}

}

namespace boost {

template <class T>
class intrusive_ptr {
public:
    intrusive_ptr() : px(0) {}
    // Retail inlines this constructor on the unlikely paths too.
    __attribute__((always_inline)) intrusive_ptr(T *pointer) : px(pointer)
    {
        if (px != 0)
            intrusive_ptr_add_ref(px);
    }
    template <class U>
    intrusive_ptr(const intrusive_ptr<U> &other) : px(other.get())
    {
        if (px != 0)
            intrusive_ptr_add_ref(px);
    }
    intrusive_ptr(const intrusive_ptr &other) : px(other.px)
    {
        if (px != 0)
            intrusive_ptr_add_ref(px);
    }
    ~intrusive_ptr()
    {
        if (px != 0)
            intrusive_ptr_release(px);
    }
    intrusive_ptr &operator=(const intrusive_ptr &other)
    {
        intrusive_ptr(other).swap(*this);
        return *this;
    }
    intrusive_ptr &operator=(T *pointer)
    {
        intrusive_ptr(pointer).swap(*this);
        return *this;
    }
    T *operator->() const
    {
        if (!(px != 0))
            __assert2("../../lib/glitch/include/boost/smart_ptr/intrusive_ptr.hpp", 166, __PRETTY_FUNCTION__, "px != 0");
        return px;
    }
    T *get() const { return px; }
    typedef T *intrusive_ptr::*unspecified_bool_type;
    operator unspecified_bool_type() const { return px == 0 ? 0 : &intrusive_ptr::px; }
    void swap(intrusive_ptr &other)
    {
        T *previous = px;
        px = other.px;
        other.px = previous;
    }

private:
    T *px;
};

}

namespace glitch {
namespace scene {

typedef core::vector3d<float> vector3df;

// Partial layout.
class ISceneNode : public virtual IReferenceCounted {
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
    virtual void unknown_40();
    virtual void unknown_44();
    virtual void unknown_48();
    virtual void unknown_4c();
    virtual void unknown_50();
    virtual void unknown_54();
    virtual void unknown_58();
    virtual void unknown_5c();
    virtual void unknown_60();
    virtual void unknown_64();
    virtual void unknown_68();
    virtual void unknown_6c();
    virtual void addChild(const boost::intrusive_ptr<ISceneNode> &child);
    virtual bool removeChild(const boost::intrusive_ptr<ISceneNode> &child);
    virtual void removeAll();
    virtual void remove();
    virtual void unknown_80();
    virtual void unknown_84();
    virtual void unknown_88();
    virtual void unknown_8c();
    virtual void unknown_90();
    virtual const vector3df &getScale() const;
    virtual void unknown_98();
    virtual void unknown_9c();
    virtual void unknown_a0();
    virtual const vector3df &getPosition() const;
    virtual void setPosition(const vector3df &position);
    virtual void unknown_ac();
    virtual void unknown_b0();
    virtual void unknown_b4();
    virtual void unknown_b8();
    virtual void unknown_bc();
    virtual void unknown_c0();
    virtual void unknown_c4();
    virtual void unknown_c8();
    virtual void unknown_cc();
    virtual void unknown_d0();
    virtual void unknown_d4();
    virtual void unknown_d8();
    virtual void unknown_dc();
    virtual void unknown_e0();
    virtual void unknown_e4();
    virtual void unknown_e8();
    virtual void unknown_ec();
    virtual void unknown_f0();

    vector3df getAbsolutePosition() const;
    boost::intrusive_ptr<ISceneNode> getSceneNodeFromUID(const char *uid);
    ISceneNode *getParent() const { return parent; }

private:
    unsigned char unknown_004[0xd4];
    ISceneNode *parent;
};

class ICameraSceneNode : public ISceneNode {
public:
    
    virtual void unknown_fc();
    virtual void unknown_100();
    virtual const vector3df &getTarget() const;
};

// Partial layout.
class CSceneManager {
public:
    const boost::intrusive_ptr<ICameraSceneNode> &getActiveCamera() const { return camera; }

private:
    unsigned char unknown_00[0xd8];
    boost::intrusive_ptr<ICameraSceneNode> camera;
};

class IBillboard {
public:
    virtual ~IBillboard();
    virtual void setSize(const core::dimension2d<float> &size);
};

class CBillboardSceneNode : public IBillboard, public ISceneNode {
private:
    unsigned char unknown_0e0[0x1c8 - 0xe0];
};

}
}

namespace boost {

// Retail calls the shared copy of this operator.
template <>
glitch::scene::CBillboardSceneNode *intrusive_ptr<glitch::scene::CBillboardSceneNode>::operator->() const;

}

// Partial layout.
class MyBillboard : public glitch::scene::CBillboardSceneNode {
public:
    glitch::core::dimension2d<float> size;       // +0x1c8
    glitch::scene::vector3df direction;          // +0x1d0
};

class CameraManager {
public:
    static CameraManager *getInstance();
    bool isActiveCamera(int type) const;
    glitch::scene::ICameraSceneNode *getCamera() const;
};

class World {
public:
    static World sWorld;
    glitch::scene::ISceneNode *GetObjectRoot();
};

// Partial layout.
class DayTime {
public:
    void UpdateSkyEntity(glitch::scene::CSceneManager *manager, MyBillboard *billboard,
                         glitch::scene::ISceneNode *node,
                         const boost::intrusive_ptr<glitch::scene::CBillboardSceneNode> &glow,
                         glitch::scene::ISceneNode *lens_flare);

private:
    unsigned char unknown_000[0xac];
    float flare_distances[4]; // +0xac, of the nodes 05, 04, 03 and 02
};

// Moves the sun or the moon, its glow and its lens flare along with the camera.
void DayTime::UpdateSkyEntity(glitch::scene::CSceneManager *manager, MyBillboard *billboard,
                              glitch::scene::ISceneNode *node,
                              const boost::intrusive_ptr<glitch::scene::CBillboardSceneNode> &glow,
                              glitch::scene::ISceneNode *lens_flare)
{
    typedef glitch::scene::vector3df vector3df;
    const int DEBUG_CAMERA = 6; // Uncertain name.

    if (!node || !node->getParent())
        return;

    vector3df position = node->getParent()->getAbsolutePosition();
    const float scale = node->getParent()->getScale().X;
    position.normalize();
    position *= 1000.0f;

    glitch::scene::ICameraSceneNode *camera = manager->getActiveCamera().get();
    if (glow) {
        if (CameraManager::getInstance()->isActiveCamera(DEBUG_CAMERA)) {
            if (glow->getParent() != World::sWorld.GetObjectRoot())
                World::sWorld.GetObjectRoot()->addChild(glow.get());
        } else {
            if (camera != glow->getParent()) {
                glow->remove();
                camera->addChild(glow.get());
            }
            glow->setPosition(position);
        }
    }

    const vector3df eye = manager->getActiveCamera()->getAbsolutePosition();
    if (billboard)
        billboard->direction = position;
    position = position + eye;
    if (billboard) {
        billboard->setPosition(position);
        billboard->setSize(billboard->size * scale);
    }

    if (!lens_flare)
        return;
    if (CameraManager::getInstance()->isActiveCamera(DEBUG_CAMERA)) {
        if (lens_flare->getParent() != World::sWorld.GetObjectRoot()) {
            lens_flare->remove();
            World::sWorld.GetObjectRoot()->addChild(lens_flare);
        }
        glow->setPosition(billboard->getAbsolutePosition());
        vector3df view = (CameraManager::getInstance()->getCamera()->getTarget()
                                - CameraManager::getInstance()->getCamera()->getAbsolutePosition()).normalize();
        view *= 1500.0f;
        lens_flare->setPosition(camera->getAbsolutePosition() + view);
        const vector3df direction =
            (billboard->getAbsolutePosition() - (camera->getAbsolutePosition() + view)).normalize();
        lens_flare->getSceneNodeFromUID("lens_flare_05-node")->setPosition(direction + direction * flare_distances[0]);
        lens_flare->getSceneNodeFromUID("lens_flare_04-node")->setPosition(direction + direction * flare_distances[1]);
        lens_flare->getSceneNodeFromUID("lens_flare_03-node")->setPosition(direction + direction * flare_distances[2]);
        lens_flare->getSceneNodeFromUID("lens_flare_02-node")->setPosition(direction + direction * flare_distances[3]);
    } else {
        if (camera != lens_flare->getParent()) {
            lens_flare->remove();
            camera->addChild(lens_flare);
        }
        const vector3df view = (camera->getTarget() - camera->getPosition()).normalize() * 1000.0f;
        lens_flare->setPosition(view);
        vector3df sight = billboard->getPosition() - camera->getTarget();
        sight.normalize();
        lens_flare->getSceneNodeFromUID("lens_flare_05-node")->setPosition(sight + sight * flare_distances[0]);
        lens_flare->getSceneNodeFromUID("lens_flare_04-node")->setPosition(sight + sight * flare_distances[1]);
        lens_flare->getSceneNodeFromUID("lens_flare_03-node")->setPosition(sight + sight * flare_distances[2]);
        lens_flare->getSceneNodeFromUID("lens_flare_02-node")->setPosition(sight + sight * flare_distances[3]);
    }
}
