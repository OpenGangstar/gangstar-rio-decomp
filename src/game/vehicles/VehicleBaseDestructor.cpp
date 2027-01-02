// FLAGS: -O3 -fno-strict-aliasing -fsigned-char -fno-early-inlining
//
// The base destructor of Vehicle. It is apart from VehicleDestructor.cpp because the retail copy comes from a
// file where intrusive_ptr_release for reference counted objects was not inlined. The flag was fitted.

void CustomFree(void *memory, int pool);
// File-local clone at 0xc83ee0 of the library function; the name is invented.
int exchangeAndAdd(int *value, int amount);

template <class T> class GameAllocator {};

namespace std {
template <class T> struct char_traits;
template <class T, class Traits, class Allocator> class basic_string {
public:
    ~basic_string() { rep()->_M_dispose(); }

private:
    struct _Rep {
        void _M_dispose()
        {
            // The comparison as integers gives the operand order of the retail code.
            if (__builtin_expect(reinterpret_cast<unsigned long>(this) != reinterpret_cast<unsigned long>(&_S_empty_rep()), false)) {
                if (exchangeAndAdd(&references, -1) <= 0)
                    CustomFree(this, 0);
            }
        }

        static _Rep &_S_empty_rep() { return *reinterpret_cast<_Rep *>(&_S_empty_rep_storage); }

        T *text() { return reinterpret_cast<T *>(this + 1); }
        unsigned int length;
        unsigned int capacity;
        int references;
        static unsigned int _S_empty_rep_storage[];
    };

    _Rep *rep() const { return reinterpret_cast<_Rep *>(data) - 1; }

    T *data;
};

template <class T, class Allocator> class _Vector_base {
public:
    ~_Vector_base() { _M_deallocate(first, capacityEnd - first); }
    void _M_deallocate(T *elements, unsigned int)
    {
        if (elements)
            CustomFree(elements, 0);
    }

protected:
    T *first;
    T *last;
    T *capacityEnd;
};

template <class T, class Allocator> class vector : protected _Vector_base<T, Allocator> {
public:
    ~vector() { destroy(this->first, this->last); }

private:
    static void destroy(T *element, T *end)
    {
        for (; element != end; ++element)
            element->~T();
    }
};
}

typedef std::basic_string<char, std::char_traits<char>, GameAllocator<char> > GameString;
typedef std::vector<int, GameAllocator<int> > IntVector;  // the element types are unknown

namespace glitch {
// File-local clone at 0x386c78; the name is invented.
int atomicSubtract(int *value, int amount);

class IReferenceCounted {
public:
    virtual ~IReferenceCounted();
    virtual void finalize();
    void drop() const
    {
        if (atomicSubtract(&references, 1) == 0) {
            const_cast<IReferenceCounted *>(this)->finalize();
            delete this;
        }
    }

private:
    mutable int references;
};

void intrusive_ptr_release(const IReferenceCounted *object);

namespace scene {
class ISceneNodeAnimator : virtual public IReferenceCounted {
public:
    virtual ~ISceneNodeAnimator();
};
}

namespace video {
class CMaterial {
public:
    ~CMaterial();
    void removeFromRootSceneNode() const;

    mutable int references;
};

inline void intrusive_ptr_release(const CMaterial *material)
{
    if (material->references == 2)
        material->removeFromRootSceneNode();
    if (atomicSubtract(&material->references, 1) == 0) {
        material->~CMaterial();
        operator delete(const_cast<CMaterial *>(material));
    }
}
}
}

namespace boost {
template <class T> class intrusive_ptr {
public:
    ~intrusive_ptr()
    {
        if (px)
            intrusive_ptr_release(px);
    }

private:
    T *px;
};
}

namespace vox {
class EmitterHandle {
public:
    virtual ~EmitterHandle();

private:
    unsigned char unknown_04[36];
};
}

class CollisionMesh {
public:
    ~CollisionMesh();

private:
    unsigned char unknown_00[60];
};

struct Rtti;
class LevelObject;

class ILevelObject {
public:
    virtual const Rtti *GetRtti() const;
};

class IEventTarget {
public:
    virtual void notify(int event, LevelObject *source);
};

