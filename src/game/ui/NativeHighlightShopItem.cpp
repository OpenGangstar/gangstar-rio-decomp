// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
// NativeHighlightShopItem at 0x5b1998.
// The explicit instances keep offline copies, so GCC expands those calls late. push_back decides the registers of the
// inlined AddEvent, and isTrue decides the place of its block for "batchable". getLevel is an accessor because retail
// spills its result behind the price.
// The declarations for the event follow src/game/ui/NativeResetGameInfo.cpp.
#include <stddef.h>
extern "C" {
int strcmp(const char *left, const char *right);
size_t strlen(const char *text);
char *strstr(const char *text, const char *part);
int atoi(const char *text);
}

inline void *operator new(size_t, void *place) throw() { return place; }

namespace std {
template <class T> class allocator {
public:
    allocator() throw() {}
    allocator(const allocator &) throw() {}
    ~allocator() throw() {}
};

template <class T> struct char_traits {
    static size_t length(const T *text) { return strlen(text); }
};

// Only the members used by the event code are declared.
template <class Char, class Traits, class Alloc> class basic_string {
    struct _Rep {
        void _M_dispose(const Alloc &allocator);
        static _Rep &_S_empty_rep() { return *reinterpret_cast<_Rep *>(&_S_empty_rep_storage); }
        Char *_M_refdata() { return reinterpret_cast<Char *>(this + 1); }

        size_t length;
        size_t capacity;
        int references;
        static size_t _S_empty_rep_storage[];
    };

    struct _Alloc_hider : Alloc {
        _Alloc_hider(Char *text, const Alloc &allocator) : Alloc(allocator), _M_p(text) {}
        Char *_M_p;
    };

public:
    basic_string() : _M_dataplus(_Rep::_S_empty_rep()._M_refdata(), Alloc()) {}
    basic_string(const Char *text, const Alloc &allocator = Alloc());
    ~basic_string() { _M_rep()->_M_dispose(get_allocator()); }
    basic_string &operator=(const Char *text) { return assign(text); }
    basic_string &assign(const Char *text) { return assign(text, Traits::length(text)); }
    basic_string &assign(const Char *text, size_t count);
    const Char *c_str() const { return _M_dataplus._M_p; }
    Alloc get_allocator() const { return _M_dataplus; }

private:
    _Rep *_M_rep() const { return reinterpret_cast<_Rep *>(_M_dataplus._M_p) - 1; }

    _Alloc_hider _M_dataplus;
};
typedef basic_string<char, char_traits<char>, allocator<char> > string;
extern template class basic_string<char, char_traits<char>, allocator<char> >;

enum _Ios_Iostate { _S_goodbit = 0 };

template <class Char, class Traits> class basic_ostream {
public:
    void *vtable;
};
typedef basic_ostream<char, char_traits<char> > ostream;

class stringbuf {
public:
    string str() const;
    void str(const string &text);

    unsigned char unknown_00[40];
};

class ios {
public:
    void clear(_Ios_Iostate state = _S_goodbit);

    unsigned char unknown_00[136];
};

// Offsets follow the retail call sites; the stream has no names in retail.
class stringstream {
public:
    stringstream();
    ~stringstream();
    string str() const { return buffer.str(); }
    void str(const string &text) { buffer.str(text); }
    void clear() { state.clear(); }
    ostream &output() { return output_stream; }

