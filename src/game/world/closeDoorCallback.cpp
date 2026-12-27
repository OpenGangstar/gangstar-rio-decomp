// FLAGS: -fno-strict-aliasing

namespace glitch {
namespace scene {
class ITimelineController;
}
}

class Vehicle {
public:
    void onDoorClosed();

    struct Door {
        unsigned char unknown_00[8];
        int state;
        unsigned char unknown_0c[32];
    };

    unsigned char unknown_000[2004];
    int doorCount;
    unsigned char unknown_7d8[16];
    Door *doors;
};

struct DoorCallbackData {
    Vehicle *vehicle;
    int door;
};

void closeDoorCallback(glitch::scene::ITimelineController *, void *data)
{
    DoorCallbackData *info = static_cast<DoorCallbackData *>(data);
    if (info->door >= 0 && info->door < info->vehicle->doorCount)
        info->vehicle->doors[info->door].state = 0;
    info->vehicle->onDoorClosed();
}
