// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
// The local isFixed gives the order at 0x46b050: GCC threads the jump for the first half of the || and puts the copied
// block at the end.
// Slot 0x10 of the scene nodes is onRegisterSceneNode (0x6814f4 in the vtable of CCameraSceneNode) and
// returns a bool, which is why r0 is set last for it. The layers of vector::insert with their category tags fix the two
// stack slots of the insertion. The explicit instances of _M_insert_aux and operator-> stand for retail's late inlining
// and give its block order, and so does the test of the pointers through unspecified_bool_type. The specialisations that
// are only declared are functions that retail calls. DefaultNodes::size() is also one, so the first size, the only one
// that retail expands, goes through expandedSize(). g_midZVal is set twice when gUseFixedDepthField is true: the first
// store leaves no instruction but gives retail's registers.
//
// CCustomSceneManager::drawAll draws one frame. Adapted from gangstar-mv-decomp
// src/game/rendering/CCustomSceneManager.cpp; the vectors follow the libstdc++ headers of the NDK.
//
// Irrlicht 1.4.2: altered excerpts of the scene manager and scene node interfaces.
// Copyright (C) 2002-2008 Nikolaus Gebhardt
// This software is provided 'as-is', without any express or implied
// warranty. In no event will the authors be held liable for any damages
// arising from the use of this software.
// Permission is granted to anyone to use this software for any purpose,
// including commercial applications, and to alter it and redistribute it
// freely, subject to the following restrictions:
// 1. The origin of this software must not be misrepresented; you must not
// claim that you wrote the original software. If you use this software
// in a product, an acknowledgment in the product documentation would be
// appreciated but is not required.
// 2. Altered source versions must be plainly marked as such, and must not be
// misrepresented as being the original software.
// 3. This notice may not be removed or altered from any source distribution.
// Virtual functions carry the names and parameters of retail's vtables. Return types are not part of those names: they
// are inferred, and void may also stand for an unknown one.
// An empty enum stands for one whose values this file does not need.

typedef unsigned int size_t;

extern "C" void __assert2(const char *file, int line, const char *function, const char *expression);
inline void *operator new(size_t, void *place) throw() { return place; }

namespace glitch {
namespace memory {
enum E_MEMORY_HINT { EMH_DEFAULT = 0 };
}
}

void *GlitchAlloc(size_t size, glitch::memory::E_MEMORY_HINT hint);
void GlitchFree(void *memory);

namespace glf {
class Mutex {
public:
    void Lock();
    void Unlock();
};
}

namespace boost {

template <bool Condition, class T> struct enable_if_c {
    typedef T type;
};
template <class T> struct enable_if_c<false, T> {};
template <class Condition, class T = void> struct enable_if : public enable_if_c<Condition::value, T> {};

template <class T> class intrusive_ptr {
public:
    T *get() const { return px; }
    typedef T *intrusive_ptr::*unspecified_bool_type;
    operator unspecified_bool_type() const { return px == 0 ? 0 : &intrusive_ptr::px; }
    bool operator!() const { return px == 0; }
    T *operator->() const
    {
        if (!px)
            __assert2("../../lib/glitch/include/boost/smart_ptr/intrusive_ptr.hpp", 166, __PRETTY_FUNCTION__, "px != 0");
        return px;
    }

private:
    T *px;
};

}

namespace __gnu_cxx {

template <class Pointer, class Container> class __normal_iterator {
public:
    typedef int difference_type;

    __normal_iterator() : current(Pointer()) {}
    explicit __normal_iterator(const Pointer &pointer) : current(pointer) {}
    const Pointer &base() const { return current; }
    __typeof__(*Pointer()) &operator*() const { return *current; }
    Pointer operator->() const { return current; }
    __normal_iterator &operator++()
    {
        ++current;
        return *this;
    }
    __normal_iterator operator++(int) { return __normal_iterator(current++); }
    __normal_iterator &operator+=(const difference_type &count)
    {
        current += count;
        return *this;
    }
    __normal_iterator operator+(const difference_type &count) const { return __normal_iterator(current + count); }
    __normal_iterator operator-(const difference_type &count) const { return __normal_iterator(current - count); }

private:
    Pointer current;
};

template <class Pointer, class Container>
inline typename __normal_iterator<Pointer, Container>::difference_type
operator-(const __normal_iterator<Pointer, Container> &left, const __normal_iterator<Pointer, Container> &right)
{
    return left.base() - right.base();
}
template <class Pointer, class Container>
inline bool operator==(const __normal_iterator<Pointer, Container> &left,
                       const __normal_iterator<Pointer, Container> &right)
{
    return left.base() == right.base();
}
template <class Pointer, class Container>
inline bool operator!=(const __normal_iterator<Pointer, Container> &left,
                       const __normal_iterator<Pointer, Container> &right)
{
    return left.base() != right.base();
}

}

