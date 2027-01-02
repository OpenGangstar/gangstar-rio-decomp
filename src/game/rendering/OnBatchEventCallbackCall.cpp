// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
// OnBatchEventCallback::operator(), apart from the destructors because it needs the set of
// the standard library. It keeps the names of the textures that loaded batches use.
extern "C" {
int memcmp(const void *left, const void *right, unsigned int size);
void __assert2(const char *file, int line, const char *function, const char *expression);
}

void operator delete(void *memory);

namespace boost {
template <class T> class intrusive_ptr {
public:
    intrusive_ptr() : px(0) {}
    ~intrusive_ptr();

    T *operator->() const
    {
        px != 0 ? (void)0
                : __assert2("../../lib/glitch/include/boost/smart_ptr/intrusive_ptr.hpp", 166, __PRETTY_FUNCTION__, "px != 0");
        return px;
    }
    T *get() const { return px; }

private:
    T *px;
};

template <bool Condition, class T> struct enable_if_c {
    typedef T type;
};
template <class Condition, class T> struct enable_if : enable_if_c<Condition::value, T> {};
}

namespace glitch {
template <class T> class ISharedMemoryBlockHeader;

namespace video {
enum E_SHADER_PARAMETER_TYPE { ESPT_TEXTURE = 2 };

class ITexture {
public:
    unsigned short getId() const { return id; }

private:
    unsigned char unknown_00[52];
    unsigned short id;
};

namespace detail {
template <class T> struct SIsValidSetMaterialParamaterOverload {
    static const bool value = true;
};

template <class T, class Header> class IMaterialParameters {
public:
    template <class Value>
    typename boost::enable_if<SIsValidSetMaterialParamaterOverload<Value>, bool>::type
    getParameter(unsigned short id, unsigned int index, Value &value) const;
};
}

class CMaterialRenderer {
public:
    unsigned short getParameterID(E_SHADER_PARAMETER_TYPE type, unsigned short index, bool unknown) const;
};

class CMaterial : public detail::IMaterialParameters<CMaterial, ISharedMemoryBlockHeader<CMaterial> > {
public:
    int references;
    boost::intrusive_ptr<CMaterialRenderer> renderer;
};

class CTextureManager {
public:
    const char *getTextureFileName(unsigned short id) const;
};

class IVideoDriver {
public:
    unsigned char unknown_00[200];
    CTextureManager *textureManager;
};
}

// The interface of the callback. Its name is not known.
class IBatchEventCallback {
public:
    virtual ~IBatchEventCallback() {}
    virtual void operator()(unsigned int event, const boost::intrusive_ptr<video::CMaterial> &material) = 0;
};
}

glitch::video::IVideoDriver *GetVideoDriver();

class CStreamTextureManager {
public:
    static CStreamTextureManager *Get();
    void UpdateStreamTexture(const boost::intrusive_ptr<glitch::video::CMaterial> &material, int unknown);
};

