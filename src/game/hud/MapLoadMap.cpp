// FLAGS: -O3 -fno-strict-aliasing -fsigned-char --param large-unit-insns=0 --param inline-unit-growth=4
// Map::loadMap. The other functions of the class are in Map.cpp, MapDraw.cpp and MapWorldPoint.cpp.
// Adapted from gangstar-mv-decomp src/game/hud/Map.cpp. Rio keeps one map for each location.
//
// The --param options stand for the size of retail's unit, which limits the expansion of inline functions. The value is
// fitted, not recovered: 3, 4 and 5 give the same code. The other files of the class need 40 and 60.
//
// What the exact code depends on:
// - Order of the operands in the compares of pointers: GCC puts the lower SSA name first. loadMap tests the size with
//   end() - begin(), which is expanded early; size() is expanded late and would give the end a higher name.
// - Frequencies of the blocks: GCC takes a branch to a block with a call as unlikely. resize() and _M_check_len() read
//   size() once, so the block that grows the vector has no second call. Its minimum then stays in the register of the new
//   storage. The test "after > count" in _M_fill_insert() leaves no code, as the insertion is always at the end, but it
//   halves the frequency of the fill and so decides the registers behind it.
// - The first fill goes over an Iterator, the second one over a pointer. The scheduler moves the step of the first only.
// - std::max() takes its operands by value, and _M_allocate() computes the size in bytes before its test.
// Virtual functions carry the names and parameters of retail's vtables. Return types are not part of those names: they
// are inferred, and void may also stand for an unknown one.
extern "C" {
float cosf(float value);
float sinf(float value);
float sqrtf(float value);
double acos(double value);
int abs(int value);
void __assert2(const char *file, int line, const char *function, const char *expression);
}

void *CustomAlloc(unsigned int size);
void CustomFree(void *memory, int type);
void operator delete(void *memory);

int subtractAndFetch(volatile int *value, int amount); // unnamed in retail

inline void *operator new(unsigned int, void *place) throw() { return place; }

namespace std {
void __throw_length_error(const char *message) __attribute__((noreturn)); // unnamed in retail

inline unsigned int max(unsigned int a, unsigned int b)
{
    return a < b ? b : a;
}
}

template<class T> class GameAllocator {
public:
    T *allocate(unsigned int count) { return static_cast<T *>(CustomAlloc(count * sizeof(T))); }
    void deallocate(T *pointer) { CustomFree(pointer, 0); }
    void construct(T *pointer, const T &value) { new (pointer) T(value); }
};

