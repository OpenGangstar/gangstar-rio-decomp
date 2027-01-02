// FLAGS: -fno-strict-aliasing
class IEvent {
public:
    virtual ~IEvent() {}
};

class EvUpDownStickReleased : public IEvent {
public:
    // Stand-in for users elsewhere in the retail file: without used GCC does not emit this function.
    virtual __attribute__((used)) ~EvUpDownStickReleased() {}
};
