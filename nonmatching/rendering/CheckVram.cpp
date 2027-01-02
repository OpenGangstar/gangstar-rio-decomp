// FLAGS: -O3 -fno-strict-aliasing -fsigned-char -fstack-protector
// NONMATCHING after seven attempts: 2,360 bytes; retail has 2,368. The control flow, the stack frame and the growth of
// the vector agree. Open:
// - the last loop keeps isVerbose in fp and spills the address of unitNames in retail, here it is the other way round
//   (two instructions, and with them the slots of the spilled values).
// "used" on _M_check_len() and getTexture() keeps their own copies, so that GCC expands them late and with their own
// block frequencies; that gave retail's second computation of the new size in the vector's growth.
// Tried later without gain: fourteen forms of the vector's helpers (size, max_size, _M_check_len, allocate, destroy),
// "used" on the other 27 small functions, and 20 forms of the last loop.
// Round 11, one attempt: PFDTable with its real bound, so that GCC treats it as read-only. The code stays the same.
// Round 14, five attempts. The count as a local that is read again after ++i corrects the comparisons of the insertion
// sort (0x3e0) and of i with the count (0x5c4), whose operands were exchanged. Without effect on the register of
// isVerbose: copies of it, forms of getUnit() and unitNames, the printing as a helper of its own, __builtin_expect, and
// the limit for cold blocks.
// Round 17, five attempts (the limit): 44 compiler flags; 40 forms of the last loop and of getUnit(); 40 forms of the main
// loop and of the mipmap loop; 48 forms of getTexture(), of the release and of the tests in the main loop; 30 further
// forms of these tests, also with one hint each. No better form. In the register allocator's dump the two values
// compete for the last register of the loop with costs of 530 (isVerbose) and 560 (the address of unitNames), so retail's
// estimates differ only slightly. A lower estimate of the whole function (entry 68 instead of 80) was not enough.
// CheckVram: lists the textures and the video memory they use. Partial layouts; members without a retail accessor
// have inferred names.
#include <stddef.h>

struct FILE;
extern "C" {
size_t strlen(const char *text);
char *strrchr(const char *text, int character);
void *memmove(void *destination, const void *source, size_t size);
int printf(const char *format, ...);
int sprintf(char *buffer, const char *format, ...);
FILE *fopen(const char *path, const char *mode);
size_t fread(void *data, size_t size, size_t count, FILE *file);
int fseek(FILE *file, long offset, int origin);
long ftell(FILE *file);
int fclose(FILE *file);
}

const int SEEK_END = 2;

inline void *operator new(size_t, void *place) throw() { return place; }

// Not named in retail.
int atomicIncrement(int volatile *value, int amount);
int atomicDecrement(int volatile *value, int amount); // the count that is left

namespace __gnu_cxx {
template <typename Iterator, typename Container>
class __normal_iterator {
public:
    typedef int difference_type;
    typedef typename Container::value_type value_type;

    explicit __normal_iterator(const Iterator &position) : current(position) {}
    __typeof__(**(Iterator *)0) &operator*() const { return *current; }
    __normal_iterator &operator++()
    {
        ++current;
        return *this;
    }
    __normal_iterator &operator--()
    {
        --current;
        return *this;
    }
    __normal_iterator operator+(const difference_type &count) const { return __normal_iterator(current + count); }
    const Iterator &base() const { return current; }

private:
    Iterator current;
};

template <typename Iterator, typename Container>
inline bool operator==(const __normal_iterator<Iterator, Container> &left,
                       const __normal_iterator<Iterator, Container> &right)
{
    return left.base() == right.base();
}

template <typename Iterator, typename Container>
inline bool operator!=(const __normal_iterator<Iterator, Container> &left,
                       const __normal_iterator<Iterator, Container> &right)
{
    return left.base() != right.base();
}

template <typename Iterator, typename Container>
inline typename __normal_iterator<Iterator, Container>::difference_type operator-(
    const __normal_iterator<Iterator, Container> &left, const __normal_iterator<Iterator, Container> &right)
{
    return left.base() - right.base();
}
}

