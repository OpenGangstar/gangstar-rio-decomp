// FLAGS: -fno-strict-aliasing
namespace glitch { namespace task {
class ITask {
public:
    virtual ~ITask();
    virtual void push() = 0;
    virtual void wait(unsigned int milliseconds);
    virtual void run() = 0;
    virtual void onDone();

protected:
    unsigned char unknown_04[44];
};

class CCpuTask : public ITask {
public:
    virtual ~CCpuTask() { delete runnable; }
    virtual void push();
    virtual void run();
    virtual void cancel();
    virtual bool testCancel() const;

protected:
    ITask *runnable; // released through its virtual destructor; the type is uncertain
    bool unknown_34;
    bool done;
};
} }

class DelayedSpawnTask : public glitch::task::CCpuTask {
public:
    virtual ~DelayedSpawnTask() {}
    virtual void onDone();
};

void DelayedSpawnTask::onDone()
{
    done = true;
}
