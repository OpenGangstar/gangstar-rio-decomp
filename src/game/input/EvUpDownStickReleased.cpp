// FLAGS: -fno-strict-aliasing
class IEvent {
public:
    virtual ~IEvent() {}
};

class EvUpDownStickReleased : public IEvent {
public:
    virtual __attribute__((used)) ~EvUpDownStickReleased() {}
};
