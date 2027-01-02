#ifndef RIO_AI_STATE_MACHINE_H
#define RIO_AI_STATE_MACHINE_H

// Adapted from gangstar-mv-decomp src/game/ai/StateMachine.cpp.

#ifdef GAME_LIBRARY_CONTAINERS
#include "../core/LibraryContainers.h"
#else
#include "../core/Structs.h"
#endif

class StateMachine;

// Partial interface; only the vtable order is relied on.
struct RttiInfo {
    const char *name; // Role inferred.
    const RttiInfo *base;
};

// Partial interface; the slot order is that of the retail vtable.
class StateBase {
public:
    virtual ~StateBase();
    virtual const RttiInfo *GetRtti() const;
    virtual void ctor(const StateMachine *);
    virtual void dtor(const StateMachine *);
    virtual void pause(const StateMachine *);
    virtual void resume(const StateMachine *);
    virtual void update(StateMachine *);
    virtual void draw(const StateMachine *);
    virtual void draw2d(const StateMachine *);
    virtual void sleep(const StateMachine *);
    virtual void wakeup(const StateMachine *);
    virtual bool isDrawable();

    bool isKindOf(const RttiInfo& wanted) const; // Name inferred; inline in retail.

    static RttiInfo sRtti;
};

class IUpdatable {
public:
    virtual ~IUpdatable() {}
    virtual void update(double) = 0;
    virtual bool canUpdate() const { return true; }
};

class IDrawable {
public:
    IDrawable() : unknown_04(0) {}
    virtual ~IDrawable() {}
    virtual void draw() const = 0;
    virtual void draw2d() const = 0;
    virtual int getDrawingLayer() const = 0;
    virtual bool canDraw() const { return true; }

private:
    int unknown_04;
};

class ISleepable {
public:
    virtual ~ISleepable() {}
    virtual void sleep() = 0;
    virtual void wakeup() = 0;
};

class StateMachine : public IUpdatable, public IDrawable, public ISleepable {
public:
    StateMachine();
    void _trace(const char* message) const;
    double getTimeStamp() const;
    virtual ~StateMachine();
    virtual void update(double timestamp);
    virtual void draw() const;
    virtual void draw2d() const;
    virtual int getDrawingLayer() const;
    virtual void sleep();
    virtual void wakeup();
    bool isDrawable();
    void recurseDraw() const;
    void popState();
    void _pushState(StateBase* value);
    void _switchState(StateBase* value);
    void wakeupCurrentState();
    StateBase* getState();
    template <class State> State* getStateT();
    template <class State> bool isState();
    template <class State> State* pushState();

    // Stand-in: "used" makes GCC keep this copy in every file that includes the header. Retail has one copy of it.
    __attribute__((used)) static StateMachine* getInstance()
    {
        static StateMachine sm;
        return &sm;
    }

    static bool s_isInMainMenu;
    static bool s_isMissionIntro;
    static bool s_isBeingBusted;
    static bool s_isFailure;

private:
    StateBase* currentState() const { return states.size() ? states.back() : 0; }

    std::vector<StateBase*> states; // +0x10
    double timestamp;               // +0x20
    mutable int drawIndex;          // +0x28
    mutable bool drawing;           // +0x2c
    static bool s_isBeforSplashScreen;
};

#endif
