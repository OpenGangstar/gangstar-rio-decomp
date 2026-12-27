// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
// Adapted from gangstar-mv-decomp src/game/world/World.cpp. Rio adds the segment array,
// the streaming queues and the level-of-detail selectors.

extern "C" float sqrtf(float value);

void CustomFree(void *memory, int type);

namespace glitch {

class IReferenceCounted {
public:
    virtual ~IReferenceCounted();

private:
    mutable int references;
};

void intrusive_ptr_release(const IReferenceCounted *object);

namespace core {

template<class T> class vector3d {
public:
    T X;
    T Y;
    T Z;
};

}

namespace scene {

class ISceneNode : public virtual IReferenceCounted {
public:
    unsigned char unknown_04[601];
    bool geometryLoaded; // name inferred
};

}

}

namespace glf {

enum MutexType { MutexDefault };

class Mutex {
public:

    Mutex(MutexType type);
    ~Mutex();

    void Lock();
    void Unlock();

private:
    unsigned char unknown_00[48];
};

}

namespace std {

template<class T> struct char_traits;
template<class T> class allocator;
template<class T> struct less;
template<class A, class B> struct pair;
struct _Rb_tree_node_base {
    int color;
    _Rb_tree_node_base *parent;
    _Rb_tree_node_base *left;
    _Rb_tree_node_base *right;
};

_Rb_tree_node_base *_Rb_tree_increment(_Rb_tree_node_base *node);

template<class C, class Traits, class Allocator> class basic_string {
public:
    unsigned int length() const { return reinterpret_cast<const unsigned int *>(text)[-3]; }
    bool empty() const { return length() == 0; }
    const C *c_str() const { return text; }

private:
    C *text;
};

typedef basic_string<char, char_traits<char>, allocator<char> > string;

template<class Key, class Value, class Compare, class Allocator> class map {
    struct Node : public _Rb_tree_node_base {
        Key first;
        Value second;
    };

public:
    class iterator {
    public:
        explicit iterator(_Rb_tree_node_base *node) : node(node) {}
        Node *operator->() const { return static_cast<Node *>(node); }
        iterator &operator++()
        {
            node = _Rb_tree_increment(node);
            return *this;
        }
        bool operator!=(const iterator &other) const { return node != other.node; }

    private:
        _Rb_tree_node_base *node;
    };

    Value &operator[](const Key &key);
    iterator begin() { return iterator(header.left); }
    iterator end() { return iterator(&header); }

private:
    int compare;
    _Rb_tree_node_base header;
    unsigned int count;
};

template<class T, class Allocator> class vector {
public:
    unsigned int size() const { return last - first; }
    vector() : first(0), last(0), limit(0) {}
    ~vector();

    T &operator[](unsigned int index) { return first[index]; }
    const T &operator[](unsigned int index) const { return first[index]; }

private:
    T *first;
    T *last;
    T *limit;
};

template<class T, class Reference, class Pointer> struct _Deque_iterator {
    typedef int difference_type;

    _Deque_iterator(const _Deque_iterator<T, T &, T *> &other)
        : current(other.current), first(other.first), last(other.last), node(other.node)
    {
    }

    T *current;
    T *first;
    T *last;
    T **node;
};

template<class T, class Reference, class Pointer>
inline bool operator==(const _Deque_iterator<T, Reference, Pointer> &left,
                       const _Deque_iterator<T, Reference, Pointer> &right)
{
    return left.current == right.current;
}

template<class T, class Reference, class Pointer>
typename _Deque_iterator<T, Reference, Pointer>::difference_type
operator-(const _Deque_iterator<T, Reference, Pointer> &left, const _Deque_iterator<T, Reference, Pointer> &right);

template<class T, class Allocator> class deque {
public:
    typedef _Deque_iterator<T, T &, T *> iterator;

    deque();
    ~deque();

    iterator begin() { return start; }
    iterator end() { return finish; }
    unsigned int size() { return finish - start; }
    bool empty() const { return finish.current == start.current; }
    void push_back(const T &value);

private:
    T **nodes;
    unsigned int nodeCount;
    iterator start;
    iterator finish;
};

template<class Iterator, class T> Iterator find(Iterator first, Iterator last, const T &value);

}

template<class T> class GameAllocator {
public:
    ~GameAllocator() {}
};

typedef std::basic_string<char, std::char_traits<char>, GameAllocator<char> > GameString;

namespace Structs {

struct Location {
    unsigned char unknown_00[32];
};

struct WorldDescriptor {
    int flags;
    GameString name;
};

}

class GameObject;
class ILodSelector {
public:
    virtual void slot_00();
    virtual void slot_04();
    virtual void slot_08();
    virtual void slot_0c();
    virtual unsigned int getLevelCount() const; // name inferred

unsigned char unknown_04[8];
float *distances;;
};

