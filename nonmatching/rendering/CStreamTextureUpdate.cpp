// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
#define LIST_RELEASE_IN_LINE
#include "../../src/game/rendering/CStreamTexture.h"

// The part of libstdc++'s vector that updateMaterials() uses.
void throwBadAlloc() __asm__("_ZSt17__throw_bad_allocv") __attribute__((noreturn));

template <class T> inline const T &larger(const T &a, const T &b) { return a < b ? b : a; }
template <class T> inline const T &smaller(const T &a, const T &b) { return b < a ? b : a; }
template <class T> class Vector {
public:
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
            _M_insert_aux(end(), value);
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
        const size_t length = size() + larger(size(), count);
        return length < size() ? max_size() : smaller(length, max_size());
    }
    void _M_insert_aux(T *position, const T &value)
    {
        if (finish != endOfStorage) {
            ::new (static_cast<void *>(finish)) T(*(finish - 1));
            ++finish;
            T copy = value;
            for (T *to = finish - 2; to > position; --to)
                *to = *(to - 1);
            *position = copy;
            return;
        }
        const size_t length = checkLength(1, "vector::_M_insert_aux");
        const size_t before = position - begin();
        T *newStart = allocateRange(length);
        T *newFinish = newStart;
        ::new (static_cast<void *>(newStart + before)) T(value);
        newFinish = copyRange(start, position, newStart);
        ++newFinish;
        newFinish = copyRange(position, finish, newFinish);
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
template glitch::video::CMaterial *boost::intrusive_ptr<glitch::video::CMaterial>::operator->() const;
template void List<MaterialSlot>::remove(const MaterialSlot &);

// Sets the texture of a material that is still in use. The name is inferred.
static inline bool updateSlot(CStreamTextureManager *manager, MaterialSlot &slot, TexturePointer &texture)
{
    if (manager->HasMaterialReference(slot.material.get())) {
        slot.material->setParameter(slot.parameter, 0, texture);
        return true;
    }
    return false;
}

// NONMATCHING: 1,012 bytes, retail has 1,020. Three places differ: retail keeps a second copy of the
// index of the last loop, adds the new element to the end pointer after the test of the old storage, and
// does not move an argument of ~CMaterial() above the branch in clear(). The destructor of the class
// differs in the same way. Moving a ListNode pointer and local copies of the end were tried for clear().
void CStreamTexture::updateMaterials(TexturePointer &texture)
{
    MutexLock lock(mutex);
    Vector<SlotIterator> unused;
    ListNode *node = materials.begin().node;
    CStreamTextureManager *manager = CStreamTextureManager::Get();
    while (node != materials.end().node) {
        SlotIterator current = node;
        if (updateSlot(manager, *SlotIterator(node), texture))
            current = materials.end();
        node = node->next;
        if (current != materials.end())
            unused.push_back(current);
    }
    if (unused.size() == materials.size()) {
        materials.clear();
    } else {
        for (unsigned int i = 0; i < unused.size(); ++i)
            materials.remove(*unused[i]);
    }
}
