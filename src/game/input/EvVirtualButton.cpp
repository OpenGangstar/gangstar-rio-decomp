class IEvent {
public:
    virtual ~IEvent() {}
    virtual int getEventID() const;

    int eventID;
};

class EvVirtualButton : public IEvent {
public:
    __attribute__((used)) virtual ~EvVirtualButton() {}
};
