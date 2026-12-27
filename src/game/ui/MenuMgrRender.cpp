// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
// The drawing functions of MenuMgr; the rest of the class is in MenuMgr.cpp.
// Partial layouts; members named unknown_ and most other member names are inferred.
#include <stddef.h>

void *CustomAlloc(size_t size);
void *CustomAlloc(size_t size, const char *file, int line, int category);
void CustomFree(void *memory, int unknown);

inline void *operator new(size_t, void *place) throw() { return place; }
inline void *operator new(size_t size, const char *file, int line, int category)
{
    return CustomAlloc(size, file, line, category);
}

namespace std {

template <typename T>
class allocator {
public:
    allocator() {}
    ~allocator() {}
};

template <typename T>
struct char_traits;

template <typename Char, typename Traits, typename Alloc>
class basic_string {
    struct _Rep {
        size_t length;
        size_t capacity;
        int references;

        void _M_dispose(const Alloc &allocator);
    };

public:
    basic_string(const Char *text, const Alloc &allocator = Alloc());
    ~basic_string() { (reinterpret_cast<_Rep *>(data) - 1)->_M_dispose(Alloc()); }

private:
    Char *data;
};

typedef basic_string<char, char_traits<char>, allocator<char> > string;

// Follows libstdc++, whose two link functions are unnamed in retail.
struct _List_node_base {
    _List_node_base *next;
    _List_node_base *previous;

    void hook(_List_node_base *position) throw();
    void unhook() throw();
};

template <typename T, typename Alloc>
class list {
    struct Node : _List_node_base {
        T data;
    };

public:
    struct iterator {
        explicit iterator(_List_node_base *node) : node(node) {}
        T &operator*() const { return static_cast<Node *>(node)->data; }
        T *operator->() const { return &static_cast<Node *>(node)->data; }
        iterator &operator++()
        {
            node = node->next;
            return *this;
        }
        iterator operator++(int)
        {
            const iterator old = *this;
            node = node->next;
            return old;
        }
        bool operator==(const iterator &other) const { return node == other.node; }
        bool operator!=(const iterator &other) const { return node != other.node; }

        _List_node_base *node;
    };

    iterator begin() { return iterator(header.next); }
    iterator end() { return iterator(&header); }
    void push_back(const T &value)
    {
        Node *node = static_cast<Node *>(CustomAlloc(sizeof(Node)));
        new (&node->data) T(value);
        node->hook(&header);
    }
    void erase(iterator position)
    {
        position.node->unhook();
        CustomFree(position.node, 0);
    }

private:
    _List_node_base header;
};

template <typename Iterator, typename T>
inline Iterator find(Iterator first, Iterator last, const T &value)
{
    while (first != last && !(*first == value))
        ++first;
    return first;
}

template <typename T, typename Alloc>
class vector {
public:
    bool empty() const { return start == finish; }
    T &operator[](size_t index) { return start[index]; }
    T &back() { return *(finish - 1); }
    void pop_back() { --finish; }

private:
    T *start;
    T *finish;
    T *endOfStorage;
};

}

template <typename T>
class GameAllocator : public std::allocator<T> {
};

namespace glitch {
class IReferenceCounted;
void intrusive_ptr_release(const IReferenceCounted *object);
}

namespace boost {
template <class T> class intrusive_ptr {
public:
    intrusive_ptr() : px(0) {}
    ~intrusive_ptr()
    {
        if (px)
            intrusive_ptr_release(px);
    }
    T *get() const { return px; }

private:
    T *px;
};
}

namespace glitch {
namespace core {
template <class T> class rect {
public:
    T left, top, right, bottom;
};
}

namespace video {
enum E_ORIENTATION { EO_DEFAULT };
class CVertexAttributeMap;

class CMaterial {
public:
    unsigned char getTechnique() const;
};

class SColor {
public:
    unsigned int value;
};

class IVideoDriver {
public:
    // Only the slots used here have their real signatures; their names are partly inferred.
    virtual void unknown_00();
    virtual void unknown_04();
    virtual void unknown_08();
    virtual void unknown_0c();
    virtual void unknown_10();
    virtual bool beginDraw();
    virtual void endDraw();
    virtual void unknown_1c();
    virtual void unknown_20();
    virtual void unknown_24();
    virtual void unknown_28();
    virtual void unknown_2c();
    virtual void unknown_30();
    virtual void draw2DImage(const core::rect<int> &destination, const core::rect<int> &source, const SColor *color, const core::rect<int> *clip);
    virtual void unknown_38();
    virtual void unknown_3c();
    virtual void unknown_40();
    virtual void unknown_44();
    virtual void unknown_48();
    virtual void unknown_4c();
    virtual void unknown_50();
    virtual void unknown_54();
    virtual void unknown_58();
    virtual void unknown_5c();
    virtual void unknown_60();
    virtual void unknown_64();
    virtual void unknown_68();
    virtual void unknown_6c();
    virtual void unknown_70();
    virtual boost::intrusive_ptr<IReferenceCounted> popRenderTarget();
    virtual void unknown_78();
    virtual void unknown_7c();
    virtual void unknown_80();
    virtual void setOption(int option, bool enabled);
    virtual void unknown_88();
    virtual void clear(int buffers);
    void setMaterial(const boost::intrusive_ptr<CMaterial> &material, unsigned char technique,
                     const boost::intrusive_ptr<CVertexAttributeMap> *attributes);

