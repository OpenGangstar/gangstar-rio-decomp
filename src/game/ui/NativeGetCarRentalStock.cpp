// FLAGS: -fno-strict-aliasing -fsigned-char
extern "C" unsigned int strlen(const char *text);

void CustomFree(void *memory, int hint);

template <class T> class GameAllocator {
public:
    void deallocate(T *memory, unsigned int) { CustomFree(memory, 0); }
};

// Minimal declarations of the GNU library templates that retail instantiates.
namespace std {

template <class C> struct char_traits;

template <class C, class Traits, class Allocator> class basic_string {
public:
    basic_string(const C *text, const Allocator &allocator = Allocator())
        : data(_S_construct(text, text ? text + strlen(text) : text - 1, allocator))
    {
    }
    ~basic_string() { (reinterpret_cast<_Rep *>(data) - 1)->_M_dispose(Allocator()); }

private:
    struct _Rep {
        void _M_dispose(const Allocator &allocator);
        unsigned int length;
        unsigned int capacity;
        int references;
    };
    template <class Iterator> static C *_S_construct(Iterator first, Iterator last, const Allocator &allocator);

    C *data;
};

template <class T, class Allocator> class vector {
public:
    vector() : first(0), last(0), end(0) {}
    ~vector()
    {
        if (first)
            Allocator().deallocate(first, end - first);
    }

private:
    T *first;
    T *last;
    T *end;
};

}

typedef std::basic_string<char, std::char_traits<char>, GameAllocator<char> > GameString;

class CarRentalItem;
typedef std::vector<CarRentalItem *, GameAllocator<CarRentalItem *> > CarRentalList;

namespace gameswf {

class ASArray;

struct ASValue {
    bool isString() const { return type == 3 || type == 4; }
    const char *toCStr() const;
    const char *toString() const { return isString() ? toCStr() : 0; }
    ASArray *toArray() const { return type == 5 ? array : 0; }

    signed char type;
    unsigned char unknown_01[3];
    ASArray *array;
    unsigned char unknown_08[4];
};

struct ASEnvironment {
    ASValue *stack;
};

struct FunctionCall {
    const ASValue &arg(int index) const { return environment->stack[firstArgument - index]; }

    ASValue *result;
    unsigned char unknown_04[8];
    ASEnvironment *environment;
    int argumentCount;
    int firstArgument;
};

}

class ShopItemManager {
public:
    void GetVehicleWithCategory(CarRentalList &list, const GameString &category);
};

class Application {
public:
    static Application *s_application;

    unsigned char unknown_00000[97004];
    ShopItemManager *shopItems;
};

void FillArray(gameswf::ASArray *array, const CarRentalList &items);

void NativeGetCarRentalStock(const gameswf::FunctionCall &call)
{
    ShopItemManager *shopItems = Application::s_application->shopItems;
    CarRentalList vehicles;
    shopItems->GetVehicleWithCategory(vehicles, call.arg(1).toString());
    FillArray(call.arg(0).toArray(), vehicles);
}
