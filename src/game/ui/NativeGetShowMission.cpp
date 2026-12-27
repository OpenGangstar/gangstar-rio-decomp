// FLAGS: -fno-strict-aliasing -fsigned-char
namespace gameswf {

class ASValue {
public:
    ASValue(bool value) : type(BOOLEAN), flags(0) { data.boolean = value; }
    ~ASValue() { dropRefs(); }
    ASValue &operator=(const ASValue &other);
    void dropRefs();

private:
    enum Type { BOOLEAN = 1, NUMBER = 2 };

    unsigned char type;
    unsigned char flags;
    union {
        bool boolean;
        unsigned char number[8]; // An unaligned double.
        void *object;
    } data;
};

struct FunctionCall {
    ASValue *result;
};

}

class Mission {
public:
    bool isCurrentExtraMission() const;
};

class StoryManager {
public:
    static StoryManager *getInstance();

    int unknown_00;
    Mission *currentMission;
};

void NativeGetShowMission(const gameswf::FunctionCall &call)
{
    if (StoryManager::getInstance()->currentMission
        && StoryManager::getInstance()->currentMission->isCurrentExtraMission())
        *call.result = gameswf::ASValue(false);
    else
        *call.result = gameswf::ASValue(true);
}
