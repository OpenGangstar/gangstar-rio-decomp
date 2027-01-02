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
class IAttributes;
struct SAttributeReadWriteOptions;

class IAttributeExchangingObject : public virtual IReferenceCounted {
public:
    virtual void serializeAttributes(IAttributes *out, SAttributeReadWriteOptions *options) const;
    virtual void deserializeAttributes(IAttributes *in, SAttributeReadWriteOptions *options);
    virtual ~IAttributeExchangingObject();
};
}
}

#include "CSceneNodeAnimator.h"

namespace glitch {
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

class CSceneNodeAnimatorTrackBlender : public CSceneNodeAnimatorBlender {
public:
    virtual ~CSceneNodeAnimatorTrackBlender() {}
    using CSceneNodeAnimatorBlender::applyAnimationValues;
    using CSceneNodeAnimatorBlender::computeAnimationValues;
    virtual void onBindEx(scene::ISceneNode *node, boost::intrusive_ptr<CAnimationTreeCookie> &cookie);
    virtual void onUnbindEx(CRootSceneNode *root, boost::intrusive_ptr<CAnimationTreeCookie> &cookie);
    virtual void computeAnimationValues(float time, boost::intrusive_ptr<CAnimationTreeCookie> &cookie, void *output,
                                        int first, int last);
    virtual void applyAnimationValues(float time, boost::intrusive_ptr<CAnimationTreeCookie> &cookie);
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