// The slots follow the retail virtual table; most names are unknown.
class LevelObject : public ILevelObject, public IEventTarget {
public:
    virtual void slot_004();
    virtual void slot_008();
    virtual void slot_00c();
    virtual void slot_010();
    virtual void slot_014();
    virtual ~LevelObject();
    virtual void slot_020();
    virtual void slot_024();
    virtual void slot_028();
    virtual void slot_030();
    virtual void slot_034();
    virtual void slot_038();
    virtual void slot_03c();
    virtual void slot_040();
    virtual void slot_044();
    virtual void slot_048();
    virtual void slot_04c();
    virtual void slot_050();
    virtual void slot_054();
    virtual void slot_058();
    virtual void slot_05c();
    virtual void slot_060();
    virtual void slot_064();
    virtual void slot_068();
    virtual void slot_06c();
    virtual void slot_070();
    virtual void slot_074();
    virtual void slot_078();
    virtual void slot_07c();
    virtual void slot_080();
    virtual void slot_084();
    virtual void slot_088();
    virtual void slot_08c();
    virtual void slot_090();
    virtual void slot_094();
    virtual void slot_098();
    virtual void slot_09c();
    virtual void slot_0a0();
    virtual void slot_0a4();
    virtual void slot_0a8();
    virtual void slot_0ac();
    virtual void slot_0b0();
    virtual void slot_0b4();
    virtual void slot_0b8();
    virtual void slot_0bc();
    virtual void slot_0c0();
    virtual void slot_0c4();
    virtual void slot_0c8();
    virtual void slot_0cc();
    virtual void slot_0d0();
    virtual void slot_0d4();
    virtual void slot_0d8();
    virtual void slot_0dc();
    virtual void slot_0e0();
    virtual void slot_0e4();
    virtual void slot_0e8();
    virtual void slot_0ec();
    virtual void slot_0f0();
    virtual void slot_0f4();
    virtual void slot_0f8();
    virtual void slot_0fc();
    virtual void slot_100();
    virtual void slot_104();
    virtual void slot_108();
    virtual void slot_10c();
    virtual void slot_110();
    virtual void slot_114();
    virtual void slot_118();
    virtual void slot_11c();
    virtual void slot_120();
    virtual void slot_124();
    virtual void slot_128();
    virtual void slot_12c();
    virtual void slot_130();
    virtual void slot_134();
    virtual void slot_138();
    virtual void slot_13c();
    virtual void slot_140();
    virtual void slot_144();
    virtual void slot_148();
    virtual void slot_14c();
    virtual void slot_150();
    virtual void slot_154();
    virtual void slot_158();
    virtual void slot_15c();
    virtual void slot_160();
    virtual void slot_164();
    virtual void slot_168();
    virtual void slot_16c();
    virtual void slot_170();
    virtual void slot_174();
    virtual void slot_178();
    virtual void slot_17c();
    virtual void slot_180();
    virtual void slot_184();
    virtual void slot_188();
    virtual void slot_18c();
    virtual void slot_190();
    virtual void slot_194();
    virtual void slot_198();
    virtual void slot_19c();
    virtual void slot_1a0();
    virtual void slot_1a4();
    virtual void slot_1a8();
    virtual void slot_1ac();
    virtual void slot_1b0();
    virtual void slot_1b4();
    virtual void slot_1b8();
    virtual void slot_1bc();
    virtual void slot_1c0();
    virtual void slot_1c4();
    virtual void slot_1c8();
    virtual void slot_1cc();
    virtual void slot_1d0();

private:
    unsigned char unknown_08[100];
};

// Only the members that the destructor releases have their types here.
class Vehicle : public LevelObject {
public:
    __attribute__((noinline)) virtual ~Vehicle() {}
    virtual const Rtti *GetRtti() const;

private:
    std::vector<boost::intrusive_ptr<glitch::video::CMaterial>, GameAllocator<boost::intrusive_ptr<glitch::video::CMaterial> > > materials;
    IntVector unknown_078;
    unsigned char unknown_084_[28];
    CollisionMesh collisionMesh;
    unsigned char unknown_0dc_[228];
    vox::EmitterHandle unknown_1c0;
    unsigned char unknown_1e8_[156];
    IntVector unknown_284;
    unsigned char unknown_290_[288];
    GameString unknown_3b0;
    GameString unknown_3b4;
    vox::EmitterHandle unknown_3b8;
    vox::EmitterHandle unknown_3e0;
    vox::EmitterHandle unknown_408;
    vox::EmitterHandle unknown_430;
    unsigned char unknown_458_[12];
    GameString smallImpactSound;
    GameString mediumImpactSound;
    GameString hardImpactSound;
    unsigned char unknown_470_[44];
    IntVector unknown_49c;
    IntVector unknown_4a8;
    IntVector unknown_4b4;
    IntVector unknown_4c0;
    IntVector unknown_4cc;
    IntVector unknown_4d8;
    unsigned char unknown_4e4_[276];
    vox::EmitterHandle turretHandle;
    vox::EmitterHandle unknown_620;
    vox::EmitterHandle unknown_648;
    vox::EmitterHandle unknown_670;
    unsigned char unknown_698_[24];
    boost::intrusive_ptr<glitch::scene::ISceneNodeAnimator> explosionAnimator;
    unsigned char unknown_6b4_[56];
    IntVector unknown_6ec;
    unsigned char unknown_6f8_[160];
    vox::EmitterHandle unknown_798;
};

namespace {
// Stands for the classes derived from Vehicle: only a derived destructor calls the base destructor.
class DerivedVehicle : public Vehicle {
public:
    DerivedVehicle();
    virtual const Rtti *GetRtti() const;
    // Stand-in for users elsewhere in the retail file: without used GCC does not emit this function.
    __attribute__((used)) virtual ~DerivedVehicle();
};

DerivedVehicle::~DerivedVehicle() {}
}
