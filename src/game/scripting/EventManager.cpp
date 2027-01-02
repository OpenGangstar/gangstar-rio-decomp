// FLAGS: -O3 -fstack-protector -fno-strict-aliasing -fsigned-char
// Adapted from gangstar-mv-decomp src/game/scripting/EventManager.cpp. Rio uses the
// libstdc++ containers of GCC 4.4.3 where Miami uses STLport.

typedef __SIZE_TYPE__ size_t;

void* CustomAlloc(size_t size);
void CustomFree(void* memory, int hint);

inline void* operator new(size_t, void* place) throw() { return place; }

template <class T>
class GameAllocator {
public:
    template <class U>
    struct rebind {
        typedef GameAllocator<U> other;
    };

    GameAllocator() {}
    GameAllocator(const GameAllocator&) {}
    template <class U>
    GameAllocator(const GameAllocator<U>&) {}
    ~GameAllocator() {}

    T* allocate(size_t count) { return static_cast<T*>(CustomAlloc(count * sizeof(T))); }
    void deallocate(T* memory, size_t) { CustomFree(memory, 0); }
    void construct(T* place, const T& value) { ::new (static_cast<void*>(place)) T(value); }
    void destroy(T* object) { object->~T(); }
};

namespace std {

template <class T>
class allocator {
public:
    allocator() {}
    allocator(const allocator&) {}
    ~allocator() {}

    T* allocate(size_t count) { return static_cast<T*>(::operator new(count * sizeof(T))); }
    void deallocate(T* memory, size_t) { ::operator delete(memory); }
    void destroy(T* object) { object->~T(); }
};

template <class T>
struct less {
    bool operator()(const T& left, const T& right) const { return left < right; }
};

template <class First, class Second>
struct pair {
    typedef First first_type;

    pair(const First& first, const Second& second) : first(first), second(second) {}

    First first;
    Second second;
};

template <class Pair>
struct _Select1st {
    const typename Pair::first_type& operator()(const Pair& value) const { return value.first; }
};

struct _List_node_base {
    _List_node_base* _M_next;
    _List_node_base* _M_prev;

    void hook(_List_node_base* position) throw();
    void unhook() throw();
};

template <class T>
struct _List_node : _List_node_base {
    T _M_data;
};

template <class T>
struct _List_iterator {
    explicit _List_iterator(_List_node_base* node) : _M_node(node) {}
    T& operator*() const { return static_cast<_List_node<T>*>(_M_node)->_M_data; }
    _List_iterator& operator++()
    {
        _M_node = _M_node->_M_next;
        return *this;
    }
    bool operator==(const _List_iterator& other) const { return _M_node == other._M_node; }
    bool operator!=(const _List_iterator& other) const { return _M_node != other._M_node; }

    _List_node_base* _M_node;
};

template <class T>
struct _List_const_iterator {
    explicit _List_const_iterator(const _List_node_base* node) : _M_node(node) {}
    const T& operator*() const { return static_cast<const _List_node<T>*>(_M_node)->_M_data; }
    _List_const_iterator& operator++()
    {
        _M_node = _M_node->_M_next;
        return *this;
    }
    bool operator!=(const _List_const_iterator& other) const { return _M_node != other._M_node; }

    const _List_node_base* _M_node;
};

template <class T, class Alloc>
class _List_base {
protected:
    typedef _List_node<T> Node;
    typedef typename Alloc::template rebind<Node>::other NodeAlloc;

    struct _List_impl : public NodeAlloc {
        _List_impl() : NodeAlloc(), _M_node() {}

        _List_node_base _M_node;
    };

    _List_base() : _M_impl() { _M_init(); }
    ~_List_base() { _M_clear(); }

