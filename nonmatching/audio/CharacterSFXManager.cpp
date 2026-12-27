// FLAGS: -O3 -fno-strict-aliasing -fsigned-char -fstack-protector
#include "../../src/game/audio/CharacterSFXManager.h"


// Not matching: Retail inlines the string copy only for type 90; 2696 bytes, retail 2716.
GameString CharacterSFXManager::getRandomSFX(int soundSet, int type) const
{
    if (type == 90)
        return commonNames->first;
    if (soundSet >= 0 && soundSet < soundSetCount) {
        switch (type) {
        case 0:
            return soundSets[soundSet]->unknown_164;
        case 1:
            return soundSets[soundSet]->unknown_3c;
        case 2:
            return soundSets[soundSet]->unknown_44;
        case 3:
            return soundSets[soundSet]->unknown_60;
        case 4:
            return soundSets[soundSet]->unknown_16c;
        case 5:
            return soundSets[soundSet]->unknown_15c;
        case 6:
            return soundSets[soundSet]->unknown_160;
        case 7:
            return soundSets[soundSet]->unknown_168;
        case 8:
            return soundSets[soundSet]->unknown_40;
        case 9:
            return soundSets[soundSet]->unknown_158;
        case 10:
            return soundSets[soundSet]->unknown_00;
        case 11:
            return soundSets[soundSet]->unknown_08;
        case 12:
            return soundSets[soundSet]->unknown_0c;
        case 13:
            return soundSets[soundSet]->unknown_174;
        case 14:
            return soundSets[soundSet]->unknown_04;
        case 15:
            return soundSets[soundSet]->unknown_88;
        case 16:
            return soundSets[soundSet]->unknown_8c;
        case 17:
            return soundSets[soundSet]->unknown_58;
        case 18:
            return soundSets[soundSet]->unknown_110;
        case 19:
            return soundSets[soundSet]->unknown_5c;
        case 20:
            return soundSets[soundSet]->unknown_b8;
        case 21:
            return soundSets[soundSet]->unknown_c0;
        case 22:
            return soundSets[soundSet]->unknown_e8;
        case 23:
            return soundSets[soundSet]->unknown_ec;
        case 24:
            return soundSets[soundSet]->unknown_6c;
        case 25:
            return soundSets[soundSet]->unknown_12c;
        case 26:
            return soundSets[soundSet]->unknown_68;
        case 27:
            return soundSets[soundSet]->unknown_bc;
        case 28:
            return soundSets[soundSet]->unknown_7c;
        case 29:
            return soundSets[soundSet]->unknown_10c;
        case 30:
            return soundSets[soundSet]->unknown_ac;
        case 31:
            return soundSets[soundSet]->unknown_b0;
        case 32:
            return soundSets[soundSet]->unknown_b4;
        case 33:
            return soundSets[soundSet]->unknown_48;
        case 34:
            return soundSets[soundSet]->unknown_4c;
        case 35:
            return soundSets[soundSet]->unknown_50;
        case 36:
            return soundSets[soundSet]->unknown_54;
        case 37:
            return soundSets[soundSet]->unknown_64;
        case 38:
            return soundSets[soundSet]->unknown_14;
        case 39:
            return soundSets[soundSet]->unknown_10;
        case 40:
            return soundSets[soundSet]->unknown_c4;
        case 41:
            return soundSets[soundSet]->unknown_130;
        case 42:
            return soundSets[soundSet]->unknown_140;
        case 43:
            return soundSets[soundSet]->unknown_170;
        case 44:
            return soundSets[soundSet]->unknown_d8;
        case 45:
            return soundSets[soundSet]->unknown_c8;
        case 46:
            return soundSets[soundSet]->unknown_cc;
        case 47:
            return soundSets[soundSet]->unknown_d0;
        case 48:
            return soundSets[soundSet]->unknown_d4;
        case 49:
            return soundSets[soundSet]->unknown_dc;
        case 50:
            return soundSets[soundSet]->unknown_84;
        case 51:
            return soundSets[soundSet]->unknown_154;
        case 52:
            return soundSets[soundSet]->unknown_78;
        case 53:
            return soundSets[soundSet]->unknown_74;
        case 54:
            return soundSets[soundSet]->unknown_80;
        case 55:
            return soundSets[soundSet]->unknown_90;
        case 56:
            return soundSets[soundSet]->unknown_114;
        case 57:
            return soundSets[soundSet]->unknown_118;
        case 58:
            return soundSets[soundSet]->unknown_11c;
        case 59:
            return soundSets[soundSet]->unknown_120;
        case 60:
            return soundSets[soundSet]->unknown_124;
        case 61:
            return soundSets[soundSet]->unknown_128;
        case 62:
            return soundSets[soundSet]->unknown_e0;
        case 63:
            return soundSets[soundSet]->unknown_e4;
        case 64:
            return soundSets[soundSet]->unknown_24;
        case 65:
            return soundSets[soundSet]->unknown_28;
        case 66:
            return soundSets[soundSet]->unknown_2c;
        case 67:
            return soundSets[soundSet]->unknown_30;
        case 68:
            return soundSets[soundSet]->unknown_34;
        case 69:
            return soundSets[soundSet]->unknown_38;
        case 70:
            return soundSets[soundSet]->unknown_18;
        case 71:
            return soundSets[soundSet]->unknown_1c;
        case 72:
            return soundSets[soundSet]->unknown_20;
        case 73:
            return soundSets[soundSet]->unknown_f0;
        case 74:
            return soundSets[soundSet]->unknown_f4;
        case 75:
            return soundSets[soundSet]->unknown_f8;
        case 76:
            return soundSets[soundSet]->unknown_fc;
        case 77:
            return soundSets[soundSet]->unknown_100;
        case 78:
            return soundSets[soundSet]->unknown_104;
        case 79:
            return soundSets[soundSet]->unknown_94;
        case 80:
            return soundSets[soundSet]->unknown_98;
        case 81:
            return soundSets[soundSet]->unknown_9c;
        case 82:
            return soundSets[soundSet]->unknown_a0;
        case 83:
            return soundSets[soundSet]->unknown_a4;
        case 84:
            return soundSets[soundSet]->unknown_a8;
        case 85:
            return soundSets[soundSet]->unknown_144;
        case 86:
            return soundSets[soundSet]->unknown_138;
        case 87:
            return soundSets[soundSet]->unknown_134;
        case 88:
            return soundSets[soundSet]->unknown_70;
        case 89:
            return soundSets[soundSet]->unknown_13c;
        case 91:
            return soundSets[soundSet]->unknown_148;
        case 92:
            return soundSets[soundSet]->unknown_14c;
        case 93:
            return soundSets[soundSet]->unknown_150;
        }
    }
    return GameString(0, GameAllocator<char>());
}

// Not matching: Same code apart from the block order, which starts with the type 0 branch in retail; 2120 bytes, retail 2116.
bool CharacterSFXManager::playSFX(Character *character, int type) const
{
    GameString sound;
    if (type == 0) {
        if (character->getVehicle() && character->getVehicle()->isBike())
            type = 1;
    } else if (type == 4 && character->stolenVehicle) {
        if (character->stolenVehicle->isCar())
            type = 3;
        else if (character->stolenVehicle->isBike())
            type = 2;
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
        if (!character->speaker)
            return false;
        if (!(character->speaker->sceneNodeState()->flags & 2) || !character->speaker->unknown_884)
            return false;
        if (!character->speaker->unknown_8b8.has(256))
            return false;
    case 11:
    case 12:
    case 21:
        if (Application::s_application->device->clock->getTime() < gLastSoundActionsIdleTime + 5000)
            return false;
        gLastSoundActionsIdleTime = Application::s_application->device->clock->getTime();
    }
    if (!character->unknown_742 && g_playOnlyForPlayer)
        character->isCurrentPlayer(); // Retail ignores the result.
    SoundManager::getInstance()->play(sound.c_str(), character->getPosition());
    return true;
}
