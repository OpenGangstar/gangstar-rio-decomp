void operator delete(void *) throw();

class ISleepable {
public:
    // Stand-in for users elsewhere in the retail file: without used GCC does not emit this function.
    __attribute__((used)) virtual ~ISleepable() {}
    // Two pure methods whose names are not known.
    virtual void unknown_08() = 0;
    virtual void unknown_0c() = 0;
};