    Node* _M_get_node() { return _M_impl.NodeAlloc::allocate(1); }
    void _M_put_node(Node* node) { _M_impl.NodeAlloc::deallocate(node, 1); }
    void _M_init()
    {
        this->_M_impl._M_node._M_next = &this->_M_impl._M_node;
        this->_M_impl._M_node._M_prev = &this->_M_impl._M_node;
    }
    void _M_clear()
    {
        Node* current = static_cast<Node*>(this->_M_impl._M_node._M_next);
        while (current != &this->_M_impl._M_node) {
            Node* node = current;
            current = static_cast<Node*>(current->_M_next);
            Alloc(static_cast<NodeAlloc&>(this->_M_impl)).destroy(&node->_M_data);
            _M_put_node(node);
        }
    }

    _List_impl _M_impl;
};

template <class T, class Alloc>
class list : protected _List_base<T, Alloc> {
    typedef _List_base<T, Alloc> Base;
    typedef typename Base::Node Node;
    using Base::_M_impl;

public:
    typedef _List_iterator<T> iterator;
    typedef _List_const_iterator<T> const_iterator;

    list() : Base() {}
    list(const list& other) : Base()
    {
        const_iterator first = other.begin();
        const_iterator last = other.end();
        for (; first != last; ++first)
            push_back(*first);
    }

    iterator begin() { return iterator(_M_impl._M_node._M_next); }
    iterator end() { return iterator(&_M_impl._M_node); }
    const_iterator begin() const { return const_iterator(_M_impl._M_node._M_next); }
    const_iterator end() const { return const_iterator(&_M_impl._M_node); }
    bool empty() const { return _M_impl._M_node._M_next == &_M_impl._M_node; }
    size_t size() const
    {
        const_iterator first = begin();
        const_iterator last = end();
        int count = 0;
        while (first != last) {
            ++first;
            ++count;
        }
        return count;
    }
    T& front() { return *begin(); }
    void push_back(const T& value) { _M_insert(end(), value); }
    iterator erase(iterator position)
    {
        iterator next(position._M_node->_M_next);
        _M_erase(position);
        return next;
    }
    void pop_front() { _M_erase(begin()); }
    void clear()
    {
        Base::_M_clear();
        Base::_M_init();
    }

private:
    Node* _M_create_node(const T& value)
    {
        Node* node = this->_M_get_node();
        Alloc(static_cast<typename Base::NodeAlloc&>(_M_impl)).construct(&node->_M_data, value);
        return node;
    }
    void _M_insert(iterator position, const T& value)
    {
        Node* node = _M_create_node(value);
        node->hook(position._M_node);
    }
    void _M_erase(iterator position)
    {
        position._M_node->unhook();
        Node* node = static_cast<Node*>(position._M_node);
        Alloc(static_cast<typename Base::NodeAlloc&>(_M_impl)).destroy(&node->_M_data);
        this->_M_put_node(node);
    }
};

enum _Rb_tree_color { _S_red, _S_black };

struct _Rb_tree_node_base {
    _Rb_tree_color _M_color;
    _Rb_tree_node_base* _M_parent;
    _Rb_tree_node_base* _M_left;
    _Rb_tree_node_base* _M_right;
};

_Rb_tree_node_base* _Rb_tree_increment(_Rb_tree_node_base* node);
const _Rb_tree_node_base* _Rb_tree_increment(const _Rb_tree_node_base* node);
const _Rb_tree_node_base* _Rb_tree_decrement(const _Rb_tree_node_base* node);
_Rb_tree_node_base* _Rb_tree_rebalance_for_erase(_Rb_tree_node_base* node, _Rb_tree_node_base& header);
void _Rb_tree_insert_and_rebalance(bool insertLeft, _Rb_tree_node_base* node,
                                   _Rb_tree_node_base* parent, _Rb_tree_node_base& header) throw();

template <class Value>
struct _Rb_tree_node : _Rb_tree_node_base {
    Value _M_value_field;
};

template <class Value>
struct _Rb_tree_iterator {
    explicit _Rb_tree_iterator(_Rb_tree_node_base* node) : _M_node(node) {}
    Value& operator*() const { return static_cast<_Rb_tree_node<Value>*>(_M_node)->_M_value_field; }
    Value* operator->() const { return &static_cast<_Rb_tree_node<Value>*>(_M_node)->_M_value_field; }
    _Rb_tree_iterator& operator++()
    {
        _M_node = _Rb_tree_increment(_M_node);
        return *this;
    }
    _Rb_tree_iterator operator++(int)
    {
        _Rb_tree_iterator previous = *this;
        _M_node = _Rb_tree_increment(_M_node);
        return previous;
    }
    bool operator==(const _Rb_tree_iterator& other) const { return _M_node == other._M_node; }
    bool operator!=(const _Rb_tree_iterator& other) const { return _M_node != other._M_node; }

