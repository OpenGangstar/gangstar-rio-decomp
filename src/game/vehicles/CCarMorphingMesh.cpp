// FLAGS: -O3 -fno-strict-aliasing -fsigned-char

// Adapted from gangstar-mv-decomp src/game/rendering/CGameFactory.cpp with
// Rio's layout and its added top weight.

namespace boost {

template <class T>
class intrusive_ptr {
public:
    intrusive_ptr(T *object) : px(object)
    {
        if (px)
            px->grab();
    }
    ~intrusive_ptr()
    {
        if (px)
            intrusive_ptr_release(px);
    }

private:
    T *px;
};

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

void intrusive_ptr_release(const IReferenceCounted *object);

namespace video {
class IVideoDriver;
}

namespace collada {

class CColladaDatabase;
class SController;

class CRootSceneNode : public virtual IReferenceCounted {
};

struct MorphTarget {
    void *mesh;
    float weight;
};

class CMorphingMesh {
public:
    CMorphingMesh(const CColladaDatabase &database, video::IVideoDriver *driver, SController &controller,
                  const boost::intrusive_ptr<CRootSceneNode> &root);
    virtual ~CMorphingMesh();

protected:
    unsigned int getTargetCount() const { return m_targetsEnd - m_targetsBegin; }

    unsigned char unknown_04[48];
    MorphTarget *m_targetsBegin;
    MorphTarget *m_targetsEnd;
    unsigned char unknown_3c[16];
    int m_dirtyFrame;
};

}
}

template <class T>
inline const T &min(const T &a, const T &b)
{
    return b < a ? b : a;
}

// Setting a morph weight clamps it to 1.0, and only on change stores it and
// marks the mesh dirty.
class CCarMorphingMesh : public glitch::collada::CMorphingMesh {
public:
    CCarMorphingMesh(const glitch::collada::CColladaDatabase &database, glitch::video::IVideoDriver *driver,
                     glitch::collada::SController &controller, glitch::collada::CRootSceneNode *root);
    __attribute__((used)) virtual ~CCarMorphingMesh() {}

    bool isCarMorphingMesh() const;
    void setFrontWeight(float weight);
    void setBackWeight(float weight);
    void setTopWeight(float weight);
    float getFrontWeight();
    float getBackWeight();
    float getTopWeight();
    void addFrontWeight(float delta);
    void addBackWeight(float delta);
    void addTopWeight(float delta);

private:
    enum { MAGIC = 0x4d4f5246 }; // "MORF"

    void setWeight(unsigned int index, float weight)
    {
        weight = min(weight, 1.0f);
        glitch::collada::MorphTarget *target = &m_targetsBegin[index];
        if (target->weight != weight) {
            target->weight = weight;
            m_dirtyFrame = -1;
            m_dirty = true;
        }
    }

    bool m_dirty;
    int m_magic;
};

CCarMorphingMesh::CCarMorphingMesh(const glitch::collada::CColladaDatabase &database,
                                   glitch::video::IVideoDriver *driver, glitch::collada::SController &controller,
                                   glitch::collada::CRootSceneNode *root)
    : glitch::collada::CMorphingMesh(database, driver, controller, root), m_dirty(true), m_magic(MAGIC)
{
}

bool CCarMorphingMesh::isCarMorphingMesh() const
{
    return m_magic == MAGIC;
}

void CCarMorphingMesh::setFrontWeight(float weight)
{
    setWeight(1, weight);
}

void CCarMorphingMesh::setBackWeight(float weight)
{
    if (getTargetCount() > 2)
        setWeight(2, weight);
}

void CCarMorphingMesh::setTopWeight(float weight)
{
    if (getTargetCount() > 3)
        setWeight(3, weight);
}

float CCarMorphingMesh::getFrontWeight()
{
    return m_targetsBegin[1].weight;
}

float CCarMorphingMesh::getBackWeight()
{
    if (getTargetCount() > 2)
        return m_targetsBegin[2].weight;
    return 0.0f;
}

float CCarMorphingMesh::getTopWeight()
{
    if (getTargetCount() > 3)
        return m_targetsBegin[3].weight;
    return 0.0f;
}

void CCarMorphingMesh::addFrontWeight(float delta)
{
    setFrontWeight(getFrontWeight() + delta);
}

void CCarMorphingMesh::addBackWeight(float delta)
{
    if (getTargetCount() > 2)
        setBackWeight(getBackWeight() + delta);
}

void CCarMorphingMesh::addTopWeight(float delta)
{
    if (getTargetCount() > 3)
        setTopWeight(getTopWeight() + delta);
}
