// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
// The members of the reference classes are inferred. IsNull() has two returns: a single expression changes the registers.
#define GAME_INLINE_STRING_COMPARE
#include "../core/LibraryContainers.h"

typedef std::basic_string<char, std::char_traits<char>, GameAllocator<char> > String;

extern "C" int strcmp(const char *left, const char *right);

extern const char *kBundleId;

namespace glwt {

class Referencable {
public:
    Referencable(const Referencable &other);
    virtual ~Referencable();

protected:
    Referencable *target;
};

template <class T>
class ObjectArray : public Referencable {
public:
    unsigned int Size() const { return last - first; }

    unsigned char unknown_08[16];
    T *first;
    T *last;
};

template <class T>
class ObjectArrayRef : public Referencable {
public:
    ObjectArray<T> *array() const { return static_cast<ObjectArray<T> *>(this->target); }
    virtual ~ObjectArrayRef() {}
    unsigned int Size() const { return array() ? array()->Size() : 0; }
    bool IsNull() const
    {
        if (array())
            return false;
        return true;
    }
    T &operator[](unsigned int index) { return !IsNull() && index < array()->Size() ? array()->first[index] : none; }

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
        if (item && strcmp(item->GetUid(), kBundleId) != 0
            && currency.compare(item->GetProperty("virtual_cash_type")) == 0 && item->GetDoubleProperty("price") != 0.0) {
            if (!cheapest
                || (items[i]->GetDoubleProperty("price") != 0.0
                    && cheapest->GetDoubleProperty("price") > items[i]->GetDoubleProperty("price"))
                || (items[i]->GetDoubleProperty("price") == 0.0 && cheapest->GetAmount() > items[i]->GetAmount()
                    && items[i]->GetAmount() > 0))
                cheapest = items[i];
        }
    }
    return cheapest;
}