    unsigned char unknown_00[8];
    ostream output_stream;
    stringbuf buffer;
    ios state;
};

template <class T> struct less {
    bool operator()(const T &left, const T &right) const { return left < right; }
};

template <class First, class Second> struct pair {
    First first;
    Second second;
};

template <class T> class _List_const_iterator;

template <class T> struct _List_node {
    _List_node *next;
    _List_node *previous;
    T value;
};

template <class T> class _List_const_iterator {
public:
    _List_const_iterator() : node(0) {}
    explicit _List_const_iterator(const _List_node<T> *position) : node(position) {}
    const T &operator*() const { return node->value; }
    _List_const_iterator &operator++()
    {
        node = node->next;
        return *this;
    }
    bool operator!=(const _List_const_iterator &other) const { return node != other.node; }

    const _List_node<T> *node;
};

template <class T> class list {
public:
    typedef _List_const_iterator<T> const_iterator;
    const_iterator begin() const { return const_iterator(next); }
    const_iterator end() const
    {
        return const_iterator(reinterpret_cast<const _List_node<T> *>(this));
    }

private:
    _List_node<T> *next;
    _List_node<T> *previous;
};

template <class T, class Alloc = allocator<T> > class vector {
public:
    size_t size() const;

private:
    T *first;
    T *last;
    T *capacity;
};

template <class T> struct _Deque_iterator {
    T *current;
    T *first;
    T *last;
    T **node;
};

template <class T, class Alloc = allocator<T> > class deque {
public:
    void push_back(const T &value)
    {
        if (finish.current != finish.last - 1) {
            ::new (static_cast<void *>(finish.current)) T(value);
            ++finish.current;
        } else {
            _M_push_back_aux(value);
        }
    }

private:
    void _M_push_back_aux(const T &value);

    T **map;
    size_t mapSize;
    _Deque_iterator<T> start;
    _Deque_iterator<T> finish;
};

template <class T, class Sequence = deque<T> > class queue {
public:
    size_t size() const;
    void push(const T &value) { sequence.push_back(value); }

private:
    Sequence sequence;
};

struct _Rb_tree_node_base {
    int color;
    _Rb_tree_node_base *parent;
    _Rb_tree_node_base *left;
    _Rb_tree_node_base *right;
};

template <class Value> struct _Rb_tree_node : _Rb_tree_node_base {
    Value value;
};

template <class Value> struct _Rb_tree_iterator {
    _Rb_tree_iterator() : _M_node() {}
    explicit _Rb_tree_iterator(_Rb_tree_node<Value> *position) : _M_node(position) {}
    bool operator==(const _Rb_tree_iterator &other) const { return _M_node == other._M_node; }

    _Rb_tree_node_base *_M_node;
};

template <class Pair> struct _Select1st {
    template <class First, class Second> const First &operator()(const pair<First, Second> &value) const
    {
        return value.first;
    }
};

template <class Key, class Value, class KeyOfValue, class Compare, class Alloc = allocator<Value> > class _Rb_tree {
    typedef _Rb_tree_node<Value> *_Link_type;

public:
    typedef _Rb_tree_iterator<Value> iterator;
    iterator end() { return iterator(static_cast<_Link_type>(&_M_impl._M_header)); }
    iterator find(const Key &key)
    {
        iterator position = _M_lower_bound(_M_begin(), _M_end(), key);
        return (position == end() || _M_impl._M_key_compare(key, _S_key(position._M_node))) ? end() : position;
    }

private:
    static const Key &_S_key(const _Rb_tree_node_base *node)
    {
        return KeyOfValue()(static_cast<const _Rb_tree_node<Value> *>(node)->value);
    }
    static _Link_type _S_left(_Rb_tree_node_base *node) { return static_cast<_Link_type>(node->left); }
    static _Link_type _S_right(_Rb_tree_node_base *node) { return static_cast<_Link_type>(node->right); }
    _Link_type _M_begin() { return static_cast<_Link_type>(_M_impl._M_header.parent); }
    _Link_type _M_end() { return static_cast<_Link_type>(&_M_impl._M_header); }
    iterator _M_lower_bound(_Link_type node, _Link_type bound, const Key &key)
    {
        while (node != 0)
            if (!_M_impl._M_key_compare(_S_key(node), key)) {
                bound = node;
                node = _S_left(node);
            } else {
                node = _S_right(node);
            }
        return iterator(bound);
    }

    struct _Rb_tree_impl : Alloc {
        Compare _M_key_compare;
        _Rb_tree_node_base _M_header;
        size_t _M_node_count;
    };

    _Rb_tree_impl _M_impl;
};

template <class Key, class T, class Compare = less<Key>, class Alloc = allocator<pair<const Key, T> > > class map {
    typedef _Rb_tree<Key, pair<const Key, T>, _Select1st<pair<const Key, T> >, Compare, Alloc> _Rep_type;

public:
    typedef typename _Rep_type::iterator iterator;
    iterator end() { return _M_t.end(); }
    iterator find(const Key &key) { return _M_t.find(key); }
    T &operator[](const Key &key);

private:
    _Rep_type _M_t;
};
}

namespace Json {
enum ValueType { nullValue = 0, objectValue = 7 };

class Value {
public:
    Value(ValueType type = nullValue);
    Value(int value);
    Value(unsigned int value);
    Value(double value);
    Value(const char *value);
    Value(const std::string &value);
    ~Value();
    Value &operator=(const Value &other);
    Value &operator[](const char *key);

private:
    union ValueHolder {
        int integer;
        unsigned int unsignedInteger;
        double real;
        bool boolean;
        char *string;
        void *map;
    } value;
    unsigned char valueType;
    bool allocated;
    void *comments;
};

std::ostream &operator<<(std::ostream &stream, const Value &value);
}

