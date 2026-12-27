// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
//
// ShopItemManager::GetAllVehicles, apart from ShopItemManager.cpp because it needs the
// whole reallocation of the GNU library's vector. unknown_ members are named after their
// offset.

typedef unsigned int size_t;

void *CustomAlloc(size_t size);
void CustomFree(void *memory, int hint);
inline void *operator new(size_t, void *memory) throw() { return memory; }

template <class T>
class GameAllocator {
public:
    T *allocate(size_t count) { return static_cast<T *>(CustomAlloc(count * sizeof(T))); }
    void deallocate(T *memory, size_t) { CustomFree(memory, 0); }
    void construct(T *place, const T &value) { ::new (static_cast<void *>(place)) T(value); }
    size_t max_size() const { return size_t(-1) / sizeof(T); }
};

namespace std {

void __throw_length_error(const char *message) __attribute__((noreturn));

template <class T>
inline const T &max(const T &first, const T &second) { return first < second ? second : first; }

template <class T, class Allocator>
class vector : private Allocator {
public:
    class iterator {
    public:
        explicit iterator(T *element) : m_element(element) {}
        T &operator*() const { return *m_element; }
        T *operator->() const { return m_element; }
        iterator &operator++() { ++m_element; return *this; }
        T *const &base() const { return m_element; }
        bool operator!=(const iterator &other) const { return m_element != other.m_element; }
    private:
        T *m_element;
    };

    iterator begin() { return iterator(m_first); }
    iterator end() { return iterator(m_last); }
    size_t size() const;
    void push_back(const T &value)
    {
        if (m_last != m_end) {
            this->construct(m_last, value);
            ++m_last;
        } else {
            _M_insert_aux(end(), value);
        }
    }

private:
    size_t max_size() const { return Allocator::max_size(); }
    size_t _M_check_len(size_t count, const char *message) const
    {
        if (max_size() - size() < count)
            __throw_length_error(message);
        const size_t length = size() + max(size(), count);
        return length < size() || length > max_size() ? max_size() : length;
    }
    T *_M_allocate(size_t count) { return count != 0 ? this->allocate(count) : 0; }
    static T *uninitialized_copy(T *first, T *last, T *target)
    {
        for (; first != last; ++first, ++target)
            ::new (static_cast<void *>(target)) T(*first);
        return target;
    }
    void _M_insert_aux(iterator position, const T &value)
    {
        if (m_last != m_end) {
            this->construct(m_last, *(m_last - 1));
            ++m_last;
            T copy = value;
            for (T *target = m_last - 2; target != position.base(); --target)
                *target = *(target - 1);
            *position = copy;
        } else {
            const size_t length = _M_check_len(1, "vector::_M_insert_aux");
            const size_t before = position.base() - begin().base();
            T *first = _M_allocate(length);
            T *last = first;
            this->construct(first + before, value);
            last = uninitialized_copy(m_first, position.base(), first);
            ++last;
            last = uninitialized_copy(position.base(), m_last, last);
            if (m_first)
                this->deallocate(m_first, m_end - m_first);
            m_first = first;
            m_last = last;
            m_end = first + length;
        }
    }

    T *m_first;
    T *m_last;
    T *m_end;
};

}

class CarRentalItem {
    unsigned char unknown_00[60];
};

class ShopItemManager {
public:
    void GetAllVehicles(std::vector<CarRentalItem *, GameAllocator<CarRentalItem *> > &vehicles);

private:
    typedef std::vector<CarRentalItem, GameAllocator<CarRentalItem> > CarRentalItemList;

    unsigned char unknown_00[60];
    CarRentalItemList m_vehicles;
};

// Retail kept push_back as a separate function too. The instantiation makes GCC inline it late,
// which decides the block order of the growth path.
template void std::vector<CarRentalItem *, GameAllocator<CarRentalItem *> >::push_back(CarRentalItem *const &);

void ShopItemManager::GetAllVehicles(std::vector<CarRentalItem *, GameAllocator<CarRentalItem *> > &vehicles)
{
    for (CarRentalItemList::iterator item = m_vehicles.begin(); item != m_vehicles.end(); ++item)
        vehicles.push_back(&*item);
}
