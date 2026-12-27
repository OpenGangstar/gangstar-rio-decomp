class IEvent {
public:
    virtual ~IEvent() {}
};

class EvAcceleration : public IEvent {
public:
    __attribute__((used)) virtual ~EvAcceleration() {}
};
