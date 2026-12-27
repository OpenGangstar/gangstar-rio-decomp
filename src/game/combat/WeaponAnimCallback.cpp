// FLAGS: -O3 -fno-strict-aliasing
namespace glitch {
namespace scene {
// Only the seventh virtual method is used here; its name is inferred from the
// clip name it receives. The result type is inferred from the order of the loads in the
// caller; its meaning is not known.
class ITimelineController {
public:
    virtual void unknown_00();
    virtual void unknown_04();
    virtual void unknown_08();
    virtual void unknown_0c();
    virtual void unknown_10();
    virtual void unknown_14();
    virtual bool setClip(const char *name);
};
}
}

void WeaponAnimCallback(glitch::scene::ITimelineController *controller, void *)
{
    controller->setClip("idle");
}
