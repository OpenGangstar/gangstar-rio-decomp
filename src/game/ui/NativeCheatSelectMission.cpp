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

struct Rtti {
    const char *m_name;
    const Rtti *m_parent;
};

class StateBase {
public:
    virtual void unknown_v000(); virtual void unknown_v004();
    virtual const Rtti *getRtti() const;

    bool isKindOf(const Rtti &type) const
    {
        for (const Rtti *rtti = getRtti(); rtti; rtti = rtti->m_parent)
            if (rtti == &type)
                return true;
        return false;
    }
};

class Mission {
public:
    void idle();
};

class StoryManager {
public:
    static StoryManager *getInstance();

    int unknown_00;
    Mission *m_mission;
};

class Script {
public:
    enum eType { TYPE_0 };

    int getMissionID() const;
    void setUpCheats();
    void run();
};

class ScriptManager {
public:
    static ScriptManager *getInstance();
    Script *getScript(int index, Script::eType type) const;
    void lockScript(Script *script);
    int getScriptCount() const { return m_scriptCount; }

private:
    unsigned char unknown_000[1136];
    int m_scriptCount;
};

class GSCashShopMenu : public StateBase {
public:
    static const Rtti sRtti;

    void askForClosing();

    unsigned char unknown_04[14];
    bool unknown_12;
};

class StateMachine {
public:
    static StateMachine *getInstance();

    unsigned int getStateCount() const { return m_statesEnd - m_statesBegin; }
    StateBase *getTopState() const { return getStateCount() != 0 ? m_statesEnd[-1] : 0; }

private:
    unsigned char unknown_00[16];
    StateBase **m_statesBegin;
    StateBase **m_statesEnd;
};

template <class T>
inline T *stateCast(StateBase *state)
{
    if (state && state->isKindOf(T::sRtti))
        return static_cast<T *>(state);
    return 0;
}

class MenuMgr {
public:
    static MenuMgr *getInstance();

    unsigned char unknown_00[221];
    bool unknown_dd;
};

// Argument: the ID of the mission to start.
void NativeCheatSelectMission(const gameswf::FunctionCall &call)
{
    int missionID = static_cast<int>(call.arg(0).toNumber());
    Mission *mission = StoryManager::getInstance()->m_mission;
    ScriptManager *scripts = ScriptManager::getInstance();
    for (int i = 0; i < scripts->getScriptCount(); ++i) {
        Script *script = scripts->getScript(i, Script::TYPE_0);
        scripts->lockScript(script);
        if (missionID == script->getMissionID()) {
            mission->idle();
            script->setUpCheats();
            script->run();
        }
    }
    stateCast<GSCashShopMenu>(StateMachine::getInstance()->getTopState())->unknown_12 = true;
    MenuMgr::getInstance()->unknown_dd = true;
    stateCast<GSCashShopMenu>(StateMachine::getInstance()->getTopState())->askForClosing();
}
