// FLAGS: -O3 -fno-strict-aliasing -fsigned-char -fno-early-inlining
// 6 of 213 words differ: the stack slots of the currency pointer and of two addresses of "price" and
// "virtual_cash_type". The loop, branches and registers are those of retail. Tried: every split of the
// four tests into conditions, continues and nested blocks, signed and unsigned counters, a comparison
// operator for the currency, and separate assignments of the result.
#define GAME_INLINE_STRING_COMPARE
#include "../../src/game/core/LibraryContainers.h"

typedef std::basic_string<char, std::char_traits<char>, GameAllocator<char> > String;

extern "C" int strcmp(const char *left, const char *right);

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
};

class InAppStore {
public:
    static InAppStore *GetStoreInstance();
    StoreItem *GetItemInfo(const char *uid);
};

}

// Finds the cheapest item that sells the given currency. Without a price, the smallest amount counts.
iap::StoreItem *GetMinPriceItem(glwt::ObjectArrayRef<iap::StoreItem *> items, const String &currency)
{
    iap::StoreItem *cheapest = 0;
    for (int i = 0; i < items.Size(); ++i) {
        iap::StoreItem *item = iap::InAppStore::GetStoreInstance()->GetItemInfo(items[i]->GetUid());
        if (item) {
            if (strcmp(item->GetUid(), kBundleId) != 0 && currency.compare(item->GetProperty("virtual_cash_type")) == 0 && item->GetDoubleProperty("price") != 0.0) {
                if (!cheapest
                || (items[i]->GetDoubleProperty("price") != 0.0
                    && cheapest->GetDoubleProperty("price") > items[i]->GetDoubleProperty("price"))
                || (items[i]->GetDoubleProperty("price") == 0.0 && cheapest->GetAmount() > items[i]->GetAmount()
                    && items[i]->GetAmount() > 0))
                cheapest = items[i];
        }
        }
    }
    return cheapest;
}