    _Rb_tree_node_base* _M_node;
};

template <class Value>
struct _Rb_tree_const_iterator {
    explicit _Rb_tree_const_iterator(const _Rb_tree_node_base* node) : _M_node(node) {}
    _Rb_tree_const_iterator(const _Rb_tree_iterator<Value>& other) : _M_node(other._M_node) {}
    _Rb_tree_const_iterator& operator++()
    {
        _M_node = _Rb_tree_increment(_M_node);
        return *this;
    }
    _Rb_tree_const_iterator& operator--()
    {
        _M_node = _Rb_tree_decrement(_M_node);
        return *this;
    }

    const _Rb_tree_node_base* _M_node;
};

template <class Key, class Value, class KeyOfValue, class Compare, class Alloc = allocator<Value> >
class _Rb_tree {
    typedef _Rb_tree_node_base* BasePtr;
    typedef const _Rb_tree_node_base* ConstBasePtr;
    typedef _Rb_tree_node<Value> Node;

public:
    typedef _Rb_tree_iterator<Value> iterator;
    typedef _Rb_tree_const_iterator<Value> const_iterator;

    _Rb_tree() : compare(), header(), count(0)
    {
        header._M_color = _S_red;
        header._M_parent = 0;
        header._M_left = &header;
        header._M_right = &header;
    }
    ~_Rb_tree() { _M_erase(root()); }

    iterator begin() { return iterator(header._M_left); }
    iterator end() { return iterator(&header); }

    iterator lower_bound(const Key& key) { return lower(root(), headerNode(), key); }
    iterator find(const Key& key)
    {
        iterator position = lower(root(), headerNode(), key);
        return position == end() || Compare()(key, keyOf(position._M_node)) ? end() : position;
    }
    pair<iterator, iterator> equal_range(const Key& key)
    {
        Node* x = root();
        Node* y = headerNode();
        while (x != 0) {
            if (Compare()(keyOf(x), key))
                x = right(x);
            else if (Compare()(key, keyOf(x))) {
                y = x;
                x = left(x);
            } else {
                Node* upperNode = right(x);
                Node* upperParent = y;
                y = x;
                x = left(x);
                return pair<iterator, iterator>(lower(x, y, key), upper(upperNode, upperParent, key));
            }
        }
        return pair<iterator, iterator>(iterator(y), iterator(y));
    }
    void erase(iterator position)
    {
        Node* node = static_cast<Node*>(_Rb_tree_rebalance_for_erase(position._M_node, header));
        destroy(node);
        --count;
    }
    void erase(iterator first, iterator last)
    {
        if (first == begin() && last == end())
            clear();
        else
            while (first != last)
                erase(first++);
    }
    size_t erase(const Key& key)
    {
        pair<iterator, iterator> range = equal_range(key);
        const size_t before = count;
        erase(range.first, range.second);
        return before - count;
    }
    void clear()
    {
        _M_erase(root());
        header._M_left = &header;
        header._M_parent = 0;
        header._M_right = &header;
        count = 0;
    }

