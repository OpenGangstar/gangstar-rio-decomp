void operator delete(void *) throw();

class IEvent {
public:
    virtual ~IEvent() {}
    virtual int getEventID() const;
};

class EvLeftRightStickReleased : public IEvent {
public:
    // Stand-in for users elsewhere in the retail file: without used GCC does not emit this function.
    __attribute__((used)) virtual ~EvLeftRightStickReleased() {}
};