// The parts of the GCC 4.4 vector used here.
namespace std {

template<class T> class Iterator {
public:
    Iterator(T *current) : current(current) {}
    T &operator*() const { return *current; }
    Iterator &operator++()
    {
        ++current;
        return *this;
    }
    bool operator!=(const Iterator &other) const { return current != other.current; }

private:
    T *current;
};

template<class T, class Allocator> class vector : private Allocator {
public:
    vector() : _M_start(0), _M_finish(0), _M_end_of_storage(0) {}
    ~vector() { _M_deallocate(_M_start); }

    unsigned int size() const;
    T *begin() const { return _M_start; }
    T *end() const { return _M_finish; }
    T &operator[](unsigned int index) const { return _M_start[index]; }
    void clear() { _M_erase_at_end(_M_start); }

    void push_back(const T &value)
    {
        if (_M_finish != _M_end_of_storage) {
            this->construct(_M_finish, value);
            ++_M_finish;
        } else {
            _M_insert_aux(_M_finish, value);
        }
    }

    void resize(unsigned int count, T value = T())
    {
        const unsigned int current = size();
        if (count < current)
            _M_erase_at_end(_M_start + count);
        else
            _M_fill_insert(_M_finish, count - current, value);
    }

private:
    unsigned int max_size() const { return 0xffffffffu / sizeof(T); }
    unsigned int _M_check_len(unsigned int count, const char *message) const
    {
        const unsigned int current = size();
        if (max_size() - current < count)
            __throw_length_error(message);
        const unsigned int length = current + std::max(current, count);
        if (length < current)
            return max_size();
        return length < 0x3fffffffu ? length : 0x3fffffffu;
    }

    T *_M_allocate(unsigned int count)
    {
        const unsigned int bytes = count * sizeof(T);
        return count != 0 ? static_cast<T *>(CustomAlloc(bytes)) : 0;
    }
    void _M_deallocate(T *pointer)
    {
        if (pointer)
            this->deallocate(pointer);
    }
    void _M_erase_at_end(T *position) { _M_finish = position; }

    T *_M_move(T *first, T *last, T *result)
    {
        for (; first != last; ++first, ++result)
            this->construct(result, *first);
        return result;
    }

    template<class Pointer> void _M_fill(Pointer first, unsigned int count, const T &value)
    {
        for (; count > 0; --count, ++first)
            this->construct(&*first, value);
    }

    void _M_insert_aux(T *position, const T &value)
    {
        if (_M_finish != _M_end_of_storage) {
            this->construct(_M_finish, *(_M_finish - 1));
            ++_M_finish;
            T copy = value;
            for (T *last = _M_finish - 2; last != position; --last)
                *last = *(last - 1);
            *position = copy;
        } else {
            const unsigned int length = _M_check_len(1, "vector::_M_insert_aux");
            const unsigned int before = position - _M_start;
            T *start = _M_allocate(length);
            this->construct(start + before, value);
            T *finish = _M_move(_M_start, position, start);
            ++finish;
            finish = _M_move(position, _M_finish, finish);
            _M_deallocate(_M_start);
            _M_start = start;
            _M_finish = finish;
            _M_end_of_storage = start + length;
        }
    }

    void _M_move_backward(T *first, T *last, T *result)
    {
        while (first != last)
            *--result = *--last;
    }

    void _M_assign(T *first, T *last, const T &value)
    {
        for (; first != last; ++first)
            *first = value;
    }

    void _M_fill_insert(T *position, unsigned int count, const T &value)
    {
        if (count == 0)
            return;
        if (static_cast<unsigned int>(_M_end_of_storage - _M_finish) >= count) {
            T copy = value;
            const unsigned int after = _M_finish - position;
            T *const old = _M_finish;
            if (after > count) {
                _M_move(_M_finish - count, _M_finish, _M_finish);
                _M_finish += count;
                _M_move_backward(position, old - count, old);
                _M_assign(position, position + count, copy);
            } else {
                // Insertion behind the last element, the only case here.
                _M_fill(Iterator<T>(_M_finish), count, copy);
                _M_finish += count;
            }
        } else {
            const unsigned int length = _M_check_len(count, "vector::_M_fill_insert");
            const unsigned int before = position - _M_start;
            T *start = _M_allocate(length);
            _M_fill(start + before, count, value);
            T *finish = _M_move(_M_start, position, start);
            finish += count;
            finish = _M_move(position, _M_finish, finish);
            _M_deallocate(_M_start);
            _M_start = start;
            _M_finish = finish;
            _M_end_of_storage = start + length;
        }
    }

    T *_M_start;
    T *_M_finish;
    T *_M_end_of_storage;
};

template<class T, class Allocator>
inline unsigned int vector<T, Allocator>::size() const
{
    return _M_finish - _M_start;
}

}

namespace glitch {
// The counter is a base class, as retail passes its address after a null check.
class ReferenceCounter {
public:
    ReferenceCounter() : referenceCount(0) {}
    void grab() const { __sync_add_and_fetch(&referenceCount, 1); }

