// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
//
// Vehicle::onCameraEnter, which calls the shared copy of SoundManager::getInstance.

#define VEHICLE_CALLS_SOUND_MANAGER
#include "Vehicle.h"

void Vehicle::onCameraEnter()
{
    if (!s_radioOn)
        return;
    if (!(vehicleFlags & 0x1000000)) {
        SoundManager::getInstance()->playRadio(defaultRadioStation);
        vehicleFlags |= 0x1000000;
    } else {
        SoundManager::getInstance()->playRadio(radioStation);
    }
    CHudManager::getInstance().hide();
    if (!ScriptManager::getInstance()->isInCinematic())
        CHudManager::getInstance().show();
}
