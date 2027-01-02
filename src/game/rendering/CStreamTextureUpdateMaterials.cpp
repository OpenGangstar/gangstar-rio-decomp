// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
#define LIST_LOCAL_END // a local end in destroyNodes() and an unsigned count in distance(); without it 1,024 bytes
#include "CStreamTexture.h"

// The part of libstdc++'s vector that updateMaterials() uses.
void throwBadAlloc() __asm__("_ZSt17__throw_bad_allocv") __attribute__((noreturn));

template <class T> inline const T &larger(const T &a, const T &b) { return a < b ? b : a; }
template <class Pointer, class Container> class NormalIterator {
public:
    explicit NormalIterator(const Pointer &position) : current(position) {}
    __typeof__(**(Pointer *)0) &operator*() const { return *current; }
    const Pointer &base() const { return current; }

private:
    Pointer current;
};

template <class Pointer, class Container>
inline int operator-(const NormalIterator<Pointer, Container> &left, const NormalIterator<Pointer, Container> &right)
{
    return left.base() - right.base();
}

template <class T> class Vector {
public:
    typedef NormalIterator<T *, Vector> iterator;
    Vector() : start(0), finish(0), endOfStorage(0) {}
    ~Vector() { deallocateRange(start, endOfStorage - start); }

    T *begin() { return start; }
    T *end() { return finish; }
    size_t size() const { return finish - start; }
    size_t max_size() const { return 0x3fffffff; }
    bool empty() const { return start == finish; }
    T &operator[](size_t index) { return start[index]; }

    void push_back(const T &value)
    {
        if (finish != endOfStorage) {
            ::new (static_cast<void *>(finish)) T(value);
            ++finish;
        } else {
            _M_insert_aux(iterator(end()), value);
        }
    }
    void clear() { finish = start; }

private:
    static T *allocate(size_t count)
    {
        if (count > size_t(-1) / sizeof(T))
            throwBadAlloc();
        return static_cast<T *>(::operator new(count * sizeof(T)));
    }
    T *allocateRange(size_t count) { return count != 0 ? allocate(count) : 0; }
    void deallocateRange(T *memory, size_t)
    {
        if (memory)
            ::operator delete(memory);
    }
    static T *copyRange(T *first, T *last, T *result)
    {
        for (; first != last; ++first, ++result)
            ::new (static_cast<void *>(result)) T(*first);
        return result;
    }
    size_t checkLength(size_t count, const char *message) const
    {
        if (max_size() - size() < count)
            throwLengthError(message);
        // Both the constant here and the size read anew in the next line are needed: they turn the operands of three comparisons.
        const size_t length = size() + larger(size(), size_t(1));
        return length < size_t(finish - start) || length > max_size() ? max_size() : length;
    }
    void _M_insert_aux(iterator position, const T &value)
    {
        if (finish != endOfStorage) {
            ::new (static_cast<void *>(finish)) T(*(finish - 1));
            ++finish;
            T copy = value;
            for (T *to = finish - 2; to > position.base(); --to)
                *to = *(to - 1);
            *position = copy;
            return;
        }
        const size_t length = checkLength(1, "vector::_M_insert_aux");
        const size_t before = position - iterator(begin());
        T *newStart = allocateRange(length);
        T *newFinish = newStart;
        ::new (static_cast<void *>(newStart + before)) T(value);
        newFinish = copyRange(start, position.base(), newStart);
        ++newFinish;
        newFinish = copyRange(position.base(), finish, newFinish);
        deallocateRange(start, endOfStorage - start);
        start = newStart;
        finish = newFinish;
        endOfStorage = newStart + length;
    }

    T *start;
    T *finish;
    T *endOfStorage;
};

typedef List<MaterialSlot>::iterator SlotIterator;

// A stand-in: retail has a separate copy of this member, so GCC expands it late.
template glitch::video::CMaterial *boost::intrusive_ptr<glitch::video::CMaterial>::operator->() const;

// Removes the node at a position, as the library's _M_erase(iterator). "used" is a stand-in that delays the expansion, and the position
// must be taken by value. Only the last call in remove() goes through it: in the loop it gives 996 bytes.
__attribute__((used)) static void eraseNode(SlotIterator position)
{
    ListNodeOf<MaterialSlot> *node = static_cast<ListNodeOf<MaterialSlot> *>(position.node);
    node->unhook();
    if (node->data.material.px)
        releaseMaterial(node->data.material.px);
    ::operator delete(node);
}

// The member of CStreamTexture.h, except for that call. "used" stands in for the separate copy.
template <> __attribute__((used)) inline void List<MaterialSlot>::remove(const MaterialSlot &value)
{
    iterator first = begin();
    iterator last = end();
    iterator extra = last;
    while (first != last) {
        iterator next = first;
        ++next;
        if (*first == value) {
            // The value may be part of the list, so its own node goes last.
            if (&*first != &value) {
                Node *node = static_cast<Node *>(first.node);
                node->unhook();
                if (node->data.material.px)
                    releaseMaterial(node->data.material.px);
                ::operator delete(node);
            } else {
                extra = first;
            }
        }
        first = next;
    }
    if (extra != last)
        eraseNode(extra);
}

// Sets the texture of a material that is still in use. The name is inferred.
static inline bool updateSlot(CStreamTextureManager *manager, MaterialSlot &slot, TexturePointer &texture)
{
    if (manager->HasMaterialReference(slot.material.get())) {
        slot.material->setParameter(slot.parameter, 0, texture);
        return true;
    }
    return false;
}

void CStreamTexture::updateMaterials(TexturePointer &texture)
{
    MutexLock lock(mutex);
    Vector<SlotIterator> unused;
    SlotIterator node = materials.begin();
    CStreamTextureManager *manager = CStreamTextureManager::Get();
    while (node != materials.end()) {
        SlotIterator current = node;
        if (updateSlot(manager, *node, texture))
            current = materials.end();
        ++node;
        if (current != materials.end())
            unused.push_back(current);
    }
    if (unused.size() == materials.size()) {
        materials.clear();
    } else {
        for (int i = 0; i < unused.size(); ++i)
            materials.remove(*unused[i]);
    }
}
