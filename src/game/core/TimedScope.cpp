class ITimer {
public:
    virtual void unknown_00();
    virtual void unknown_04();
    virtual void unknown_08();
    virtual int getTime();  // name inferred
};

class IDevice {
public:
    unsigned char unknown_00[28];
    ITimer *timer;
};

IDevice *GetDevice();

namespace glf {
class Console {
public:
    static void Println(const char *format, ...);
};
}

class TimedScope {
public:
    TimedScope(const char *name, bool enabled);
    ~TimedScope();
    int getTime() const;

private:
    const char *name;
    bool enabled;  // name inferred; the destructor does not test it
    int startTime;
};

TimedScope::TimedScope(const char *name, bool enabled)
    : name(name), enabled(enabled), startTime(GetDevice()->timer->getTime())
{
}

TimedScope::~TimedScope()
{
    int elapsed = GetDevice()->timer->getTime() - startTime;
    glf::Console::Println("%s took %d ms", name, elapsed);
}

int TimedScope::getTime() const
{
    return GetDevice()->timer->getTime() - startTime;
}