// The distances at which the selectors change the level of detail; the member names are inferred.
class MyLodRanges {
public:
    void *unknown_00;
    std::vector<ILodSelector *, GameAllocator<ILodSelector *> > selectors;
unsigned char unknown_10[40];
float distances[10];;
float alternateDistances[10];;
};

class WorldPart {
public:
    void updateBillboards();
};

class SSegment {
public:
    virtual ~SSegment();

    Structs::WorldDescriptor gameplay;
};

class SSegmentExtPtr;
class ExtraDataHandlingPolicy;

namespace glitch {
namespace scene {

class SProactiveMemoryAllocator;

template<class Segment, class Policy, class Allocator> class CStreamedBatchMesh {
public:
unsigned char unknown_00[16];
glf::Mutex mutex;;
unsigned char unknown_40[541];
bool geometryLoaded;; // name inferred
};

}
}

extern "C" void __assert2(const char *file, int line, const char *function, const char *expression);

namespace boost {

template<class T> class intrusive_ptr {
public:
    T *operator->() const
    {
        if (!px)
            __assert2("../../lib/glitch/include/boost/smart_ptr/intrusive_ptr.hpp", 166, __PRETTY_FUNCTION__,
                      "px != 0");
        return px;
    }
    T *get() const { return px; }

private:
    T *px;
};

}

class SSegmentExt : public SSegment {
public:
    typedef boost::intrusive_ptr<glitch::scene::CStreamedBatchMesh<
        SSegmentExtPtr, ExtraDataHandlingPolicy, glitch::scene::SProactiveMemoryAllocator> > StreamedMesh;

unsigned char unknown_0c[20];
StreamedMesh mesh;;
unsigned char unknown_24[80];
std::deque<void *, GameAllocator<void *> > collisionsToLoad;; // both queue names inferred
std::deque<void *, GameAllocator<void *> > collisionsInLoading;;
unsigned char unknown_c4[80];
glitch::core::vector3d<float> streamingPosition;;
glitch::core::vector3d<float> center;;
unsigned char unknown_12c[16];

    float distance() const
    {
        const float x = streamingPosition.X - center.X;
        const float y = streamingPosition.Y - center.Y;
        return sqrtf(x * x + y * y + 0.0f);
    }
    bool isWithin(float limit) const { return limit > distance(); }
    bool isLoaded() const;
};

class GameObjectManager {
public:
    void LoadSpawnPoints(const char *name);
    void Load(const GameString &name);

    static GameObjectManager sGom;
};

class CStreamTextureManager {
public:
    static CStreamTextureManager *Get();

    bool loading; // name inferred
};

class WorldTweak {
public:
    virtual ~WorldTweak();

    unsigned char unknown_04[92];
    std::map<std::string, MyLodRanges *, std::less<std::string>,
             std::allocator<std::pair<const std::string, MyLodRanges *> > >
        lodRanges;
};

extern WorldTweak *gWorldTweak;
extern float gMinDistanceToRestartStreaming;
extern bool gOverrideTextureLoading;
extern bool gOverrideCollisionLoading;
extern bool gOverrideGeometryLoading;

void yieldToLoader(); // unnamed in retail; purpose inferred

template<class T> class VectorBase {
public:
    VectorBase() : first(0), last(0), limit(0) {}
    ~VectorBase()
    {
        if (first)
            CustomFree(first, 0);
    }

private:
    T *first;
    T *last;
    T *limit;
};

template<class T> class IntrusivePointer {
public:
    IntrusivePointer() : pointer(0) {}
    ~IntrusivePointer()
    {
        if (pointer)
            glitch::intrusive_ptr_release(pointer);
    }

    T *get() const { return pointer; }

private:
    T *pointer;
};

class World {
public:
    World();
    virtual ~World();

    WorldPart *getWorldPart();
    glitch::scene::ISceneNode *GetObjectRoot();
    void Add(SSegmentExt &segment);
    void UpdateBillboards();
    bool IsAllLoadingDone() const;
    bool AreCollisionsLoaded() const;
    bool IsAllStreamingDone() const;
    void LoadGameplay();
    void Unload();
    void Init(const Structs::WorldDescriptor &descriptor);
    void AddFromDescriptor(const Structs::WorldDescriptor &descriptor, bool spawnPoints);
    bool GetGameObjectByName(GameObject **object, int &index, const char *name);
    const Structs::Location *GetLocation(int index) const;
    void UpdateSelectors(const std::string &selector);
    void setUseAlternateLodRanges(bool use);
    void ApplySelectors(MyLodRanges *ranges);
    void SetSelectorValues();

private:
    int unknown_04;
    int unknown_08;
    int unknown_0c;
    int flags;
    bool useAlternateLodRanges;
    unsigned int segmentCount;
    SSegmentExt *segments;
    WorldPart *worldPart;
    std::vector<Structs::Location, GameAllocator<Structs::Location> > locations;
    glf::Mutex mutex;
    std::deque<SSegmentExt *, GameAllocator<SSegmentExt *> > pending;    // both queue names inferred
    std::deque<SSegmentExt *, GameAllocator<SSegmentExt *> > processing;
    VectorBase<void *> unknown_b0;
    IntrusivePointer<glitch::scene::ISceneNode> objectRoot;
    bool unknown_c0;
    bool unknown_c1;
};