namespace std {

struct input_iterator_tag {};
struct forward_iterator_tag : public input_iterator_tag {};
struct bidirectional_iterator_tag : public forward_iterator_tag {};
struct random_access_iterator_tag : public bidirectional_iterator_tag {};
struct __false_type {};
template <class Iterator> inline random_access_iterator_tag __iterator_category(const Iterator &)
{
    return random_access_iterator_tag();
}

void __throw_length_error(const char *message) __attribute__((noreturn));

template <class T> inline const T &max(const T &left, const T &right)
{
    if (left < right)
        return right;
    return left;
}

template <class From, class T, class Alloc>
inline T *__uninitialized_copy_a(From first, From last, T *result, Alloc &allocator)
{
    T *current = result;
    for (; first != last; ++first, ++current)
        allocator.construct(&*current, *first);
    return current;
}
template <class T, class Alloc> inline void _Destroy(T *first, T *last, Alloc &allocator)
{
    for (; first != last; ++first)
        allocator.destroy(&*first);
}
template <class From, class To, class Alloc>
inline To __uninitialized_move_a(From first, From last, To result, Alloc &allocator)
{
    return std::__uninitialized_copy_a(first, last, result, allocator);
}
template <class Iterator> inline int __distance(Iterator first, Iterator last, random_access_iterator_tag)
{
    return last - first;
}
template <class Iterator> inline int distance(Iterator first, Iterator last)
{
    return std::__distance(first, last, std::__iterator_category(first));
}
template <class Iterator> inline void __advance(Iterator &iterator, int count, random_access_iterator_tag)
{
    iterator += count;
}
template <class Iterator, class Distance> inline void advance(Iterator &iterator, Distance count)
{
    int difference = count;
    std::__advance(iterator, difference, std::__iterator_category(iterator));
}
template <class From, class To> inline To copy_backward(From first, From last, To result)
{
    for (int count = last - first; count > 0; --count)
        *--result = *--last;
    return result;
}
template <class From, class To> To copy(From first, From last, To result);

template <class T> inline void fill(T *first, T *last, const T &value)
{
    for (; first != last; ++first)
        *first = value;
}
template <class T, class Alloc>
inline void __uninitialized_fill_n_a(T *first, size_t count, const T &value, Alloc &allocator)
{
    T *current = first;
    for (; count > 0; --count, ++current)
        allocator.construct(&*current, value);
}

template <class T, class Alloc> class vector {
public:
    typedef __gnu_cxx::__normal_iterator<T *, vector> iterator;
    typedef size_t size_type;

    iterator begin() { return iterator(_M_impl._M_start); }
    iterator end() { return iterator(_M_impl._M_finish); }
    size_type size() const { return _M_impl._M_finish - _M_impl._M_start; }
    // The body of size() for the one call of DefaultNodes::size() that retail expands.
    size_type expandedSize() const { return _M_impl._M_finish - _M_impl._M_start; }
    size_type max_size() const { return allocator().max_size(); }
    size_type capacity() const { return _M_impl._M_end_of_storage - _M_impl._M_start; }
    bool empty() const { return _M_impl._M_start == _M_impl._M_finish; }
    T &operator[](size_type index) { return *(_M_impl._M_start + index); }
    T &front() { return *begin(); }
    T &back() { return *(end() - 1); }
    void clear() { _M_erase_at_end(_M_impl._M_start); }
    void resize(size_type count, T value = T())
    {
        if (count < size())
            _M_erase_at_end(_M_impl._M_start + count);
        else
            _M_fill_insert(end(), count - size(), value);
    }
    void pop_back()
    {
        --_M_impl._M_finish;
        _M_impl.destroy(_M_impl._M_finish);
    }
    void push_back(const T &value)
    {
        if (_M_impl._M_finish != _M_impl._M_end_of_storage) {
            _M_impl.construct(_M_impl._M_finish, value);
            ++_M_impl._M_finish;
        } else {
            _M_insert_aux(end(), value);
        }
    }
    template <class Iterator> void insert(iterator position, Iterator first, Iterator last)
    {
        _M_insert_dispatch(position, first, last, __false_type());
    }

private:
    void _M_erase_at_end(T *position)
    {
        std::_Destroy(position, _M_impl._M_finish, allocator());
        _M_impl._M_finish = position;
    }
    T *_M_allocate(size_type count)
    {
        return count != 0 ? _M_impl.allocate(count) : 0;
    }
    void _M_deallocate(T *memory, size_type count)
    {
        if (memory)
            _M_impl.deallocate(memory, count);
    }
    size_type _M_check_len(size_type count, const char *message) const
    {
        if (max_size() - size() < count)
            __throw_length_error(message);
        const size_type length = size() + std::max(size(), count);
        return (length < size() || length > max_size()) ? max_size() : length;
    }
    void _M_insert_aux(iterator position, const T &value)
    {
        if (_M_impl._M_finish != _M_impl._M_end_of_storage) {
            _M_impl.construct(_M_impl._M_finish, *(_M_impl._M_finish - 1));
            ++_M_impl._M_finish;
            T copy = value;
            std::copy_backward(position.base(), _M_impl._M_finish - 2, _M_impl._M_finish - 1);
            *position = copy;
        } else {
            const size_type length = _M_check_len(size_type(1), "vector::_M_insert_aux");
            const size_type before = position - begin();
            T *newStart(_M_allocate(length));
            T *newFinish(newStart);
            _M_impl.construct(newStart + before, value);
            newFinish = 0;
            newFinish = std::__uninitialized_move_a(_M_impl._M_start, position.base(), newStart, allocator());
            ++newFinish;
            newFinish = std::__uninitialized_move_a(position.base(), _M_impl._M_finish, newFinish, allocator());
            std::_Destroy(_M_impl._M_start, _M_impl._M_finish, allocator());
            _M_deallocate(_M_impl._M_start, _M_impl._M_end_of_storage - _M_impl._M_start);
            _M_impl._M_start = newStart;
            _M_impl._M_finish = newFinish;
            _M_impl._M_end_of_storage = newStart + length;
        }
    }
    void _M_fill_insert(iterator position, size_type count, const T &value)
    {
        if (count != 0) {
            if (size_type(_M_impl._M_end_of_storage - _M_impl._M_finish) >= count) {
                T copy = value;
                const size_type after = end() - position;
                T *oldFinish(_M_impl._M_finish);
                if (after > count) {
                    std::__uninitialized_move_a(_M_impl._M_finish - count, _M_impl._M_finish, _M_impl._M_finish,
                                                allocator());
                    _M_impl._M_finish += count;
                    std::copy_backward(position.base(), oldFinish - count, oldFinish);
                    std::fill(position.base(), position.base() + count, copy);
                } else {
                    std::__uninitialized_fill_n_a(_M_impl._M_finish, count - after, copy, allocator());
                    _M_impl._M_finish += count - after;
                    std::__uninitialized_move_a(position.base(), oldFinish, _M_impl._M_finish, allocator());
                    _M_impl._M_finish += after;
                    std::fill(position.base(), oldFinish, copy);
                }
            } else {
                const size_type length = _M_check_len(count, "vector::_M_fill_insert");
                const size_type before = position - begin();
                T *newStart(_M_allocate(length));
                T *newFinish(newStart);
                std::__uninitialized_fill_n_a(newStart + before, count, value, allocator());
                newFinish = 0;
                newFinish = std::__uninitialized_move_a(_M_impl._M_start, position.base(), newStart, allocator());
                newFinish += count;
                newFinish = std::__uninitialized_move_a(position.base(), _M_impl._M_finish, newFinish, allocator());
                std::_Destroy(_M_impl._M_start, _M_impl._M_finish, allocator());
                _M_deallocate(_M_impl._M_start, _M_impl._M_end_of_storage - _M_impl._M_start);
                _M_impl._M_start = newStart;
                _M_impl._M_finish = newFinish;
                _M_impl._M_end_of_storage = newStart + length;
            }
        }
    }
    template <class Iterator>
    void _M_insert_dispatch(iterator position, Iterator first, Iterator last, __false_type)
    {
        _M_range_insert(position, first, last, random_access_iterator_tag());
    }
    template <class Iterator>
    void _M_range_insert(iterator position, Iterator first, Iterator last, forward_iterator_tag)
    {
        if (first != last) {
            const size_type count = std::distance(first, last);
            if (size_type(_M_impl._M_end_of_storage - _M_impl._M_finish) >= count) {
                const size_type after = end() - position;
                T *oldFinish(_M_impl._M_finish);
                if (after > count) {
                    std::__uninitialized_move_a(_M_impl._M_finish - count, _M_impl._M_finish, _M_impl._M_finish,
                                                allocator());
                    _M_impl._M_finish += count;
                    std::copy_backward(position.base(), oldFinish - count, oldFinish);
                    std::copy(first, last, position);
                } else {
                    Iterator middle = first;
                    std::advance(middle, after);
                    std::__uninitialized_copy_a(middle, last, _M_impl._M_finish, allocator());
                    _M_impl._M_finish += count - after;
                    std::__uninitialized_move_a(position.base(), oldFinish, _M_impl._M_finish, allocator());
                    _M_impl._M_finish += after;
                    std::copy(first, middle, position);
                }
            } else {
                const size_type length = _M_check_len(count, "vector::_M_range_insert");
                T *newStart(_M_allocate(length));
                T *newFinish(newStart);
                newFinish = std::__uninitialized_move_a(_M_impl._M_start, position.base(), newStart, allocator());
                newFinish = std::__uninitialized_copy_a(first, last, newFinish, allocator());
                newFinish = std::__uninitialized_move_a(position.base(), _M_impl._M_finish, newFinish, allocator());
                std::_Destroy(_M_impl._M_start, _M_impl._M_finish, allocator());
                _M_deallocate(_M_impl._M_start, _M_impl._M_end_of_storage - _M_impl._M_start);
                _M_impl._M_start = newStart;
                _M_impl._M_finish = newFinish;
                _M_impl._M_end_of_storage = newStart + length;
            }
        }
    }
    Alloc &allocator() { return _M_impl; }
    const Alloc &allocator() const { return _M_impl; }

    struct _Vector_impl : public Alloc {
        T *_M_start;
        T *_M_finish;
        T *_M_end_of_storage;
    } _M_impl;
};

}

