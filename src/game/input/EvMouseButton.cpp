// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
// Adapted from gangstar-mv-decomp src/game/app/Application.cpp. Only the virtual destructor of the
// events is declared.
struct IEvent {
    virtual ~IEvent() {}
};

struct EvMouseButton : public IEvent {
    __attribute__((used)) virtual ~EvMouseButton() {}
};
