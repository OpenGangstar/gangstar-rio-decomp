// FLAGS: -O3 -fno-strict-aliasing -fsigned-char -fno-caller-saves
// -fno-caller-saves is fitted, a stand-in for a source form that is not known.
// SceneAnimationSet::getColladaDatabase is separate from the rest of the class: without -fno-caller-saves GCC exchanges
// two registers in it. The flag is a matching aid; what differed in the original unit is unknown.
//
// Adapted from gangstar-mv-decomp src/game/characters/SceneAnimationSet.cpp. Rio stores
// three databases by value, keeps the animation set in a smart pointer and has five blending
// buffers. The names of unnamed virtual functions and of the glitch base classes are
// placeholders; only their number and the resulting layout are known.
// Virtual functions carry the names and parameters of retail's vtables. Return types are not part of those names: they
// are inferred, and void may also stand for an unknown one.
// ISceneNodeAnimator also holds slots that retail adds in the derived classes.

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

namespace glf {
class CoreEvent;
}
namespace glitch {
namespace collada {
class CAnimationTreeCookie;
class CRootSceneNode;
class SChannel;
}
namespace collada {
namespace animation_track {
class CApplicatorInfo;
}
}
namespace io {
class IAttributes;
class SAttributeReadWriteOptions;
}
namespace scene {
class ISceneNode;
class ITimelineController;
}
}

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
    virtual void getAnimationTrack(int) const;
    virtual void getAnimationTrackEx(int);
    virtual void addAnimationLibrary(const char *);
    virtual void addAnimationLibrary(const CColladaDatabase &);
    virtual void remAnimationLibrary(CColladaDatabase &);
    virtual void remAnimationLibrary(int);
    virtual void compile();

private:
    unsigned char unknown8[124];
};

class ISceneNodeAnimator : public virtual IReferenceCounted {
public:
    virtual void serializeAttributes(io::IAttributes *, io::SAttributeReadWriteOptions *) const;
    virtual void deserializeAttributes(io::IAttributes *, io::SAttributeReadWriteOptions *);
    virtual ~ISceneNodeAnimator();
    virtual void animateNode(scene::ISceneNode *, float);
    virtual void animateNode(scene::ISceneNode *, int);
    virtual void updateTime(float);
    virtual void updateTime(int);
    virtual void clone() const;
    virtual void isEventReceiverEnabled() const;
    virtual bool OnEvent(const glf::CoreEvent &event);
    virtual void onBind(scene::ISceneNode *);
    virtual void onUnbind(scene::ISceneNode *);
    virtual void setAnimationClip(int);
    virtual void setAnimationClip(const char *);
    virtual void getAnimationClipIndex(const char *);
    virtual void setTimelineCtrl(const boost::intrusive_ptr<scene::ITimelineController> &);
    virtual const boost::intrusive_ptr<scene::ITimelineController> &getTimelineCtrl() const;
    virtual void getLength() const;
    virtual void computeAnimationValues(unsigned int);
    virtual void applyAnimationValues(unsigned int);
    virtual void getAnimationSet();
    virtual void onBindEx(scene::ISceneNode *, boost::intrusive_ptr<CAnimationTreeCookie> &);
    virtual void onUnbindEx(CRootSceneNode *, boost::intrusive_ptr<CAnimationTreeCookie> &);
    virtual void animateEx(float, boost::intrusive_ptr<CAnimationTreeCookie> &);
    virtual void computeAnimationValues(float time, boost::intrusive_ptr<CAnimationTreeCookie> &cookie, void *output,
                                        int first, int last);
    virtual void getMaxStackedAnimator() const;
    virtual void applyAnimationValues(float, boost::intrusive_ptr<CAnimationTreeCookie> &);
    virtual void getTargetCount() const;
    virtual void getTargetID(int) const;
    virtual void getTrackType(int) const;
    virtual void getAnimationValue(int, float, void *);
    virtual void getAnimationTrackEx(int);
    virtual void hasCompatibleTarget(const SChannel &);
    virtual void setCompatibleTarget(const SChannel &, void *);
    virtual void setTarget(const char *, void *);
    virtual void setTarget(int, void *, const animation_track::CApplicatorInfo *);
    virtual void getBindURI(int);
    virtual void getTargetSize(int);
    virtual void getTargetsSize();
    virtual void getAnimationValue(int, int, void *);
    virtual void isTrackEnabled(int);
    virtual void onUnbindAll();
    virtual void setCurrentAnimation(int index);
    virtual void getAnimationCount() const;
    virtual void getAnimationValues(float time, float unknown, boost::intrusive_ptr<CAnimationTreeCookie> &cookie,
                                    void *output, int first, int last);
    virtual void computeAnimationValues(unsigned int time, boost::intrusive_ptr<CAnimationTreeCookie> &cookie,
                                        void *output, int first, int last);
    virtual void applyAnimationValues(unsigned int, boost::intrusive_ptr<CAnimationTreeCookie> &);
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

glitch::collada::CColladaDatabase* SceneAnimationSet::getColladaDatabase(int index, const char* file)
{
    if (!s_colladaDatabase[index].isLoaded())
        s_colladaDatabase[index] = glitch::collada::CColladaDatabase(file);
    return &s_colladaDatabase[index];
}
