// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
extern "C" void *memcpy(void *destination, const void *source, __SIZE_TYPE__ count);

void *CustomAlloc(unsigned int size);
void CustomFree(void *pointer, int hint);

int exchangeAndAdd(volatile int *value, int amount); // Both unnamed in retail.
void atomicAdd(volatile int *value, int amount);

inline void *operator new(__SIZE_TYPE__, void *pointer) throw() { return pointer; }

template <typename T>
class GameAllocator {
};

// The parts of the reference-counted libstdc++ string that this file uses, in the shape of GCC 4.4's
// headers.
namespace std {

void __throw_length_error(const char *message) __attribute__((noreturn)); // Unnamed in retail.

template <typename T>
struct char_traits;

template <typename Char, typename Traits, typename Alloc>
class basic_string {
    typedef unsigned int size_type;

    struct _Rep {
        static const size_type _S_max_size = ((size_type(-1) - 12) / sizeof(Char) - 1) / 4;
        static size_type _S_empty_rep_storage[];

        static _Rep &_S_empty_rep() { return *reinterpret_cast<_Rep *>(&_S_empty_rep_storage); }

        static _Rep *_S_create(size_type capacity, size_type old_capacity)
        {
            if (capacity > _S_max_size)
                __throw_length_error("basic_string::_S_create");
            const size_type page_size = 4096;
            const size_type malloc_header_size = 4 * sizeof(void *);
            if (capacity > old_capacity && capacity < 2 * old_capacity)
                capacity = 2 * old_capacity;
            size_type size = (capacity + 1) * sizeof(Char) + sizeof(_Rep);
            const size_type adjusted_size = size + malloc_header_size;
            if (adjusted_size > page_size && capacity > old_capacity) {
                const size_type extra = page_size - adjusted_size % page_size;
                capacity += extra / sizeof(Char);
                if (capacity > _S_max_size)
                    capacity = _S_max_size;
                size = (capacity + 1) * sizeof(Char) + sizeof(_Rep);
            }
            _Rep *rep = new (CustomAlloc(size)) _Rep;
            rep->capacity = capacity;
            rep->references = 0;
            return rep;
        }

        Char *data() { return reinterpret_cast<Char *>(this + 1); }

        Char *_M_grab() { return references < 0 ? _M_clone() : _M_refcopy(); }

        Char *_M_refcopy()
        {
            if (__builtin_expect(this != &_S_empty_rep(), false))
                atomicAdd(&references, 1);
            return data();
        }

        Char *_M_clone()
        {
            _Rep *copy = _S_create(length, capacity);
            if (length)
                _M_copy(copy->data(), data(), length);
            copy->_M_set_length_and_sharable(length);
            return copy->data();
        }

        void _M_set_length_and_sharable(size_type count)
        {
            references = 0;
            length = count;
            data()[count] = Char();
        }

        void _M_dispose()
        {
            if (__builtin_expect(this != &_S_empty_rep(), false)) {
                if (exchangeAndAdd(&references, -1) <= 0)
                    CustomFree(this, 0);
            }
        }

        size_type length;
        size_type capacity;
        int references;
    };

    static void _M_copy(Char *to, const Char *from, size_type count)
    {
        if (count == 1)
            *to = *from;
        else
            memcpy(to, from, count);
    }

public:
    basic_string(const basic_string &other) : text(other._M_rep()->_M_grab()) {}
    ~basic_string() { _M_rep()->_M_dispose(); }

private:
    _Rep *_M_rep() const { return &(reinterpret_cast<_Rep *>(text))[-1]; }

    Char *text;
};

}

typedef std::basic_string<char, std::char_traits<char>, GameAllocator<char> > GameString;

struct LightZoneInfo;

class LightsManager {
public:
    static LightsManager *GetInstance();
    LightZoneInfo *getLightZone(GameString name);
};

// Partial layout.
class DayTime {
public:
    void SetCinematicLightZone(GameString name, int id);

private:
    unsigned char unknown_000[0x178];
    LightZoneInfo *cinematic_light_zone;
    int cinematic_light_zone_id;
};

void DayTime::SetCinematicLightZone(GameString name, int id)
{
    cinematic_light_zone_id = id;
    cinematic_light_zone = LightsManager::GetInstance()->getLightZone(name);
}
