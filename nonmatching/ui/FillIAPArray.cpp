// FLAGS: -O3 -fno-strict-aliasing -fsigned-char -fstack-protector --param inline-unit-growth=0 --param large-unit-insns=2220
// Not matching: a first draft that covers the whole function (retail has 7,864 bytes). The calls, texts and their order
// agree with the decompilation. Open: which parts of the strings the compiler expands, the test of the bundle, and the
// order of the stack slots. The two parameters are fitted and bring the size close to that of retail.
// Partial layouts; members named unknown_ and most other member names are inferred.
#include <stddef.h>

extern "C" {
size_t strlen(const char *text);
int strcmp(const char *left, const char *right);
int sprintf(char *text, const char *format, ...);
int abs(int value) __attribute__((const));
}
void *CustomAlloc(size_t size);
void CustomFree(void *memory, int hint);
// The compiler library's atomic helper; retail keeps it unnamed.
int exchangeAndAdd(volatile int *value, int amount);

template <class T>
class GameAllocator {
public:
    GameAllocator() throw() {}
    GameAllocator(const GameAllocator &) throw() {}
    ~GameAllocator() throw() {}
};

template <class T>
inline bool operator==(const GameAllocator<T> &, const GameAllocator<T> &)
{
    return true;
}

// The parts of libstdc++ 4.4.3 that this file uses.
namespace std {

void __throw_length_error(const char *message) __attribute__((noreturn));
void __throw_out_of_range(const char *message) __attribute__((noreturn));
void __throw_logic_error(const char *message) __attribute__((noreturn));

template <class T>
struct char_traits {
    static bool eq(const T &left, const T &right) { return left == right; }
    static int compare(const T *left, const T *right, size_t count) { return __builtin_memcmp(left, right, count); }
};

template <class T, class Traits, class Allocator>
class basic_string {
public:
    struct _Rep {
        size_t length;
        size_t capacity;
        int references;

        static const size_t MAX_SIZE = ((static_cast<size_t>(-1) - 3 * sizeof(size_t)) / sizeof(T) - 1) / 4;
        static size_t _S_empty_rep_storage[];

        static _Rep &empty() { return *reinterpret_cast<_Rep *>(&_S_empty_rep_storage); }
        T *text() { return reinterpret_cast<T *>(this + 1); }
        void setSharable() { references = 0; }
        void setLengthAndSharable(size_t size)
        {
            setSharable();
            length = size;
            text()[size] = 0;
        }
        static _Rep *_S_create(size_t capacity, size_t oldCapacity, const Allocator &)
        {
            if (capacity > MAX_SIZE)
                __throw_length_error("basic_string::_S_create");
            const size_t pageSize = 4096;
            const size_t mallocHeaderSize = 4 * sizeof(void *);
            if (capacity > oldCapacity && capacity < 2 * oldCapacity)
                capacity = 2 * oldCapacity;
            size_t size = (capacity + 1) * sizeof(T) + sizeof(_Rep);
            const size_t adjustedSize = size + mallocHeaderSize;
            if (adjustedSize > pageSize && capacity > oldCapacity) {
                const size_t extra = pageSize - adjustedSize % pageSize;
                capacity += extra / sizeof(T);
                if (capacity > MAX_SIZE)
                    capacity = MAX_SIZE;
                size = (capacity + 1) * sizeof(T) + sizeof(_Rep);
            }
            _Rep *rep = static_cast<_Rep *>(CustomAlloc(size));
            rep->capacity = capacity;
            rep->setSharable();
            return rep;
        }
        T *_M_grab(const Allocator &first, const Allocator &second);
        void _M_destroy() throw() { CustomFree(this, 0); }
        void _M_dispose(const Allocator &)
        {
            if (__builtin_expect(this != &empty(), false))
                if (exchangeAndAdd(&references, -1) <= 0)
                    CustomFree(this, 0);
        }
    };

public:
    basic_string(const T *text, const Allocator &allocator = Allocator())
        : data(_S_construct(text, text ? text + __builtin_strlen(text) : text + size_t(-1), allocator))
    {
    }
    ~basic_string() { rep()->_M_dispose(Allocator()); }
    size_t size() const { return rep()->length; }
    // The search of the general form, where retail inlined it.
    size_t find(const T *text, size_t position, size_t count) const
    {
        const size_t length = size();
        if (count == 0)
            return position <= length ? position : npos;
        if (count <= length)
            for (; position <= length - count; ++position)
                if (Traits::eq(data[position], text[0])
                    && Traits::compare(data + position + 1, text + 1, count - 1) == 0)
                    return position;
        return npos;
    }