    unsigned char members_04[116];
    unsigned int renderFlags; // Bit 1 is option 2.
};
}
}

class LevelObject {
public:
    int getMapIcon() const;
};

namespace gameswf {
enum ScreenType { SCREEN_DEFAULT };
enum ScaleMode { SCALE_DEFAULT, SCALE_ONE }; // Value names inferred.

class RenderFX {
public:
    void setViewport(int x, int y, int width, int height);
    void setBounds(int x, int y, int width, int height, ScaleMode mode);
    void render(ScreenType screen);
};
}

namespace glf {
class App {
public:
    static App *GetInstance();
};
}

extern bool reloadTexture;

class MenuFlash : public gameswf::RenderFX {
public:
    MenuFlash(const char *name, const char *file);
    virtual ~MenuFlash();

private:
    unsigned char unknown_04[276];
};

class StringManager {
public:
    static bool isAsian(int language);
    int getLanguage() const { return language; }

private:
    unsigned char unknown_00[28];
    int language;
};

class Application {
public:
    static Application *s_application;
    static int GetViewportWidth();
    static int GetViewportHeight();
    StringManager *getStringManager() const { return stringManager; }

private:
    unsigned char unknown_00000[97000];
    StringManager *stringManager;
};

extern bool gIsIPhone5;
void RescaleForIPhone5(std::string file, MenuFlash *flash);

// An object that is shown on the map and in the tracking view.
struct TrackingSpot {
    TrackingSpot(LevelObject *object, int icon, int index) : object(object), icon(icon), index(index), unknown_0c(0) {}
    bool operator==(LevelObject *other) const { return other == object; }
    struct Finder {
        explicit Finder(LevelObject *object) : object(object) {}
        LevelObject *object;
    };
    bool operator==(const Finder &finder) const { return finder.object == object; }

    LevelObject *object;
    int icon;
    int index;
    int unknown_0c;
};

extern glitch::core::rect<int> g_colorDestRect;
extern glitch::core::rect<int> g_sourceRect;
glitch::video::IVideoDriver *GetVideoDriver();

class MenuMgr {
public:
    MenuMgr();
    ~MenuMgr();
    static MenuMgr *getInstance();

    void AddTrackingSpot(LevelObject *object);
    void ReleaseTrackingSpot(LevelObject *object);
    void Unload();
    void SaveDataForBestCheat(int first, int second);
    void asianFontEnable();
    int GetAutoLineFeed();
    void SetOrientation(glitch::video::E_ORIENTATION value);
    void EnterShopMenu(bool enter);
    MenuFlash *GetShopsFlash();
    void LoadShopsFlash();
    void DrawBlur();
    void Render();

private:
    typedef std::list<TrackingSpot, GameAllocator<TrackingSpot> > TrackingSpotList;

    unsigned char unknown_00[136];
    boost::intrusive_ptr<glitch::video::CMaterial> blurMaterial;
    unsigned char unknown_8c[16];
    glitch::video::E_ORIENTATION orientation;
    bool orientationChanged;
    std::vector<MenuFlash *, GameAllocator<MenuFlash *> > flashes;
    MenuFlash *shopsFlash;
    unsigned char unknown_b4[2];
    bool inShopMenu;
    unsigned char unknown_b7[18];
    bool asianFont;
    unsigned char unknown_ca[34];
    int trackingSpotCount;
    int unknown_f0;
    int unknown_f4;
    int unknown_f8;
    TrackingSpotList trackingSpots;
};

static glitch::video::SColor s_blurColor;

void MenuMgr::DrawBlur()
{
    glitch::video::IVideoDriver *driver = GetVideoDriver();
    driver->popRenderTarget();
    driver->setMaterial(blurMaterial, blurMaterial.get() ? blurMaterial.get()->getTechnique() : 255, 0);
    driver->clear(-1);
    driver->beginDraw();
    const bool enabled = (driver->renderFlags & 2) != 0;
    driver->setOption(2, false);
    driver->draw2DImage(g_colorDestRect, g_sourceRect, &s_blurColor, 0);
    driver->setOption(2, enabled);
    driver->endDraw();
}

// Inferred: the static variable is initialised at run time, although the value is constant.
static inline float getMovieAspectRatio() { return 4.0f / 3.0f; }

void MenuMgr::Render()
{
    if (flashes.empty())
        return;
    glf::App::GetInstance();
    reloadTexture = true;
    const int width = Application::GetViewportWidth();
    const int height = Application::GetViewportHeight();
    flashes[0]->setViewport(0, 0, width, height);
    static float aspectRatio = getMovieAspectRatio();
    flashes[0]->setBounds(0, 0, width, static_cast<int>(width / aspectRatio + 1.0f), gameswf::SCALE_ONE);
    flashes[0]->render(gameswf::SCREEN_DEFAULT);
    glf::App::GetInstance();
    reloadTexture = false;
}
