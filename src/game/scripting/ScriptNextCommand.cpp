// FLAGS: -O3 -fno-strict-aliasing -fno-tree-copy-prop

// Script::nextCommand needs -fno-tree-copy-prop, unlike the rest of the class, so it has its own file. Without that
// option GCC swaps the operands of one comparison. Partial layouts; most member names are inferred from their use.
// Adapted from gangstar-mv-decomp src/game/scripting/Script.cpp.

extern bool gDebugAllScripts;
extern bool gDebugOnScreen;

class InGameTextLayout {
public:
    void setRacePosition(const char *text);
};

class MenuMgr {
public:
    static MenuMgr *getInstance();

    int unknown_00;
    InGameTextLayout *textLayout;
};

class IScriptCommand {
public:
    virtual void setup();
    virtual void skip();
    virtual void skipInGame();
    virtual bool update(int elapsed);
    virtual void end();
    virtual void revert();
    virtual void suspend();
    virtual void resume();
    virtual int getType() const;
    virtual void slot_24();
    virtual const char *getDebugText();
    virtual void printDebug(bool unknown_1, bool unknown_2);
};

class Script {
public:
    bool nextCommand();

private:
    int capacity;
    int count;
    int current;
    int timesPlayed;
    int type;
    IScriptCommand **commands;
};

// Moves to the next command that exists and sets it up. Returns false when the script has ended.
bool Script::nextCommand()
{
    if (current < count - 1) {
        ++current;
        while (current < count && !commands[current])
            ++current;
        if (current < count) {
            commands[current]->setup();
            if (gDebugAllScripts)
                commands[current]->printDebug(true, true);
            else if (gDebugOnScreen && MenuMgr::getInstance()->textLayout)
                MenuMgr::getInstance()->textLayout->setRacePosition(commands[current]->getDebugText());
            return true;
        }
    }
    current = count;
    return false;
}
