// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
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
namespace video {
enum E_ORIENTATION { EO_DEFAULT };
}
}

class LevelObject {
public:
    int getMapIcon() const;
};

class MenuFlash {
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

class MenuMgr {
public:
    MenuMgr();
    ~MenuMgr();
    __attribute__((used)) static MenuMgr *getInstance()
    {
        static MenuMgr mgr;
        return &mgr;
    }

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

private:
    typedef std::list<TrackingSpot, GameAllocator<TrackingSpot> > TrackingSpotList;

    unsigned char unknown_00[156];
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
    static const int s_cheatActivationSequence[8];
};

void MenuMgr::AddTrackingSpot(LevelObject *object)
{
    if (std::find(trackingSpots.begin(), trackingSpots.end(), TrackingSpot::Finder(object)) == trackingSpots.end()) {
        trackingSpots.push_back(TrackingSpot(object, object->getMapIcon(), trackingSpotCount));
        ++trackingSpotCount;
    }
}

void MenuMgr::ReleaseTrackingSpot(LevelObject *object)
{
    TrackingSpotList::iterator it = trackingSpots.begin();
    const TrackingSpotList::iterator end = trackingSpots.end();
    while (it != end) {
        TrackingSpotList::iterator next = it;
        ++next;
        if (*it == TrackingSpot::Finder(object))
            trackingSpots.erase(it);
        it = next;
    }
}

void MenuMgr::SaveDataForBestCheat(int first, int second)
{
    unknown_f0 = first;
    unknown_f4 = second;
}

void MenuMgr::asianFontEnable()
{
    asianFont = StringManager::isAsian(Application::s_application->getStringManager()->getLanguage());
}

int MenuMgr::GetAutoLineFeed() { return 17; }

void MenuMgr::SetOrientation(glitch::video::E_ORIENTATION value)
{
    orientation = value;
    orientationChanged = true;
}

void MenuMgr::EnterShopMenu(bool enter)
{
    if (enter && !shopsFlash)
        LoadShopsFlash();
    inShopMenu = enter;
}

MenuFlash *MenuMgr::GetShopsFlash()
{
    if (!shopsFlash)
        LoadShopsFlash();
    return shopsFlash;
}

void MenuMgr::LoadShopsFlash()
{
    shopsFlash = new ("../../project_vs2008/../sources_spec/Game/Menus/NativeMenuMgr.cpp", 2677, 1)
        MenuFlash("WeaponShopLayout", "./shops.abc");
    if (gIsIPhone5)
        RescaleForIPhone5("./shops.abc", shopsFlash);
}

// Order in which the two corner zones have to be touched.
const int MenuMgr::s_cheatActivationSequence[8] = {0, 0, 1, 1, 0, 1, 1, 0};
