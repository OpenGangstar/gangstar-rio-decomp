class IEvent {
public:
    virtual ~IEvent() {}
};

class EvWheelReleased : public IEvent {
public:
    __attribute__((used)) virtual ~EvWheelReleased() {}
};
