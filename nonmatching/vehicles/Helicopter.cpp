// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
// Unfinished constructors; the other functions are in src/game/vehicles. They are semantically complete:
// - Constructors: 804 bytes, retail 796. Only the order of the member initializers differs. Retail stores the
//   vtables of startEmitter and stopEmitter first and the one of loopEmitter last.
//
#include "../../src/game/vehicles/Helicopter.h"

Helicopter::Helicopter(bool unknown)
    : Vehicle(unknown), tiltRate(0.0f), unknown_820(0.0f), rotorNode(0), tailRotorNode(0), rotorPitch(0.0f),
      rotorRoll(0.0f), unknown_834(0.0f), engineState(ENGINE_OFF), rotorSpeed(0.0f), maxRotorSpeed(0.03f), unknown_8cc(0.0f)
{
    unknown_324 = false;
    wheelCount = 4;
    wheels = new ("e:\\HRP\\GangstarRio\\project_vs2008/../sources_spec/Game/Gangstar/Vehicle/Helicopter.cpp", 82, 2)
        VehicleWheel[4];
    for (int i = 0; i < wheelCount; ++i)
        wheels[i].reset();
}