namespace glitch {
namespace scene {
enum E_CULLING_TYPE { EAC_OFF = 0 };
enum E_SCENE_NODE_RENDER_PASS { ESNRP_UNKNOWN = 0 };
enum E_SCENE_NODE_TYPE {};
}
namespace video {
enum E_ANTIALIASING_SETTING {};
enum E_BLEND_EQUATION {};
enum E_BLEND_FACTOR {};
enum E_BUFFER_TYPE {};
enum E_BUFFER_USAGE {};
enum E_COMPARE_FUNC {};
enum E_FACE_SIDE {};
enum E_FACE_WINDING {};
enum E_PIXEL_FORMAT { EPF_12 = 12, EPF_43 = 43 };
enum E_TEXTURE_CUBE_MAP_FACE {};
enum E_TRANSFORMATION_STATE { ETS_WORLD = 0 };
}
}
namespace glitch {
class IReferenceCounted;
}
namespace glitch {
namespace core {
class quaternion;
template <class T> class CMatrix4;
template <class T> class aabbox3d;
template <class T> class dimension2d;
template <class T> class rect;
template <class T> class triangle3d;
}
namespace io {
class IAttributes;
class SAttributeReadWriteOptions;
}
namespace scene {
class CMeshBuffer;
class CSceneManager;
class ICullingDataConsumer;
class ISceneNode;
class ISceneNodeAnimator;
class ITriangleSelector;
class SRenderTree;
class dummy_to_cause_error;
}
namespace video {
class CDriverBinding;
class CMaterial;
class CPrimitiveStream;
class CVertexStreams;
class IRenderBuffer;
class IRenderTarget;
class ITexture;
class SColor;
}
}
namespace std {
template <class T, class Traits, class Allocator> class basic_string;
template <class T> class char_traits;
}

