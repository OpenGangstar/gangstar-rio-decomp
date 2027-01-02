// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
// "used" on intrusive_ptr_release() and on operator->() delays their expansion until after branch prediction, and so
// gives retail's order of the two cold blocks at the end.
void operator delete(void *memory) throw();
extern "C" void __assert2(const char *file, int line, const char *function, const char *condition);

namespace glitch {

namespace memory {
enum E_MEMORY_HINT {};
}

namespace core {
template <class T, memory::E_MEMORY_HINT Hint>
class SAllocator {
};
}

namespace video {

class CMaterial {
public:
    ~CMaterial();
    void removeFromRootSceneNode() const;
    void setTechnique(unsigned char value) { technique = value; }
    bool drop() const
    {
        if (__sync_sub_and_fetch(&references, 1) == 0) {
            delete this;
            return true;
        }
        return false;
    }

    mutable int references;
    void *renderer;
    unsigned char technique;
};

// Two references remain when only the root scene node still shares the material.
// Stand-in for callers elsewhere in the retail file: without used void setTechnique<std::vector<glitch::scene::CSceneManager::SDefaultNodeEntry,
// glitch::core::SAllocator<glitch::scene::CSceneManager::SDefaultNodeEntry,  does not match.
__attribute__((used)) inline void intrusive_ptr_release(CMaterial *material)
{
    if (material->references == 2)
        material->removeFromRootSceneNode();
    if (__sync_sub_and_fetch(&material->references, 1) == 0) {
        material->~CMaterial();
        operator delete(material);
    }
}

}
}

namespace boost {

template <class T>
class intrusive_ptr {
public:
    ~intrusive_ptr()
    {
        if (px)
            intrusive_ptr_release(px);
    }
    // Stand-in for callers elsewhere in the retail file: without used void setTechnique<std::vector<glitch::scene::CSceneManager::SDefaultNodeEntry,
    // glitch::core::SAllocator<glitch::scene::CSceneManager::SDefaultNodeEntry,  does not match.
    __attribute__((used)) T *operator->() const
    {
        if (!px)
            __assert2("../../lib/glitch/include/boost/smart_ptr/intrusive_ptr.hpp", 166, __PRETTY_FUNCTION__, "px != 0");
        return px;
    }

private:
    T *px;
};

}

namespace std {
template <class T, class Allocator>
class vector {
public:
    class iterator {
    public:
        explicit iterator(T *current) : current(current) {}
        T *operator->() const { return current; }
        iterator &operator++()
        {
            ++current;
            return *this;
        }
        bool operator!=(const iterator &other) const { return current != other.current; }

    private:
        T *current;
    };

    iterator begin() { return iterator(start); }
    iterator end() { return iterator(finish); }

private:
    T *start;
    T *finish;
    T *endOfStorage;
};
}

namespace glitch {
namespace scene {

class ISceneNode {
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
    virtual boost::intrusive_ptr<video::CMaterial> getMaterial(unsigned int index); // +0x8c
};

class CSceneManager {
public:
    struct SDefaultNodeEntry {
        ISceneNode *node;
        int unknown_04[3];
    };
};

}
}

// Sets the technique of the first material of every node in a render list.
template <class List>
void setTechnique(List &nodes, unsigned char technique)
{
    for (typename List::iterator entry = nodes.begin(), end = nodes.end(); end != entry; ++entry) {
        if (entry->node)
            entry->node->getMaterial(0)->setTechnique(technique);
    }
}

typedef std::vector<glitch::scene::CSceneManager::SDefaultNodeEntry,
                    glitch::core::SAllocator<glitch::scene::CSceneManager::SDefaultNodeEntry,
                                             glitch::memory::E_MEMORY_HINT(0)> >
    DefaultNodeList;
// Retail has this instance as a separate function.
template void setTechnique<DefaultNodeList>(DefaultNodeList &nodes, unsigned char technique);
