#ifndef RIO_CORE_LIBRARY_BIT_VECTOR_H
#define RIO_CORE_LIBRARY_BIT_VECTOR_H

// The vector<bool> specialization of libstdc++ 4.4.3, as far as the game records need it.

#include "LibraryContainers.h"

namespace std {

typedef unsigned long _Bit_type;
enum { _S_word_bit = 32 };

struct _Bit_reference {
    _Bit_type *_M_p;
    _Bit_type _M_mask;

    _Bit_reference(_Bit_type *word, _Bit_type mask) : _M_p(word), _M_mask(mask) {}
    _Bit_reference() : _M_p(0), _M_mask(0) {}
    operator bool() const { return !!(*_M_p & _M_mask); }
    _Bit_reference &operator=(bool value)
    {
        if (value)
            *_M_p |= _M_mask;
        else
            *_M_p &= ~_M_mask;
        return *this;
    }
};

struct random_access_iterator_tag {};

template <class Category, class T>
struct iterator {};

struct _Bit_iterator_base : iterator<random_access_iterator_tag, bool> {
    _Bit_type *_M_p;
    unsigned int _M_offset;

    _Bit_iterator_base(_Bit_type *word, unsigned int offset) : _M_p(word), _M_offset(offset) {}
};

inline int operator-(const _Bit_iterator_base &left, const _Bit_iterator_base &right)
{
    return int(_S_word_bit) * (left._M_p - right._M_p) + left._M_offset - right._M_offset;
}

struct _Bit_iterator : _Bit_iterator_base {
    _Bit_iterator() : _Bit_iterator_base(0, 0) {}
    _Bit_iterator(_Bit_type *word, unsigned int offset) : _Bit_iterator_base(word, offset) {}
    _Bit_reference operator*() const { return _Bit_reference(_M_p, 1UL << _M_offset); }
};

struct _Bit_const_iterator : _Bit_iterator_base {
    _Bit_const_iterator() : _Bit_iterator_base(0, 0) {}
    _Bit_const_iterator(_Bit_type *word, unsigned int offset) : _Bit_iterator_base(word, offset) {}
    _Bit_const_iterator(const _Bit_iterator &other) : _Bit_iterator_base(other._M_p, other._M_offset) {}
};

template <class Alloc>
struct _Bvector_base {
    typedef typename Alloc::template rebind<_Bit_type>::other _Bit_alloc_type;

    struct _Bvector_impl : _Bit_alloc_type {
        _Bit_iterator _M_start;
        _Bit_iterator _M_finish;
        _Bit_type *_M_end_of_storage;

        _Bvector_impl() : _Bit_alloc_type(), _M_start(), _M_finish(), _M_end_of_storage(0) {}
        _Bvector_impl(const _Bit_alloc_type &allocator)
            : _Bit_alloc_type(allocator), _M_start(), _M_finish(), _M_end_of_storage(0)
        {
        }
    };

    const _Bit_alloc_type &_M_get_Bit_allocator() const { return *static_cast<const _Bit_alloc_type *>(&_M_impl); }

    _Bvector_base() : _M_impl() {}
    _Bvector_base(const _Bit_alloc_type &allocator) : _M_impl(allocator) {}
    ~_Bvector_base() { this->_M_deallocate(); }

    void _M_deallocate()
    {
        if (_M_impl._M_start._M_p)
            _M_impl.deallocate(_M_impl._M_start._M_p, _M_impl._M_end_of_storage - _M_impl._M_start._M_p);
    }

    _Bvector_impl _M_impl;
};

template <class Alloc>
class vector<bool, Alloc> : protected _Bvector_base<Alloc> {
    typedef _Bvector_base<Alloc> _Base;

public:
    typedef _Bit_iterator iterator;
    typedef _Bit_const_iterator const_iterator;
    typedef _Bit_reference reference;

    vector() : _Base() {}
    vector(const vector &other) : _Base(other._M_get_Bit_allocator())
    {
        _M_initialize(other.size());
        _M_copy_aligned(other.begin(), other.end(), this->_M_impl._M_start);
    }
    ~vector() {}
    vector &operator=(const vector &other);

    iterator begin() { return this->_M_impl._M_start; }
    const_iterator begin() const { return this->_M_impl._M_start; }
    iterator end() { return this->_M_impl._M_finish; }
    const_iterator end() const { return this->_M_impl._M_finish; }
    size_t size() const { return size_t(end() - begin()); }
    reference operator[](size_t index)
    {
        return *iterator(this->_M_impl._M_start._M_p + index / int(_S_word_bit), index % int(_S_word_bit));
    }

protected:
    void _M_initialize(size_t count);
    iterator _M_copy_aligned(const_iterator first, const_iterator last, iterator result);
};

}

#endif