namespace std {
void __throw_length_error(const char *message) __attribute__((noreturn));
void __throw_bad_alloc() __attribute__((noreturn));

template <typename T>
inline const T &max(const T &a, const T &b)
{
    return a < b ? b : a;
}

// Retail calls this function.
template <class T, class Alloc>
T *__uninitialized_move_a(T *first, T *last, T *result, Alloc &allocator);

// The parts of libstdc++'s vector that are used here, in the shape of GCC 4.4.
template <class T> class allocator {
public:
    size_t max_size() const { return size_t(-1) / sizeof(T); }
    T *allocate(size_t count)
    {
        // The hint is in libstdc++'s own source.
        if (__builtin_expect(count > max_size(), false))
            std::__throw_bad_alloc();
        return static_cast<T *>(::operator new(count * sizeof(T)));
    }
};

template <class T, class Alloc = allocator<T> >
class vector : private Alloc {
public:
    typedef T value_type;
    typedef __gnu_cxx::__normal_iterator<T *, vector> iterator;

    vector() : start(0), finish(0), endOfStorage(0) {}
    ~vector()
    {
        destroy(start, finish);
        if (start)
            ::operator delete(start);
    }
    size_t size() const __attribute__((pure)); // Retail calls this function where it checks the length.
    size_t count() const { return finish - start; }
    size_t max_size() const { return size_t(-1) / sizeof(T); }
    iterator begin() { return iterator(start); }
    iterator end() { return iterator(finish); }
    T &operator[](size_t index) { return start[index]; }
    void clear()
    {
        destroy(start, finish);
        finish = start;
    }
    void push_back(const T &value)
    {
        if (finish != endOfStorage) {
            construct(finish, value);
            ++finish;
        } else {
            _M_insert_aux(end(), value);
        }
    }

private:
    static void destroy(T *first, T *last)
    {
        for (; first != last; ++first)
            first->~T();
    }
    static void construct(T *place, const T &value) { new (static_cast<void *>(place)) T(value); }
    T *allocate(size_t count)
    {
        return count != 0 ? static_cast<Alloc *>(this)->allocate(count) : 0;
    }
    __attribute__((used)) size_t _M_check_len(size_t count, const char *message) const
    {
        if (max_size() - size() < count)
            __throw_length_error(message);
        const size_t length = size() + std::max(size(), count);
        return length < size() || length > max_size() ? max_size() : length;
    }
    void _M_insert_aux(iterator position, const T &value)
    {
        if (finish != endOfStorage) {
            construct(finish, *(finish - 1));
            ++finish;
            T const copied = value;
            memmove(position.base() + 1, position.base(), (finish - 2 - position.base()) * sizeof(T));
            *position = copied;
        } else {
            const size_t length = _M_check_len(1, "vector::_M_insert_aux");
            const size_t before = position - begin();
            T *newStart = allocate(length);
            T *newFinish = newStart;
            construct(newStart + before, value);
            newFinish = std::__uninitialized_move_a(start, position.base(), newStart, static_cast<Alloc &>(*this));
            ++newFinish;
            newFinish = std::__uninitialized_move_a(position.base(), finish, newFinish, static_cast<Alloc &>(*this));
            destroy(start, finish);
            if (start)
                ::operator delete(start);
            start = newStart;
            finish = newFinish;
            endOfStorage = newStart + length;
        }
    }

