// FLAGS: -O3 -fno-strict-aliasing -fsigned-char --param large-unit-insns=0 --param inline-unit-growth=60
// Unfinished. The other functions of the class match in src/game/hud/Map.cpp.
// - _positionMapOnPoint: 716 bytes, retail 660. Retail converts the texture size to floating point later.
// - draw: 712 bytes instead of 736; the products of the matrix are ordered differently
// - getWorldPointInMapCoords and getWorldPointInWorldCoords: retail reads the size of the exterior map after its world
//   rectangle and we read it before.
// - loadMap: 1212 bytes, retail 1244. The loops that fill the vector of maps differ.
//
// Adapted from gangstar-mv-decomp src/game/hud/Map.cpp. Rio keeps one map for each location.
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

inline const unsigned int &max(const unsigned int &a, const unsigned int &b)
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
        if (count < size())
            _M_erase_at_end(_M_start + count);
        else
            _M_fill_insert(_M_finish, count - size(), value);
    }

private:
    unsigned int max_size() const { return 0xffffffffu / sizeof(T); }
    unsigned int _M_check_len(unsigned int count, const char *message) const
    {
        if (max_size() - size() < count)
            __throw_length_error(message);
        const unsigned int length = size() + max(size(), count);
        return length < size() || length > max_size() ? max_size() : length;
    }

    T *_M_allocate(unsigned int count) { return count != 0 ? this->allocate(count) : 0; }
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

    void _M_fill(T *first, unsigned int count, const T &value)
    {
        for (; count > 0; --count, ++first)
            this->construct(first, value);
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

    void _M_fill_insert(T *position, unsigned int count, const T &value)
    {
        if (count == 0)
            return;
        if (static_cast<unsigned int>(_M_end_of_storage - _M_finish) >= count) {
            // Only insertion at the end is needed here.
            T copy = value;
            _M_fill(_M_finish, count, copy);
            _M_finish += count;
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
    virtual void unknownSlot00();
    virtual void unknownSlot04();
    virtual void unknownSlot08();
    virtual void unknownSlot0c();
    virtual void unknownSlot10();
    virtual void unknownSlot14();
    virtual void unknownSlot18();
    virtual void unknownSlot1c();
    virtual void unknownSlot20();
    virtual void unknownSlot24();
    virtual void unknownSlot28();
    virtual void unknownSlot2c();
    virtual void unknownSlot30();
    virtual void draw2DImage(const core::rect<int> &destination, const core::rect<int> &source, const SColor *colors,
                             bool useAlphaChannel);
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

class Object {
public:
    virtual void unknownSlot00();
    virtual void unknownSlot04();
    virtual void unknownSlot08();
    virtual void unknownSlot0c();
    virtual void unknownSlot10();
    virtual void unknownSlot14();
    virtual void unknownSlot18();
    virtual void unknownSlot1c();
    virtual void unknownSlot20();
    virtual void unknownSlot24();
    virtual void unknownSlot28();
    virtual void unknownSlot2c();
    virtual void unknownSlot30();
    virtual void unknownSlot34();
    virtual void unknownSlot38();
    virtual void unknownSlot3c();
    virtual void unknownSlot40();
    virtual void unknownSlot44();
    virtual void unknownSlot48();
    virtual void unknownSlot4c();
    virtual void unknownSlot50();
    virtual void unknownSlot54();
    virtual void unknownSlot58();
    virtual void unknownSlot5c();
    virtual void unknownSlot60();
    virtual void unknownSlot64();
    virtual void unknownSlot68();
    virtual glitch::core::vector3df GetPosition() const;
    virtual void unknownSlot70();
    virtual void unknownSlot74();
    virtual glitch::core::vector3df GetFront() const;
    virtual void unknownSlot7c();
    virtual void unknownSlot80();
    virtual void unknownSlot84();
    virtual void unknownSlot88();
    virtual void unknownSlot8c();
    virtual void unknownSlot90();
    virtual void unknownSlot94();
    virtual void unknownSlot98();
    virtual void unknownSlot9c();
    virtual void unknownSlota0();
    virtual void unknownSlota4();
    virtual void unknownSlota8();
    virtual void unknownSlotac();
    virtual void unknownSlotb0();
    virtual void unknownSlotb4();
    virtual void unknownSlotb8();
    virtual void unknownSlotbc();
    virtual void unknownSlotc0();
    virtual void unknownSlotc4();
    virtual void unknownSlotc8();
    virtual void unknownSlotcc();
    virtual void unknownSlotd0();
    virtual void unknownSlotd4();
    virtual void unknownSlotd8();
    virtual void unknownSlotdc();
    virtual void unknownSlote0();
    virtual void unknownSlote4();
    virtual void unknownSlote8();
    virtual void unknownSlotec();
    virtual void unknownSlotf0();
    virtual void unknownSlotf4();
    virtual void unknownSlotf8();
    virtual void unknownSlotfc();
    virtual void unknownSlot100();
    virtual void unknownSlot104();
    virtual void unknownSlot108();
    virtual void unknownSlot10c();
    virtual void unknownSlot110();
    virtual void unknownSlot114();
    virtual void unknownSlot118();
    virtual void unknownSlot11c();
    virtual void unknownSlot120();
    virtual void unknownSlot124();
    virtual void unknownSlot128();
    virtual void unknownSlot12c();
    virtual void unknownSlot130();
    virtual void unknownSlot134();
    virtual void unknownSlot138();
    virtual void unknownSlot13c();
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

namespace boost {
template intrusive_ptr<glitch::video::CMaterial>::~intrusive_ptr();
}

// Centres the visible part of the current map on a point of the world, within margins around the texture.
void Map::_positionMapOnPoint(glitch::core::vector2df &point)
{
    float scaleX = 0.0f;
    float scaleY = 0.0f;
    Application::s_application->GetScreenScaleFactors(scaleX, scaleY);
    const float relativeX = (point.X - s_map->worldCoords.UpperLeftCorner.X) / s_map->worldCoords.getWidth();
    const float relativeY = 1.0f - (point.Y - s_map->worldCoords.UpperLeftCorner.Y) / s_map->worldCoords.getHeight();
    const float width = s_map->texture->getSize().Width;
    const float height = s_map->texture->getSize().Height;
    int x = static_cast<int>(relativeX * width);
    int y = static_cast<int>(relativeY * height);
    x = static_cast<int>(x - m_mapDisplayArea.Width * 0.5f);
    y = static_cast<int>(y - m_mapDisplayArea.Height * 0.5f);
    const int marginX = m_mapDisplayArea.Width / 3;
    const int marginY = m_mapDisplayArea.Height / 8;
    int right;
    int bottom;
    if (x < -marginX) {
        x = -marginX;
        right = x + m_mapDisplayArea.Width;
    } else {
        right = x + m_mapDisplayArea.Width;
        const float limit = width + (scaleX - 1.0f) * 480.0f;
        if (right > marginX / 3 + limit) {
            x = static_cast<int>(limit - m_mapDisplayArea.Width + marginX / 3);
            right = x + m_mapDisplayArea.Width;
        }
    }
    if (y < -marginY) {
        y = -marginY;
        bottom = y + m_mapDisplayArea.Height;
    } else {
        bottom = y + m_mapDisplayArea.Height;
        const float limit = height + (scaleY - 1.0f) * 320.0f;
        if (bottom > marginY + limit) {
            y = static_cast<int>(limit - m_mapDisplayArea.Height + marginY);
            bottom = y + m_mapDisplayArea.Height;
        }
    }
    m_visiblePix = glitch::core::rect<int>(x, y, right, bottom);
    m_zoom = s_map->zoom = 1.0f;
    s_map->center = glitch::core::vector2df(0.0f, 0.0f);
    s_map->source = m_visiblePix;
}

// The texture matrix rotates and zooms the map around its centre. A map at the top of the screen records its
// horizontal scaling offset.
void Map::draw()
{
    float scaleX = 0.0f;
    float scaleY = 0.0f;
    Application::s_application->GetScreenScaleFactors(scaleX, scaleY);
    const glitch::core::CMatrix4<float> matrix =
        glitch::core::buildTextureTransform(rotation, center, glitch::core::vector2df(zoom, zoom));
    material->setParameter(matrixParameter, 0, matrix);
    material->setParameter(textureParameter, 0, texture);
    GetVideoDriver()->setMaterial(material, material.get() ? material.get()->getTechnique() : 255, 0);

    const int width = abs(source.getWidth());
    const int height = abs(source.getHeight());
    glitch::video::SColor colors[4] = {
        glitch::video::SColor(255, 255, 255, 255), glitch::video::SColor(255, 255, 255, 255),
        glitch::video::SColor(255, 255, 255, 255), glitch::video::SColor(255, 255, 255, 255)};
    glitch::core::rect<int> destination(position.X * static_cast<int>(scaleX), position.Y * static_cast<int>(scaleY),
                                        (width + position.X) * static_cast<int>(scaleX),
                                        (height + position.Y) * static_cast<int>(scaleY));
    if (position.Y == 0) {
        s_iPadOffSet = destination.UpperLeftCorner.X - position.X;
        destination.LowerRightCorner.X -= s_iPadOffSet;
        destination.UpperLeftCorner.X = position.X + 6;
    }
    GetVideoDriver()->draw2DImage(destination, source, colors, false);
}

glitch::core::vector2d<int> Map::getWorldPointInMapCoords(const glitch::core::vector2d<int> &point)
{
    float left;
    float top;
    float width;
    float height;
    glitch::core::dimension2d<int> size;
    if (isInterior) {
        left = m_exteriorWorldCoords.UpperLeftCorner.X;
        top = m_exteriorWorldCoords.UpperLeftCorner.Y;
        width = m_exteriorWorldCoords.getWidth();
        height = m_exteriorWorldCoords.getHeight();
        size = m_exteriorMapSize;
    } else {
        left = worldCoords.UpperLeftCorner.X;
        top = worldCoords.UpperLeftCorner.Y;
        width = worldCoords.getWidth();
        height = worldCoords.getHeight();
        size = texture->getSize();
    }
    const float pointX = point.X;
    const float pointY = point.Y;
    return glitch::core::vector2d<int>(static_cast<int>((pointX - left) * size.Width / width),
                                       -static_cast<int>((top + pointY) * size.Height / height));
}

glitch::core::vector2d<int> Map::getWorldPointInWorldCoords(const glitch::core::vector2d<int> &point)
{
    float width;
    float height;
    glitch::core::dimension2d<int> size;
    if (isInterior) {
        width = m_exteriorWorldCoords.getWidth();
        height = m_exteriorWorldCoords.getHeight();
        size = m_exteriorMapSize;
    } else {
        width = worldCoords.getWidth();
        height = worldCoords.getHeight();
        size = texture->getSize();
    }
    return glitch::core::vector2d<int>(static_cast<int>((point.X - 512) * width / size.Width),
                                       -static_cast<int>(height * (point.Y - 512) / size.Height));
}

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
    map->origin = glitch::core::vector2df(location.left, location.top);
    map->worldCoords = glitch::core::rect<float>(location.left, location.top, location.right, location.bottom);
    const float width = map->texture->getSize().Width;
    map->pixelsPerUnit = width / map->worldCoords.getWidth();
    map->unitsPerPixel = map->worldCoords.getWidth() / width;
    if (index >= s_maps.size()) {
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
