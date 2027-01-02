// FLAGS: -O3 -fno-early-inlining -fno-strict-aliasing -fsigned-char -fstack-protector
// -fno-early-inlining is fitted and stands for other callers or larger helpers in retail's file, which are not known:
// without it Skills::LoadSkill() has 1396 bytes in place of 1404.
// Skills::LoadSkill(const char *) needs -fno-early-inlining, unlike the rest of the class, so it has its own file.
// The skills of the player and the points that can be spent on them. Partial layouts; the
// member names without a retail accessor are inferred from their use.
#include <stddef.h>

extern "C" {
long lrand48();
int memcmp(const void *left, const void *right, size_t size);
void *memcpy(void *destination, const void *source, size_t size);
}

void *CustomAlloc(size_t size);
void *CustomAlloc(size_t size, const char *file, int line, int type);
void CustomFree(void *memory, int type);
void *operator new(size_t size);
void operator delete(void *memory) throw();
inline void *operator new(size_t, void *place) throw() { return place; }
inline void *operator new(size_t size, const char *file, int line, int type)
{
    return CustomAlloc(size, file, line, type);
}

// The compiler library's atomic helpers; retail keeps them unnamed.
int exchangeAndAdd(volatile int *value, int amount);
void atomicAdd(volatile int *value, int amount);

namespace __gnu_cxx {

template <class Pointer>
struct pointer_traits;

template <class T>
struct pointer_traits<T *> {
    typedef T &reference;
};

template <class Pointer, class Container>
class __normal_iterator {
public:
    __normal_iterator() : current(0) {}
    explicit __normal_iterator(const Pointer &pointer) : current(pointer) {}
    const Pointer &base() const { return current; }
    typename pointer_traits<Pointer>::reference operator*() const { return *current; }
    __normal_iterator &operator++()
    {
        ++current;
        return *this;
    }
    __normal_iterator operator++(int) { return __normal_iterator(current++); }

private:
    Pointer current;
};

template <class Pointer, class Container>
int operator-(const __normal_iterator<Pointer, Container> &left, const __normal_iterator<Pointer, Container> &right);

template <class Pointer, class Container>
inline bool operator!=(const __normal_iterator<Pointer, Container> &left,
                       const __normal_iterator<Pointer, Container> &right)
{
    return left.base() != right.base();
}

}

template <class T>
class GameAllocator {
public:
    GameAllocator() {}
    GameAllocator(const GameAllocator &) {}
    T *allocate(size_t count) { return static_cast<T *>(CustomAlloc(count * sizeof(T))); }
    void deallocate(T *pointer) { CustomFree(pointer, 0); }
    void construct(T *pointer, const T &value) { new (pointer) T(value); }
};

namespace std {

void throwLengthError(const char *message) __attribute__((noreturn));

template <class T>
struct char_traits;

// The parts of the reference-counted libstdc++ string that this file uses.
template <class T, class Traits, class Allocator>
class basic_string {
    struct _Rep {
        size_t length;
        size_t capacity;
        int references;

        static const size_t MAX_SIZE = ((static_cast<size_t>(-1) - 3 * sizeof(size_t)) / sizeof(T) - 1) / 4;
        static size_t _S_empty_rep_storage[];

        static _Rep &empty() { return *reinterpret_cast<_Rep *>(&_S_empty_rep_storage); }
        static _Rep *_S_create(size_t capacity, size_t oldCapacity, const Allocator &)
        {
            if (capacity > MAX_SIZE)
                throwLengthError("basic_string::_S_create");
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

        T *text() { return reinterpret_cast<T *>(this + 1); }
        bool isLeaked() const { return references < 0; }
        void setSharable() { references = 0; }
        void setLengthAndSharable(size_t size)
        {
            setSharable();
            length = size;
            text()[size] = 0;
        }
        T *_M_clone(const Allocator &allocator, size_t extra)
        {
            _Rep *rep = _S_create(length + extra, capacity, allocator);
            if (length)
                copy(rep->text(), text(), length);
            rep->setLengthAndSharable(length);
            return rep->text();
        }
        T *_M_refcopy()
        {
            if (__builtin_expect(this != &empty(), false))
                atomicAdd(&references, 1);
            return text();
        }
        T *_M_grab(const Allocator &allocator, const Allocator &)
        {
            return !isLeaked() ? _M_refcopy() : _M_clone(allocator, 0);
        }
        void _M_dispose(const Allocator &)
        {
            if (__builtin_expect(this != &empty(), false) && exchangeAndAdd(&references, -1) <= 0)
                CustomFree(this, 0);
        }
    };

public:
    basic_string() : data(_Rep::empty().text()) {}
    basic_string(const basic_string &other) : data(other.rep()->_M_grab(Allocator(), Allocator())) {}
    ~basic_string() { rep()->_M_dispose(Allocator()); }

