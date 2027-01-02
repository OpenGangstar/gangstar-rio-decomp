// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
// Adapted from gangstar-mv-decomp src/game/world/Trail.cpp and its gangstar-wch
// original; layouts and logic follow the Rio bytes.
void operator delete(void *) throw();
void operator delete[](void *) throw();

void *CustomAlloc(unsigned int size, const char *file, int line, int pool);

inline void *operator new[](unsigned int size, const char *file, int line, int pool)
{
    return CustomAlloc(size, file, line, pool);
}

extern "C" void __assert2(const char *file, int line, const char *function, const char *expression);

// File-local in retail, so the real name is not known; it adds to a counter.
extern int atomicAdd(int *value, int amount);

namespace glitch {
class IReferenceCounted;
void intrusive_ptr_add_ref(const IReferenceCounted *object);
void intrusive_ptr_release(const IReferenceCounted *object);
}

namespace boost {
template <class T> class intrusive_ptr {
public:
    intrusive_ptr() : px(0) {}
    intrusive_ptr(T *object) : px(object)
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
    intrusive_ptr &operator=(const intrusive_ptr &other)
    {
        intrusive_ptr(other).swap(*this);
        return *this;
    }
    intrusive_ptr &operator=(T *object)
    {
        intrusive_ptr(object).swap(*this);
        return *this;
    }
    void swap(intrusive_ptr &other)
    {
        T *old = px;
        px = other.px;
        other.px = old;
    }
    T *get() const { return px; }
    T *operator->() const
    {
        if (px == 0)
            __assert2("../../lib/glitch/include/boost/smart_ptr/intrusive_ptr.hpp", 166, __PRETTY_FUNCTION__, "px != 0");
        return px;
    }
    typedef T *intrusive_ptr::*unspecified_bool_type;
    operator unspecified_bool_type() const { return px == 0 ? 0 : &intrusive_ptr::px; }

private:
    T *px;
};
}

namespace glitch {
class IReferenceCounted {
public:
    virtual ~IReferenceCounted();
    // Retail adds the counter's offset to the virtual base offset before the
    // object, which GCC does for this cast but not for a member reference.
    void grab() const { atomicAdd(reinterpret_cast<int *>(const_cast<IReferenceCounted *>(this)) + 1, 1); }

private:
    mutable int referenceCount;
};

inline void intrusive_ptr_add_ref(const IReferenceCounted *object)
{
    object->grab();
}

namespace core {
float reciprocal_squareroot(float value);

template <class T> struct vector3d {
    vector3d() : X(0), Y(0), Z(0) {}
    vector3d(T x, T y, T z) : X(x), Y(y), Z(z) {}
    vector3d(const vector3d &other) : X(other.X), Y(other.Y), Z(other.Z) {}
    vector3d &operator=(const vector3d &other)
    {
        X = other.X;
        Y = other.Y;
        Z = other.Z;
        return *this;
    }
    vector3d operator-(const vector3d &other) const
    {
        vector3d result(*this);
        result.X -= other.X;
        result.Y -= other.Y;
        result.Z -= other.Z;
        return result;
    }
    vector3d operator+(const vector3d &other) const { return vector3d(X + other.X, Y + other.Y, Z + other.Z); }
    vector3d operator*(T value) const { return vector3d(X * value, Y * value, Z * value); }
    vector3d crossProduct(const vector3d &other) const
    {
        return vector3d(other.Z * Y - other.Y * Z, other.X * Z - other.Z * X, other.Y * X - other.X * Y);
    }
    vector3d &normalize()
    {
        T length = X * X + Y * Y + Z * Z;
        if (length != 0) {
            length = reciprocal_squareroot(length);
            X *= length;
            Y *= length;
            Z *= length;
        }
        return *this;
    }
    T getLengthSQ() const { return X * X + Y * Y + Z * Z; }
    T getDistanceFromSQ(const vector3d &other) const
    {
        return vector3d(X - other.X, Y - other.Y, Z - other.Z).getLengthSQ();
    }

    T X, Y, Z;
};

template <class T> inline const T &max_(const T &a, const T &b) { return a < b ? b : a; }
}

namespace video {
class CMaterial;
void intrusive_ptr_release(const CMaterial *material);

enum E_BUFFER_MAP_ACCESS { EBMA_WRITE = 5 };

class IBuffer : public IReferenceCounted {};

// Maps a buffer for the lifetime of the object.
struct SMapBufferWrite {
    SMapBufferWrite(const boost::intrusive_ptr<IBuffer> &buffer, E_BUFFER_MAP_ACCESS access);
    ~SMapBufferWrite();

