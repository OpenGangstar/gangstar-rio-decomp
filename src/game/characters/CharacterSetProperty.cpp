// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
#include "CharacterInternal.h"

// Sets a property by number, from the scripts and the behaviour trees. Property 75 (whether the
// character has a destination) can only be read. That the source names it, or another of 73 to 75,
// follows from retail's block order: GCC moves the edge of the last case into the place of a
// removed empty one.
void Character::setProperty(int property, int value)
{
    switch (property) {
    case 0:
        unknown_8c4 = value;
        break;
    case 1:
        unknown_8c8 = value;
        break;
    case 2:
        setAimingTimer();
        break;
    case 4:
        unknown_6d0 = 2;
        break;
    case 7:
        isFleeing = value != 0;
        break;
    case 42:
        isMeleeFlinching = value != 0;
        break;
    case 43:
        knockedOut = value != 0;
        break;
    case 44:
        isFallenDown = value != 0;
        break;
    case 45:
        unknown_77d = value != 0;
        if (!unknown_77d)
            unknown_77e = false;
        break;
    case 46:
        if (!unknown_77e && value) {
            unknown_908 = 0;
            unknown_90c = 0;
        }
        unknown_77e = value != 0;
        break;
    case 47:
        unknown_77f = value != 0;
        break;
    case 54:
        if (aimingTimer == 0)
            rotatesClockwise = true;
        setState(STATE_IDLE, value != 0);
        break;
    case 57:
        unknown_625 = value != 0;
        if (!unknown_625)
            resetMass();
        break;
    case 60:
        unknown_6ea = value != 0;
        unknown_6eb = false;
        break;
    case 63:
        if (vehicle)
            vehicle->setProperty(63, value);
        break;
    case 72:
        unknown_66c = value != 0;
        break;
    case 75:
        break;
    case 76:
        physicAttributes->ground->unknown_5c = value != 0;
        break;
    case 79:
        setState(0x800000000ULL, value != 0);
        break;
    case 83:
        setDriveRecklessly(value != 0);
        break;
    case 84:
        if (value)
            setDrivingManeuver(glitch::os::Randomizer::rand() & 1 ? eChaseDrivingAction(5) : eChaseDrivingAction(6));
        else if (getDrivingManeuver() == 5 || getDrivingManeuver() == 6)
            clearDrivingManeuver();
        break;
    case 85:
        if (value)
            setDrivingManeuver(glitch::os::Randomizer::rand() & 1 ? eChaseDrivingAction(1) : eChaseDrivingAction(2));
        else if (getDrivingManeuver() == 1 || getDrivingManeuver() == 2)
            clearDrivingManeuver();
        break;
    case 86:
        if (value)
            setDrivingManeuver(eChaseDrivingAction(8));
        else if (getDrivingManeuver() == 8)
            clearDrivingManeuver();
        break;
    case 87:
        if (value)
            setDrivingManeuver(eChaseDrivingAction(4));
        else if (getDrivingManeuver() == 4)
            clearDrivingManeuver();
        break;
    case 88:
        if (value)
            setDrivingManeuver(eChaseDrivingAction(7));
        else if (getDrivingManeuver() == 7)
            clearDrivingManeuver();
        break;
    case 89:
        if (value)
            setDrivingManeuver(eChaseDrivingAction(9));
        else if (getDrivingManeuver() == 9)
            clearDrivingManeuver();
        break;
    case 92:
        if (!value)
            target = 0;
        break;
    case 96:
        unknown_6b0 = value != 0;
        break;
    case 101:
        if (value)
            unknown_890 = 7;
        else
            unknown_890 = 0;
        break;
    case 103:
        unknown_8dc = value != 0;
        break;
    case 104:
        unknown_8dd = value != 0;
        break;
    case 107:
        unknown_8f4 = value != 0;
        if (unknown_8f4 && Player::s_player->target)
            target = Player::s_player->target;
        break;
    case 120:
        unknown_901 = value != 0;
        break;
    case 124:
        unknown_af1 = value != 0;
        break;
    case 130:
        setHasTargetLastKnowPosition(value != 0);
        break;
    case 138:
        if (value) {
            vehicleFlags |= 2;
        } else {
            vehicleFlags &= ~2;
            stateFlags &= ~STATE_THROWN_OUT;
            assignedVehicleDoor = -1;
        }
        break;
    case 139:
        if (value)
            triggerExitVehicle(hasState(STATE_THROWN_OUT), false);
        else
            vehicleFlags &= ~4;
        break;
    case 140:
        if (value)
            vehicleFlags |= 0x100;
        else
            vehicleFlags &= ~0x100;
        break;
    case 141:
        if (value)
            vehicleFlags |= 8;
        else
            vehicleFlags &= ~8;
        stateFlags &= ~STATE_IN_VEHICLE;
        break;
    case 142:
        setState(STATE_THROWN_OUT, value != 0);
        break;
    case 145:
        if (value)
            vehicleFlags |= 0x200;
        else
            vehicleFlags &= ~0x200;
        break;
    case 146:
        if (value) {
            if (unknown_8f4) {
                vehicleFlags |= 0x10;
                unknown_66b = true;
            }
        } else {
            vehicleFlags &= ~0x10;
            setAttacked(0, false);
        }
        break;
    case 147:
        if (value)
            vehicleFlags |= 0x20;
        else
            vehicleFlags &= ~0x20;
        break;
    case 148:
        unknown_6b4 = value ? 1 : 0;
        coverFacingLeft = true;
        break;
    case 149:
        unknown_6b4 = value ? 2 : 0;
        coverFacingLeft = false;
        break;
    case 150:
        if (value)
            vehicleFlags |= 0x80;
        else
            vehicleFlags &= ~0x80;
        break;
    case 152:
        if (value)
            vehicleFlags |= 0x40;
        else
            vehicleFlags &= ~0x40;
        break;
    case 153:
        setState(0x100000ULL, value != 0);
        break;
    case 155:
        setState(STATE_DRIVING, value != 0);
        break;
    case 157:
        setState(0x400000ULL, value != 0);
        break;
    case 158:
        setState(0x200000ULL, value != 0);
        break;
    case 159:
        setState(STATE_FOLLOWING, value != 0);
        break;
    case 160:
        setState(STATE_20000000, value != 0);
        break;
    case 163:
        if (aiVehicle)
            aiVehicle->setProperty(163, value);
        break;
    case 95:
        unknown_620 = value != 0;
        break;
    }
}