    mutable int referenceCount;
};

namespace core {
template <class T> struct vector2d {
    vector2d() {}
    vector2d(T x, T y) : X(x), Y(y) {}
    vector2d(const vector2d &other) : X(other.X), Y(other.Y) {}
    vector2d &operator=(const vector2d &other)
    {
        X = other.X;
        Y = other.Y;
        return *this;
    }

    void set(T x, T y) { X = x; Y = y; }

    T X;
    T Y;
};
typedef vector2d<float> vector2df;

template <class T> struct vector3d {
    vector3d() {}
    vector3d(T x, T y, T z) : X(x), Y(y), Z(z) {}
    vector3d(const vector3d &other) : X(other.X), Y(other.Y), Z(other.Z) {}
    vector3d &operator=(const vector3d &other)
    {
        X = other.X;
        Y = other.Y;
        Z = other.Z;
        return *this;
    }
    T dotProduct(const vector3d &other) const { return X * other.X + Y * other.Y + Z * other.Z; }
    T getLength() const { return sqrtf(X * X + Y * Y + Z * Z); }

    T X;
    T Y;
    T Z;
};
typedef vector3d<float> vector3df;

template <class T> struct dimension2d {
    dimension2d() {}
    dimension2d(T width, T height) : Width(width), Height(height) {}

    T Width;
    T Height;
};

template <class T> struct rect {
    rect() : UpperLeftCorner(0, 0), LowerRightCorner(0, 0) {}
    rect(T x, T y, T x2, T y2) : UpperLeftCorner(x, y), LowerRightCorner(x2, y2) {}
    T getWidth() const { return LowerRightCorner.X - UpperLeftCorner.X; }
    T getHeight() const { return LowerRightCorner.Y - UpperLeftCorner.Y; }

    vector2d<T> UpperLeftCorner;
    vector2d<T> LowerRightCorner;
};

template <class T> class CMatrix4 {
public:
    CMatrix4() : definitelyIdentityMatrix(false) {}

    T M[16];
    bool definitelyIdentityMatrix;
};

template <class T>
inline CMatrix4<T> buildTextureTransform(T rotation, const vector2d<T> &center,
                                         const vector2d<T> &scale)
{
    const T c = cosf(rotation);
    const T s = sinf(rotation);
    const T x = 0 - center.X;
    const T y = 0 - center.Y;
    CMatrix4<T> matrix;
    matrix.M[0] = c * scale.X;
    matrix.M[1] = s * scale.Y;
    matrix.M[2] = 0;
    matrix.M[3] = 0;
    matrix.M[4] = -s * scale.X;
    matrix.M[5] = c * scale.Y;
    matrix.M[6] = 0;
    matrix.M[7] = 0;
    matrix.M[8] = scale.X * (x * c + -s * y) + center.X;
    matrix.M[9] = scale.Y * (x * s + y * c) + center.Y;
    matrix.M[10] = 1;
    matrix.M[11] = 0;
    matrix.M[12] = 0;
    matrix.M[13] = 0;
    matrix.M[14] = 0;
    matrix.M[15] = 1;
    return matrix;
}

template <class T> inline T clamp(T value, T low, T high)
{
    return value > high ? high : (value < low ? low : value);
}
}

namespace video {
class ITexture;
class CMaterial;
}
}

namespace boost {
template <class T> class intrusive_ptr {
public:
    intrusive_ptr() : px(0) {}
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
    void reset() { intrusive_ptr().swap(*this); }
    void swap(intrusive_ptr &other)
    {
        T *object = px;
        px = other.px;
        other.px = object;
    }
    T *get() const { return px; }
    T *operator->() const
    {
        if (!(px != 0))
            __assert2("../../lib/glitch/include/boost/smart_ptr/intrusive_ptr.hpp", 166, __PRETTY_FUNCTION__, "px != 0");
        return px;
    }

private:
    T *px;
};

template <bool Condition, class T = void> struct enable_if_c {
    typedef T type;
};
template <class T> struct enable_if_c<false, T> {};
template <class Condition, class T = void> struct enable_if : enable_if_c<Condition::value, T> {};
}

namespace glitch {
namespace video {
class ITexture;
}
}
namespace boost {
template <> intrusive_ptr<glitch::video::ITexture>::~intrusive_ptr();
}

namespace glitch {
namespace core {
template <class T> class aabbox3d;
template <class T> class triangle3d;
}
}

namespace glitch {
namespace collada {
class CColladaFactory;
}

class IReferenceCounted {
public:
    virtual ~IReferenceCounted();
};

template <class T> class ISharedMemoryBlockHeader {};

namespace video {
enum E_MATERIAL_TYPE { EMT_UNKNOWN_8 = 8 };
enum E_SHADER_PARAMETER_TYPE { ESPT_UNKNOWN_2 = 2, ESPT_UNKNOWN_3 = 3 };
enum E_TEXTURE_COORD { ETC_U, ETC_V, ETC_W };
enum E_TEXTURE_CLAMP { ETCL_UNKNOWN_2 = 2 };
class CVertexAttributeMap;

struct SColor {
    SColor(unsigned char alpha, unsigned char red, unsigned char green, unsigned char blue)
        : red(red), green(green), blue(blue), alpha(alpha)
    {
    }

