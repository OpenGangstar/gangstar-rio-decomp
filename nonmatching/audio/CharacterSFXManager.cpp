// FLAGS: -O3 -fno-strict-aliasing -fsigned-char -fstack-protector
#include "../../src/game/audio/CharacterSFXManager.h"

// Not matching: 2120 bytes, retail 2116. Same code apart from the order of a few blocks: the tests of the listener in
// type 37, the release of the string when a sound follows too early, and the empty emitter handle.
bool CharacterSFXManager::playSFX(Character *character, int type) const
{
    GameString sound;
    switch (type) {
    case 0:
        if (character->getVehicle() && character->getVehicle()->isBike())
            type = 1;
        break;
    case 4:
        if (character->stolenVehicle) {
            if (character->stolenVehicle->isCar())
                type = 3;
            else if (character->stolenVehicle->isBike())
                type = 2;
        }
        break;
    }
    if (character->soundSet == getSoundSet("Assassinos")) {
        const int level = Player::s_player->level;
        if (level == -1) {
            switch (type) {
            case 2:
                sound = "env_assassinos_bike_stolen_raul";
                break;
            case 3:
                sound = "env_assassinos_car_stolen_raul";
                break;
            case 4:
                sound = "env_assassinos_vehicle_stolen_raul";
                break;
            case 5:
                sound = "env_assassinos_bumped_bike_raul";
                break;
            case 10:
                sound = "env_assassinos_aimed_raul";
                break;
            case 17:
                sound = "env_assassinos_bumped_raul";
                break;
            case 21:
                sound = "env_assassinos_idle_raul";
                break;
            }
        } else if (level <= 6) {
            switch (type) {
            case 2:
                sound = "env_assassinos_bike_stolen_l1";
                break;
            case 3:
                sound = "env_assassinos_car_stolen_l1";
                break;
            case 4:
                sound = "env_assassinos_vehicle_stolen_l1";
                break;
            case 5:
                sound = "env_assassinos_bumped_bike_l1";
                break;
            case 10:
                sound = "env_assassinos_aimed_l1";
                break;
            case 17:
                sound = "env_assassinos_bumped_l1";
                break;
            case 21:
                sound = "env_assassinos_idle_l1";
                break;
            }
        } else if (level <= 14) {
            switch (type) {
            case 2:
                sound = "env_assassinos_bike_stolen_l2";
                break;
            case 3:
                sound = "env_assassinos_car_stolen_l2";
                break;
            case 4:
                sound = "env_assassinos_vehicle_stolen_l2";
                break;
            case 5:
                sound = "env_assassinos_bumped_bike_l2";
                break;
            case 10:
                sound = "env_assassinos_aimed_l2";
                break;
            case 17:
                sound = "env_assassinos_bumped_l2";
                break;
            case 21:
                sound = "env_assassinos_idle_l2";
                break;
            }
        } else {
            switch (type) {
            case 2:
                sound = "env_assassinos_bike_stolen_l3";
                break;
            case 3:
                sound = "env_assassinos_car_stolen_l3";
                break;
            case 4:
                sound = "env_assassinos_vehicle_stolen_l3";
                break;
            case 5:
                sound = "env_assassinos_bumped_bike_l3";
                break;
            case 10:
                sound = "env_assassinos_aimed_l3";
                break;
            case 17:
                sound = "env_assassinos_bumped_l3";
                break;
            case 21:
                sound = "env_assassinos_idle_l3";
                break;
            }
        }
    }
    if (sound.empty())
        sound = getRandomSFX(character->soundSet, type);
    if (sound.empty())
        return false;
    switch (type) {
    case 37:
        if (!(character->speaker != 0))
            return false;
        if (!((character->speaker->sceneNodeState()->flags & 2) && character->speaker->unknown_884))
            return false;
        if (!(character->speaker->unknown_8b8.has(256)))
            return false;
    case 11:
    case 12:
    case 21: {
        const unsigned int time = Application::s_application->device->clock->getTime();
        switch (time < gLastSoundActionsIdleTime + 5000) {
        case true:
            return false;
        }
        gLastSoundActionsIdleTime = Application::s_application->device->clock->getTime();
    }
    }
    const bool isAudible = character->unknown_742 || !g_playOnlyForPlayer || character->isCurrentPlayer();
    SoundManager::getInstance()->play(sound.c_str(), character->getPosition());
    return true;
}