    boost::intrusive_ptr<IBuffer> buffer;
    void *data;
};
}

namespace scene {
class CMeshBuffer : public IReferenceCounted {
public:
    void setRange(unsigned int newFirst, unsigned int newMinimum, unsigned int newCount)
    {
        first = newFirst;
        minimum = newMinimum;
        count = newCount;
    }

private:
    void *streams;
    void *indices;
    unsigned int offset;
    unsigned int first;   // +0x14
    unsigned int minimum; // +0x18
    unsigned int count;   // +0x1c
};

// Partial view: names are known for the two methods used here only.
class IMeshSceneNode : public virtual IReferenceCounted {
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
    virtual void unknown_38();
    virtual void unknown_3c();
    virtual void unknown_40();
    virtual void unknown_44();
    virtual void unknown_48();
    virtual void unknown_4c();
    virtual void unknown_50();
    virtual void setVisible(bool visible); // +0x54
    virtual void unknown_58();
    virtual void unknown_5c();
    virtual void unknown_60();
    virtual void unknown_64();
    virtual void unknown_68();
    virtual void unknown_6c();
    virtual void unknown_70();
    virtual void unknown_74();
    virtual void unknown_78();
    virtual void remove(); // +0x7c
};
}
}

typedef glitch::core::vector3d<float> Vector3;

struct TrailPoint {
    TrailPoint() : remainingLife(0) {}

    Vector3 left;
    Vector3 right;
    int remainingLife;
};

struct TrailColor {
    void setPacked(unsigned int value) { *reinterpret_cast<unsigned int *>(this) = value; }

    unsigned char r;
    unsigned char g;
    unsigned char b;
    unsigned char a;
};

struct TrailVertex {
    Vector3 position;
    Vector3 normal;
    TrailColor color;
    float u;
    float v;
};

static const float g_trailTexOffsetY[3][2] = {
    {0.0f, 1.0f},
    {0.25f, 0.5f},
    {0.5f, 0.75f},
};

class Trail {
public:
    Trail();
    virtual ~Trail();
    bool Init(int pointCount, int mode, int lifetime, float width, float minimumStep);
    void SetSegmentWidth(float width);
    void CreateMeshSceneNode();
    void CleanUp();
    void SetLastAddedPoint(Vector3 point);
    bool Update(Vector3 &left, Vector3 &right, bool force);
    void Update();
    bool agePoints(int &activeIndexCount);
    void Render();
    void ModifyLife(float scale);
    void AddPoint(Vector3 &left, Vector3 &right, bool transparent);
    void BuildPoint(int index, bool transparent);

private:
    int trailLifetime;       // +0x04
    float segmentWidth;      // +0x08
    int trailMode;           // +0x0c
    int trailPointCount;     // +0x10
    int segmentCount;        // +0x14
    int triangleCount;       // +0x18
    int vertexCount;         // +0x1c
    int indexCount;          // +0x20
    TrailPoint *points;      // +0x24
    int unknown_28;
    int activePointCount;    // +0x2c
    Vector3 lastAddedPoint;  // +0x30
    float trailScaleSquared; // +0x3c
    TrailColor color;        // +0x40
    bool unknown_44;
    boost::intrusive_ptr<glitch::video::CMaterial> material;           // +0x48
    boost::intrusive_ptr<glitch::video::IBuffer> vertexBuffer;         // +0x4c
    boost::intrusive_ptr<glitch::scene::CMeshBuffer> mesh;             // +0x50
    boost::intrusive_ptr<glitch::scene::IMeshSceneNode> meshSceneNode; // +0x54
};