namespace glitch {

namespace core {

template <class T, memory::E_MEMORY_HINT Hint> class SAllocator {
public:
    size_t max_size() const throw() { return size_t(-1) / sizeof(T); }
    T *allocate(size_t count) { return static_cast<T *>(GlitchAlloc(count * sizeof(T), Hint)); }
    void deallocate(T *memory, size_t) { GlitchFree(memory); }
    void construct(T *place, const T &value) { ::new (static_cast<void *>(place)) T(value); }
    void destroy(T *object) { object->~T(); }
};
template <class T> void heapsort(T *array, int count);
template <class T> inline const T &min_(const T &a, const T &b) { return a < b ? a : b; }

template <class T> class vector2d {
public:
    T X, Y;
};

template <class T> class vector3d {
public:
    vector3d(T x, T y, T z) : X(x), Y(y), Z(z) {}
    vector3d(const vector3d &other) : X(other.X), Y(other.Y), Z(other.Z) {}
    vector3d &operator=(const vector3d &other)
    {
        X = other.X;
        Y = other.Y;
        Z = other.Z;
        return *this;
    }

    T X, Y, Z;
};

namespace detail {
template <class T, class Id, bool Unknown, class Properties, class Traits> class SIDedCollection {
public:
    Id getId(const char *name) const;
};
}

}

namespace video {

class SColorf {
public:
    float r, g, b, a;
};

class SShaderParameterDef;
class CGlobalMaterialParameterManager;

namespace detail {

template <class T> struct SIsValidSetMaterialParamaterOverload {
    enum { value = true };
};

namespace globalmaterialparametermanager {
class SPropeties;
class SValueTraits;
class SEmptyBase {};
}

template <class Manager, class Base> class IMaterialParameters {
public:
    template <class T>
    typename boost::enable_if<SIsValidSetMaterialParamaterOverload<T>, bool>::type
    setParameter(unsigned short id, unsigned int index, const T &value);
};

}

class CGlobalMaterialParameterManager
    : public core::detail::SIDedCollection<SShaderParameterDef, unsigned short, false,
                                           detail::globalmaterialparametermanager::SPropeties,
                                           detail::globalmaterialparametermanager::SValueTraits>,
      public detail::IMaterialParameters<CGlobalMaterialParameterManager,
                                         detail::globalmaterialparametermanager::SEmptyBase> {};

// Slot names are inferred from the calls.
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
    virtual void draw(const boost::intrusive_ptr<const CVertexStreams> &streams, const CPrimitiveStream &primitives,
                      CDriverBinding **binding, const boost::intrusive_ptr<const scene::CMeshBuffer> &meshBuffer);
    virtual unsigned int getDriverType() const;
    virtual void getMaximalPrimitiveCount() const;
    virtual void checkDriverReset();
    virtual void getColorFormat() const;
    virtual void setTransform(E_TRANSFORMATION_STATE state, const core::CMatrix4<float> &matrix);
    virtual void getTransform(E_TRANSFORMATION_STATE) const;
    virtual void restoreShadowState();
    virtual void createBuffer(E_BUFFER_TYPE, E_BUFFER_USAGE, unsigned int, void *, bool);
    virtual void setMaxTextureSize(const core::dimension2d<int> &);
    virtual void createFrameBuffer(const core::dimension2d<int> &, void *);
    virtual boost::intrusive_ptr<IRenderBuffer> createRenderBuffer(const core::dimension2d<int> &size,
                                                                   E_PIXEL_FORMAT format);
    virtual void createRenderTarget(const boost::intrusive_ptr<ITexture> &, unsigned int, E_ANTIALIASING_SETTING);
    virtual void createMultipleRenderTarget(E_ANTIALIASING_SETTING);
    virtual bool pushRenderTarget(const boost::intrusive_ptr<IRenderTarget> &target);
    virtual boost::intrusive_ptr<IReferenceCounted> popRenderTarget();
    virtual void onResize(const core::dimension2d<int> &);
    virtual void createScreenShot();
    virtual void captureFramebufferImpl(const boost::intrusive_ptr<ITexture> &, const core::vector2d<int> &,
                                        const core::rect<int> &, unsigned char, E_TEXTURE_CUBE_MAP_FACE, bool);
    virtual void setOption(unsigned int, bool);
    virtual void swapBuffers(int);
    virtual void clearBuffers(int buffers);
    virtual void removeUnused();
    virtual void getBlendEnable() const;
    virtual void setBlendEnable(bool);
    virtual void getBlendColor() const;
    virtual void setBlendColor(SColor);
    virtual void getBlendEquation() const;
    virtual void setBlendEquation(E_BLEND_EQUATION);
    virtual void getBlendFunc(E_BLEND_FACTOR &, E_BLEND_FACTOR &) const;
    virtual void setBlendFunc(E_BLEND_FACTOR, E_BLEND_FACTOR);
    virtual void getColorMask(bool &, bool &, bool &, bool &) const;
    virtual void setColorMask(bool, bool, bool, bool);
    virtual void getClearColor() const;
    virtual unsigned int setClearColor(SColor color);
    virtual void getCullFaceEnable() const;
    virtual void setCullFaceEnable(bool);
    virtual void getCullFace() const;
    virtual void setCullFace(E_FACE_SIDE);
    virtual void getFrontFace() const;
    virtual void setFrontFace(E_FACE_WINDING);
    virtual void getDepthTestEnable() const;
    virtual void setDepthTestEnable(bool);
    virtual void getDepthFunc() const;
    virtual void setDepthFunc(E_COMPARE_FUNC);
    virtual void getDepthMask() const;
    virtual void setDepthMask(bool);
    virtual void getClearDepth() const;
    virtual void setClearDepth(float);
    virtual void getDepthRange(float &, float &) const;
    virtual void setDepthRange(float nearValue, float farValue);

    void deleteAllDynamicLights();

    unsigned char unknown_04[32];
    unsigned short maxLights;
    unsigned char unknown_26[170];
    CGlobalMaterialParameterManager *globalParameters;
    unsigned char unknown_d4[78];
    unsigned short ambientLightId;
};

}

namespace scene {

class ISceneNode {
public:
    virtual void serializeAttributes(io::IAttributes *, io::SAttributeReadWriteOptions *) const;
    virtual void deserializeAttributes(io::IAttributes *, io::SAttributeReadWriteOptions *);
    virtual ~ISceneNode();
    virtual bool onRegisterSceneNode(const void *data);
    virtual void onRegisterSceneNodeCompile(const void *pass);
    virtual void onAnimate(float time);
    virtual void onAnimate(unsigned int);
    virtual void onUpdateTime(float time);
    virtual void onUpdateTime(unsigned int);
    virtual void render(void *data);
    virtual void renderCompile(void *data);
    virtual void getRenderTree(SRenderTree *tree);
    virtual unsigned int getRenderVertexCount(void *pass) const;
    virtual const char *getName() const;
    virtual void setName(const char *name);
    virtual void setName(
        const std::basic_string<char, std::char_traits<char>, core::SAllocator<char, memory::EMH_DEFAULT> > &);
    virtual const core::aabbox3d<float> &getBoundingBox() const;
    virtual core::aabbox3d<float> getTransformedBoundingBox() const;
    virtual void getTransformedBoundingBox(const void *, core::aabbox3d<float> &) const;
    virtual const core::CMatrix4<float> &getAbsoluteTransformation() const;
    virtual void setVisible(bool visible);
    virtual bool isVisible(const void *pass) const;
    virtual void getCullingData(ICullingDataConsumer &consumer);
    virtual int getID() const;
    virtual void setID(int id);
    virtual const char *getUID() const;
    virtual unsigned int getScopeID() const;
    virtual void addChild(const boost::intrusive_ptr<ISceneNode> &child);
    virtual bool removeChild(const boost::intrusive_ptr<ISceneNode> &child);
    virtual void removeAll();
    virtual void remove();
    virtual void addAnimator(const boost::intrusive_ptr<ISceneNodeAnimator> &animator);
    virtual void removeAnimator(const boost::intrusive_ptr<ISceneNodeAnimator> &animator);
    virtual void removeAnimators();
    virtual void getMaterial(unsigned int) const;
    virtual unsigned int getMaterialCount() const;
    virtual void getScale() const;
    virtual void setScale(const core::vector3d<float> &scale);
    virtual const core::quaternion &getRotation() const;
    virtual void setRotation(const core::quaternion &rotation);
    virtual const core::vector3d<float> &getPosition() const;
    virtual void setPosition(const core::vector3d<float> &position);
    virtual void setAutomaticCulling(const void *, E_CULLING_TYPE);
    virtual E_CULLING_TYPE getAutomaticCulling(const void *pass) const;
    virtual void *getUserProperty() const;
    virtual const char *getUserPropertyStr() const;
    virtual void setTriangleSelector(const boost::intrusive_ptr<ITriangleSelector> &);
    virtual void updateAbsolutePositionInternal();
    virtual int getType() const;
    virtual void clone() const;
    virtual void setCameraOffset(float offset);
    virtual float getCameraOffset() const;
    virtual void setRenderingLayer(int layer);
    virtual int getRenderingLayer() const;

