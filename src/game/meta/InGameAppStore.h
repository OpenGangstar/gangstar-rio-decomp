#ifndef RIO_META_IN_GAME_APP_STORE_H
#define RIO_META_IN_GAME_APP_STORE_H

#include "../core/Structs.h"

extern "C" int sprintf(char *text, const char *format, ...) throw();
extern "C" size_t strlen(const char *text) throw();

// The library strings of the store. Retail calls their out-of-line members.
class LibraryAllocator {
};

class LibraryString {
    struct Rep {
        size_t length;
        size_t capacity;
        int references;

        void dispose(const LibraryAllocator &allocator);
    };

public:
    LibraryString();
    ~LibraryString() { rep()->dispose(LibraryAllocator()); }
    LibraryString &operator=(const char *text) { return assign(text, strlen(text)); }
    LibraryString &assign(const char *text, size_t length);

private:
    Rep *rep() const { return reinterpret_cast<Rep *>(data) - 1; }

    char *data;
};

namespace __gnu_cxx {

int __exchange_and_add(volatile int *value, int amount) throw();

}

// Retail inlines the release of game strings here.
template <class Char, class Traits, class Alloc>
inline void std::basic_string<Char, Traits, Alloc>::_Rep::_M_dispose(const Alloc &)
{
    if (__builtin_expect(this != &empty(), false))
        if (__gnu_cxx::__exchange_and_add(&references, -1) <= 0)
            CustomFree(this, 0);
}

namespace glwt {

// Partial interface; only the slots that are called have names, all inferred.
class GlWebTools {
public:
    static GlWebTools *GetInstance();
    virtual void unknown_00();
    virtual void unknown_04();
    virtual void unknown_08();
    virtual void initialize();
    virtual void terminate();
};

class Referencable {
public:
    virtual ~Referencable();
};

template <class T>
class ObjectArray : public Referencable {
public:
    unsigned char unknown_04[20];
    T *first;
    T *last;
};

template <class T>
class ObjectArrayRef : public Referencable {
public:
    virtual ~ObjectArrayRef() {}
    unsigned int Size();
    T &operator[](unsigned int index)
    {
        if (array && index < Size())
            return array->first[index];
        return none;
    }

    ObjectArray<T> *array;
    T none; // Returned for an index out of range.
};

}

namespace iap {

class StoreItem {
public:
    const char *GetUid() const;
};

// Partial interface; only the slot that is called has a name, inferred.
class Transaction {
public:
    virtual void unknown_00();
    virtual void unknown_04();
    virtual void unknown_08();
    virtual void unknown_0c();
    virtual int getError();
};

class InAppStore {
public:
    struct CreationSettings {
        CreationSettings(bool first, bool second);

        LibraryString application; // The names are inferred from the values.
        LibraryString game;
        LibraryString unknown_08;
        LibraryString product;
        LibraryString unknown_10;
        LibraryString unknown_14;
        LibraryString unknown_18;
        LibraryString unknown_1c;
        int unknown_20[2];
        LibraryString unknown_28;
        LibraryString unknown_2c;
        LibraryString unknown_30;
        LibraryString unknown_34;
        int unknown_38[2];
        LibraryString unknown_40;
        LibraryString unknown_44;
        bool unknown_48;
        LibraryString itemTypes;
        LibraryString unknown_50;
        LibraryString unknown_54;
    };

    void Initialize(const CreationSettings &settings);
    static InAppStore *GetStoreInstance();
    static void DestroyStoreInstance();
    Transaction *GetCurrentTransaction();
    bool RefreshStoreItems();
    int GetState() const;
    int GetError() const;
    void Buy(const char *item, unsigned int count);
};

}

class StringManager {
public:
    unsigned char unknown_00[28];
    int language;
};

class Application {
public:
    static Application *s_application;

    unsigned char unknown_00000[97000];
    StringManager *strings;
};

class InGameAppStore {
public:
    InGameAppStore();
    ~InGameAppStore();
    void InitializeStore();
    bool CheckStoreState();
    void ClearTransactionStatus();
    int ReturnAppStoreLanguageIfPossible();
    int GetTransactionError();
    void RequestAllItems();
    glwt::ObjectArrayRef<iap::StoreItem *> GetAllItems();
    bool PurchaseItem(unsigned int index);
    void ResetStore();

private:
    // The names and meanings are inferred.
    enum State {
        STATE_DISABLED = -3,
        STATE_UNAVAILABLE = -2,
        STATE_NONE = -1,
        STATE_INITIALIZED = 0,
        STATE_IDLE = 1,
        STATE_REFRESHING = 2,
        STATE_READY = 3,
        STATE_PURCHASED = 5,
        STATE_FAILED = 6
    };

    bool unknown_00;
    bool purchasing;
    int elapsed;
    int timeout;
    int state;
    iap::InAppStore *store;
    int unknown_14;
    String unknown_18;
};

#endif
