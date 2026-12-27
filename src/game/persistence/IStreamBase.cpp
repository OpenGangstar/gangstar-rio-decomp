// FLAGS: -fno-strict-aliasing -fsigned-char
void operator delete(void *memory);

// Interface with five pure virtual functions after the destructor. Their
// names are not known from the retail vtable.
class IStreamBase {
public:
    __attribute__((used)) virtual ~IStreamBase() {}
    virtual void unknown_10() = 0;
    virtual void unknown_14() = 0;
    virtual void unknown_18() = 0;
    virtual void unknown_1c() = 0;
    virtual void unknown_20() = 0;
};