    core::vector3d<float> getAbsolutePosition() const;
};

class ICameraSceneNode : public ISceneNode {
public:
    virtual void resetTransform(bool);
    virtual void setAsShadowCaster(bool);
    virtual void onDelete();
    virtual void setSceneManager(CSceneManager *);
    virtual void onVisibilityChange(bool);
    virtual void onChangedSceneManager();
    virtual void setProjectionMatrix(const core::CMatrix4<float> &projection, bool orthogonal);
    virtual const core::CMatrix4<float> &getProjectionMatrix() const;
    virtual const core::CMatrix4<float> &getViewMatrix() const;
    virtual void setTarget(const core::vector3d<float> &target);
    virtual const core::vector3d<float> &getTarget() const;
    virtual void getTargetNode() const;
    virtual void setUpVector(const core::vector3d<float> &up);
    virtual void getUpVector() const;
    virtual float getNearValue() const;
    virtual float getFarValue() const;
    virtual float getAspectRatio() const;
    virtual float getFOV() const;
    virtual void getFarToInifinity();
    virtual void setNearValue(float value);
    virtual void setFarValue(float value);
};

class CCameraSceneNode : public ICameraSceneNode {
public:
    void recalculateMatrices();
};

// Only the fields that drawAll uses.
class CSceneManager {
public:
    struct SUnsortedNodeEntry {
        SUnsortedNodeEntry() : node(0), renderData(0) {}

        ISceneNode *node;
        void *renderData;
    };
    struct SRenderDataSortNodeEntry {
        SRenderDataSortNodeEntry() : node(0), renderData(0) {}

        ISceneNode *node;
        void *renderData;
    };
    struct SDrawLayerDistanceNodeEntry {
        SDrawLayerDistanceNodeEntry() : node(0), renderData(0), distance(0.0) {}

        ISceneNode *node;
        void *renderData;
        double distance;
    };
    struct SDefaultNodeEntry {
        ISceneNode *node;
        void *renderData;
        void *material;
        int layer;
    };
    struct STransparentNodeEntry {
        ISceneNode *node;
        void *renderData;
        void *material;
        int layer;
        float distance;
    };
    struct SCurrentNode {
        SCurrentNode &operator=(const SCurrentNode &other)
        {
            node = other.node;
            renderData = other.renderData;
            layer = other.layer;
            return *this;
        }

        ISceneNode *node;
        void *renderData;
        int layer;
    };
    struct SAttributes {
        unsigned char unknown_00[40];
        bool changed; // name inferred
    };

    typedef std::vector<SUnsortedNodeEntry, core::SAllocator<SUnsortedNodeEntry, memory::EMH_DEFAULT> > UnsortedNodes;
    typedef std::vector<SRenderDataSortNodeEntry, core::SAllocator<SRenderDataSortNodeEntry, memory::EMH_DEFAULT> >
        SortedNodes;
    typedef std::vector<SDrawLayerDistanceNodeEntry,
                        core::SAllocator<SDrawLayerDistanceNodeEntry, memory::EMH_DEFAULT> > LightNodes;
    typedef std::vector<SDefaultNodeEntry, core::SAllocator<SDefaultNodeEntry, memory::EMH_DEFAULT> > DefaultNodes;
    typedef std::vector<STransparentNodeEntry, core::SAllocator<STransparentNodeEntry, memory::EMH_DEFAULT> >
        TransparentNodes;

    virtual ~CSceneManager();
    virtual void registerNode(ISceneNode *node, const void *data,
                              const boost::intrusive_ptr<video::CMaterial> &material, void *renderData,
                              E_SCENE_NODE_RENDER_PASS pass, const core::vector3d<float> *position, int layer);
    virtual void serializeAttributes(io::IAttributes *, io::SAttributeReadWriteOptions *) const;
    virtual void deserializeAttributes(io::IAttributes *, io::SAttributeReadWriteOptions *);
    virtual void getSceneNodeFromId(int id, const boost::intrusive_ptr<ISceneNode> &start);
    virtual void getSceneNodeFromUID(const char *uid, const boost::intrusive_ptr<ISceneNode> &start);
    virtual void getSceneNodeFromName(const char *name, const boost::intrusive_ptr<ISceneNode> &start);
    virtual void getSceneNodeFromType(E_SCENE_NODE_TYPE type, const boost::intrusive_ptr<ISceneNode> &start);
    virtual void getSceneNodesFromType(
        E_SCENE_NODE_TYPE type,
        std::vector<boost::intrusive_ptr<ISceneNode>, core::SAllocator<boost::intrusive_ptr<ISceneNode>, memory::EMH_DEFAULT> > &nodes,
        const boost::intrusive_ptr<ISceneNode> &start);
    virtual void registerNodeForRendering(dummy_to_cause_error *unused, ISceneNode *node,
                                          const boost::intrusive_ptr<video::CMaterial> &material, void *renderData,
                                          E_SCENE_NODE_RENDER_PASS pass, const core::vector3d<float> *position,
                                          int layer);
    virtual void registerSceneNodes(const boost::intrusive_ptr<ISceneNode> &root);

    void clearDeletionList();
    // Unnamed in retail.
    void renderListAutoBatching(DefaultNodes &nodes, bool clear);
    void renderListAutoBatching(TransparentNodes &nodes);