    unsigned char red;
    unsigned char green;
    unsigned char blue;
    unsigned char alpha;
};

class ITexture : public IReferenceCounted, public ReferenceCounter {
public:
    const core::dimension2d<int> &getSize() const { return size; }
    void setWrap(E_TEXTURE_COORD coordinate, E_TEXTURE_CLAMP mode);
    void removeFromTextureManager() const;

    unsigned char unknown_08[16];
    core::dimension2d<int> size;
    unsigned char unknown_20[48];
    boost::intrusive_ptr<ITexture> alphaTexture;
};

inline void intrusive_ptr_add_ref(const ReferenceCounter *object) { object->grab(); }

inline void intrusive_ptr_release(const ITexture *texture)
{
    if (subtractAndFetch(&texture->referenceCount, 1) == 0) {
        delete texture;
    } else if (texture->referenceCount == 1) {
        boost::intrusive_ptr<ITexture> alphaTexture(texture->alphaTexture);
        texture->removeFromTextureManager();
    }
}

namespace detail {
template <class T> struct SIsValidSetMaterialParamaterOverload {
    enum { value = true };
};

template <class Material, class Header> class IMaterialParameters {
public:
    bool setParameter(unsigned short id, unsigned int index, const core::CMatrix4<float> &value);
    template <class T>
    typename boost::enable_if<SIsValidSetMaterialParamaterOverload<T>, bool>::type
    setParameter(unsigned short id, unsigned int index, const T &value);
};
}

class CMaterialRenderer {
public:
    unsigned short getParameterID(E_SHADER_PARAMETER_TYPE type, unsigned short index, bool unknown) const;
};

class CMaterial : public ReferenceCounter,
                  public detail::IMaterialParameters<CMaterial, ISharedMemoryBlockHeader<CMaterial> > {
public:
    ~CMaterial();
    unsigned char getTechnique() const;
    void removeFromRootSceneNode() const;
    bool drop() const
    {
        if (subtractAndFetch(&referenceCount, 1) == 0) {
            delete this;
            return true;
        }
        return false;
    }

    boost::intrusive_ptr<CMaterialRenderer> renderer;
};

void intrusive_ptr_release(const CMaterialRenderer *renderer);

inline void intrusive_ptr_release(const CMaterial *material)
{
    if (material->referenceCount == 2)
        material->removeFromRootSceneNode();
    if (subtractAndFetch(&material->referenceCount, 1) == 0) {
        material->~CMaterial();
        operator delete(const_cast<CMaterial *>(material));
    }
}

class CMaterialRendererManager {
public:
    boost::intrusive_ptr<CMaterial> createMaterialInstance(E_MATERIAL_TYPE type,
                                                          collada::CColladaFactory *factory);
};

class CTextureManager {
public:
    boost::intrusive_ptr<ITexture> getTexture(const char *path, const char *name);
    void removeTexture(boost::intrusive_ptr<ITexture> &texture);
};

class IVideoDriver {
public:
    virtual ~IVideoDriver();
    virtual void onDelete();
    virtual bool beginScene();
    virtual bool endScene();
    virtual void beginScene2D();
    virtual void endScene2D();
    virtual void draw3DLine(const core::vector3d<float> &, const core::vector3d<float> &, SColor);
    virtual void draw3DLines(core::vector3d<float> *, unsigned short *, SColor *, unsigned int, unsigned int);
    virtual void draw3DTriangle(const core::triangle3d<float> &, SColor);
    virtual void draw3DBox(const core::aabbox3d<float> &, SColor);
    virtual void draw2DLine(const core::vector2d<int> &, const core::vector2d<int> &, SColor);
    virtual void draw2DLines(core::vector2d<int> *, unsigned short *, SColor *, unsigned int, unsigned int);
    virtual void draw2DRectangle(const core::rect<int> &, const core::rect<int> &, const SColor *,
                                 const core::rect<int> *);
    void setMaterial(const boost::intrusive_ptr<CMaterial> &material, unsigned char technique,
                     const boost::intrusive_ptr<CVertexAttributeMap> *attributes);