    T *start;
    T *finish;
    T *endOfStorage;
};

// Retail calls these functions.
template <typename Iterator, typename Size> void __introsort_loop(Iterator first, Iterator last, Size depth);
template <typename Iterator> void __insertion_sort(Iterator first, Iterator last);

template <typename Iterator, typename T>
inline void __unguarded_linear_insert(Iterator last, T value)
{
    Iterator next = last;
    --next;
    while (value < *next) {
        *last = *next;
        last = next;
        --next;
    }
    *last = value;
}

template <typename Iterator>
inline void __unguarded_insertion_sort(Iterator first, Iterator last)
{
    for (Iterator i = first; i != last; ++i)
        std::__unguarded_linear_insert(i, typename Iterator::value_type(*i));
}

template <typename Iterator>
inline void sort(Iterator first, Iterator last)
{
    if (first != last) {
        std::__introsort_loop(first, last, (31 - __builtin_clz(last - first)) * 2);
        if (last - first > 16) {
            std::__insertion_sort(first, first + 16);
            std::__unguarded_insertion_sort(first + 16, last);
        } else {
            std::__insertion_sort(first, last);
        }
    }
}

struct _Rb_tree_node_base {
    int color;
    _Rb_tree_node_base *parent;
    _Rb_tree_node_base *left;
    _Rb_tree_node_base *right;
};

const _Rb_tree_node_base *_Rb_tree_increment(const _Rb_tree_node_base *node);
}

namespace glitch {
class IReferenceCountedBase {
public:
    mutable int volatile referenceCount;
};

class IReferenceCounted {
public:
    virtual ~IReferenceCounted();
};

inline void intrusive_ptr_add_ref(const IReferenceCountedBase *object)
{
    atomicIncrement(&object->referenceCount, 1);
}

namespace video {
class ITexture;
void intrusive_ptr_release(const ITexture *texture);
}
}

namespace boost {
template <class T> class intrusive_ptr {
public:
    intrusive_ptr(T *object) : px(object)
    {
        if (px)
            intrusive_ptr_add_ref(px);
    }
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
    T *get() const { return px; }

private:
    T *px;
};
template <> intrusive_ptr<glitch::video::ITexture>::~intrusive_ptr();
}

namespace glf {
class Mutex {
public:
    void Lock();
    void Unlock();

private:
    int unknown_00[12];
};
}

namespace glitch {
namespace video {
enum E_PIXEL_FORMAT {
    EPF_L8, EPF_L16, EPF_A8, EPF_A8L8, EPF_L8A8, EPF_R5G6B5, EPF_A4R4G4B4, EPF_R4G4B4A4, EPF_A1R5G5B5,
    EPF_R5G5B5A1, EPF_R8G8B8, EPF_B8G8R8, EPF_A8R8G8B8, EPF_B8G8R8A8, EPF_R8G8B8A8, EPF_A8B8G8R8,
    EPF_A2B10G10R10, EPF_COMPRESSED_RGB_S3TC_DXT1, EPF_COMPRESSED_RGBA_S3TC_DXT1, EPF_COMPRESSED_RGBA_S3TC_DXT3,
    EPF_COMPRESSED_RGBA_S3TC_DXT5, EPF_COMPRESSED_RGB_PVRTC_2BPP, EPF_COMPRESSED_RGBA_PVRTC_2BPP,
    EPF_COMPRESSED_RGB_PVRTC_4BPP, EPF_COMPRESSED_RGBA_PVRTC_4BPP, EPF_COMPRESSED_RGB_PVRTCII_2BPP,
    EPF_COMPRESSED_RGBA_PVRTCII_2BPP, EPF_COMPRESSED_RGB_PVRTCII_4BPP, EPF_COMPRESSED_RGBA_PVRTCII_4BPP,
    EPF_COMPRESSED_ETC1_RGB8, EPF_COMPRESSED_ETC1_RGB8_NATIVE_DMP, EPF_COMPRESSED_ETC1_ALPHA_RGB8_A4_NATIVE_DMP,
    EPF_COMPRESSED_ATC_RGB, EPF_COMPRESSED_ATC_RGBA_EXPLICIT_ALPHA, EPF_COMPRESSED_ATC_RGBA_INTERPOLATED_ALPHA,
    EPF_COMPRESSED_3DC_X, EPF_COMPRESSED_3DC_XY, EPF_RGB16F, EPF_RGBA16F, EPF_RGB32F, EPF_RGBA32F, EPF_LF,
    EPF_DEPTH16, EPF_DEPTH24, EPF_DEPTH32, EPF_DEPTH24_STENCIL8, EPF_STENCIL1, EPF_STENCIL4, EPF_STENCIL8,
    EPF_UNKNOWN
};

namespace pixel_format {
unsigned int computeMipmapSizeInBytes(E_PIXEL_FORMAT format, unsigned int width, unsigned int height,
                                      unsigned char level, unsigned int unknown);
namespace detail {
struct SPixelFormatDescription {
    unsigned char unknown_00[21];
    unsigned char bytesPerPixel;
    unsigned char unknown_16[18];
};
extern const SPixelFormatDescription PFDTable[50]; // the symbol has 2,000 bytes
}
}

class ITexture : public IReferenceCounted, public IReferenceCountedBase {
public:
    void removeFromTextureManager() const;

