// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
// CustomSceneNodeAnimatorTrackBlender::createFilter. It is apart from the other functions of
// the class because retail releases the track weights through the function for all counted
// objects here and in line there.
typedef unsigned int size_t;

extern "C" {
char *strstr(const char *text, const char *part);
void __assert2(const char *file, int line, const char *function, const char *expression);
}

void *operator new(size_t size, int unknown_4, int unknown_8, const char *file, int line);
inline void operator delete(void *, int, int, const char *, int) {}

template <class T> class GameAllocator {};

namespace std {
template <class T, class Allocator> class vector {
public:
    size_t size() const { return last - first; }
    const T &operator[](size_t index) const { return first[index]; }

private:
    T *first;
    T *last;
    T *capacityEnd;
};
}

namespace glitch {
class IReferenceCounted;
void intrusive_ptr_release(const IReferenceCounted *object);

// Unnamed in the retail symbol table: returns the sum.
extern int atomicAdd(int *value, int amount);

class ReferenceCounter {
public:
    mutable int references;
};

class Counted {
public:
    virtual ~Counted() {}
};

class IReferenceCounted : public Counted, public ReferenceCounter {
public:
    virtual ~IReferenceCounted() {}
    virtual void onDelete();

};

inline void raise(const ReferenceCounter &counter) { atomicAdd(&counter.references, 1); }
template <class T> inline void intrusive_ptr_add_ref(const T *object) { raise(*object); }
}

namespace boost {
template <class T> class intrusive_ptr {
public:
    intrusive_ptr() : px(0) {}
    intrusive_ptr(T *object) : px(object)
    {
        if (px)
            intrusive_ptr_add_ref(px);
    }
    intrusive_ptr(const intrusive_ptr &other) : px(other.px)
    {
        if (px)
            intrusive_ptr_add_ref(px);
    }
    ~intrusive_ptr()
    {
        if (px)
            intrusive_ptr_release(px);
    }
    intrusive_ptr &operator=(const intrusive_ptr &other)
    {
        intrusive_ptr(other).swap(*this);
        return *this;
    }

    T *get() const { return px; }
    T *operator->() const
    {
        px != 0 ? (void)0
                : __assert2("../../lib/glitch/include/boost/smart_ptr/intrusive_ptr.hpp", 166, __PRETTY_FUNCTION__, "px != 0");
        return px;
    }

private:
    void swap(intrusive_ptr &other)
    {
        T *const object = px;
        px = other.px;
        other.px = object;
    }

    T *px;
};
}

namespace glitch {
// An object that other objects can watch without a count of their own.
class IWeakReferenced {
public:
    virtual ~IWeakReferenced();
};

class IWeakReference : public IReferenceCounted {
public:
    IWeakReferenced *object;
};

namespace collada {
struct SChannel {
    int unknown_00;
    const char *name;
};

class CAnimationSet : public IReferenceCounted {
public:
    virtual void slot_0c();
    virtual const SChannel *getChannel(int index) const; // name inferred

    int getChannelCount() const { return channelCount; }

private:
    unsigned char unknown_08[28];
    int channelCount; // +0x24, name inferred
};

// The base of the scene node animators in retail has other bases too; only the place of the
// counted object and of one slot matter here.
class ISceneNodeAnimator : public virtual IReferenceCounted {
public:
    virtual void slot_00();
    virtual void slot_04();
    virtual void slot_08();
    virtual void slot_0c();
    virtual void slot_10();
    virtual void slot_14();
    virtual void slot_18();
    virtual void slot_1c();
    virtual void slot_20();
    virtual void slot_24();
    virtual void slot_28();
    virtual void slot_2c();
    virtual void slot_30();
    virtual void slot_34();
    virtual void slot_38();
    virtual void slot_3c();
    virtual void slot_40();
    virtual void slot_44();
    virtual void slot_48();
    virtual void slot_4c();
    virtual void slot_50();
    virtual const boost::intrusive_ptr<CAnimationSet> &getAnimationSet() const; // +0x54, name inferred
};

class CAnimationTreeCookie : public IReferenceCounted, public IWeakReferenced {
};

class CAnimationTrackWeights : public IReferenceCounted {
public:
    CAnimationTrackWeights(const boost::intrusive_ptr<ISceneNodeAnimator> &animator);

    void setWeight(float weight);
    void setWeight(int channel, float weight);
    boost::intrusive_ptr<CAnimationTreeCookie> getTreeCookie() const // name inferred
    {
        return static_cast<CAnimationTreeCookie *>(treeCookie->object);
    }

private:
    int unknown_08[3];
    boost::intrusive_ptr<IWeakReference> treeCookie; // +0x14
    int unknown_18[3];
};
}
}

// Four parts for each of three groups.
extern boost::intrusive_ptr<glitch::collada::CAnimationTrackWeights> s_filter[12];
extern boost::intrusive_ptr<glitch::collada::CAnimationTreeCookie> s_treeCookies[12];

class CustomSceneNodeAnimatorTrackBlender {
public:
    typedef std::vector<const char *, GameAllocator<const char *> > NameList;

    static void createFilter(glitch::collada::ISceneNodeAnimator *animator, int group, const NameList &names, int part);

private:
    static int getFilterIndex(int group, int part)
    {
        int index = 0;
        switch (part) {
        case 1:
            index = 0;
            break;
        case 2:
            index = 1;
            break;
        case 4:
            index = 2;
            break;
        case 8:
            index = 3;
            break;
        }
        return group * 4 + index;
    }
};

// 0x46db88: 1248 bytes like retail. The last two checks of a null pointer are placed in the other
// order, and the stack
// slots differ: retail keeps channelCount at sp+8, index at sp+12, the check's strings at sp+16 to
// sp+24 and the address of s_filter at sp+28; GCC uses sp+12, sp+8, sp+20 to sp+28 and sp+16.
// Tried: other loops, other forms of the check, other forms of the index.
// Round 12: six attempts (about 250 variants), no gain. The slots follow the estimated frequencies. GCC gives the path
// behind the early return 21.6 percent (89 of 412), from the predictors for an early return and for a pointer. The
// order of retail needs 32 percent or more; the early return alone gives 39. So the test of s_filter is probably a bool
// that is expanded late. Small helpers, also with the attribute used or an explicit instance, are still expanded early;
// one that returns true and false in two statements adds three instructions.
// Makes the filter that lets only the channels with one of the names in their own name through.
void CustomSceneNodeAnimatorTrackBlender::createFilter(glitch::collada::ISceneNodeAnimator *animator, int group,
                                                       const NameList &names, int part)
{
    const int index = getFilterIndex(group, part);
    if (s_filter[index].get())
        return;

    boost::intrusive_ptr<glitch::collada::CAnimationTrackWeights> weights(
        new (0, 0, "e:\\HRP\\GangstarRio\\project_vs2008/../sources/Game/GLitchExtensions/CustomSceneNodeAnimator.cpp", 66)
            glitch::collada::CAnimationTrackWeights(animator));
    weights->setWeight(0.0f);
    const int channelCount = animator->getAnimationSet()->getChannelCount();
    for (int channel = 0; channel < channelCount; ++channel) {
        for (int i = 0; i < names.size(); ++i) {
            if (strstr(animator->getAnimationSet()->getChannel(channel)->name, names[i]))
                weights->setWeight(channel, 1.0f);
        }
    }
    s_filter[index] = weights;
    s_treeCookies[index] = weights->getTreeCookie();
}