namespace slim {
// Reads a truth value. The name is inferred.
template <class Char> inline bool isTrue(const Char *text)
{
    return strcmp(text, "true") == 0 || strcmp(text, "TRUE") == 0;
}

class XmlAttribute {
public:
    const char *getString() const { return value; }
    bool getBool() const { return isTrue(value); }

private:
    const char *name;
    const char *value;
};

class XmlNode;
typedef std::list<XmlNode *>::const_iterator NodeIterator;

class XmlNode {
public:
    const char *getName() const { return name; }
    const XmlAttribute *findAttribute(const char *name) const;
    XmlNode *getFirstChild(NodeIterator &iterator) const
    {
        iterator = children.begin();
        if (iterator != children.end())
            return *iterator;
        return 0;
    }
    XmlNode *getNextChild(NodeIterator &iterator) const
    {
        if (iterator != children.end()) {
            ++iterator;
            if (iterator != children.end())
                return *iterator;
        }
        return 0;
    }

private:
    int type;
    const char *name;
    unsigned char unknown_08[20];
    std::list<XmlNode *> children;
};
}

namespace glwt {
class Mutex {
public:
    void Lock();
    void Unlock();

private:
    unsigned char unknown_00[12];
};
}

namespace glot {
class Message;

// The priority is not used by AddEvent; the enumerator name is inferred.
enum eventPriority { eventPriorityNormal };

struct CollectedEvent {
    CollectedEvent() : id(0), type(0) {}

    int id;
    int type;
    std::string data;
};

class TrackingManager {
public:
    static TrackingManager *GetInstance();
    template <class T0, class T1, class T2, class T3, class T4, class T5, class T6, class T7, class T8, class T9,
          class T10, class T11, class T12, class T13, class T14, class T15, class T16, class T17, class T18,
          class T19>
    void AddEvent(int event, eventPriority priority, T0, T1, T2, T3, T4, T5, T6, T7, T8, T9, T10, T11, T12, T13, T14, T15, T16, T17, T18, T19);

private:
    void GlotLog(Json::Value &value, int level);

    static int m_state;

    unsigned char unknown_00[8];
    std::vector<Message *> messages;
    std::vector<Message *> priorityMessages;
    std::queue<CollectedEvent *> collectedEvents;
    glwt::Mutex collectorMutex;
    std::map<int, slim::XmlNode *> events;
    unsigned char unknown_6c[32];
    int internalTimer;
    unsigned char unknown_90[8];
    std::string gameVersion;
    unsigned char unknown_9c[132];
    unsigned char logLevel;
};

// Writes one event as JSON. The definition of the event names each value.
template <class T0, class T1, class T2, class T3, class T4, class T5, class T6, class T7, class T8, class T9,
          class T10, class T11, class T12, class T13, class T14, class T15, class T16, class T17, class T18,
          class T19>
inline void TrackingManager::AddEvent(int event, eventPriority, T0 a0, T1 a1, T2 a2, T3 a3, T4 a4, T5 a5, T6 a6, T7 a7, T8 a8, T9 a9, T10 a10, T11 a11, T12 a12, T13
                                      a13, T14 a14, T15 a15, T16 a16, T17 a17, T18 a18, T19 a19)
{
    std::stringstream stream;
    if (events.find(event) == events.end())
        return;
    slim::XmlNode *const definition = events[event];
    Json::Value root(Json::objectValue);
    root["type"] = event;
    root["ts"] = "INSERT_TS_HERE";
    root["token"] = "INSERT_TOKEN_HERE";
    Json::Value data(Json::objectValue);
    data["ver"] = gameVersion;

    slim::NodeIterator iterator;
    slim::XmlNode *child;
    child = definition->getFirstChild(iterator);
    if (child)
        data[child->getName()] = a0;
    child = definition->getNextChild(iterator);
    if (child)
        data[child->getName()] = a1;
    child = definition->getNextChild(iterator);
    if (child)
        data[child->getName()] = a2;
    child = definition->getNextChild(iterator);
    if (child)
        data[child->getName()] = a3;
    child = definition->getNextChild(iterator);
    if (child)
        data[child->getName()] = a4;
    child = definition->getNextChild(iterator);
    if (child)
        data[child->getName()] = a5;
    child = definition->getNextChild(iterator);
    if (child)
        data[child->getName()] = a6;
    child = definition->getNextChild(iterator);
    if (child)
        data[child->getName()] = a7;
    child = definition->getNextChild(iterator);
    if (child)
        data[child->getName()] = a8;
    child = definition->getNextChild(iterator);
    if (child)
        data[child->getName()] = a9;
    child = definition->getNextChild(iterator);
    if (child)
        data[child->getName()] = a10;
    child = definition->getNextChild(iterator);
    if (child)
        data[child->getName()] = a11;
    child = definition->getNextChild(iterator);
    if (child)
        data[child->getName()] = a12;
    child = definition->getNextChild(iterator);
    if (child)
        data[child->getName()] = a13;
    child = definition->getNextChild(iterator);
    if (child)
        data[child->getName()] = a14;
    child = definition->getNextChild(iterator);
    if (child)
        data[child->getName()] = a15;
    child = definition->getNextChild(iterator);
    if (child)
        data[child->getName()] = a16;
    child = definition->getNextChild(iterator);
    if (child)
        data[child->getName()] = a17;
    child = definition->getNextChild(iterator);
    if (child)
        data[child->getName()] = a18;
    child = definition->getNextChild(iterator);
    if (child)
        data[child->getName()] = a19;

    root["data"] = data;
    stream.output() << root;

    CollectedEvent *collected = new CollectedEvent;
    if (definition->findAttribute("batchable")->getBool())
        collected->type = 2;
    else
        collected->type = 0;
    collected->id = event;
    if (collected->type == 2) {
        data["count"] = 0;
        root["data"] = data;
        stream.str("");
        stream.clear();
        stream.output() << root;
    }
    switch (logLevel) {
    case 0:
        break;
    default: {
            Json::Value log;
            log["EventType"] = collected->type;
            log["Data"] = root;
            log["GlotState"] = m_state;
            log["InternalTimer"] = internalTimer;
            log["CurrentMessageQueueSize"] = static_cast<int>(messages.size());
            log["CurrentPrioMessageQueueSize"] = static_cast<int>(priorityMessages.size());
            log["CollectorQueueSize"] = static_cast<int>(collectedEvents.size());
            GlotLog(log, 1);
        break;
    }
    }
    collected->data = stream.str().c_str();
    collectorMutex.Lock();
    collectedEvents.push(collected);
    collectorMutex.Unlock();
}
}
template void std::deque<glot::CollectedEvent *>::push_back(glot::CollectedEvent *const &);
template bool slim::isTrue(const char *);
template std::map<int, slim::XmlNode *>::iterator std::map<int, slim::XmlNode *>::find(const int &);