// The parts of the standard library that are used here, in the shape of GCC 4.4's headers.
namespace std {
template <class T> struct char_traits;
template <> struct char_traits<char> {
    static int compare(const char *left, const char *right, unsigned int count) { return memcmp(left, right, count); }
};
template <class T> inline const T &min(const T &a, const T &b) { return b < a ? b : a; }
template <class T> class allocator {};
template <class T> struct less {};
template <class T> struct _Identity;

template <class C, class Traits, class Allocator> class basic_string {
    struct _Rep {
        unsigned int length;
        unsigned int capacity;
        int references;

        void _M_dispose(const Allocator &allocator);
    };

public:
    basic_string(const C *text, const Allocator &allocator = Allocator());
    ~basic_string() { rep()->_M_dispose(Allocator()); }

    unsigned int size() const { return rep()->length; }
    int compare(const basic_string &other) const;
    // The same comparison in line, which retail has in the first test of each search.
    int compareInline(const basic_string &other) const
    {
        const unsigned int size = this->size();
        const unsigned int otherSize = other.size();
        int result = Traits::compare(data, other.data, min(size, otherSize));
        if (!result)
            result = size - otherSize;
        return result;
    }

private:
    _Rep *rep() const { return &reinterpret_cast<_Rep *>(data)[-1]; }

    C *data;
};

typedef basic_string<char, char_traits<char>, allocator<char> > string;

struct _Rb_tree_node_base {
    int _M_color;
    _Rb_tree_node_base *_M_parent;
    _Rb_tree_node_base *_M_left;
    _Rb_tree_node_base *_M_right;
};

_Rb_tree_node_base *_Rb_tree_increment(_Rb_tree_node_base *node);
_Rb_tree_node_base *_Rb_tree_decrement(_Rb_tree_node_base *node);
_Rb_tree_node_base *_Rb_tree_rebalance_for_erase(_Rb_tree_node_base *node, _Rb_tree_node_base &header);

template <class T> struct _Rb_tree_node : public _Rb_tree_node_base {
    T _M_value_field;
};

template <class First, class Second> struct pair {
    pair(const First &first, const Second &second) : first(first), second(second) {}

    First first;
    Second second;
};

template <class T> struct _Rb_tree_iterator {
    typedef _Rb_tree_node<T> *_Link_type;

    explicit _Rb_tree_iterator(_Link_type node) : _M_node(node) {}
    _Rb_tree_iterator &operator--()
    {
        _M_node = _Rb_tree_decrement(_M_node);
        return *this;
    }
    _Rb_tree_iterator operator++(int)
    {
        _Rb_tree_iterator previous = *this;
        _M_node = _Rb_tree_increment(_M_node);
        return previous;
    }
    bool operator==(const _Rb_tree_iterator &other) const { return _M_node == other._M_node; }
    bool operator!=(const _Rb_tree_iterator &other) const { return _M_node != other._M_node; }

    _Rb_tree_node_base *_M_node;
};

// Retail's copy of _M_insert_ for the only tree of this type lost the parameter for the tree and
// its name (0x41eae0), so the name of this function is inferred.
void insertTextureName(_Rb_tree_node_base *left, _Rb_tree_node_base *parent, const string &name);

template <class Key, class Value, class KeyOfValue, class Compare, class Allocator> class _Rb_tree {
    typedef _Rb_tree_node<Value> *_Link_type;

public:
    typedef _Rb_tree_iterator<Value> iterator;

    iterator begin() { return iterator(static_cast<_Link_type>(_M_header._M_left)); }
    iterator end() { return iterator(static_cast<_Link_type>(&_M_header)); }
    unsigned int size() const { return _M_node_count; }

    pair<iterator, bool> _M_insert_unique(const Value &value)
    {
        _Link_type x = _M_begin();
        _Link_type y = _M_end();
        bool isLess = true;
        while (x != 0) {
            y = x;
            isLess = value.compareInline(x->_M_value_field) < 0;
            x = isLess ? _S_left(x) : _S_right(x);
        }
        iterator j = iterator(y);
        if (isLess) {
            if (j == begin()) {
                insertTextureName(x, y, value);
                return pair<iterator, bool>(j, true);
            }
            --j;
        }
        if (static_cast<_Link_type>(j._M_node)->_M_value_field.compare(value) < 0) {
            insertTextureName(x, y, value);
            return pair<iterator, bool>(j, true);
        }
        return pair<iterator, bool>(j, false);
    }

    unsigned int erase(const Key &key)
    {
        pair<iterator, iterator> found = equal_range(key);
        const unsigned int oldSize = size();
        erase(found.first, found.second);
        return oldSize - size();
    }

private:
    _Link_type _M_begin() { return static_cast<_Link_type>(_M_header._M_parent); }
    _Link_type _M_end() { return static_cast<_Link_type>(&_M_header); }
    static _Link_type _S_left(_Rb_tree_node_base *node) { return static_cast<_Link_type>(node->_M_left); }
    static _Link_type _S_right(_Rb_tree_node_base *node) { return static_cast<_Link_type>(node->_M_right); }

    void _M_erase(_Rb_tree_node<Value> *node);

    iterator _M_lower_bound(_Link_type x, _Link_type y, const Key &key)
    {
        while (x != 0) {
            if (!(x->_M_value_field.compare(key) < 0))
                y = x, x = _S_left(x);
            else
                x = _S_right(x);
        }
        return iterator(y);
    }
    iterator _M_upper_bound(_Link_type x, _Link_type y, const Key &key)
    {
        while (x != 0) {
            if (key.compare(x->_M_value_field) < 0)
                y = x, x = _S_left(x);
            else
                x = _S_right(x);
        }
        return iterator(y);
    }
    pair<iterator, iterator> equal_range(const Key &key)
    {
        _Link_type x = _M_begin();
        _Link_type y = _M_end();
        while (x != 0) {
            if (x->_M_value_field.compareInline(key) < 0) {
                x = _S_right(x);
            } else if (key.compare(x->_M_value_field) < 0) {
                y = x, x = _S_left(x);
            } else {
                _Link_type xu(x), yu(y);
                y = x, x = _S_left(x);
                xu = _S_right(xu);
                return pair<iterator, iterator>(_M_lower_bound(x, y, key), _M_upper_bound(xu, yu, key));
            }
        }
        return pair<iterator, iterator>(iterator(y), iterator(y));
    }
    void clear()
    {
        _M_erase(_M_begin());
        _M_header._M_left = &_M_header;
        _M_header._M_parent = 0;
        _M_header._M_right = &_M_header;
        _M_node_count = 0;
    }
    void erase(iterator position)
    {
        _Link_type y = static_cast<_Link_type>(_Rb_tree_rebalance_for_erase(position._M_node, _M_header));
        y->_M_value_field.~Value();
        operator delete(y);
        --_M_node_count;
    }
    void erase(iterator first, iterator last)
    {
        if (first == begin() && last == end())
            clear();
        else
            while (first != last)
                erase(first++);
    }

    Compare _M_key_compare;
    _Rb_tree_node_base _M_header;
    unsigned int _M_node_count;
};

template <class Key, class Compare = less<Key>, class Allocator = allocator<Key> > class set {
public:
    void insert(const Key &key) { _M_t._M_insert_unique(key); }
    unsigned int erase(const Key &key) { return _M_t.erase(key); }

private:
    _Rb_tree<Key, Key, _Identity<Key>, Compare, Allocator> _M_t;
};
}

