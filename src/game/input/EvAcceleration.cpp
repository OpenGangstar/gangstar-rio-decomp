class IEvent {
public:
    virtual ~IEvent() {}
};

class EvAcceleration : public IEvent {
public:
    // Stand-in for users elsewhere in the retail file: without used GCC does not emit this function.
    __attribute__((used)) virtual ~EvAcceleration() {}
};