Trail::Trail()
{
    trailLifetime = 600;
    SetSegmentWidth(25.0f);
    color.setPacked(0xffffffff);
    trailPointCount = 0;
    segmentCount = 0;
    triangleCount = 0;
    vertexCount = 0;
    indexCount = 0;
    points = 0;
    unknown_28 = 0;
    activePointCount = 0;
    unknown_44 = false;
}

Trail::~Trail()
{
    CleanUp();
}

void Trail::SetSegmentWidth(float width)
{
    segmentWidth = width;
}

void Trail::CleanUp()
{
    if (meshSceneNode)
        meshSceneNode->remove();
    if (mesh)
        mesh = 0;
    trailLifetime = 600;
    SetSegmentWidth(25.0f);
    trailPointCount = 0;
    segmentCount = 0;
    triangleCount = 0;
    vertexCount = 0;
    indexCount = 0;
    unknown_28 = 0;
    activePointCount = 0;
    delete[] reinterpret_cast<char *>(points);
    points = 0;
    unknown_44 = false;
}

void Trail::SetLastAddedPoint(Vector3 point)
{
    lastAddedPoint = point;
}

void Trail::Render()
{
}

void Trail::ModifyLife(float scale)
{
    activePointCount = 0;
    for (int i = 0; i < trailPointCount; ++i) {
        if (points[i].remainingLife <= 0)
            break;
        points[i].remainingLife = static_cast<int>(points[i].remainingLife * scale);
        ++activePointCount;
    }
}

void Trail::AddPoint(Vector3 &left, Vector3 &right, bool transparent)
{
    glitch::video::SMapBufferWrite mapped(vertexBuffer, glitch::video::EBMA_WRITE);
    TrailVertex *vertices = static_cast<TrailVertex *>(mapped.data);
    lastAddedPoint = left;

    for (int i = trailPointCount - 1; i > 0; --i) {
        points[i] = points[i - 1];
        TrailVertex *previous = &vertices[2 * i - 2];
        vertices[2 * i] = previous[0];
        vertices[2 * i + 1] = previous[1];
    }

    points[0].remainingLife = trailLifetime;
    points[0].left = left;
    points[0].right = right;
    ++activePointCount;
    if (activePointCount > trailPointCount)
        activePointCount = trailPointCount;
    if (activePointCount == 2)
        BuildPoint(1, transparent);
    if (activePointCount > 1)
        BuildPoint(0, transparent);
}

// Adds the pair of edge points once the trail has moved far enough, or moves the newest pair.
bool Trail::Update(Vector3 &left,Vector3 &right,bool force)
{
    if (activePointCount>1) {
        const Vector3 current(left.X, left.Y, 0.0f);
        const Vector3 previous(lastAddedPoint.X, lastAddedPoint.Y, 0.0f);
        if (force || current.getDistanceFromSQ(previous) > trailScaleSquared) {
            if (unknown_44) {
                AddPoint(lastAddedPoint,right,true);
                AddPoint(left,right,true);
                AddPoint(left,right,false);
                unknown_44=false;
                return true;
            }
            AddPoint(left,right,false);
            return true;
        }
        points[0].remainingLife=trailLifetime;
        points[0].left=left;
        points[0].right=right;
        BuildPoint(0,false);
        return false;
    }
    AddPoint(left,right,false);
    return true;
}

bool Trail::Init(int pointCount, int mode, int lifetime, float width, float minimumStep)
{
    trailMode = mode;
    trailScaleSquared = minimumStep * minimumStep;
    trailLifetime = lifetime;
    SetSegmentWidth(width);
    trailPointCount = pointCount;
    segmentCount = pointCount - 1;
    triangleCount = segmentCount * 2;
    vertexCount = pointCount * 2;
    indexCount = triangleCount + segmentCount * 4;
    points = new ("e:\\HRP\\GangstarRio\\project_vs2008/../sources_spec/Game/Trail/Trail.cpp", 56, 2)
        TrailPoint[pointCount];
    meshSceneNode = 0;
    unknown_44 = false;
    CreateMeshSceneNode();
    return true;
}