    size_t size() const { return rep()->length; }
    int compare(const T *text) const;
    int compare(const basic_string &other) const
    {
        const size_t length = size();
        const size_t otherLength = other.size();
        const size_t shortest = otherLength < length ? otherLength : length;
        int result = memcmp(data, other.data, shortest);
        if (!result)
            result = length - otherLength;
        return result;
    }

private:
    static void copy(T *destination, const T *source, size_t count)
    {
        if (count == 1)
            *destination = *source;
        else
            memcpy(destination, source, count);
    }
    _Rep *rep() const { return &reinterpret_cast<_Rep *>(data)[-1]; }

    T *data;
};

template <class T, class Traits, class Allocator>
inline bool operator==(const basic_string<T, Traits, Allocator> &left, const basic_string<T, Traits, Allocator> &right)
{
    return left.compare(right) == 0;
}

template <class T, class Traits, class Allocator>
inline bool operator==(const basic_string<T, Traits, Allocator> &left, const T *right)
{
    return left.compare(right) == 0;
}

template <class T, class Allocator>
class vector : private Allocator {
public:
    typedef __gnu_cxx::__normal_iterator<T *, vector> iterator;
    typedef __gnu_cxx::__normal_iterator<const T *, vector> const_iterator;

    vector() : start(0), finish(0), endOfStorage(0) {}
    vector(const vector &other);
    ~vector() { deallocateStorage(start); }

    size_t size() const { return finish - start; }
    iterator begin() { return iterator(start); }
    iterator end() { return iterator(finish); }
    const_iterator begin() const { return const_iterator(start); }
    const_iterator end() const { return const_iterator(finish); }
    T &operator[](size_t index) { return start[index]; }
    void clear() { finish = start; }
    void push_back(const T &value)
    {
        if (finish != endOfStorage) {
            this->construct(finish, value);
            ++finish;
        } else {
            _M_insert_aux(end(), value);
        }
    }
    void resize(size_t count, T value = T())
    {
        if (count < size())
            _M_erase_at_end(start + count);
        else
            _M_fill_insert(end(), count - size(), value);

    }
    // The same function with the default value; retail keeps it out of line and unnamed.
    void resizeWithDefault(size_t count);

private:
    void _M_erase_at_end(T *position) { finish = position; }
    size_t _M_check_len(size_t count, const char *message) const;
    void _M_fill_insert(iterator position, size_t count, const T &value);
    T *allocateStorage(size_t count) { return count != 0 ? this->allocate(count) : 0; }
    void deallocateStorage(T *pointer)
    {
        if (pointer)
            this->deallocate(pointer);
    }
    T *move(T *source, T *sourceEnd, T *destination)
    {
        for (; source != sourceEnd; ++source, ++destination)
            this->construct(destination, *source);
        return destination;
    }
    void _M_insert_aux(iterator position, const T &value)
    {
        const size_t length = _M_check_len(1, "vector::_M_insert_aux");
        const size_t before = position - begin();
        T *newStart = allocateStorage(length);
        T *newFinish = newStart;
        this->construct(newStart + before, value);
        newFinish = move(start, position.base(), newStart);
        ++newFinish;
        newFinish = move(position.base(), finish, newFinish);
        deallocateStorage(start);
        start = newStart;
        finish = newFinish;
        endOfStorage = newStart + length;
    }

    T *start;
    T *finish;
    T *endOfStorage;
};

// The four-fold unrolled search of libstdc++ for random access iterators.
template <class Iterator, class Predicate>
inline Iterator find_if(Iterator first, Iterator last, Predicate matches)
{
    for (int trips = (last.base() - first.base()) >> 2; trips > 0; --trips) {
        if (matches(*first))
            return first;
        ++first;
        if (matches(*first))
            return first;
        ++first;
        if (matches(*first))
            return first;
        ++first;
        if (matches(*first))
            return first;
        ++first;
    }
    switch (last.base() - first.base()) {
    case 3:
        if (matches(*first))
            return first;
        ++first;
    case 2:
        if (matches(*first))
            return first;
        ++first;
    case 1:
        if (matches(*first))
            return first;
        ++first;
    case 0:
    default:
        return last;
    }
}

}

typedef std::basic_string<char, std::char_traits<char>, GameAllocator<char> > GameString;

class Stream {
public:
    virtual ~Stream() {}
    virtual void Close();
    virtual int Read(void *destination, int size) = 0;
    virtual int Write(const void *source, int size) = 0;
    virtual void Seek(int offset, int origin) = 0;
    virtual int Tell() const = 0;
    virtual void Write(Stream &source, int size);
    virtual int Peek(void *destination, int size);

protected:
    bool isOpen;
};

class BufferStream : public Stream {
public:
    virtual ~BufferStream();
    virtual void Close();
    virtual int Read(void *destination, int size);
    virtual int Write(const void *source, int size);
    virtual void Seek(int offset, int origin);
    virtual int Tell() const;
    virtual void Write(Stream &source, int size);

private:
    char localBuffer[1024];
    int mode;
    char *data;
    int size;
    int capacity;
    int position;
    bool ownsBuffer;
};

class ResStream : public BufferStream {
public:
    ResStream(const char *name, int mode);
    virtual ~ResStream();
};

class DataStream : public Stream {
public:
    enum endian { LITTLE, BIG };