namespace gameswf {
class ASValue {
public:
    double toNumber() const;

private:
    unsigned char type;
    unsigned char flags;
    union {
        bool boolean;
        double number;
    } __attribute__((packed, aligned(4))) data;
};

// Only the value stack is known here.
struct ASEnvironment {
    ASValue *values;
};

struct FunctionCall {
    const ASValue &arg(int index) const { return environment->values[firstArgument - index]; }

    ASValue *result;
    int unknown_04;
    int unknown_08;
    ASEnvironment *environment;
    int argumentCount; // unverified
    int firstArgument;
};
}

namespace glwt {
class Referencable {
public:
    virtual ~Referencable();
};

template <class T> class ObjectArray : public Referencable {
public:
    unsigned char unknown_04[20];
    T *first;
    T *last;
};

template <class T> class ObjectArrayRef : public Referencable {
public:
    virtual ~ObjectArrayRef() {}
    unsigned int size() const { return array ? array->last - array->first : 0; }
    T &operator[](unsigned int index) { return array->first[index]; }

private:
    ObjectArray<T> *array;
    T none; // Returned for an index out of range.
};
}

namespace iap {
class StoreItem {
public:
    const char *GetUid() const;
    const char *GetCurrency() const;
    const char *GetProperty(const char *name) const;
    double GetDoubleProperty(const char *name) const;
};
}

class InGameAppStore {
public:
    glwt::ObjectArrayRef<iap::StoreItem *> GetAllItems();

    int unknown_00[3];
    int state;
};

class Application {
public:
    static Application *s_application;

    unsigned char unknown_00[97020];
    InGameAppStore *appStore;
};

class Player {
public:
    int getLevel() const { return unknown_67c + 1; }
    static Player *s_player;

    unsigned char unknown_000[1660];
    int unknown_67c; // sent to the tracking service plus one
};

// Reports to the tracking service which item of the cash shop the player looks at.
void NativeHighlightShopItem(const gameswf::FunctionCall &call)
{
    if (Application::s_application->appStore->state <= 2)
        return;
    const unsigned int index = static_cast<int>(call.arg(0).toNumber());
    glwt::ObjectArrayRef<iap::StoreItem *> items = Application::s_application->appStore->GetAllItems();
    if (index < items.size()) {
        const iap::StoreItem *const item = items[index];
        item->GetProperty("virtual_cash_type");
        const char *currency = item->GetCurrency();
        const char *const name = strstr(currency, "currency=");
        if (name)
            currency = name + 9;
        const double price = item->GetDoubleProperty("price");
        glot::TrackingManager::GetInstance()->AddEvent(20962, glot::eventPriorityNormal, atoi(item->GetUid()), price,
            currency, Player::s_player->getLevel(), 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0);
    }
}
