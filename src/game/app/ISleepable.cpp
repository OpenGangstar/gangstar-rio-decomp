void operator delete(void *) throw();

class ISleepable {
public:
    __attribute__((used)) virtual ~ISleepable() {}
    // Two pure methods whose names are not known.
    virtual void unknown_08() = 0;
    virtual void unknown_0c() = 0;
};