    size_t find(const T *text, size_t position = 0) const { return find(text, position, __builtin_strlen(text)); }

    size_t find(const basic_string &text, size_t position = 0) const { return find(text.data, position, text.size()); }
    const T *c_str() const { return data; }
    basic_string(const basic_string &other) : data(other.rep()->_M_grab(Allocator(), Allocator())) {}
    basic_string &operator=(const T *text);
    basic_string &operator=(const basic_string &other)
    {
        if (rep() != other.rep()) {
            T *const text = other.rep()->_M_grab(Allocator(), Allocator());
            rep()->_M_dispose(Allocator());
            data = text;
        }
        return *this;
    }
    int compare(const T *text) const;
    // The comparison where retail expanded it.
    bool equals(const T *text) const
    {
        const size_t length = size();
        const size_t otherLength = __builtin_strlen(text);
        return Traits::compare(data, text, length < otherLength ? length : otherLength) == 0 && length == otherLength;
    }
    basic_string &replace(size_t position, size_t count, const basic_string &text)
    {
        return replace(position, count, text.data, text.size());
    }
    basic_string &replace(size_t position, size_t count, const T *text, size_t length)
    {
        if (position > size())
            __throw_out_of_range("basic_string::replace");
        const size_t rest = size() - position;
        count = count < rest ? count : rest;
        if (_Rep::MAX_SIZE - (size() - count) < length)
            __throw_length_error("basic_string::replace");
        const bool isLeft = text + length <= data + position;
        if (text < data || data + size() < text || rep()->references > 0) {
            _M_mutate(position, count, length);
            if (length)
                _M_copy(data + position, text, length);
        } else if (isLeft || data + position + count <= text) {
            size_t offset = text - data;
            if (!isLeft)
                offset += length - count;
            _M_mutate(position, count, length);
            copy(data + position, data + offset, length);
        } else {
            const basic_string temporary(text, text + length);
            _M_mutate(position, count, length);
            if (length)
                _M_copy(data + position, temporary.data, length);
        }
        return *this;
    }
    void _M_mutate(size_t position, size_t oldLength, size_t newLength);
    static void _M_copy(T *destination, const T *source, size_t count);
    basic_string(const T *first, const T *last) : data(_S_construct(first, last, Allocator())) {}

    static const size_t npos = static_cast<size_t>(-1);

private:
    template <class Iterator>
    static T *_S_construct(Iterator first, Iterator last, const Allocator &allocator)
    {
        if (first == last && allocator == Allocator())
            return _Rep::empty().text();
        if (__builtin_expect(first == 0 && first != last, false))
            __throw_logic_error("basic_string::_S_construct NULL not valid");
        const size_t length = last - first;
        _Rep *rep = _Rep::_S_create(length, size_t(0), allocator);
        copy(rep->text(), first, length);
        rep->setLengthAndSharable(length);
        return rep->text();
    }
    static void copy(T *destination, const T *source, size_t count)
    {
        if (count != 1)
            __builtin_memcpy(destination, source, count);
        else
            *destination = *source;
    }
    _Rep *rep() const { return &reinterpret_cast<_Rep *>(data)[-1]; }

    T *data;
};

}

namespace std {
template <class T, class Traits, class Allocator>
basic_string<T, Traits, Allocator> operator+(const basic_string<T, Traits, Allocator> &left, const T *right);
template <class T, class Traits, class Allocator>
basic_string<T, Traits, Allocator> operator+(const T *left, const basic_string<T, Traits, Allocator> &right);
}

typedef std::basic_string<char, std::char_traits<char>, GameAllocator<char> > GameString;

namespace gameswf {

enum MemHint { MEM_HINT_DEFAULT = 0 };

void free_internal(void *pointer, unsigned int size);
int Strcpy_s(char *destination, unsigned int size, const char *source);

}

void *operator new(__SIZE_TYPE__ size, gameswf::MemHint hint);
void operator delete(void *pointer, gameswf::MemHint hint);

namespace gameswf {

class Player;
class ASValue;

// Short texts live in the object; a length byte of -1 marks one on the heap.
class String {
public:
    String(const char *text)
    {
        local.length = 1;
        local.text[0] = 0;
        const int length = strlen(text);
        resize(length);
        Strcpy_s(data(), length + 1, text);
        hash = -1;
        unknown_13 = false;
    }
    ~String()
    {
        if (isOnHeap())
            free_internal(heap.text, heap.capacity);
    }
    void resize(int length);

private:
    bool isOnHeap() const { return local.length == -1; }
    char *data() { return isOnHeap() ? heap.text : local.text; }