    iterator _M_insert_(ConstBasePtr x, ConstBasePtr p, const Value& value);
    pair<iterator, bool> _M_insert_unique(const Value& value);
    // Inserts next to a hint, as the map subscript operator does.
    iterator _M_insert_unique_(const_iterator hint, const Value& value)
    {
        if (hint._M_node == headerNode()) {
            if (count > 0 && Compare()(keyOf(header._M_right), KeyOfValue()(value)))
                return _M_insert_(0, header._M_right, value);
            else
                return _M_insert_unique(value).first;
        } else if (Compare()(KeyOfValue()(value), keyOf(hint._M_node))) {
            const_iterator before = hint;
            if (hint._M_node == header._M_left)
                return _M_insert_(header._M_left, header._M_left, value);
            else if (Compare()(keyOf((--before)._M_node), KeyOfValue()(value))) {
                if (before._M_node->_M_right == 0)
                    return _M_insert_(0, before._M_node, value);
                else
                    return _M_insert_(hint._M_node, hint._M_node, value);
            } else
                return _M_insert_unique(value).first;
        } else if (Compare()(keyOf(hint._M_node), KeyOfValue()(value))) {
            const_iterator after = hint;
            if (hint._M_node == header._M_right)
                return _M_insert_(0, header._M_right, value);
            else if (Compare()(KeyOfValue()(value), keyOf((++after)._M_node))) {
                if (hint._M_node->_M_right == 0)
                    return _M_insert_(0, hint._M_node, value);
                else
                    return _M_insert_(after._M_node, after._M_node, value);
            } else
                return _M_insert_unique(value).first;
        } else
            return iterator(const_cast<BasePtr>(hint._M_node));
    }

    void _M_erase(Node* node)
    {
        while (node != 0) {
            _M_erase(right(node));
            Node* next = left(node);
            destroy(node);
            node = next;
        }
    }

private:
    static const Key& keyOf(ConstBasePtr node)
    {
        return KeyOfValue()(static_cast<const Node*>(node)->_M_value_field);
    }
    static Node* left(BasePtr node) { return static_cast<Node*>(node->_M_left); }
    static Node* right(BasePtr node) { return static_cast<Node*>(node->_M_right); }
    Node* headerNode() { return static_cast<Node*>(&header); }
    Node* root() { return static_cast<Node*>(header._M_parent); }

    void destroy(Node* node)
    {
        allocator<Value>().destroy(&node->_M_value_field);
        allocator<Node>().deallocate(node, 1);
    }
    iterator lower(Node* x, Node* y, const Key& key)
    {
        while (x != 0) {
            if (!Compare()(keyOf(x), key)) {
                y = x;
                x = left(x);
            } else
                x = right(x);
        }
        return iterator(y);
    }
    iterator upper(Node* x, Node* y, const Key& key)
    {
        while (x != 0) {
            if (Compare()(key, keyOf(x))) {
                y = x;
                x = left(x);
            } else
                x = right(x);
        }
        return iterator(y);
    }

    Compare compare;
    _Rb_tree_node_base header;
    size_t count;
};

template <class Key, class T, class Compare = less<Key>, class Alloc = allocator<pair<const Key, T> > >
class map {
public:
    typedef pair<const Key, T> value_type;
    typedef _Rb_tree<Key, value_type, _Select1st<value_type>, Compare, Alloc> Tree;
    typedef typename Tree::iterator iterator;

    iterator end() { return tree.end(); }
    iterator find(const Key& key) { return tree.find(key); }
    size_t erase(const Key& key) { return tree.erase(key); }
    T& operator[](const Key& key)
    {
        iterator position = tree.lower_bound(key);
        if (position == end() || Compare()(key, (*position).first))
            position = tree._M_insert_unique_(position, value_type(key, T()));
        return (*position).second;
    }

private:
    Tree tree;
};

} // namespace std

class EventManager;

class IEvent {
public:
    enum { MouseButton = 2, MouseWheel = 3 };

    explicit IEvent(int eventID) : eventID(eventID) {}
    virtual ~IEvent() {}
    virtual int getEventID() const;                                          // +8

private:
    int eventID;                            // +4
};

class EvMouseButton : public IEvent {
public:
    EvMouseButton(int button, bool pressed, short x, short y)
        : IEvent(MouseButton), button(button), pressed(pressed), x(x), y(y)
    {
    }

