namespace glitch {
namespace scene {
class ITimelineController;
}
}

// Partial view: only the virtual slot used by the callback is known.
struct VehicleVTable {
    void *unknown_000[101];
    void (*onExplosionAnimationEnd)(void *vehicle);
};

struct VehicleView {
    const VehicleVTable *functions;
};

void VehicleExplosionAnimCallback(glitch::scene::ITimelineController *, void *userData)
{
    VehicleView *vehicle = static_cast<VehicleView *>(userData);
    vehicle->functions->onExplosionAnimationEnd(vehicle);
}
