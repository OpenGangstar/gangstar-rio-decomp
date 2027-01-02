class IEvent {
public:
    virtual ~IEvent() {}
    virtual int getEventID() const;

    int eventID;
};

class EvVirtualButton : public IEvent {
public:
    // Stand-in for users elsewhere in the retail file: without used GCC does not emit this function.
    __attribute__((used)) virtual ~EvVirtualButton() {}
};
