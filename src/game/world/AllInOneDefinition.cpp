// FLAGS: -O3 -fno-strict-aliasing -fsigned-char -fno-early-inlining
// -fno-early-inlining is fitted and stands for other callers or larger helpers in retail's file, which are not known:
// without it 2 of the 44 words of AllInOneDefinition::Deinit() differ.

namespace glitch {
namespace collada {

class CColladaFactory;

// Partial layout. Copying a loaded database must also count a reference, which has not been seen here.
class CColladaDatabase {
public:
    CColladaDatabase() : file(0), factory(&DefaultFactory), unknown_08(0), unknown_0c(0), unknown_10(0) {}
    CColladaDatabase(const CColladaDatabase &other)
        : file(other.file), factory(other.factory), unknown_08(0), unknown_0c(0), unknown_10(0)
    {
    }
    ~CColladaDatabase();
    CColladaDatabase &operator=(const CColladaDatabase &other)
    {
        CColladaDatabase(other).swap(*this);
        return *this;
    }
    void swap(CColladaDatabase &other)
    {
        void *otherFile = other.file;
        CColladaFactory *otherFactory = other.factory;
        other.file = file;
        other.factory = factory;
        file = otherFile;
        factory = otherFactory;
    }
    bool isLoaded() const { return file != 0; }

    static CColladaFactory DefaultFactory;

private:
    void *file;
    CColladaFactory *factory;
    int unknown_08;
    int unknown_0c;
    int unknown_10;
};

}
}

class AllInOneInfo {
public:
    virtual ~AllInOneInfo();
};

template <typename T>
class GameAllocator {
};

namespace std {

template <typename T, typename Alloc>
class vector {
public:
    class const_iterator {
    public:
        explicit const_iterator(T *const &current) : current(current) {}
        bool operator==(const const_iterator &other) const { return base() == other.base(); }
        T *const &base() const { return current; }

    private:
        T *current;
    };

    const_iterator begin() const { return const_iterator(first); }
    const_iterator end() const { return const_iterator(last); }
    bool empty() const { return begin() == end(); }
    T &back() { return *(last - 1); }
    void pop_back() { --last; }

private:
    T *first;
    T *last;
    T *endOfStorage;
};

}

// Partial layout.
class AllInOneDefinition {
public:
    void Deinit();

private:
    unsigned char unknown_00[20];
    glitch::collada::CColladaDatabase database;
    unsigned char unknown_28[12];
    std::vector<AllInOneInfo *, GameAllocator<AllInOneInfo *> > infos;
};

void AllInOneDefinition::Deinit()
{
    while (!infos.empty()) {
        delete infos.back();
        infos.pop_back();
    }
    if (database.isLoaded())
        database = glitch::collada::CColladaDatabase();
}