    void setNextNode(ISceneNode *node, void *renderData, int layer)
    {
        previousNode = currentNode;
        currentNode.node = node;
        currentNode.renderData = renderData;
        currentNode.layer = layer;
    }

    // Draws a list one entry late, so that each node sees its neighbours. An empty entry closes the list
    // and is removed again.
    template <class Nodes> void renderList(int pass, Nodes &nodes, bool clear)
    {
        currentPass = pass;
        const unsigned int count = nodes.size();
        nodes.push_back(typename EntryOf<Nodes>::Type());
        setNextNode(nodes[0].node, nodes[0].renderData, 0);
        for (unsigned int last = 0; last < count; ++last) {
            const unsigned int i = last + 1;
            setNextNode(nodes[i].node, nodes[i].renderData, 0);
            if (previousNode.node)
                previousNode.node->render(previousNode.renderData);
        }
        setNextNode(nodes.back().node, nodes.back().renderData, 0);
        if (clear)
            nodes.resize(0);
        else
            nodes.pop_back();
    }
    static int getLayer(const ISceneNode *node) { return node ? node->getRenderingLayer() : 0; }
    void renderLights()
    {
        currentPass = 1;
        const unsigned int count = lightNodes.size();
        lightNodes.push_back(SDrawLayerDistanceNodeEntry());
        setNextNode(lightNodes[0].node, lightNodes[0].renderData, getLayer(lightNodes[0].node));
        for (unsigned int i = 0; i < count;) {
            ++i;
            setNextNode(lightNodes[i].node, lightNodes[i].renderData, getLayer(lightNodes[i].node));
            if (previousNode.node)
                previousNode.node->renderCompile(previousNode.renderData);
        }
        setNextNode(lightNodes.back().node, lightNodes.back().renderData, getLayer(lightNodes.back().node));
        lightNodes.pop_back();
    }

    template <class Nodes> struct EntryOf;
    template <class Entry, class Alloc> struct EntryOf<std::vector<Entry, Alloc> > {
        typedef Entry Type;
    };

    unsigned char unknown_04[12];
    video::IVideoDriver *driver;
    unsigned char unknown_14[20];
    SAttributes *attributes;
    unsigned char unknown_2c[16];
    UnsortedNodes unsortedNodes;
    LightNodes lightNodes;
    unsigned char unknown_54[12];
    SortedNodes sortedNodes;
    unsigned char unknown_6c[12];
    DefaultNodes defaultNodes;
    TransparentNodes transparentNodes;
    unsigned char unknown_90[24];
    SCurrentNode previousNode;
    SCurrentNode currentNode;
    unsigned char unknown_c0[24];
    boost::intrusive_ptr<ICameraSceneNode> activeCamera;
    core::vector3d<float> cameraPosition;
    unsigned char unknown_e8[16];
    video::SColorf ambientLight;
    unsigned char unknown_108[4];
    int currentPass;
    unsigned char unknown_110[24];
    int unknown_128;
    int unknown_12c;
    int unknown_130;
    int unknown_134;
    int unknown_138;
    bool drawingWater; // name inferred
};

}
}

// Retail calls these copies.
namespace __gnu_cxx {
template <>
int operator-(const glitch::scene::CSceneManager::TransparentNodes::iterator &left,
              const glitch::scene::CSceneManager::TransparentNodes::iterator &right);
}
namespace std {
template <>
size_t glitch::scene::CSceneManager::DefaultNodes::size() const;
template <>
glitch::scene::CSceneManager::STransparentNodeEntry *__uninitialized_move_a(
    glitch::scene::CSceneManager::STransparentNodeEntry *first,
    glitch::scene::CSceneManager::STransparentNodeEntry *last,
    glitch::scene::CSceneManager::STransparentNodeEntry *result,
    glitch::core::SAllocator<glitch::scene::CSceneManager::STransparentNodeEntry, glitch::memory::EMH_DEFAULT> &);
template <>
glitch::scene::CSceneManager::STransparentNodeEntry *copy_backward(
    glitch::scene::CSceneManager::STransparentNodeEntry *first,
    glitch::scene::CSceneManager::STransparentNodeEntry *last,
    glitch::scene::CSceneManager::STransparentNodeEntry *result);
template <>
void glitch::scene::CSceneManager::LightNodes::resize(size_t count,
                                                      glitch::scene::CSceneManager::SDrawLayerDistanceNodeEntry value);
template <>
__attribute__((noinline)) size_t glitch::scene::CSceneManager::TransparentNodes::_M_check_len(size_t count, const char *message) const
{
        if (max_size() - size() < count)
            __throw_length_error(message);
        const size_type length = size() + std::max(size(), count);
        return (length < size() || length > max_size()) ? max_size() : length;
}
template <>
__attribute__((noinline)) size_t glitch::scene::CSceneManager::LightNodes::_M_check_len(size_t count, const char *message) const
{
        if (max_size() - size() < count)
            __throw_length_error(message);
        const size_type length = size() + std::max(size(), count);
        return (length < size() || length > max_size()) ? max_size() : length;
}
}

template <class Nodes> void setTechnique(Nodes &nodes, unsigned char technique);

typedef glitch::core::vector2d<float> FadeParameters;
typedef boost::intrusive_ptr<glitch::scene::ICameraSceneNode> CameraPointer;

FadeParameters ComputeFadeParameters(const CameraPointer &camera, float start, float end, bool fromNearPlane);
void UpdateFarPlaneDistance();
float GetHiResFarPlaneDistance();
float GetLowResFarPlane();
float GetZBufferOffsetFactor();

class World {
public:
    static World sWorld;

    void UpdateBillboards();
};

class CameraManager {
public:
    static CameraManager *getInstance();
    glitch::scene::ICameraSceneNode *getCamera() const;
    bool isActiveCamera(int type) const;
};

class StateMachine {
public:
    static bool s_isInShopMenu;
    static bool s_isInInGameMenu;
};

class ScriptManager {
public:
    static ScriptManager *getInstance();
    void delayedUpdateCinematic();
};

class DayTime {
public:
    static DayTime *Get();
    void RegisterLights(glitch::scene::CSceneManager *manager);

    unsigned char unknown_000[384];
    glitch::scene::ISceneNode *sky; // name inferred
};

