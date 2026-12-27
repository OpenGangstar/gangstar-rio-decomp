// FLAGS: -fno-strict-aliasing -fsigned-char
namespace glitch {
namespace scene {
class ITimelineController;
}
}

struct Door {
    unsigned char unknown_00[8];
    int state;
    unsigned char unknown_0c[32];
};

// Partial view of the object that owns the doors.
struct DoorOwner {
    unsigned char unknown_000[2004];
    int doorCount;
    unsigned char unknown_7d8[16];
    Door *doors;
};

struct DoorCallbackData {
    DoorOwner *owner;
    int doorIndex;
};

void openDoorCallback(glitch::scene::ITimelineController *, void *userData)
{
    DoorCallbackData *data = static_cast<DoorCallbackData *>(userData);
    if (data->doorIndex >= 0 && data->doorIndex < data->owner->doorCount)
        data->owner->doors[data->doorIndex].state = 2;
}