extern bool gUseTexStreaming;
extern std::set<std::string> gBatchLoadedTextures;

class OnBatchEventCallback : public glitch::IBatchEventCallback {
public:
    virtual ~OnBatchEventCallback() {}
    virtual void operator()(unsigned int event, const boost::intrusive_ptr<glitch::video::CMaterial> &material);

private:
    enum { BATCH_LOADED, BATCH_UNLOADED };

    int batchEvent; // name inferred
};

// Retail shares both checks with the rest of its file. As calls they make the paths into the assertions likelier than
// the one that erases a name, which gives the order of the blocks.
template glitch::video::CMaterial *boost::intrusive_ptr<glitch::video::CMaterial>::operator->() const;
template glitch::video::CMaterialRenderer *boost::intrusive_ptr<glitch::video::CMaterialRenderer>::operator->() const;

// Remembers the name of a texture when its batch is loaded and forgets it when the batch is unloaded.
void OnBatchEventCallback::operator()(unsigned int, const boost::intrusive_ptr<glitch::video::CMaterial> &material)
{
    boost::intrusive_ptr<glitch::video::ITexture> texture;
    material->getParameter(material->renderer->getParameterID(glitch::video::ESPT_TEXTURE, 0, false), 0, texture);
    if (texture.get()) {
        const unsigned short id = texture.get()->getId();
        const std::string name(GetVideoDriver()->textureManager->getTextureFileName(id));
        if (batchEvent == BATCH_LOADED)
            gBatchLoadedTextures.insert(name);
        else if (batchEvent == BATCH_UNLOADED)
            gBatchLoadedTextures.erase(name);
    }
    if (gUseTexStreaming)
        CStreamTextureManager::Get()->UpdateStreamTexture(material, batchEvent);
}