    union {
        struct {
            signed char length;
            char text[15];
        } local;
        struct {
            signed char length;
            int size;
            unsigned int capacity;
            char *text;
        } heap;
    };
    int hash : 24;
    unsigned int unknown_13 : 1;
};

class StringI : public String {
public:
    StringI(const char *text) : String(text) {}
};

class RefCounted {
public:
    void addRef() const;
};

class ASObject : public RefCounted {
public:
    ASObject(Player *player);
    virtual void unknown_00();
    virtual void unknown_04();
    virtual void unknown_08();
    virtual void unknown_0c();
    virtual void unknown_10();
    virtual void unknown_14();
    virtual void unknown_18();
    virtual bool setMember(const StringI &name, const ASValue &value);

private:
    unsigned char members[56];
};

class ASArray : public ASObject {
public:
    void push(const ASValue &value);
};

// Partial layout of a 12-byte script value.
class ASValue {
public:
    ASValue(int from) : type(NUMBER), flags(0)
    {
        const double number = from;
        __builtin_memcpy(value.number, &number, sizeof(number));
    }
    ASValue(const char *text) : type(UNDEFINED), flags(0) { setString(text); }
    ASValue(bool boolean) : type(BOOLEAN), flags(0) { value.boolean = boolean; }
    ASValue(ASObject *object) : type(OBJECT), flags(0)
    {
        value.object = object;
        if (value.object != 0)
            value.object->addRef();
    }
    ~ASValue() { dropRefs(); }
    void setString(const char *text);
    void dropRefs();
    ASObject *toObject() const { return type == OBJECT ? value.object : 0; }

private:
    enum Type { UNDEFINED = 0, BOOLEAN = 1, NUMBER = 2, OBJECT = 5 };

    signed char type;
    unsigned char flags;
    union {
        bool boolean;
        ASObject *object;
        int number[2]; // An unaligned double.
    } value;
};

}

extern const char *kBundleId;

namespace glwt {

class Referencable {
public:
    Referencable(const Referencable &other);
    virtual ~Referencable();
};

template <class T>
class ObjectArray : public Referencable {
public:
    unsigned int Size() const { return last - first; }

    unsigned char unknown_04[20];
    T *first;
    T *last;
};

template <class T>
class ObjectArrayRef : public Referencable {
public:
    virtual ~ObjectArrayRef() {}
    unsigned int Size() const { return array ? array->Size() : 0; }
    T &operator[](unsigned int index) { return array && index < array->Size() ? array->first[index] : none; }

    ObjectArray<T> *array;
    T none; // Returned for an index out of range.
};

}

namespace iap {

class StoreItem {
public:
    const char *GetUid() const;
    const char *GetProperty(const char *name) const;
    double GetDoubleProperty(const char *name) const;
    int GetAmount() const;
    int GetBonusAmount() const;
    double GetBonusAmountPercent() const;
    bool HasAmountPromotion() const;
    const char *GetPrice() const;
    const char *GetRegularPrice() const;
    const char *GetCurrency() const;
};

class InAppStore {
public:
    static InAppStore *GetStoreInstance();
    StoreItem *GetItemInfo(const char *uid);
};

}

class StringManager {
public:
    const char *getString(int id) const;
};

// Partial layout.
class Application {
public:
    static Application *s_application;

    unsigned char unknown_00000[0x17ae8];
    StringManager *strings;
};

extern bool hasAmountDiscount;

template <class T>
GameString ToString(const T &value);
GameString FormatAmount(const GameString &currency, int item, int amount, bool isBundle);
int NormalizeDiscountPercent(double percent);
int CalcPriceDiscount(double oldPrice, double price, int amount, double referencePrice, double referenceAmount);
iap::StoreItem *GetMinPriceItem(glwt::ObjectArrayRef<iap::StoreItem *> items, const GameString &currency);
void EraseArray(gameswf::ASArray *array);

