// FLAGS: -O3 -fno-strict-aliasing -fsigned-char

namespace gameswf {

class ASValue {
public:
    ASValue() : m_type(0), m_flags(0) {}
    ASValue(bool value) : m_type(1), m_flags(0) { m_bool = value; }
    ASValue(const char *value) : m_type(0), m_flags(0) { setString(value); }
    ~ASValue() { dropRefs(); }

    ASValue &operator=(const ASValue &other);
    void setString(const char *value);
    void dropRefs();
    double toNumber() const;
    const char *toCStr() const;

private:
    unsigned char m_type;
    unsigned char m_flags;
    union {
        bool m_bool;
        double *unknown_04;
    };
    int unknown_08;
};

struct ASEnvironment {
    ASValue *m_stack;
};

struct FunctionCall {
    ASValue *result;
    int unknown_04;
    int unknown_08;
    ASEnvironment *env;
    int argumentCount;
    int firstArgument;

    ASValue &arg(int index) const { return env->m_stack[firstArgument - index]; }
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
    Mission *m_currentMission;
};

class MenuMgr {
public:
    static MenuMgr *getInstance();

    unsigned char unknown_00[197];
    bool m_missionTabIsOpen;
};

void NativeGetMissionTabIsOpen(const gameswf::FunctionCall &call)
{
    if (StoryManager::getInstance()->m_currentMission
        && StoryManager::getInstance()->m_currentMission->isCurrentExtraMission())
        *call.result = false;
    else
        *call.result = MenuMgr::getInstance()->m_missionTabIsOpen;
}
