// FLAGS: -O3 -fno-strict-aliasing -fsigned-char -fstack-protector
// GSInGameMenu::saveTouch: remembers the touches of the map, and for two touches their center and distance.
// Adapted from gangstar-mv-decomp src/game/ui/GSInGameMenu.cpp.

extern "C" {
void *memcpy(void *destination, const void *source, unsigned int size);
int printf(const char *format, ...);
}

void *CustomAlloc(unsigned int size);
void *CustomAlloc(unsigned int size, const char *file, int line, int flags);
void CustomFree(void *pointer, int unknown_1);

inline void *operator new(unsigned int size, const char *file, int line)
{
    return CustomAlloc(size, file, line, 1);
}
inline void *operator new(unsigned int, void *pointer) throw()
{
    return pointer;
}

template <class T> class GameAllocator {
public:
    T *allocate(unsigned int count) { return static_cast<T *>(CustomAlloc(count * sizeof(T))); }
    void deallocate(T *pointer) { CustomFree(pointer, 0); }
};

namespace std {
struct _List_node_base {
    void hook(_List_node_base *position);

    _List_node_base *next;
    _List_node_base *previous;
};

template <class T> struct _List_node : public _List_node_base {
    T data;
};

template <class T, class Allocator> class list {
public:
    typedef _List_node<T> Node;

    class const_iterator {
    public:
        const_iterator(const _List_node_base *node) : node(node) {}
        const T &operator*() const { return static_cast<const Node *>(node)->data; }
        const_iterator &operator++()
        {
            node = node->next;
            return *this;
        }
        bool operator==(const const_iterator &other) const { return node == other.node; }
        bool operator!=(const const_iterator &other) const { return other.node != node; }

    private:
        const _List_node_base *node;
    };

    list()
    {
        head.next = &head;
        head.previous = &head;
    }
    ~list()
    {
        Node *current = static_cast<Node *>(head.next);
        while (current != &head) {
            Node *next = static_cast<Node *>(current->next);
            CustomFree(current, 0);
            current = next;
        }
    }
    const_iterator begin() const { return head.next; }
    const_iterator end() const { return &head; }
    bool empty() const { return head.next == &head; }
    unsigned int size() const
    {
        int count = 0;
        for (const _List_node_base *node = head.next; node != &head; node = node->next)
            ++count;
        return count;
    }
    const T &front() const { return static_cast<const Node *>(head.next)->data; }
    const T &back() const { return static_cast<const Node *>(head.previous)->data; }
    void push_back(const T &value)
    {
        Node *node = static_cast<Node *>(CustomAlloc(sizeof(Node)));
        new (&node->data) T(value);
        node->hook(&head);
    }

private:
    _List_node_base head;
};

}

namespace glitch {
namespace core {
template <class T> struct vector2d {
    vector2d() : X(0), Y(0) {}
    vector2d(T x, T y) : X(x), Y(y) {}
    bool operator==(const vector2d &other) const { return X == other.X && Y == other.Y; }
    bool operator!=(const vector2d &other) const { return X != other.X || Y != other.Y; }
    vector2d(const vector2d &other) : X(other.X), Y(other.Y) {}
    vector2d &operator=(const vector2d &other)
    {
        X = other.X;
        Y = other.Y;
        return *this;
    }

    vector2d &operator+=(const vector2d &other)
    {
        X += other.X;
        Y += other.Y;
        return *this;
    }

    T X, Y;
};
template <class T> struct vector3d;
}
}

typedef glitch::core::vector2d<int> vector2di;

namespace glf {
template <class T> struct Point {
    Point() {}
    Point(const T &x, const T &y) : x(x), y(y) {}
    Point &operator=(const Point &other)
    {
        x = other.x;
        y = other.y;
        return *this;
    }
    bool operator==(const Point &other) const { return x == other.x && y == other.y; }
    bool operator!=(const Point &other) const { return !(*this == other); }

    T x, y;
};

}

typedef std::list<glf::Point<short> *, GameAllocator<glf::Point<short> *> > PointList;

