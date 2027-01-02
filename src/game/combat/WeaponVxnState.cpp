// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
// Weapon::changeVxnState, apart from Weapon.cpp because two inline functions need out-of-line copies here.
extern "C" int memcmp(const void* left, const void* right, unsigned int size);
void* CustomAlloc(unsigned int size, const char* file, int line, int pool);
void CustomFree(void* memory, int pool);

inline void* operator new(unsigned int size, const char* file, int line, int pool)
{
    return CustomAlloc(size, file, line, pool);
}

// Unnamed in the retail symbol table: adds to a counter and returns the old value.
int exchangeAndAdd(volatile int* value, int amount);
namespace __gnu_cxx {
int __exchange_and_add(volatile int* value, int amount);
}

template<class T> class GameAllocator {
};

namespace std {
template<class C> struct char_traits;

// The subset of the libstdc++ copy-on-write string that is used here.
template<class C, class Traits, class Allocator>
class basic_string {
public:
    basic_string() : data(_Rep::empty().characters()) {}
    basic_string(const C* text, const Allocator& allocator = Allocator());
    ~basic_string() { rep()->_M_dispose(Allocator()); }

    basic_string& operator=(const basic_string& other)
    {
        if (rep() != other.rep()) {
            C* const copy = other.rep()->grab();
            rep()->release();
            data = copy;
        }
        return *this;
    }
    const C* c_str() const { return data; }
    bool empty() const { return rep()->length == 0; }
    unsigned int size() const { return rep()->length; }
    int compare(const basic_string& other) const
    {
        const unsigned int length = size();
        const unsigned int otherLength = other.size();
        const int result = memcmp(data, other.data, otherLength < length ? otherLength : length);
        return result ? result : static_cast<int>(length - otherLength);
    }

private:
    struct _Rep {
        unsigned int length;
        unsigned int capacity;
        int references;

        static unsigned int _S_empty_rep_storage[];
        static _Rep& empty() { return *reinterpret_cast<_Rep*>(&_S_empty_rep_storage); }
        C* characters() { return reinterpret_cast<C*>(this + 1); }
        C* _M_clone(const Allocator& allocator, unsigned int extra = 0);
        // "used" keeps the original body out of line, which decides the operand order where the function is expanded.
        // Stand-ins for callers elsewhere in the retail file, here and below: without used one word of Weapon::changeVxnState
        // differs.
        __attribute__((used)) C* grab()
        {
            if (references < 0)
                return _M_clone(Allocator());
            if (__builtin_expect(this != &empty(), false))
                exchangeAndAdd(&references, 1);
            return characters();
        }
        void _M_dispose(const Allocator& allocator);
        void release()
        {
            if (__builtin_expect(&empty() != this, false) && __gnu_cxx::__exchange_and_add(&references, -1) <= 0)
                CustomFree(this, 0);
        }
    };

    _Rep* rep() const { return &reinterpret_cast<_Rep*>(data)[-1]; }

    C* data;
};
}

typedef std::basic_string<char, std::char_traits<char>, GameAllocator<char> > GameString;

namespace vox {
class EmitterHandle {
    unsigned char unknown0[40];
};

class VoxEngine {
public:
    static VoxEngine& GetVoxEngine();
};
}

class SoundManager {
public:
    explicit SoundManager(vox::VoxEngine& engine);
    // Body of getInstance, which the retail build expanded only at the first call of a function.
    __attribute__((used)) static SoundManager* expandedInstance()
    {
        if (!s_soundManager)
            s_soundManager = new ("../../sources_spec/IO/Audio/SoundManager.h", 479, 1)
                SoundManager(vox::VoxEngine::GetVoxEngine());
        return s_soundManager;
    }
    void setInteractiveMusicState(vox::EmitterHandle& emitter, const char* state);

private:
    static SoundManager* s_soundManager;

    unsigned char unknown0[344];
};

class Weapon {
public:
    void changeVxnState(const GameString& state);

private:
    unsigned char unknown0[288];
    vox::EmitterHandle vxnEmitter;
    GameString vxnState;
};

void Weapon::changeVxnState(const GameString& state)
{
    if (vxnState.compare(state) != 0) {
        SoundManager::expandedInstance()->setInteractiveMusicState(vxnEmitter, state.c_str());
        vxnState = state;
    }
}
