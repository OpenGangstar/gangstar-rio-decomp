// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
void operator delete(void *memory);

namespace glitch {
class IReferenceCounted;
void intrusive_ptr_release(const IReferenceCounted *object);

// Unnamed in the retail symbol table: returns the rest.
extern int atomicSubtract(int *value, int amount);

class IReferenceCounted {
public:
    virtual ~IReferenceCounted() {}
    virtual void onDelete();

    int references;
};
}

namespace boost {
template <class T>
class intrusive_ptr {
public:
    intrusive_ptr() : px(0) {}
    ~intrusive_ptr()
    {
        if (px)
            intrusive_ptr_release(px);
    }
    void reset() { intrusive_ptr().swap(*this); }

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
namespace io {
class IAttributeExchangingObject : public virtual IReferenceCounted {
public:
    virtual void serializeAttributes() const;
    virtual void deserializeAttributes();
    virtual ~IAttributeExchangingObject();
};
}

// The receiver of events. Its name is not known.
class IEventReceiver {
public:
    virtual ~IEventReceiver();
    virtual bool OnEvent();
};

namespace scene {
// The slots that later classes add are counted here. Unknown ones have the name
// of their place in the retail vtable.
class ISceneNodeAnimator : public io::IAttributeExchangingObject, public IEventReceiver {
public:
    virtual ~ISceneNodeAnimator();
    virtual void slot_1c();
    virtual void slot_20();
    virtual void slot_24();
    virtual void slot_28();
    virtual void slot_2c();
    virtual void slot_30();
    virtual bool OnEvent();
    virtual void slot_38();
    virtual void slot_3c();
    virtual void slot_40();
    virtual void slot_44();
    virtual void slot_48();
    virtual void slot_4c();
    virtual void slot_50();
    virtual void slot_54();
    virtual void slot_58();
    virtual void slot_5c();
    virtual void slot_60();
    virtual void slot_64();
    virtual void slot_68();
    virtual void slot_6c();
    virtual void slot_70();
    virtual void slot_74();
    virtual void slot_78();
    virtual void slot_7c();
    virtual void slot_80();
    virtual void slot_84();
    virtual void slot_88();
    virtual void slot_8c();
    virtual void slot_90();
    virtual void slot_94();
    virtual void slot_98();
    virtual void slot_9c();
    virtual void slot_a0();
    virtual void slot_a4();
    virtual void slot_a8();
    virtual void slot_ac();
    virtual void slot_b0();
    virtual void slot_b4();
    virtual void slot_b8();
    virtual void slot_bc();

private:
    int unknown_08[4];
};
}

namespace collada {
class CAnimationTrackWeights : public IReferenceCounted {
};

inline void intrusive_ptr_release(CAnimationTrackWeights *weights)
{
    if (!atomicSubtract(&weights->references, 1)) {
        weights->onDelete();
        delete weights;
    }
}

class ISceneNodeAnimator : public scene::ISceneNodeAnimator {
public:
    virtual ~ISceneNodeAnimator();
};

class CSceneNodeAnimatorBlender : public ISceneNodeAnimator {
public:
    virtual ~CSceneNodeAnimatorBlender();

private:
    int unknown_18[15];
};

class CSceneNodeAnimatorTrackBlender : public CSceneNodeAnimatorBlender {
public:
    virtual ~CSceneNodeAnimatorTrackBlender() {}
    void setTrackWeights(boost::intrusive_ptr<CAnimationTrackWeights> &weights);

private:
    boost::intrusive_ptr<IReferenceCounted> unknown_54;
    boost::intrusive_ptr<IReferenceCounted> unknown_58;
};
}
}

// Four parts for each of three groups.
extern boost::intrusive_ptr<glitch::collada::CAnimationTrackWeights> s_filter[12];

class CustomSceneNodeAnimatorTrackBlender : public glitch::collada::CSceneNodeAnimatorTrackBlender {
public:
    virtual __attribute__((used)) ~CustomSceneNodeAnimatorTrackBlender() {}
    void setFilter(int group, int part);
    static void destroyFilters();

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

// Releases only the first three filters.
void CustomSceneNodeAnimatorTrackBlender::destroyFilters()
{
    for (int i = 0; i < 3; ++i)
        s_filter[i].reset();
}

void CustomSceneNodeAnimatorTrackBlender::setFilter(int group, int part)
{
    setTrackWeights(s_filter[getFilterIndex(group, part)]);
}
