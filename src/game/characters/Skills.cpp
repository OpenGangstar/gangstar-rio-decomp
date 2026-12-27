// FLAGS: -O3 -fno-strict-aliasing -fsigned-char -fstack-protector
// The skills of the player and the points that can be spent on them. Partial layouts; the
// member names without a retail accessor are inferred from their use.
#include <stddef.h>

extern "C" {
long lrand48();
}

void CustomFree(void *memory, int type);
void operator delete(void *memory) throw();
// The compiler library's atomic helper; retail keeps it unnamed.
int exchangeAndAdd(volatile int *value, int amount);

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
    void deallocate(T *pointer) { CustomFree(pointer, 0); }
};

namespace std {

template <class T>
struct char_traits;

// The parts of the reference-counted libstdc++ string that this file uses.
template <class T, class Traits, class Allocator>
class basic_string {
    struct _Rep {
        size_t length;
        size_t capacity;
        int references;

        static size_t _S_empty_rep_storage[];

        static _Rep &empty() { return *reinterpret_cast<_Rep *>(&_S_empty_rep_storage); }
        T *text() { return reinterpret_cast<T *>(this + 1); }
        void _M_dispose(const Allocator &)
        {
            if (__builtin_expect(this != &empty(), false) && exchangeAndAdd(&references, -1) <= 0)
                CustomFree(this, 0);
        }
    };

public:
    basic_string() : data(_Rep::empty().text()) {}
    ~basic_string() { rep()->_M_dispose(Allocator()); }

private:
    _Rep *rep() const { return &reinterpret_cast<_Rep *>(data)[-1]; }

    T *data;
};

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
private:
    void deallocateStorage(T *pointer)
    {
        if (pointer)
            this->deallocate(pointer);
    }

    T *start;
    T *finish;
    T *endOfStorage;
};

}

typedef std::basic_string<char, std::char_traits<char>, GameAllocator<char> > GameString;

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

void Skills::encode()
{
    const int keys[] = {13, 17, 19, 29, 31, 57, 97};
    pointsKey = keys[lrand48() % 7];
    encodedPoints = availablePoints * pointsKey;
}

void Skills::decode()
{
    const int points = encodedPoints / pointsKey;
    if (availablePoints != points)
        availablePoints = points;
}

Skills::Skills() : availablePoints(0)
{
    encode();
    LoadSkill("./Skills.gmap");
}

Skills::~Skills()
{
    for (SkillIterator skill = skills.begin(); skill != skills.end(); ++skill)
        delete *skill;
    skills.clear();
}

void Skills::ResetSkills()
{
    availablePoints = 0;
    encode();
    for (SkillIterator skill = skills.begin(); skill != skills.end(); ++skill)
        (*skill)->Reset();
}

bool Skills::UpgradeSkill(const GameString &name)
{
    Skill *skill = GetSkill(name);
    if (skill && availablePoints) {
        skill->UpgradeSkill();
        MinusSkillPoint();
        return true;
    }
    return false;
}

bool Skills::DowngradeSkill(const GameString &name)
{
    Skill *skill = GetSkill(name);
    if (!skill)
        return false;
    skill->DowngradeSkill();
    AddSkillPoint();
    return true;
}

void Skills::LoadSkill(int level, const GameString &name)
{
    Skill *skill = GetSkill(name);
    if (!skill)
        return;
    for (int i = 0; i < level; ++i)
        skill->UpgradeSkill();
}

unsigned short Skills::GetAvailableSkillPoints()
{
    decode();
    return availablePoints;
}

void Skills::LevelUp()
{
    decode();
    availablePoints += pointsPerLevel;
    encode();
}

void Skills::AddSkillPoint()
{
    decode();
    ++availablePoints;
    encode();
}

void Skills::AddSkillPoint(int count)
{
    decode();
    availablePoints += count;
    encode();
}

void Skills::MinusSkillPoint()
{
    decode();
    --availablePoints;
    encode();
}
