// FLAGS: -O3 -fno-strict-aliasing -fsigned-char -fstack-protector
#include "../../src/game/audio/CharacterSFXManager.h"

// Not matching: 2116 bytes as in retail; 38 of 529 words differ. Sections against retail:
//   +0x000..+0x188  exact but one word: the operands of the comparison of the sound set
//   +0x188..+0x25c  exact but the operands of the comparison of the time (r3 with r0; here r0 with r3)
//   +0x25c..+0x37c  same shape, other registers: r4 and r6 swapped, and the four allocator temporaries lie in other slots
//   +0x380..+0x488  exact
//   +0x488..+0x498  the empty emitter handle; here it stands before the second jump table
//   +0x498..+0x844  exact
// Tried: seven forms of the listener tests, nine of the time test, five of the sound set test, three of play(), an
// assign() below operator= and 20 flags. The vehicle as a pointer gave the order of the listener blocks.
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
        if (!character->speaker || !character->speaker->isCharacter() || !character->speaker->isInAVehicle())
            return false;
    case 11:
    case 12:
    case 21: {
        const unsigned int time = Application::s_application->device->clock->getTime();
        if (time < gLastSoundActionsIdleTime + 5000)
            return false;
        gLastSoundActionsIdleTime = Application::s_application->device->clock->getTime();
    }
    }
    const bool isAudible = character->unknown_742 || !g_playOnlyForPlayer || character->isCurrentPlayer();
    SoundManager::getInstance()->play(sound.c_str(), character->getPosition());
    return true;
}
