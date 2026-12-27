// Profiling hooks, compiled out of the retail build.
class MyProfilerScope {
public:
    void startEvent(const char* name);
    void endEvent();
};

void MyProfilerScope::startEvent(const char*)
{
}

void MyProfilerScope::endEvent()
{
}
