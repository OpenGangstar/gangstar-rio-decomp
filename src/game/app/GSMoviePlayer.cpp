// FLAGS: -fno-strict-aliasing
namespace std {
template <class T> struct char_traits;
template <class T> class allocator {};
template <class T, class Traits, class Allocator> class basic_string {
public:
    basic_string() : data(_Rep::_S_empty_rep()._M_refdata()) {}
    ~basic_string() { ((_Rep *)data - 1)->_M_dispose(Allocator()); }

private:
    struct _Rep {
        static unsigned int _S_empty_rep_storage[];
        static _Rep &_S_empty_rep() { return *(_Rep *)_S_empty_rep_storage; }

        T *_M_refdata() { return (T *)(this + 1); }
        void _M_destroy(const Allocator &allocator) throw();
        void _M_dispose(const Allocator &allocator);

        unsigned int length;
        unsigned int capacity;
        int references;
    };

    T *data;
};
typedef basic_string<char, char_traits<char>, allocator<char> > string;
}

namespace __gnu_cxx {
int __exchange_and_add(volatile int *value, int amount) throw();
}
template <class T, class Traits, class Allocator>
inline void std::basic_string<T, Traits, Allocator>::_Rep::_M_dispose(const Allocator &allocator)
{
    if (__builtin_expect(this != &_S_empty_rep(), false) && __gnu_cxx::__exchange_and_add(&references, -1) <= 0)
        _M_destroy(allocator);
}

void *CustomAlloc(unsigned int size, const char *file, int line, int hint);
inline void *operator new(unsigned int size, const char *file, int line) { return CustomAlloc(size, file, line, 1); }

struct Rtti;
class StateMachine;

class StateBase {
public:
    virtual ~StateBase() {}
    virtual const Rtti *GetRtti() const = 0;
    virtual void ctor(const StateMachine *machine);
    virtual void dtor(const StateMachine *machine);
    virtual void pause(const StateMachine *machine);
    virtual void resume(const StateMachine *machine);
    virtual void update(StateMachine *machine);
    virtual void draw(const StateMachine *machine);
    virtual void draw2d(const StateMachine *machine);
    virtual void sleep(const StateMachine *machine);
    virtual void wakeup(const StateMachine *machine);
    virtual bool isDrawable();
};

class GSSpaceCheckAtStartup : public StateBase {
public:
    GSSpaceCheckAtStartup();
    virtual const Rtti *GetRtti() const;

private:
    unsigned char unknown_04[20];
};

class StateMachine {
public:
    template <class State> void switchState()
    {
        _switchState(new ("../../sources_spec/StateMachine/StateMachine.h", 89) State);
    }

private:
    void _switchState(StateBase *state);
};

class GSMoviePlayer : public StateBase {
public:
    static const Rtti sRtti;

    GSMoviePlayer();
    virtual ~GSMoviePlayer();
    virtual const Rtti *GetRtti() const;
    virtual void ctor(const StateMachine *machine);
    virtual void dtor(const StateMachine *machine);
    virtual void update(StateMachine *machine);

    void setMovie(const char *name);
    void suspend();
    void resume();

private:
    std::string movie;  // name inferred
    int unknown_08;
    bool unknown_0c;
    int unknown_10;
};

const Rtti *GSMoviePlayer::GetRtti() const
{
    return &sRtti;
}

GSMoviePlayer::GSMoviePlayer()
    : unknown_08(0), unknown_0c(false), unknown_10(0)
{
}

GSMoviePlayer::~GSMoviePlayer()
{
}

void GSMoviePlayer::setMovie(const char *)
{
}

void GSMoviePlayer::ctor(const StateMachine *)
{
    unknown_08 = 0;
}

void GSMoviePlayer::dtor(const StateMachine *)
{
}

void GSMoviePlayer::update(StateMachine *machine)
{
    machine->switchState<GSSpaceCheckAtStartup>();
}

void GSMoviePlayer::suspend()
{
}

void GSMoviePlayer::resume()
{
}