// Fills the list of the shop with the items that sell the given currency, and with the bundle.
void FillIAPArray(gameswf::ASArray *array, glwt::ObjectArrayRef<iap::StoreItem *> items, const GameString &currency)
{
    // The prices of the steps in both shops; only the first step serves as reference.
    const double cashPrices[7] = {0.0, 1.99f, 4.99f, 9.99f, 19.99f, 49.99f, 49.99f};
    const double respectPrices[6] = {0.0, 2.49f, 2.99f, 33.99f, 26.99f, 19.99f};
    const double *const prices = currency.compare("cash") == 0 ? cashPrices : respectPrices;
    currency.compare("cash");
    EraseArray(array);
    GetMinPriceItem(items, currency);
    const double referencePrice = prices[1];

    int position = 0;
    for (unsigned int i = 0; i < items.Size(); ++i) {
        const iap::StoreItem *info = iap::InAppStore::GetStoreInstance()->GetItemInfo(items[i]->GetUid());
        const bool isBundle = strcmp(info->GetUid(), kBundleId) == 0;
        if (!info || !(isBundle || currency.equals(info->GetProperty("virtual_cash_type"))))
            continue;

        gameswf::ASObject *entry = new (gameswf::MEM_HINT_DEFAULT) gameswf::ASObject(0);
        gameswf::ASValue value(entry);
        entry->setMember("idx", gameswf::ASValue(static_cast<int>(i)));
        entry->setMember("isBundle", gameswf::ASValue(isBundle));

        GameString title = info->GetProperty("title");
        GameString separator = "CRLF";
        int found = title.find(separator);
        if (found < 0) {
            separator = "|";
            found = title.find(separator);
        }
        if (found >= 0)
            title.replace(found, separator.size(), "\n");
        entry->setMember("title", gameswf::ASValue(title.c_str()));

        entry->setMember("regular_amount",
                         gameswf::ASValue(FormatAmount(currency, position, items[i]->GetAmount(), isBundle).c_str()));
        entry->setMember("promo_amount",
                         gameswf::ASValue(FormatAmount(currency, position,
                                                       items[i]->GetAmount() + (isBundle ? 0 : items[i]->GetBonusAmount()),
                                                       isBundle).c_str()));
        hasAmountDiscount =
            items[i]->GetAmount() < items[i]->GetAmount() + (isBundle ? 0 : items[i]->GetBonusAmount());
        entry->setMember("has_amount_discount", gameswf::ASValue(hasAmountDiscount));
        entry->setMember("discount", gameswf::ASValue(""));
        if (!isBundle && items[i]->HasAmountPromotion())
            entry->setMember("discount",
                             gameswf::ASValue((ToString(NormalizeDiscountPercent(items[i]->GetBonusAmountPercent())) + "%\n"
                                               + Application::s_application->strings->getString(4307)).c_str()));

        GameString regularPriceText = items[i]->GetRegularPrice() ? items[i]->GetRegularPrice() : "";
        const GameString priceText = items[i]->GetPrice() ? items[i]->GetPrice() : "";
        if (regularPriceText.size() == 0)
            regularPriceText = priceText;
        const double price = items[i]->GetDoubleProperty("price");
        double regularPrice = items[i]->GetDoubleProperty("regular_price");
        if (regularPrice == 0.0) {
            regularPrice = price;
            regularPriceText = priceText;
        }

        char formattedPrice[32];
        char formattedRegularPrice[32];
        if (strcmp(items[i]->GetCurrency(), "KRW") == 0) {
            sprintf(formattedPrice, "%s %s", priceText.c_str(), items[i]->GetCurrency());
            sprintf(formattedRegularPrice, "%s %s", regularPriceText.c_str(), items[i]->GetCurrency());
        } else {
            sprintf(formattedPrice, "%s %s", items[i]->GetCurrency(), priceText.c_str());
            sprintf(formattedRegularPrice, "%s %s", items[i]->GetCurrency(), regularPriceText.c_str());
        }
        const bool hasPriceDiscount = abs(static_cast<int>(price - regularPrice)) > 0.001;
        entry->setMember("price", gameswf::ASValue(formattedPrice));
        entry->setMember("regular_price", gameswf::ASValue(formattedRegularPrice));

        double discount = 0.0;
        if (!isBundle || hasPriceDiscount) {
            discount = CalcPriceDiscount(regularPrice, price, items[i]->GetAmount(), referencePrice, 0.0);
            if (discount > 0.0) {
                if (currency.compare("cash") == 0) {
                    if (hasPriceDiscount)
                        entry->setMember("discount",
                                         gameswf::ASValue(("-" + ToString(discount) + "%\n"
                                                           + Application::s_application->strings->getString(4308)).c_str()));
                    else if (!items[i]->HasAmountPromotion())
                        entry->setMember("discount",
                                         gameswf::ASValue((ToString(discount) + "%\n"
                                                           + Application::s_application->strings->getString(4306)).c_str()));
                } else if (hasPriceDiscount) {
                    entry->setMember("discount",
                                     gameswf::ASValue(("-" + ToString(discount) + "%\n"
                                                       + Application::s_application->strings->getString(4308)).c_str()));
                }
            }
        }
        array->push(value);
        if (!isBundle)
            ++position;
    }
}
