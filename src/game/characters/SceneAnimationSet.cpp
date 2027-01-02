// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
// Adapted from gangstar-mv-decomp src/game/characters/SceneAnimationSet.cpp. Rio stores
// three databases by value, keeps the animation set in a smart pointer and has five blending
// buffers. The names of unnamed virtual functions and of the glitch base classes are
// placeholders; only their number and the resulting layout are known.

void* CustomAlloc(unsigned int size, const char* filename, int line, int category);
void GlitchFree(void* pointer);
void operator delete(void* pointer);
extern "C" void __assert2(const char* file, int line, const char* function, const char* condition);

inline void* operator new(unsigned int size, const char* filename, int line, int category)
{
    return CustomAlloc(size, filename, line, category);
}

#define SCENE_NEW(line) \
    new ("e:\\HRP\\GangstarRio\\project_vs2008/../sources/Game/Gangstar/SceneAnimationSet.cpp", (line), 1)

namespace glitch {
struct SReferenceCount {
    SReferenceCount() : referenceCount(0) {}
    mutable int referenceCount;
};

class IReferenceCounted : public SReferenceCount {
public:
    virtual ~IReferenceCounted() {}
    virtual void onDelete();
};

inline void intrusive_ptr_add_ref(const IReferenceCounted* object)
{
    __sync_add_and_fetch(&object->referenceCount, 1);
}
void intrusive_ptr_release(const IReferenceCounted* object);

namespace memory {
enum E_MEMORY_HINT { EMH_DEFAULT = 0 };
}
namespace core {
template<class T, memory::E_MEMORY_HINT Hint = memory::EMH_DEFAULT> class SAllocator {};
}
} // namespace glitch

namespace boost {
template<class T>
class intrusive_ptr {
public:
    intrusive_ptr() : px(0) {}
    intrusive_ptr(T* p) : px(p)
    {
        if (px)
            intrusive_ptr_add_ref(px);
    }
    intrusive_ptr(const intrusive_ptr& other) : px(other.px)
    {
        if (px)
            intrusive_ptr_add_ref(px);
    }
    ~intrusive_ptr()
    {
        if (px)
            intrusive_ptr_release(px);
    }
    intrusive_ptr& operator=(T* p)
    {
        intrusive_ptr(p).swap(*this);
        return *this;
    }
    void swap(intrusive_ptr& other)
    {
        T* temporary = px;
        px = other.px;
        other.px = temporary;
    }
    T* get() const { return px; }
    T* operator->() const
    {
        px != 0 ? (void)0
                : __assert2("../../lib/glitch/include/boost/smart_ptr/intrusive_ptr.hpp", 166, __PRETTY_FUNCTION__,
                            "px != 0");
        return px;
    }

private:
    T* px;
};
} // namespace boost

namespace std {
template<class T, class Allocator>
class vector {
public:
    vector() : start(0), finish(0), endOfStorage(0) {}
    ~vector()
    {
        if (start)
            GlitchFree(start);
    }

private:
    T* start;
    T* finish;
    T* endOfStorage;
};
} // namespace std

typedef std::vector<unsigned char, glitch::core::SAllocator<unsigned char> > BlendingBuffer;

namespace glitch {
namespace collada {
class CColladaFactory;
class CResFile;

class CColladaDatabase {
public:
    CColladaDatabase() : factory(&DefaultFactory), unknown8(0), unknown12(0), unknown16(0) {}
    CColladaDatabase(const char* file, CColladaFactory* factory = 0);
    CColladaDatabase(const CColladaDatabase& other)
        : file(other.file), factory(other.factory), unknown8(0), unknown12(0), unknown16(0)
    {
    }
    ~CColladaDatabase();

    CColladaDatabase& operator=(const CColladaDatabase& other)
    {
        CColladaDatabase temporary(other);
        temporary.swap(*this);
        return *this;
    }
    void swap(CColladaDatabase& other)
    {
        file.swap(other.file);
        CColladaFactory* oldFactory = factory;
        factory = other.factory;
        other.factory = oldFactory;
    }
    bool isLoaded() const { return file.get() != 0; }