// Writes the vertex pair of one trail point: the segment direction and the right vector of the
// point give the offset to both sides of the trail.
void Trail::BuildPoint(int index, bool transparent)
{
    Vector3 direction;
    if (index == 0)
        direction = points[1].left - points[0].left;
    else
        direction = points[index].left - points[index - 1].left;
    direction.normalize();

    Vector3 normal;
    normal = direction.crossProduct(points[index].right);
    normal.normalize();

    const Vector3 &center = points[index].left;
    const float halfWidth = 0.5f * segmentWidth;
    Vector3 p1 = center - normal * halfWidth;
    Vector3 p2 = normal * halfWidth + center;
    float length = 0.0f;
    if (index != activePointCount) {
        Vector3 d = center - points[index + 1].left;
        length += __builtin_sqrtf(d.X * d.X + d.Y * d.Y + d.Z * d.Z) / 1000.0f;
    }

    glitch::video::SMapBufferWrite mapped(vertexBuffer, glitch::video::EBMA_WRITE);
    TrailVertex *vertices = static_cast<TrailVertex *>(mapped.data);
    float leftU = 0.0f;
    float rightU = 0.0f;
    if (index == 0) {
        leftU = length + vertices[2].u;
        rightU = length + vertices[3].u;
    }

    TrailVertex &leftVertex = vertices[2 * index];
    leftVertex.position = p1;
    leftVertex.color = color;
    TrailVertex &rightVertex = vertices[2 * index + 1];
    rightVertex.position = p2;
    rightVertex.color = color;
    if (transparent) {
        leftVertex.u = 0.0f;
        leftVertex.v = 0.0f;
        rightVertex.u = 0.0f;
        rightVertex.v = 0.0f;
        rightVertex.color.a = 0;
        leftVertex.color.a = 0;
    } else {
        leftVertex.v = 1.0f - g_trailTexOffsetY[trailMode][1];
        leftVertex.u = leftU;
        rightVertex.v = 1.0f - g_trailTexOffsetY[trailMode][0];
        rightVertex.u = rightU;
    }
}

// Retail's file has other users of this operator. The instance stands for them: it delays the expansion in Update().
template glitch::scene::CMeshBuffer *boost::intrusive_ptr<glitch::scene::CMeshBuffer>::operator->() const;

// Ages the points and counts the leading live ones. Returns whether there is a segment to draw.
// The name is inferred. `used` is fitted: like a second caller, it makes GCC expand the helper after it has estimated the
// branches of Update(). The test stands at the head of the loop, because the operands of the compare follow that order.
__attribute__((used)) inline bool Trail::agePoints(int &activeIndexCount)
{
    activePointCount = 0;
    for (int i = 0;; ++i) {
        if (i >= trailPointCount)
            break;
        points[i].remainingLife = glitch::core::max_(points[i].remainingLife - 1, 0);
        if (points[i].remainingLife <= 0)
            break;
        ++activePointCount;
    }
    activeIndexCount = (activePointCount - 1) * 6;
    return activeIndexCount > 0;
}

// Sets the drawn index range and fades the alpha of each vertex pair with the remaining life. The node is hidden
// without a live pair.
void Trail::Update()
{
    int activeIndexCount;
    bool visible = false;
    if (agePoints(activeIndexCount)) {
        mesh->setRange(activeIndexCount, 0, vertexCount);
        glitch::video::SMapBufferWrite mapped(vertexBuffer, glitch::video::EBMA_WRITE);
        TrailVertex *vertices = static_cast<TrailVertex *>(mapped.data);
        for (int i = 0; i < trailPointCount; ++i) {
            const unsigned char alpha = static_cast<int>(
                color.a * (static_cast<float>(points[i].remainingLife) / trailLifetime));
            vertices[i * 2].color.a = alpha;
            vertices[i * 2 + 1].color.a = alpha;
        }
        visible = true;
    }
    meshSceneNode->setVisible(visible);
}
