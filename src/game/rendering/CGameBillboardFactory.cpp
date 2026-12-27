// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
// Adapted from gangstar-mv-decomp src/game/meta/Item.cpp.

typedef unsigned int size_t;
void *CustomAlloc(size_t size, const char *file, int line, int hint);
inline void *operator new(size_t size, const char *file, int line, int hint)
{
    return CustomAlloc(size, file, line, hint);
}

namespace glitch {

// The counter is a base class: retail adds its offset to the virtual base offset.
class ReferenceCounter {
public:
    void grab() const { __sync_add_and_fetch(&m_count, 1); }

private:
    mutable int m_count;
};

class IReferenceCounted : public ReferenceCounter {
public:
    virtual ~IReferenceCounted();
};

template <class T>
class intrusive_ptr {
public:
    intrusive_ptr(T *object) : m_object(object)
    {
        if (m_object)
            m_object->grab();
    }
    ~intrusive_ptr();

private:
    T *m_object;
};

namespace collada {

class CColladaDatabase;

class SNode;

class ISceneNode : public virtual IReferenceCounted {
};

class CColladaFactory {
public:
    virtual ~CColladaFactory();
    virtual intrusive_ptr<ISceneNode> createScene(const CColladaDatabase &database);
};

}
}

class CustomBillboardSceneNode : public glitch::collada::ISceneNode {
public:
    CustomBillboardSceneNode(const glitch::collada::CColladaDatabase &database, glitch::collada::SNode *node);

private:
    unsigned char unknown_04[448];
};

class CGameBillboardFactory : public glitch::collada::CColladaFactory {
public:
    __attribute__((used)) virtual ~CGameBillboardFactory() {}
    virtual glitch::intrusive_ptr<glitch::collada::ISceneNode> createScene(
        const glitch::collada::CColladaDatabase &database);
};

glitch::intrusive_ptr<glitch::collada::ISceneNode> CGameBillboardFactory::createScene(
    const glitch::collada::CColladaDatabase &database)
{
    return new ("../../sources/Game/GLitchExtensions/CustomBillboardSceneNode.h", 48, 1)
        CustomBillboardSceneNode(database, 0);
}