    static CColladaFactory DefaultFactory;

private:
    boost::intrusive_ptr<IReferenceCounted> file;
    CColladaFactory* factory;
    int unknown8;
    int unknown12;
    int unknown16;
};

class CAnimationSet : public IReferenceCounted {
public:
    CAnimationSet();
    virtual ~CAnimationSet();
    virtual void slot3();
    virtual void slot4();
    virtual void slot5();
    virtual void slot6();
    virtual void addAnimationLibrary(const CColladaDatabase& database);
    virtual void slot8();
    virtual void slot9();
    virtual void compile();

private:
    unsigned char unknown8[124];
};

class ISceneNodeAnimator : public virtual IReferenceCounted {
public:
    virtual void slot0(); virtual void slot1(); virtual ~ISceneNodeAnimator();
    virtual void slot4(); virtual void slot5(); virtual void slot6(); virtual void slot7();
    virtual void slot8(); virtual void slot9(); virtual void slot10(); virtual void slot11();
    virtual void slot12(); virtual void slot13(); virtual void slot14(); virtual void slot15();
    virtual void slot16(); virtual void slot17(); virtual void slot18(); virtual void slot19();
    virtual void slot20(); virtual void slot21(); virtual void slot22(); virtual void slot23();
    virtual void slot24(); virtual void slot25(); virtual void slot26(); virtual void slot27();
    virtual void slot28(); virtual void slot29(); virtual void slot30(); virtual void slot31();
    virtual void slot32(); virtual void slot33(); virtual void slot34(); virtual void slot35();
    virtual void slot36(); virtual void slot37(); virtual void slot38(); virtual void slot39();
    virtual void slot40(); virtual void slot41(); virtual void slot42(); virtual void slot43();
    virtual void slot44(); virtual void slot45(); virtual void slot46(); virtual void slot47();
};

class IAnimationCallbackOwner {
public:
    virtual ~IAnimationCallbackOwner();
    virtual void callback();
};

class CSceneNodeAnimatorBase : public ISceneNodeAnimator, public IAnimationCallbackOwner {
public:
    virtual ~CSceneNodeAnimatorBase();
};

class CSceneNodeAnimatorSet : public CSceneNodeAnimatorBase {
public:
    CSceneNodeAnimatorSet(const boost::intrusive_ptr<CAnimationSet>& animationSet);
    virtual ~CSceneNodeAnimatorSet();

private:
    unsigned char unknown8[64];
};

class CSceneNodeAnimatorSnapShot {
public:
    CSceneNodeAnimatorSnapShot(const boost::intrusive_ptr<CAnimationSet>& animationSet);

private:
    unsigned char unknown0[88];
};
} // namespace collada
} // namespace glitch

class CustomSceneNodeAnimatorSet : public glitch::collada::CSceneNodeAnimatorSet {
public:
    CustomSceneNodeAnimatorSet(const boost::intrusive_ptr<glitch::collada::CAnimationSet>& animationSet)
        : glitch::collada::CSceneNodeAnimatorSet(animationSet)
    {
    }
    virtual ~CustomSceneNodeAnimatorSet();
};

class SceneAnimationSet {
public:
    SceneAnimationSet();
    explicit SceneAnimationSet(int database);
    virtual ~SceneAnimationSet();

    void setAnimDataBaseId(int database);
    glitch::collada::CSceneNodeAnimatorSnapShot* createSceneNodeAnimatorSnapShot();
    CustomSceneNodeAnimatorSet* createSceneNodeAnimatorSet();

    static glitch::collada::CColladaDatabase* getColladaDatabase(int index, const char* file);
    static void destroyColladaDatabase();

private:
    boost::intrusive_ptr<glitch::collada::CAnimationSet> animationSet;  // +4
    BlendingBuffer buffers[5];                                          // +8
};

extern glitch::collada::CColladaDatabase s_colladaDatabase[3];

SceneAnimationSet::SceneAnimationSet() {}

SceneAnimationSet::SceneAnimationSet(int database) { setAnimDataBaseId(database); }

SceneAnimationSet::~SceneAnimationSet() {}

glitch::collada::CSceneNodeAnimatorSnapShot* SceneAnimationSet::createSceneNodeAnimatorSnapShot()
{
    return SCENE_NEW(66) glitch::collada::CSceneNodeAnimatorSnapShot(animationSet);
}

CustomSceneNodeAnimatorSet* SceneAnimationSet::createSceneNodeAnimatorSet()
{
    return SCENE_NEW(60) CustomSceneNodeAnimatorSet(animationSet);
}

void SceneAnimationSet::destroyColladaDatabase()
{
    for (int i = 0; i < 3; ++i)
        s_colladaDatabase[i] = glitch::collada::CColladaDatabase();
}

// The out-of-line copy keeps the original body here, which decides the order of the assertion blocks below.
namespace boost {
// Stand-in for uses elsewhere in the retail file: without it SceneAnimationSet::setAnimDataBaseId does not match.
template glitch::collada::CAnimationSet* intrusive_ptr<glitch::collada::CAnimationSet>::operator->() const;
}

void SceneAnimationSet::setAnimDataBaseId(int database)
{
    animationSet = SCENE_NEW(50) glitch::collada::CAnimationSet();
    animationSet->addAnimationLibrary(s_colladaDatabase[database]);
    animationSet->compile();
}