    const char *name;
    unsigned char unknown_0c[12];
    int width;
    int height;
    unsigned char unknown_20[16];
    unsigned int unknown_30; // bits 5 to 10: the pixel format
    unsigned char unknown_34[7];
    unsigned char mipMapCount;
    unsigned char unknown_3c[16];
    ITexture *source; // the texture that holds the data of this one
    boost::intrusive_ptr<ITexture> alphaTexture;
};

inline void intrusive_ptr_release(const ITexture *texture)
{
    if (atomicDecrement(&texture->referenceCount, 1) == 0) {
        delete texture;
    } else if (texture->referenceCount == 1) {
        boost::intrusive_ptr<ITexture> alphaTexture(texture->alphaTexture);
        texture->removeFromTextureManager();
    }
}

namespace detail {
namespace texturemanager {
struct STextureProperties;
}
}
}

namespace core {
namespace detail {
namespace sidedcollection {
struct SValueTraits;
}

// The textures by name and by number.
template <class Value, class Id, bool Unknown, class Properties, class Traits> class SIDedCollection {
public:
    struct Entry {
        Value value;
        int unknown_04;
    };
    struct Node : std::_Rb_tree_node_base {
        int key[4];
        Id id;
    };

    class const_iterator {
    public:
        explicit const_iterator(const std::_Rb_tree_node_base *node) : node(node) {}
        const Node &operator*() const { return *static_cast<const Node *>(node); }
        const Node *operator->() const { return static_cast<const Node *>(node); }
        const_iterator &operator++()
        {
            node = std::_Rb_tree_increment(node);
            return *this;
        }
        bool operator!=(const const_iterator &other) const { return node != other.node; }

    private:
        const std::_Rb_tree_node_base *node;
    };

    const_iterator begin() const { return const_iterator(header.left); }
    const_iterator end() const { return const_iterator(&header); }
    size_t size() const { return last - first; }
    const Value &get(Id id) const { return id < size() ? first[id].value : Invalid; }

    static Value Invalid;

private:
    int unknown_00;
    std::_Rb_tree_node_base header;
    int count;
    Entry *first;
    Entry *last;
    Entry *limit;
};
}
}

namespace video {
class CTextureManager {
public:
    typedef core::detail::SIDedCollection<boost::intrusive_ptr<ITexture>, unsigned short, false,
                                          detail::texturemanager::STextureProperties,
                                          core::detail::sidedcollection::SValueTraits>
        Collection;

    __attribute__((used)) boost::intrusive_ptr<const ITexture> getTexture(unsigned short id)
    {
        mutex.Lock();
        const boost::intrusive_ptr<const ITexture> texture(collection.get(id).get());
        mutex.Unlock();
        return texture;
    }

    Collection collection;
    unsigned char unknown_24[172];
    glf::Mutex mutex;
};

class IVideoDriver {
public:
    unsigned char unknown_00[200];
    CTextureManager *textureManager;
};
}

class IDevice {
public:
    unsigned char unknown_00[8];
    video::IVideoDriver *driver;
};
}

