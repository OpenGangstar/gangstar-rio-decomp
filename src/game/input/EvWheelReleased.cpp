class IEvent {
public:
    virtual ~IEvent() {}
};

class EvWheelReleased : public IEvent {
public:
    // Stand-in for users elsewhere in the retail file: without used GCC does not emit this function.
    __attribute__((used)) virtual ~EvWheelReleased() {}
};