namespace vox {
class EmitterHandle {
public:
    EmitterHandle()
        : id(-1), unknown_10(0), unknown_14(0), unknown_18(0), unknown_1c(0), unknown_20(0)
    {
    }
    virtual ~EmitterHandle();
    EmitterHandle &operator=(const EmitterHandle &other);

private:
    long long id;
    int unknown_10;
    int unknown_14;
    int unknown_18;
    int unknown_1c;
    int unknown_20;
};
}

class StateMachine;

class Rtti;

class StateBase {
public:
    virtual ~StateBase() {}
    virtual const Rtti *GetRtti() const = 0;
    virtual void ctor(const StateMachine *machine) = 0;
    virtual void dtor(const StateMachine *machine) = 0;
    virtual void pause(const StateMachine *machine);
    virtual void resume(const StateMachine *machine);
    virtual void update(StateMachine *machine) = 0;
    virtual void draw(const StateMachine *machine) = 0;
    virtual void draw2d(const StateMachine *machine) = 0;
    virtual void sleep(const StateMachine *machine);
    virtual void wakeup(const StateMachine *machine);
    virtual bool isDrawable();
};

class GSInGameMenu : public StateBase {
public:
    GSInGameMenu();
    virtual ~GSInGameMenu();
    virtual const Rtti *GetRtti() const;
    virtual void ctor(const StateMachine *machine);
    virtual void dtor(const StateMachine *machine);
    virtual void update(StateMachine *machine);
    virtual void draw(const StateMachine *machine);
    virtual void draw2d(const StateMachine *machine);
    virtual void wakeup();

    static void skipFadeIn();
    static void switchFadein(bool fadeIn);
    void stopGameAndGoToMainMenu();
    void UpdateMap();
    void askForClosing();
    void InitMap();
    void setMapPosition(vector2di position);
    void translate(vector2di offset);
    void zoom(int distance);
    void _scrollMap(const PointList &points);
    void _zoomMap(const PointList &points);
    void _replacement();
    void saveTouch(const PointList &points);
    void setNewGPSPosition(vector2di position);
    void handleIpodChange();
    void playIgmMusic();
    bool HandleSetSoundValue();

    static Rtti sRtti;
    static bool s_skipFadeIn;
    static bool s_switchFadeIn;

private:
    enum eState { STATE_ENTER = 0, STATE_OPEN = 1, STATE_CLOSE = 2 };

    int unknown_04;
    vox::EmitterHandle music;
    int state;
    int timer;
    int fadeDuration;
    int unknown_3c;
    long long time;
    vector2di mapPosition;
    vector2di screenSize;
    vector2di unknown_58;
    glf::Point<short> touches[2];
    vector2di unknown_68;
    vector2di gpsPosition;
    bool mapActive;
    bool saveNextTouch;
    bool unknown_7a;
    bool gpsPositionSet;
    bool scrolling;
    bool restartScroll;
    bool mapMoved;
    bool unknown_7f;
    bool goToMainMenu;
    bool openGunRack;
    bool unknown_82;
    bool unknown_83;
    bool drawWorld;
    bool openCustomerCare;
    glf::Point<short> touchCenter;
    int unknown_8c;
    int touchDistance;
    float mapZoom;
    float previousZoom;
    float minimumZoom;
    float maximumZoom;
    float zoomSpeed;
    int mapSize;
};

// Inferred, as is the order of the operands.
static inline bool hasTouches(const PointList &points, unsigned int count)
{
    if (count == points.size())
        return true;
    return false;
}

void GSInGameMenu::saveTouch(const PointList &points)
{
    int index = 0;
    for (PointList::const_iterator it = points.begin(); it != points.end(); ++it) {
        const glf::Point<short> point = **it;
        touches[index++] = point;
    }
    if (hasTouches(points, 2)) {
        float height = static_cast<float>(touches[1].y - touches[0].y);
        float width = static_cast<float>(touches[1].x - touches[0].x);
        glf::Point<short> center(0, (touches[0].y + touches[1].y) / 2);
        center.x = (touches[0].x + touches[1].x) / 2;
        touchCenter = center;
        touchDistance = static_cast<int>(width * width + height * height);
    }
    saveNextTouch = false;
}