World::World()
    : unknown_08(0), unknown_0c(0), flags(0), useAlternateLodRanges(false),
      mutex(glf::MutexDefault), unknown_c0(false)
{
    unknown_c1 = false;
}

World::~World()
{
    Unload();
}

WorldPart *World::getWorldPart()
{
    return worldPart;
}

glitch::scene::ISceneNode *World::GetObjectRoot()
{
    return objectRoot.get();
}

void World::Add(SSegmentExt &segment)
{
    mutex.Lock();
    pending.size();
    std::deque<SSegmentExt *, GameAllocator<SSegmentExt *> >::iterator position =
        std::find(processing.begin(), processing.end(), &segment);
    if (position == processing.end()) {
        pending.push_back(&segment);
        mutex.Unlock();
    } else {
        mutex.Unlock();
    }
}

void World::UpdateBillboards()
{
    if (worldPart)
        worldPart->updateBillboards();
}

inline bool SSegmentExt::isLoaded() const
{
    if (mesh.get()) {
        const bool loaded = mesh.get()->geometryLoaded;
        yieldToLoader();
        return loaded && isWithin(gMinDistanceToRestartStreaming);
    }
    return true;
}

bool World::IsAllLoadingDone() const
{
    for (int i = 0; static_cast<unsigned int>(i) < segmentCount; ++i) {
        if (!segments[i].isLoaded())
            return false;
    }
    return true;
}

bool World::AreCollisionsLoaded() const
{
    for (int i = 0; static_cast<unsigned int>(i) < segmentCount; ++i) {
        const SSegmentExt &segment = segments[i];
        if (segment.mesh.get()) {
            segment.mesh->mutex.Lock();
            const bool loaded = segment.collisionsToLoad.empty() && segment.collisionsInLoading.empty();
            segment.mesh->mutex.Unlock();
            if (!loaded)
                return false;
        }
    }
    return true;
}

bool World::IsAllStreamingDone() const
{
    const bool textures = gOverrideTextureLoading || !CStreamTextureManager::Get()->loading;
    const bool collisions = gOverrideCollisionLoading || AreCollisionsLoaded();
    const bool geometry = gOverrideGeometryLoading || IsAllLoadingDone();
    return textures && collisions && geometry;
}

void World::LoadGameplay()
{
    for (int i = 0; static_cast<unsigned int>(i) < segmentCount; ++i) {
        if (!segments[i].gameplay.name.empty())
            AddFromDescriptor(segments[i].gameplay, false);
    }
}

void World::Unload()
{
    delete[] segments;
    segments = 0;
    delete gWorldTweak;
    gWorldTweak = 0;
}

void World::Init(const Structs::WorldDescriptor &descriptor)
{
    AddFromDescriptor(descriptor, false);
    flags = descriptor.flags;
}

void World::AddFromDescriptor(const Structs::WorldDescriptor &descriptor, bool spawnPoints)
{
    flags |= descriptor.flags;
    if (!descriptor.name.empty()) {
        if (!spawnPoints)
            GameObjectManager::sGom.Load(descriptor.name);
        else
            GameObjectManager::sGom.LoadSpawnPoints(descriptor.name.c_str());
    }
}

bool World::GetGameObjectByName(GameObject **, int &, const char *)
{
    return false;
}

const Structs::Location *World::GetLocation(int index) const
{
    return &locations[index];
}

void World::UpdateSelectors(const std::string &selector)
{
    ApplySelectors(gWorldTweak->lodRanges[selector]);
}

void World::setUseAlternateLodRanges(bool use)
{
    static bool current = true;

    useAlternateLodRanges = use;
    if (!gWorldTweak)
        return;
    if (use != current) {
        for (__typeof__(gWorldTweak->lodRanges.begin()) i = gWorldTweak->lodRanges.begin();
             i != gWorldTweak->lodRanges.end(); ++i)
            ApplySelectors(i->second);
    }
    current = useAlternateLodRanges;
}

void World::SetSelectorValues()
{
}
