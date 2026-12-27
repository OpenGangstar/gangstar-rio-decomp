// FLAGS: -fno-strict-aliasing
namespace gameswf { struct FunctionCall; }
namespace glf { template <class To, class From> To *DynamicCast(From *object); }

class StateBase {
};

class GSInGameMenu : public StateBase {
public:
    // The meaning of these flags is uncertain.
    unsigned char unknown_00[120];
    bool unknown_78;
    bool unknown_79;
    bool unknown_7a;
    bool unknown_7b;
    unsigned char unknown_7c[2];
    bool unknown_7e;
};

class StateMachine {
public:
    static StateMachine *getInstance();
    StateBase *currentState() const { return size() ? end[-1] : 0; }

private:
    int size() const { return end - begin; }

    unsigned char unknown_00[16];
    StateBase **begin;
    StateBase **end;
};

void NativePressMap(const gameswf::FunctionCall &)
{
    GSInGameMenu *menu = glf::DynamicCast<GSInGameMenu, StateBase>(StateMachine::getInstance()->currentState());
    if (menu) {
        menu->unknown_7b = false;
        menu->unknown_7e = false;
        menu->unknown_78 = true;
        menu->unknown_79 = true;
    }
}
