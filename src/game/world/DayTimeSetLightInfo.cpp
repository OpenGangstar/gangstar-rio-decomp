// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
#define GAME_VECTOR_GROWTH
#include "../core/LibraryContainers.h"

extern "C" void __assert2(const char *file, int line, const char *function, const char *expression);
extern "C" char *strstr(const char *text, const char *part);

void *GlitchAlloc(size_t size, int hint);
void GlitchFree(void *memory);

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

namespace memory {

enum E_MEMORY_HINT { EMH_DEFAULT };

}

namespace core {

template <class T, memory::E_MEMORY_HINT Hint>
class SAllocator {
public:
    size_t max_size() const { return size_t(-1) / sizeof(T); }
    T *allocate(size_t count) { return static_cast<T *>(GlitchAlloc(count * sizeof(T), Hint)); }
    void deallocate(T *memory, size_t) { GlitchFree(memory); }
    void construct(T *place, const T &value) { ::new (place) T(value); }
    void destroy(T *object) { object->~T(); }
};

}

namespace video {

enum E_LIGHT_TYPE { ELT_POINT, ELT_SPOT, ELT_DIRECTIONAL, ELT_AMBIENT }; // Uncertain names.

// Partial layout.
class CLight {
public:
    unsigned short getType() const { return type; }

private:
    unsigned char unknown_00[100];
    unsigned short type;
};

}

}

namespace boost {

template <class T>
class intrusive_ptr {
public:
    intrusive_ptr() : px(0) {}
    intrusive_ptr(T *pointer) : px(pointer)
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
    T *operator->() const
    {
        if (!(px != 0))
            __assert2("../../lib/glitch/include/boost/smart_ptr/intrusive_ptr.hpp", 166, __PRETTY_FUNCTION__, "px != 0");
        return px;
    }
    T *get() const { return px; }

private:
    T *px;
};

}

namespace glitch {
namespace scene {

enum E_SCENE_NODE_TYPE { ESNT_LIGHT = 0x7468676c }; // "lght"

class ISceneNode;
typedef std::vector<boost::intrusive_ptr<ISceneNode>,
                    core::SAllocator<boost::intrusive_ptr<ISceneNode>, memory::EMH_DEFAULT> > NodeList;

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
    virtual const char *getName() const;
    virtual void unknown_3c();
    virtual void unknown_40();
    virtual void unknown_44();
    virtual void unknown_48();
    virtual void unknown_4c();
    virtual void unknown_50();
    virtual void setVisible(bool visible);
    virtual void unknown_58();
    virtual void unknown_5c();
    virtual void unknown_60();
    virtual void unknown_64();
    virtual void unknown_68();
    virtual void unknown_6c();
    virtual void addChild(const boost::intrusive_ptr<ISceneNode> &child);

    void getSceneNodesFromType(E_SCENE_NODE_TYPE type, NodeList &nodes);
    boost::intrusive_ptr<ISceneNode> getSceneNodeFromUID(const char *uid);
    ISceneNode *getParent() const { return parent; }

private:
    unsigned char unknown_004[0xd4];
    ISceneNode *parent;
};

class CLightSceneNode : public ISceneNode {
public:
    const boost::intrusive_ptr<video::CLight> &getLight() const { return light; }

private:
    unsigned char unknown_0dc[0x30];
    boost::intrusive_ptr<video::CLight> light;
};

}
}

// Explicit instantiation gives push_back retail's order of temporaries.
template void std::vector<glitch::scene::CLightSceneNode *>::push_back(glitch::scene::CLightSceneNode *const &);

class World {
public:
    static World sWorld;
    glitch::scene::ISceneNode *GetObjectRoot();
};

struct LightZoneInfo;

// Partial layout.
class DayTime {
public:
    void SetLightInfo(glitch::scene::ISceneNode *node, LightZoneInfo *info);

private:
    unsigned char unknown_000[0xf8];
    boost::intrusive_ptr<glitch::scene::ISceneNode> sun_node;  // +0xf8
    boost::intrusive_ptr<glitch::scene::ISceneNode> moon_node; // +0xfc
    unsigned char unknown_100[0x68];
    glitch::scene::ISceneNode *light_node;       // +0x168
    glitch::scene::ISceneNode *light_parents[2]; // +0x16c
    LightZoneInfo *light_zone;                   // +0x174
    unsigned char unknown_178[0x10];
    std::vector<glitch::scene::CLightSceneNode *> zone_lights; // +0x188
};

void DayTime::SetLightInfo(glitch::scene::ISceneNode *node, LightZoneInfo *info)
{
    light_zone = info;
    if (light_node)
        return;
    light_node = node;
    zone_lights.clear();
    if (!light_node)
        return;

    glitch::scene::NodeList nodes;
    light_node->getSceneNodesFromType(glitch::scene::ESNT_LIGHT, nodes);
    for (glitch::scene::NodeList::iterator it = nodes.begin(); it != nodes.end(); ++it) {
        const boost::intrusive_ptr<glitch::scene::ISceneNode> found(*it);
        glitch::scene::CLightSceneNode *light = static_cast<glitch::scene::CLightSceneNode *>(found.get());
        const unsigned short type = light->getLight()->getType();
        const char *name = light->getParent()->getName();
        if (type == glitch::video::ELT_AMBIENT || (type == glitch::video::ELT_POINT && strstr(name, "ambient_"))
            || (type == glitch::video::ELT_DIRECTIONAL && (strstr(name, "sun") || strstr(name, "moon"))))
            light->setVisible(false);
        else
            zone_lights.push_back(light);
    }

    World::sWorld.GetObjectRoot()->addChild(light_node);
    light_parents[0] = light_node->getSceneNodeFromUID("sun_dummy-node").get();
    light_parents[1] = light_node->getSceneNodeFromUID("moon_dummy-node").get();
    if (light_parents[0])
        light_parents[0]->addChild(sun_node);
    if (light_parents[1])
        light_parents[1]->addChild(moon_node);
}
