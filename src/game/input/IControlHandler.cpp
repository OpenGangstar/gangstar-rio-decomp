class LevelObject;

#define USED __attribute__((used))

// The names of the pure virtual functions are not known.
class IControlHandler {
public:
    USED virtual ~IControlHandler() {}
    virtual void unknown_08() = 0;
    USED virtual void enter(float) {}
    USED virtual void exit() {}
    USED virtual bool entering() { return true; }
    USED virtual bool exiting() { return true; }
    virtual void unknown_1c() = 0;
    virtual void unknown_20() = 0;
    USED virtual void setTarget(LevelObject *) {}
};
