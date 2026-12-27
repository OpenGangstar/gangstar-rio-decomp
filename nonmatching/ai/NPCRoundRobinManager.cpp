// FLAGS: -O3 -fno-strict-aliasing -fsigned-char

#define SOURCE_FILE "e:\\HRP\\GangstarRio\\project_vs2008/../sources/Game/Gangstar/NPCRoundRobinManager.cpp"

void *CustomAlloc(unsigned int size, const char *file, int line, int hint);

inline void *operator new(unsigned int, void *place) throw() { return place; }
inline void *operator new(unsigned int size, const char *file, int line) { return CustomAlloc(size, file, line, 1); }

namespace glitch {
namespace core {
template <class T> struct vector3d {
    vector3d() {}
    vector3d(T x, T y, T z) : X(x), Y(y), Z(z) {}

    vector3d operator-(const vector3d &other) const { return vector3d(X - other.X, Y - other.Y, Z - other.Z); }
    T getLengthSQ() const { return X * X + Y * Y + Z * Z; }
    T getDistanceFromSQ(const vector3d &other) const
    {
        return vector3d(X - other.X, Y - other.Y, Z - other.Z).getLengthSQ();
    }

    T X, Y, Z;
};
}
}
typedef glitch::core::vector3d<float> vector3df;

// The parts of the GCC 4.4 list used here. The names of the two list functions
// are not in the retail symbol table.
struct ListNodeBase {
    void hook(ListNodeBase *position);
    void unhook();

    ListNodeBase *next;
    ListNodeBase *previous;
};

template <class T> struct ListNode : public ListNodeBase {
    T value;
};

template <class T> class ListIterator {
public:
    ListIterator() {}
    explicit ListIterator(ListNodeBase *node) : node(node) {}

    T &operator*() const { return static_cast<ListNode<T> *>(node)->value; }
    ListIterator &operator++()
    {
        node = node->next;
        return *this;
    }
    bool operator==(const ListIterator &other) const { return node == other.node; }
    bool operator!=(const ListIterator &other) const { return node != other.node; }

    ListNodeBase *node;
};

template <class T> class ListBase {
public:
    ListBase()
    {
        m_head.next = &m_head;
        m_head.previous = &m_head;
    }
    ~ListBase()
    {
        ListNodeBase *node = m_head.next;
        while (node != &m_head) {
            ListNodeBase *current = node;
            node = node->next;
            ::operator delete(current);
        }
    }

protected:
    ListNodeBase m_head;
};

template <class T> class List : protected ListBase<T> {
public:
    typedef ListIterator<T> iterator;

    iterator begin() { return iterator(this->m_head.next); }
    iterator end() { return iterator(&this->m_head); }
    bool empty() const { return &this->m_head == this->m_head.next; }
    unsigned int size()
    {
        unsigned int count = 0;
        for (const ListNodeBase *node = this->m_head.next; node != &this->m_head; node = node->next)
            ++count;
        return count;
    }
    void push_back(const T &value)
    {
        ListNode<T> *node = static_cast<ListNode<T> *>(::operator new(sizeof(ListNode<T>)));
        new (&node->value) T(value);
        node->hook(&this->m_head);
    }
    void erase(iterator position)
    {
        position.node->unhook();
        ::operator delete(position.node);
    }
};

class Character {
public:
    virtual void unknown_v000(); virtual void unknown_v004(); virtual void unknown_v008();
    virtual void unknown_v00c(); virtual void unknown_v010(); virtual void unknown_v014();
    virtual void unknown_v018(); virtual void unknown_v01c(); virtual void unknown_v020();
    virtual void unknown_v024(); virtual void unknown_v028(); virtual void unknown_v02c();
    virtual void unknown_v030(); virtual void unknown_v034(); virtual void unknown_v038();
    virtual void unknown_v03c(); virtual void unknown_v040(); virtual void unknown_v044();
    virtual void unknown_v048(); virtual void unknown_v04c(); virtual void unknown_v050();
    virtual void unknown_v054(); virtual void unknown_v058(); virtual void unknown_v05c();
    virtual void unknown_v060(); virtual void unknown_v064(); virtual void unknown_v068();
    virtual vector3df getPosition() const;

    bool isCurrentMainAnimationSkippable() const;

    unsigned char m_unknown_004[2428];
    bool m_isAnimationUpdated;  // name inferred
};

class CameraManager {
public:
    static CameraManager *getInstance();
    const vector3df &getPosition() const;
};

struct PhonePerf {
    unsigned char unknown_00[184];
    int animationSkippingFarDistance;
    int numberOfNPCPerFrame;
};

extern PhonePerf *gPhonePerf;
extern bool gRoundRobinManagerActivated;
extern bool gTestSkippableAnimation;
extern int gNumberOfNPCPerFrame;
extern float gAnimationSkippingFarDistance;

// Spreads the animation updates of distant characters over several frames.
class NPCRoundRobinManager {
public:
    NPCRoundRobinManager();
    ~NPCRoundRobinManager();

    static NPCRoundRobinManager *getInstance();

    void AddObject(Character *character);
    void Remove(Character *character);
    void UpdateProperties();
    void Update();

private:
    typedef List<Character *> CharacterList;

    void advance()
    {
        ++m_current;
        if (m_current == m_characters.end())
            m_current = m_characters.begin();
    }

    static NPCRoundRobinManager *m_Instance;

    CharacterList m_characters;
    CharacterList::iterator m_current;
};

// Compiles to 508 bytes against 500. Retail shares the code that sets the flag for
// near characters with the unskippable case; this source emits it twice.
void NPCRoundRobinManager::Update()
{
    CharacterList::iterator current = m_current;
    if (!gRoundRobinManagerActivated) {
        for (CharacterList::iterator it = m_characters.begin(); it != m_characters.end(); ++it)
            (*it)->m_isAnimationUpdated = true;
        return;
    }
    if (m_characters.empty())
        return;
    m_characters.size();
    if (current == m_characters.end())
        m_current = current = m_characters.begin();
    CharacterList::iterator first = current;
    CharacterList::iterator last = m_characters.end();
    int count = 0;
    const float farDistance = gAnimationSkippingFarDistance * gAnimationSkippingFarDistance * 100.0f * 100.0f;
    do {
        Character *character = *m_current;
        const float distance = character->getPosition().getDistanceFromSQ(CameraManager::getInstance()->getPosition());
        if (distance >= farDistance) {
            if (count < gNumberOfNPCPerFrame) {
                character->m_isAnimationUpdated = true;
                ++count;
                last = m_current;
            } else if (!gTestSkippableAnimation || character->isCurrentMainAnimationSkippable()) {
                character->m_isAnimationUpdated = false;
            } else {
                character->m_isAnimationUpdated = true;
            }
        } else {
            character->m_isAnimationUpdated = true;
        }
        advance();
    } while (m_current != first);
    if (last != m_characters.end()) {
        ++last;
        m_current = last == m_characters.end() ? m_characters.begin() : last;
    }
}