glitch::IDevice *GetDevice();

struct PvrHeader {
    unsigned int size;
    unsigned int height;
    unsigned int width;
    unsigned int mipMapCount;
    unsigned int flags;
    unsigned int unknown_14[8];
};

struct TextureInfo { // inferred name
    TextureInfo(const char *name, int width, int height, glitch::video::E_PIXEL_FORMAT format, int mipMapCount, int size)
        : name(name), width(width), height(height), format(format), mipMapCount(mipMapCount), size(size)
    {
    }
    bool operator<(const TextureInfo &other) const { return other.size > size; }

    const char *name;
    int width;
    int height;
    glitch::video::E_PIXEL_FORMAT format;
    int mipMapCount;
    int size;
};

static const char *const pixelFormatNames[] = {
    "EPF_L8", "EPF_L16", "EPF_A8", "EPF_A8L8", "EPF_L8A8", "EPF_R5G6B5", "EPF_A4R4G4B4", "EPF_R4G4B4A4",
    "EPF_A1R5G5B5", "EPF_R5G5B5A1", "EPF_R8G8B8", "EPF_B8G8R8", "EPF_A8R8G8B8", "EPF_B8G8R8A8", "EPF_R8G8B8A8",
    "EPF_A8B8G8R8", "EPF_A2B10G10R10", "EPF_COMPRESSED_RGB_S3TC_DXT1", "EPF_COMPRESSED_RGBA_S3TC_DXT1",
    "EPF_COMPRESSED_RGBA_S3TC_DXT3", "EPF_COMPRESSED_RGBA_S3TC_DXT5", "EPF_COMPRESSED_RGB_PVRTC_2BPP",
    "EPF_COMPRESSED_RGBA_PVRTC_2BPP", "EPF_COMPRESSED_RGB_PVRTC_4BPP", "EPF_COMPRESSED_RGBA_PVRTC_4BPP",
    "EPF_COMPRESSED_RGB_PVRTCII_2BPP", "EPF_COMPRESSED_RGBA_PVRTCII_2BPP", "EPF_COMPRESSED_RGB_PVRTCII_4BPP",
    "EPF_COMPRESSED_RGBA_PVRTCII_4BPP", "EPF_COMPRESSED_ETC1_RGB8", "EPF_COMPRESSED_ETC1_RGB8_NATIVE_DMP",
    "EPF_COMPRESSED_ETC1_ALPHA_RGB8_A4_NATIVE_DMP", "EPF_COMPRESSED_ATC_RGB",
    "EPF_COMPRESSED_ATC_RGBA_EXPLICIT_ALPHA", "EPF_COMPRESSED_ATC_RGBA_INTERPOLATED_ALPHA",
    "EPF_COMPRESSED_3DC_X", "EPF_COMPRESSED_3DC_XY", "EPF_RGB16F", "EPF_RGBA16F", "EPF_RGB32F", "EPF_RGBA32F",
    "EPF_LF", "EPF_DEPTH16", "EPF_DEPTH24", "EPF_DEPTH32", "EPF_DEPTH24_STENCIL8", "EPF_STENCIL1",
    "EPF_STENCIL4", "EPF_STENCIL8", "EPF_UNKNOWN"
};

static const char *const unitNames[] = { "b", "kb", "meg", "gig" };