struct StreamedBatchMesh {
    unsigned char unknown_000[524];
    glf::Mutex mutex;
};
StreamedBatchMesh *getCurrentStreamedBatchMesh();

class GS3DStuff {
public:
    static glitch::scene::ISceneNode *GetBulletManager();
};

class PostEffects {
public:
    void UpdateHDWaterFrameBuffer();
};

class Application {
public:
    static Application *s_application;

    unsigned char unknown_00000[97048];
    PostEffects *postEffects;
};

// Field names are inferred from this function.
struct PhonePerf {
    unsigned char unknown_000[256];
    float fadeStart;
    float fadeEnd;
    unsigned char unknown_108[2];
    bool hdWater;
    unsigned char unknown_10b[4];
    bool fadeWater;
    unsigned char unknown_110[8];
    float waterFadeLength;
    float waveFadeStart;
    float waveFadeEnd;
};

extern PhonePerf *gPhonePerf;
extern bool gUseFixedDepthField;
extern bool gDrawWaterFar;
extern float g_nearZVal;
extern float g_midZVal;
extern float g_farZVal;
extern boost::intrusive_ptr<glitch::scene::ISceneNode> gOceanScene;

class CLowResCitySceneManager {
public:
    void drawAllLowRes(glitch::scene::CSceneManager *source);
};

class CCustomSceneManager : public glitch::scene::CSceneManager {
public:
    // First, so that the vtable belongs to the destructor's file, CCustomSceneManager.cpp.
    virtual ~CCustomSceneManager();
    virtual void drawAll(const boost::intrusive_ptr<glitch::scene::ISceneNode> &root, bool unknown, bool unknown2);

private:
    // Retail holds no copies of these two, their names are inferred. The comparisons of the city nodes show that the
    // calls are inlined: GCC numbers "it" and "last" with the names of the base class pointers that it drops here.
    void drawTransparentNodes(bool sort)
    {
        if (sort) {
            if (transparentNodes.size() > 1)
                glitch::core::heapsort(&transparentNodes[0], transparentNodes.size());
        }
        renderListAutoBatching(transparentNodes);
    }
    void finishDrawing()
    {
        clearDeletionList();
        currentPass = 9;
    }

    boost::intrusive_ptr<CLowResCitySceneManager> lowResCity;
    TransparentNodes cityNodes; // name inferred
    unsigned char unknown_150[8];
    glitch::core::vector3d<float> lastCameraPosition;
    unsigned short fadeParameterId;
    unsigned short waveFadeParameterId;
    unsigned short waterFadeParameterId;
};

// Looks the shader parameter up on the first use.
inline unsigned short getParameterId(glitch::video::CGlobalMaterialParameterManager *parameters, unsigned short &id,
                                     const char *name)
{
    unsigned short parameter = id;
    if (parameter == 0xffff)
        parameter = id = parameters->getId(name);
    return parameter;
}

