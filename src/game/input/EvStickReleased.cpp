// FLAGS: -O3 -fno-strict-aliasing
class IEvent {
public:
    virtual ~IEvent() {}
};

class EvStickReleased : public IEvent {
public:
    virtual __attribute__((used)) ~EvStickReleased() {}
};

