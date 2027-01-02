class LevelObject;

// The names of the pure virtual functions are not known.
class IControlHandler {
public:
    // Stand-in for users elsewhere in the retail file: without used GCC does not emit this function.
    __attribute__((used)) virtual ~IControlHandler() {}
    virtual void unknown_08() = 0;
    virtual void enter(float) {}
    virtual void exit() {}
    virtual bool entering() { return true; }
    virtual bool exiting() { return true; }
    virtual void unknown_1c() = 0;
    virtual void unknown_20() = 0;
    virtual void setTarget(LevelObject *) {}
};