static glitch::video::E_PIXEL_FORMAT getPvrPixelFormat(unsigned int flags)
{
    using namespace glitch::video;
    switch (flags & 0xff) {
    case 1:
        return EPF_A1R5G5B5;
    case 16:
        return EPF_R4G4B4A4;
    case 17:
        return EPF_R5G5B5A1;
    case 18:
        return EPF_R8G8B8A8;
    case 19:
        return EPF_R5G6B5;
    case 21:
        return EPF_R8G8B8;
    case 22:
        return EPF_L8;
    case 23:
        return EPF_L8A8;
    case 24:
        return flags & 0x8000 ? EPF_COMPRESSED_RGBA_PVRTC_2BPP : EPF_COMPRESSED_RGB_PVRTC_2BPP;
    case 25:
        return flags & 0x8000 ? EPF_COMPRESSED_RGBA_PVRTC_4BPP : EPF_COMPRESSED_RGB_PVRTC_4BPP;
    case 32:
        return flags & 0x8000 ? EPF_COMPRESSED_RGBA_S3TC_DXT1 : EPF_COMPRESSED_RGB_S3TC_DXT1;
    case 33:
    case 34:
        return EPF_COMPRESSED_RGBA_S3TC_DXT3;
    case 35:
    case 36:
        return EPF_COMPRESSED_RGBA_S3TC_DXT5;
    case 54:
        return EPF_COMPRESSED_ETC1_RGB8;
    default:
        return EPF_UNKNOWN;
    }
}

// Divides the size by 1024 until it fits and gives the name of the unit; the name of the function is inferred.
static inline const char *getUnit(float &size)
{
    int unit = 0;
    while (size > 1024.0f) {
        size /= 1024.0f;
        ++unit;
    }
    return unitNames[unit];
}

unsigned int CheckVram(bool isVerbose)
{
    using namespace glitch::video;
    CTextureManager *const manager = GetDevice()->driver->textureManager;
    std::vector<TextureInfo> textures;
    for (CTextureManager::Collection::const_iterator it = manager->collection.begin(); it != manager->collection.end();
         ++it) {
        const ITexture *texture = manager->getTexture(it->id).get();
        if (!texture)
            continue;
        const char *const name = texture->name;
        if (!name)
            continue;
        if (texture->source)
            texture = texture->source;
        const int width = texture->width;
        const int height = texture->height;
        const int mipMapCount = texture->mipMapCount;
        E_PIXEL_FORMAT format = static_cast<E_PIXEL_FORMAT>((texture->unknown_30 >> 5) & 63);

        char path[256];
        sprintf(path, "_packIos/%s", name);
        FILE *file = fopen(path, "rb");
        if (!file) {
            const char *const parenthesis = strrchr(name, ')');
            if (parenthesis) {
                sprintf(path, "_packIos/%s", parenthesis + 1);
                file = fopen(path, "rb");
            }
        }
        if (file) {
            PvrHeader header;
            fread(&header, sizeof(header), 1, file);
            fseek(file, 0, SEEK_END);
            ftell(file);
            fclose(file);
            format = getPvrPixelFormat(header.flags);
        }

        int size;
        if (mipMapCount > 0) {
            size = 0;
            for (int i = 0; i < mipMapCount; ++i)
                size += pixel_format::computeMipmapSizeInBytes(format, width, height, i, 0);
        } else {
            size = pixel_format::detail::PFDTable[format].bytesPerPixel * (width * height);
        }
        textures.push_back(TextureInfo(name, width, height, format, mipMapCount, size));
    }

    std::sort(textures.begin(), textures.end());

    int i = 0;
    unsigned int total = 0;
    for (size_t count = textures.count(); i < count; ++i, count = textures.count()) {
        if (isVerbose) {
            const TextureInfo &info = textures[i];
            float size = info.size;
            const char *const unit = getUnit(size);
            printf("%s %*c -> ", info.name, 64 - strlen(info.name), ' ');
            char text[256];
            sprintf(text, "%dx%d %d mm %s", info.width, info.height, info.mipMapCount, pixelFormatNames[info.format]);
            printf("%s %*c -> %.02f %s\n", text, 64 - strlen(text), ' ', size, unit);
        }
        total += textures[i].size;
    }
    if (isVerbose) {
        float size = total;
        const char *const unit = getUnit(size);
        printf("%d textures, total vram: %.02f %s\n", textures.count(), size, unit);
    }
    return total;
}