template void glitch::scene::CSceneManager::LightNodes::_M_insert_aux(glitch::scene::CSceneManager::LightNodes::iterator, const glitch::scene::CSceneManager::SDrawLayerDistanceNodeEntry &);
template void glitch::scene::CSceneManager::SortedNodes::_M_insert_aux(glitch::scene::CSceneManager::SortedNodes::iterator, const glitch::scene::CSceneManager::SRenderDataSortNodeEntry &);
template void glitch::scene::CSceneManager::UnsortedNodes::_M_insert_aux(glitch::scene::CSceneManager::UnsortedNodes::iterator, const glitch::scene::CSceneManager::SUnsortedNodeEntry &);
template glitch::scene::ISceneNode *boost::intrusive_ptr<glitch::scene::ISceneNode>::operator->() const;
template CLowResCitySceneManager *boost::intrusive_ptr<CLowResCitySceneManager>::operator->() const;
void CCustomSceneManager::drawAll(const boost::intrusive_ptr<glitch::scene::ISceneNode> &root, bool, bool)
{
    unknown_128 = unknown_12c = unknown_130 = unknown_134 = unknown_138 = 0;
    World::sWorld.UpdateBillboards();
    UpdateFarPlaneDistance();
    glitch::video::IVideoDriver *const driver = this->driver;
    if (!driver)
        return;

    const glitch::core::vector3d<float> position = activeCamera->getAbsolutePosition();
    unsortedNodes.clear();
    lightNodes.clear();
    defaultNodes.clear();
    transparentNodes.clear();
    sortedNodes.clear();
    lastCameraPosition = position;
    attributes->changed = false;

    float nearPlane = CameraManager::getInstance()->getCamera()->getNearValue();
    const float middlePlane = GetHiResFarPlaneDistance();
    const float farPlane = GetLowResFarPlane();
    const float offsetFactor = GetZBufferOffsetFactor();
    g_nearZVal = 0.0f;
    g_farZVal = 1.0f;
    if (gUseFixedDepthField) {
        nearPlane = 40.0f;
        g_midZVal = (middlePlane - nearPlane) / (farPlane - nearPlane);
    }
    g_midZVal = (middlePlane - nearPlane) / (farPlane - nearPlane);
    const bool isFixed = CameraManager::getInstance()->isActiveCamera(6) || !(g_midZVal < 0.8f);
    if (!isFixed) {
        float middle = g_midZVal + 0.3f;
        if (middle > 0.8f)
            middle = 0.8f;
        g_midZVal = middle;
    }
    activeCamera->setFarValue(GetHiResFarPlaneDistance());
    driver->setDepthRange(0.0f, g_midZVal);

    cameraPosition = glitch::core::vector3d<float>(0.0f, 0.0f, 0.0f);
    glitch::video::CGlobalMaterialParameterManager *const parameters = driver->globalParameters;
    if (activeCamera) {
        activeCamera->onRegisterSceneNode(0);
        cameraPosition = activeCamera->getAbsolutePosition();
        const unsigned short fade = getParameterId(parameters, fadeParameterId, "FadeDistanceParameters");
        if (fade != 0xffff)
            parameters->setParameter(fade, 0, ComputeFadeParameters(activeCamera, gPhonePerf->fadeStart, gPhonePerf->fadeEnd, false));
        const unsigned short waveFade = getParameterId(parameters, waveFadeParameterId, "WaveFadeDistanceParameters");
        if (waveFade != 0xffff)
            parameters->setParameter(waveFade, 0, ComputeFadeParameters(activeCamera, gPhonePerf->waveFadeStart,
                                                                      gPhonePerf->waveFadeEnd, false));
    }
    gOceanScene->setVisible(false);
    registerSceneNodes(root);
    if (!StateMachine::s_isInShopMenu && !StateMachine::s_isInInGameMenu)
        driver->clearBuffers(3);
    ScriptManager::getInstance()->delayedUpdateCinematic();

    if (!root) {
        // The nodes from layer -150 on are drawn before the water.
        if (transparentNodes.size() > 1)
            glitch::core::heapsort(&transparentNodes[0], transparentNodes.size());
        cityNodes.clear();
        TransparentNodes::iterator it = transparentNodes.begin();
        for (; it != transparentNodes.end(); ++it) {
            if (it->layer == -150)
                break;
        }
        if (it != transparentNodes.end()) {
            cityNodes.insert(cityNodes.begin(), it, transparentNodes.end());
            for (unsigned int i = 0; i < cityNodes.size(); ++i)
                transparentNodes.pop_back();
        }
    }

    renderList(0, unsortedNodes, false);
    driver->deleteAllDynamicLights();
    driver->globalParameters->setParameter(driver->ambientLightId, 0, ambientLight);
    lightNodes.clear();
    DayTime::Get()->RegisterLights(this);
    lightNodes.resize(glitch::core::min_(lightNodes.size(), static_cast<unsigned int>(driver->maxLights)));
    renderLights();

    glitch::scene::ISceneNode *const sky = DayTime::Get()->sky;
    driver->setDepthRange(0.0f, g_midZVal);
    if (defaultNodes.expandedSize() > 1)
        glitch::core::heapsort(&defaultNodes[0], defaultNodes.size());
    renderListAutoBatching(defaultNodes, false);
    if (lowResCity) {
        const bool changed = attributes->changed;
        driver->setDepthRange(g_midZVal, 1.0f);
        lowResCity->drawAllLowRes(this);
        attributes->changed = changed;
        activeCamera->onRegisterSceneNode(0);
    }
    driver->setDepthRange(0.0f, g_midZVal);
    renderList(6, sortedNodes, false);
    if (sky && !StateMachine::s_isInShopMenu && !StateMachine::s_isInInGameMenu)
        sky->render(0);
    renderListAutoBatching(cityNodes);

    if (!root) {
        drawingWater = true;
        if (gDrawWaterFar) {
            activeCamera->setFarValue(farPlane);
            static_cast<glitch::scene::CCameraSceneNode *>(activeCamera.get())->recalculateMatrices();
        }
        gOceanScene->setVisible(true);
        defaultNodes.clear();
        registerSceneNodes(gOceanScene);
        if (defaultNodes.size() != 0) {
            if (defaultNodes.size() > 1)
                glitch::core::heapsort(&defaultNodes[0], defaultNodes.size());
            if (gPhonePerf->hdWater) {
                if (gDrawWaterFar) {
                    activeCamera->setNearValue(middlePlane);
                    activeCamera->setFarValue(farPlane);
                    driver->setDepthRange(
                        g_midZVal - offsetFactor * (middlePlane / farPlane - (middlePlane - 2000.0f) / farPlane), 1.0f);
                    activeCamera->render(0);
                    renderListAutoBatching(defaultNodes, false);
                    activeCamera->setNearValue(nearPlane);
                    activeCamera->setFarValue(middlePlane);
                    driver->setDepthRange(0.0f, g_midZVal);
                    activeCamera->render(0);
                }
                renderListAutoBatching(defaultNodes, false);
                Application::s_application->postEffects->UpdateHDWaterFrameBuffer();
            }
            if (gDrawWaterFar) {
                activeCamera->setNearValue(middlePlane);
                activeCamera->setFarValue(farPlane);
                driver->setDepthRange(g_midZVal, 1.0f);
                driver->setDepthRange(
                    g_midZVal + offsetFactor * (middlePlane / farPlane - (middlePlane - 2000.0f) / farPlane), 1.0f);
                activeCamera->render(0);
                if (gPhonePerf->fadeWater) {
                    const unsigned short waterFade = getParameterId(parameters, waterFadeParameterId, "WaterFadeParams");
                    if (waterFade != 0xffff)
                        parameters->setParameter(waterFade, 0, ComputeFadeParameters(activeCamera, 1.0f - gPhonePerf->waterFadeLength, 1.0f, true));
                    unsigned char fadeTechnique = 3;
                    unsigned char technique = 0;
                    if (gPhonePerf->hdWater) {
                        fadeTechnique = 4;
                        technique = 2;
                    }
                    setTechnique(defaultNodes, fadeTechnique);
                    renderListAutoBatching(defaultNodes, false);
                    setTechnique(defaultNodes, technique);
                } else if (gPhonePerf->hdWater) {
                    setTechnique(defaultNodes, 2);
                    renderListAutoBatching(defaultNodes, false);
                } else {
                    renderListAutoBatching(defaultNodes, false);
                }
                activeCamera->setNearValue(nearPlane);
                activeCamera->setFarValue(middlePlane);
                driver->setDepthRange(0.0f, g_midZVal);
                activeCamera->render(0);
            }
            renderListAutoBatching(defaultNodes, false);
            if (gPhonePerf->hdWater)
                setTechnique(defaultNodes, 1);
        }
        if (gDrawWaterFar)
            static_cast<glitch::scene::CCameraSceneNode *>(activeCamera.get())->recalculateMatrices();
        drawingWater = false;
    }

    glf::Mutex &mutex = getCurrentStreamedBatchMesh()->mutex;
    mutex.Lock();
    drawTransparentNodes(root);
    mutex.Unlock();

    if (glitch::scene::ISceneNode *const bullets = GS3DStuff::GetBulletManager()) {
        bullets->onRegisterSceneNode(0);
        bullets->render(0);
    }
    glitch::scene::ICameraSceneNode *const camera = CameraManager::getInstance()->getCamera();
    camera->setNearValue(nearPlane);
    camera->setFarValue(middlePlane);
    driver->setDepthRange(0.0f, g_midZVal);
    camera->onRegisterSceneNode(0);
    camera->render(0);
    finishDrawing();
    driver->setDepthRange(0.0f, g_midZVal);
}