    unsigned char unknown_04[192];
    CMaterialRendererManager *materialRendererManager;
    CTextureManager *textureManager;
};
}
}

glitch::video::IVideoDriver *GetVideoDriver();

struct Device {
    unsigned char unknown_00[8];
    glitch::video::IVideoDriver *videoDriver;
};

class Application {
public:
    void GetScreenDimensions(int &width, int &height) const;
    void GetScreenScaleFactors(float &x, float &y) const;

    static Application *s_application;

    unsigned char unknown_00000[0x17abc];
    Device *device;
};

namespace Structs {
struct Location {
    unsigned char unknown_00[8];
    bool isInterior; // the name is inferred
    int right;
    int bottom;
    int left;
    int top;
    const char *mapPath;
};
}

class BoundingBox;
class Character;
class LevelObject;
class Rtti;
class Vector3;
class Vehicle;
class b2Body;
namespace Structs {
class GameObjectBasic;
}
namespace glitch {
namespace core {
class quaternion;
}
namespace scene {
class ISceneNode;
}
}

class Object {
public:
    virtual const Rtti *GetRtti() const;
    virtual glitch::scene::ISceneNode *grabSceneNode(int id, void ***parameters, bool unknown);
    virtual void dropSceneNode();
    virtual void setupSceneNode(int id, glitch::scene::ISceneNode *node, int unknown, void **parameters);
    virtual void enable();
    virtual void disable();
    virtual ~Object();
    virtual void Release();
    virtual int getProperty(int property) const;
    virtual void setProperty(int property, int value);
    virtual bool isTaggedForKill() const;
    virtual void notify(int event, LevelObject *source);
    virtual int getTargetingOffset() const;
    virtual void loadSceneNode(bool unknown);
    virtual void WarmUp();
    virtual void OnSpawn();
    virtual void OnDespawn();
    virtual void setSpawnType(int type);
    virtual int getSpawnType();
    virtual int getReputationReward() const;
    virtual int getHighlightOffset() const;
    virtual unsigned short GetMeshID() const;
    virtual unsigned short GetMatID() const;
    virtual unsigned short GetTriID() const;
    virtual int GetTriUID() const;
    virtual bool IsVisible() const;
    virtual glitch::core::vector3df GetPosition() const;
    virtual const glitch::core::quaternion &GetRotation() const;
    virtual glitch::core::vector3d<float> GetRight() const;
    virtual glitch::core::vector3df GetFront() const;
    virtual void SetPosition(const glitch::core::vector3d<float> &);
    virtual void SetRotation(const glitch::core::vector3d<float> &direction);
    virtual void SetRotation(const glitch::core::quaternion &rotation);
    virtual void moveTo(LevelObject *other);
    virtual b2Body *getBody() const;
    virtual int getMaxHealth() const;
    virtual int getHealth() const;
    virtual bool isDead() const;
    virtual bool isAlive() const;
    virtual float getSpeed() const;
    virtual Vector3 getLinearVelocity() const;
    virtual float getHeight() const;
    virtual float getLockScale() const;
    virtual float getLockOffset() const;
    virtual void notifyTargeted(bool targeted, Character *character);
    virtual glitch::scene::ISceneNode *getSkinMesh();
    virtual const BoundingBox &getBoundingBox();
    virtual void Update(int elapsed);
    virtual void Stop();
    virtual void init();
    virtual void clean();
    virtual int applyDamage(int damage, int type, LevelObject *attacker, int unknown);
    virtual void debug(glitch::video::IVideoDriver *driver);
    virtual bool playSFX(int sound);
    virtual void hide(bool update);
    virtual void show(bool update);
    virtual void notifyDespawned(LevelObject *object);
    virtual void *getSunOcclusion();
    virtual float updateSunOcclusion();
    virtual void onSetLod(unsigned char);
    virtual bool hasLod() const;
    virtual bool canDelete() const;
    virtual void addToDebugger();
    virtual void removeFromDebugger();
    virtual void Load(const Structs::GameObjectBasic &data, glitch::collada::CColladaFactory *factory);
    virtual void accelerate(float amount);
    virtual void brake(float amount) const;
    virtual void turn(bool right, float intensity);
    virtual void motionPitch(float pitch);
    virtual bool hasFinishedEnteringVehicle() const;
    virtual void die(bool unknown1, bool unknown2);
    virtual void setWeapon(int type);
    virtual LevelObject *getAttacker() const;
    virtual void updatePhysic(int elapsed);
    virtual void updateSceneNode(int);
    virtual void updateVisibility();
    virtual void render();
    virtual void updateState();
    virtual void setVehicle(Vehicle *newVehicle);
    virtual Object *getVehicle() const;
};

