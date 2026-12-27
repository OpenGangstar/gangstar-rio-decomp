void operator delete(void *) throw();

class IEvent {
public:
    virtual ~IEvent() {}
    virtual int getEventID() const;
};

class EvLeftRightStickReleased : public IEvent {
public:
    __attribute__((used)) virtual ~EvLeftRightStickReleased() {}
};
