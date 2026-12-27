// FLAGS: -O3 -fno-strict-aliasing
namespace gameswf {

class ASArray;

class ASValue {
public:
    enum Type { UNDEFINED = 0, NUMBER = 2, OBJECT = 5 };

    ASValue(const char *value) : type(UNDEFINED), flags(0) { setString(value); }
    ASValue(double value) : type(NUMBER), flags(0) { __builtin_memcpy(number, &value, sizeof(number)); }
    ~ASValue() { dropRefs(); }

    ASValue &operator=(const ASValue &other);
    void setString(const char *value);
    void dropRefs();
    ASArray *toArray() const { return type == OBJECT ? array : 0; }

private:
    signed char type;
    unsigned char flags;
    union {
        ASArray *array;
        int number[2];
    };
};

class ASArray {
public:
    void push(const ASValue &value);
};

struct ArgumentList {
    ASValue *data;
};

struct FunctionCall {
    ASValue *result;
    unsigned char unknown_04[8];
    ArgumentList *values;
    unsigned char unknown_10[4];
    int firstArgument;

    ASValue &argument(int index) const { return values->data[firstArgument + index]; }
};

}

void EraseArray(gameswf::ASArray *array);
void CustomFree(void *memory, int type);

template<class T> class GameAllocator {
};

namespace std {

template<class T> class Iterator {
public:
    Iterator(T *current) : current(current) {}
    T &operator*() const { return *current; }
    Iterator &operator++()
    {
        ++current;
        return *this;
    }
    bool operator!=(const Iterator &other) const { return current != other.current; }

private:
    T *current;
};

template<class T, class Allocator> class vector {
public:
    vector() : begin(0), end(0), capacity(0) {}
    ~vector()
    {
        if (begin)
            CustomFree(begin, 0);
    }

    T *begin;
    T *end;
    T *capacity;
};

}

class Skills {
public:
    void GetSkillsLevel(std::vector<int, GameAllocator<int> > &levels) const;

private:
    int unknown_00; // the full size is unknown
};

class PlayerBase {
    unsigned char unknown_00[2832];
};

class Player : public PlayerBase, public Skills {
public:
    static Player *s_player;
};

class TrackingLog {
public:
    static TrackingLog *GetInstance();
    void AddEntryClick(int id);
    void SendData();
};

extern bool g_bSkipOneTrack;

void NativeGetCurrentSkills(const gameswf::FunctionCall &call)
{
    gameswf::ASArray *skills = call.argument(0).toArray();
    std::vector<int, GameAllocator<int> > levels;
    const Skills *playerSkills = Player::s_player;
    playerSkills->GetSkillsLevel(levels);
    EraseArray(skills);
    for (std::Iterator<int> level = levels.begin; level != std::Iterator<int>(levels.end); ++level)
        skills->push(static_cast<double>(*level));
    if (g_bSkipOneTrack) {
        g_bSkipOneTrack = false;
    } else {
        TrackingLog::GetInstance()->AddEntryClick(9162);
        TrackingLog::GetInstance()->SendData();
        g_bSkipOneTrack = true;
    }
}