class Player : public Object {
public:
    static Player *s_player;
};

class TargetMarker {
public:
    TargetMarker();
    ~TargetMarker();
    static TargetMarker *getInstance()
    {
        static TargetMarker map;
        return &map;
    }

    unsigned char unknown_00[8];
    float rotation;
    unsigned char unknown_0c[16];
};

class Map {
public:
    Map();
    ~Map();
    void clean();
    void draw();
    glitch::core::vector2d<int> getWorldPointInMapCoords(const glitch::core::vector2d<int> &point);
    glitch::core::vector2d<int> getWorldPointInWorldCoords(const glitch::core::vector2d<int> &point);

    static void initMap(Map *map);
    static void _positionMapOnPoint(glitch::core::vector2df &point);
    static Map *getMap(int index);
    static void loadMap(const Structs::Location &location, int index);

private:
    static Map *s_map;
    static int s_iPadOffSet;
    static float m_zoom;
    static float m_minZoom;
    static glitch::core::rect<int> m_visiblePix;
    static glitch::core::dimension2d<int> m_mapDisplayArea;
    static glitch::core::dimension2d<int> m_exteriorMapSize;
    static glitch::core::rect<float> m_exteriorWorldCoords;

    boost::intrusive_ptr<glitch::video::ITexture> texture;
    float rotation;
    float zoom;
    bool isInterior;
    glitch::core::vector2df center;
    glitch::core::vector2d<int> position;
    glitch::core::rect<int> source;
    glitch::core::rect<float> worldCoords;
    glitch::core::vector2df origin;
    float pixelsPerUnit;
    float unitsPerPixel;
    boost::intrusive_ptr<glitch::video::CMaterial> material;
    unsigned short matrixParameter;
    unsigned short textureParameter;
};

extern std::vector<Map *, GameAllocator<Map *> > s_maps;

void Map::loadMap(const Structs::Location &location, int index)
{
    if (index < s_maps.size() && s_maps[index])
        return;
    Map *map = new Map();
    glitch::video::IVideoDriver *driver = GetVideoDriver();
    if (map->texture.get())
        driver->textureManager->removeTexture(map->texture);
    map->texture = driver->textureManager->getTexture(location.mapPath, 0);
    glitch::video::ITexture *texture = map->texture.operator->();
    texture->setWrap(glitch::video::ETC_U, glitch::video::ETCL_UNKNOWN_2);
    texture->setWrap(glitch::video::ETC_V, glitch::video::ETCL_UNKNOWN_2);
    texture->setWrap(glitch::video::ETC_W, glitch::video::ETCL_UNKNOWN_2);
    const float top = location.top;
    const float left = location.left;
    map->origin = glitch::core::vector2df(left, top);
    map->worldCoords = glitch::core::rect<float>(location.left, location.top, location.right, location.bottom);
    const float width = map->texture->getSize().Width;
    map->pixelsPerUnit = width / map->worldCoords.getWidth();
    map->unitsPerPixel = map->worldCoords.getWidth() / width;
    if (index >= static_cast<unsigned int>(s_maps.end() - s_maps.begin())) {
        int i = s_maps.size();
        s_maps.resize(index + 1);
        for (; i < s_maps.size(); ++i)
            s_maps[i] = 0;
    }
    s_maps[index] = map;
    map->isInterior = location.isInterior;
    if (!map->isInterior) {
        m_exteriorMapSize = map->texture->getSize();
        m_exteriorWorldCoords = map->worldCoords;
    }
}