    DataStream(Stream &stream, endian order);
    virtual ~DataStream() {}
    virtual int Read(void *destination, int size);
    virtual int Write(const void *source, int size);
    virtual void Seek(int offset, int origin);
    virtual int Tell() const;
    int ReadInt();
    void ReadString(GameString &text);
    void Skip(int count);

private:
    Stream *stream;
    bool swapBytes;
};

static const int MAX_SKILL_LEVEL = 15;

// Retail sets the virtual table after these members, so they belong to a base without one.
struct SkillData {
    int level;
    std::vector<int, GameAllocator<int> > unknown_08;
    std::vector<int, GameAllocator<int> > unknown_14;
    GameString name;
};

class Skill : public SkillData {
public:
    Skill();
    Skill(const Skill &other);
    void Reset();

    virtual void ApplySkillParameters();
    virtual void SpecificPostUpgrade();
    virtual void SpecificPostDowngrade();

    GameString getName() const { return name; }
    bool UpgradeSkill()
    {
        if (level >= MAX_SKILL_LEVEL)
            return false;
        ++level;
        ApplySkillParameters();
        SpecificPostUpgrade();
        return true;
    }
    bool DowngradeSkill()
    {
        if (level <= 0)
            return false;
        --level;
        ApplySkillParameters();
        SpecificPostDowngrade();
        return true;
    }
};

class HealthSkill : public Skill {
public:
    HealthSkill(const Skill &skill) : Skill(skill), baseHealth(0) {}
    virtual void ApplySkillParameters();

private:
    int baseHealth; // Name inferred.
};

class DrivingSkill : public Skill {
public:
    DrivingSkill(const Skill &skill) : Skill(skill) {}
    virtual void ApplySkillParameters();
};

class StrengthSkill : public Skill {
public:
    StrengthSkill(const Skill &skill) : Skill(skill) {}
    virtual void ApplySkillParameters();
};

class ShootingSkill : public Skill {
public:
    ShootingSkill(const Skill &skill) : Skill(skill) {}
    virtual void ApplySkillParameters();
};

struct isSkill {
    explicit isSkill(const GameString &name_) : name(name_) {}
    bool operator()(Skill *skill) { return skill->getName() == name; }

    const GameString &name;
};

class Skills {
public:
    Skills();
    ~Skills();
    void encode();
    void decode();
    void LoadSkill(const char *file);
    void LoadSkill(int level, const GameString &name);
    void ResetSkills();
    Skill *GetSkill(const GameString &name) const;
    void GetSkillsLevel(std::vector<int, GameAllocator<int> > &levels) const;
    bool UpgradeSkill(const GameString &name);
    bool DowngradeSkill(const GameString &name);
    unsigned short GetAvailableSkillPoints();
    void LevelUp();
    void AddSkillPoint();
    void AddSkillPoint(int count);
    void MinusSkillPoint();

private:
    typedef std::vector<Skill *, GameAllocator<Skill *> > SkillList;
    typedef SkillList::iterator SkillIterator;
    typedef SkillList::const_iterator ConstSkillIterator;

    SkillList skills;
    GameString unknown_0c;
    GameString unknown_10;
    GameString unknown_14;
    GameString unknown_18;
    int pointsPerLevel;
    unsigned short availablePoints;
    int pointsKey;     // A random prime.
    int encodedPoints; // availablePoints * pointsKey, which reveals changes in memory.
};

#define UPGRADES_FILE "e:\\HRP\\GangstarRio\\project_vs2008/../sources_spec/Game/Gangstar/Upgrades.cpp"

void Skills::LoadSkill(const char *file)
{
    ResStream resource(file, 1);
    DataStream data(resource, DataStream::LITTLE);
    int count = data.ReadInt();
    if (count > 0) {
        skills.resize(count);
        for (int i = 0; i < count; ++i) {
            if (skills[i])
                continue;
            data.Skip(4);
            Skill *skill = new Skill;
            skill->level = data.ReadInt();
            skill->unknown_08.resizeWithDefault(data.ReadInt());
            for (int j = 0; j < skill->unknown_08.size(); ++j)
                skill->unknown_08[j] = data.ReadInt();
            skill->unknown_14.resizeWithDefault(data.ReadInt());
            for (int j = 0; j < skill->unknown_14.size(); ++j)
                skill->unknown_14[j] = data.ReadInt();
            data.ReadString(skill->name);
            if (skill->name == "health")
                skills[i] = new (UPGRADES_FILE, 96, 1) HealthSkill(*skill);
            if (skill->name == "driving")
                skills[i] = new (UPGRADES_FILE, 98, 1) DrivingSkill(*skill);
            if (skill->name == "strength")
                skills[i] = new (UPGRADES_FILE, 100, 1) StrengthSkill(*skill);
            if (skill->name == "shooting")
                skills[i] = new (UPGRADES_FILE, 102, 1) ShootingSkill(*skill);
            delete skill;
        }
    }
    data.Skip(4);
    pointsPerLevel = data.ReadInt();
    data.Skip(4);
    data.ReadString(unknown_0c);
    data.ReadString(unknown_10);
    data.ReadString(unknown_14);
    data.ReadString(unknown_18);
}
