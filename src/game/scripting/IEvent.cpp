void operator delete(void *memory);

class IEvent {
public:
    virtual ~IEvent() {}
    virtual int getEventID() const;

private:
    int eventID;
};

int IEvent::getEventID() const
{
    return eventID;
}