    int button;                             // +8
    bool pressed;                           // +12
    short x;                                // +14
    short y;                                // +16
};

class EvMouseWheel : public IEvent {
public:
    explicit EvMouseWheel(int delta) : IEvent(MouseWheel), delta(delta) {}

    int delta;                              // +8
};

namespace glf {
class InputManager;
}

class IEventReceiver {
public:
    virtual ~IEventReceiver();
    virtual void onEvent(const IEvent* event, const EventManager* manager);  // +8
};

class IUpdatable {
public:
    virtual ~IUpdatable() {}
    virtual void update(double dt);
    virtual bool canUpdate() const;
};

typedef std::list<IEventReceiver*, GameAllocator<IEventReceiver*> > ReceiverList;
typedef std::map<int, ReceiverList> ReceiverMap;

class EventManager : public IUpdatable {
public:
    EventManager();
    virtual ~EventManager();
    virtual void update(double dt);

    // Stand-in for users elsewhere in the retail file: without used GCC does not emit this function.
    __attribute__((used)) static EventManager* getInstance()
    {
        static EventManager s_eventManager;
        return &s_eventManager;
    }
    void _trace(const char* text) const;
    void raiseAsync(const IEvent* event) const;
    bool detach(int eventID, IEventReceiver* receiver);
    bool attach(int eventID, IEventReceiver* receiver);
    void raise(const IEvent& event);
    void raise(const IEvent* event);
    void updateEvents(glf::InputManager& inputManager);
    void refresh();

private:
    struct Registration {
        int eventID;              // +0
        IEventReceiver* receiver; // +4
        bool isAttach;            // +8
    };
    typedef std::list<const IEvent*, GameAllocator<const IEvent*> > EventList;
    typedef std::list<Registration, GameAllocator<Registration> > RegistrationList;

    bool _attach(int eventID, IEventReceiver* receiver);
    bool _detach(int eventID, IEventReceiver* receiver);

    ReceiverMap receivers;                          // +4
    mutable EventList queuedEvents;                 // +28
    RegistrationList pendingRegistrations;          // +36
    int dispatchDepth;                              // +44
};

EventManager::EventManager()
    : dispatchDepth(0)
{
}

void EventManager::_trace(const char*) const
{
}

void EventManager::raiseAsync(const IEvent* event) const
{
    queuedEvents.push_back(event);
}

bool EventManager::detach(int eventID, IEventReceiver* receiver)
{
    Registration registration = {eventID, receiver, false};
    pendingRegistrations.push_back(registration);
    return true;
}

bool EventManager::attach(int eventID, IEventReceiver* receiver)
{
    Registration registration = {eventID, receiver, true};
    pendingRegistrations.push_back(registration);
    return true;
}

// Applies the queued registrations once no event is being dispatched.
void EventManager::refresh()
{
    if (dispatchDepth > 0)
        return;
    for (RegistrationList::iterator it = pendingRegistrations.begin();
         it != pendingRegistrations.end(); ++it) {
        if ((*it).isAttach)
            _attach((*it).eventID, (*it).receiver);
        else
            _detach((*it).eventID, (*it).receiver);
    }
    pendingRegistrations.clear();
}

void EventManager::raise(const IEvent& event)
{
    refresh();
    ++dispatchDepth;
    ReceiverMap::iterator entry = receivers.find(event.getEventID());
    if (entry != receivers.end()) {
        ReceiverList& list = entry->second;
        for (ReceiverList::iterator it = list.begin(); it != list.end(); ++it)
            (*it)->onEvent(&event, this);
    }
    --dispatchDepth;
}

void EventManager::raise(const IEvent* event)
{
    raise(*event);
}

void EventManager::update(double)
{
    while (queuedEvents.size() > 0) {
        const IEvent* event = queuedEvents.front();
        raise(event);
        delete event;
        queuedEvents.pop_front();
    }
}

// Clears the queued-event list; the member lists and the receiver map are then destroyed.
EventManager::~EventManager()
{
    queuedEvents.clear();
}
