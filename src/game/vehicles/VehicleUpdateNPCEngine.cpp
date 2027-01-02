// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
//
// Vehicle::_updateNPCEngine mixes the two engine sounds of a vehicle that the player does not drive.
//
// The switch on the driver is inferred from the code: with an "if" GCC turns the block for a vehicle without driver into
// conditional instructions, where retail has a branch. The test of the two sounds is negated for a similar reason: retail
// reaches the assignment of 2000 by a branch.
// The switch on "? 1 : 0" counts as the one branch hint of this function.

#include "Vehicle.h"

static inline int clip(int v, int l, int h) { return v > h ? h : v < l ? l : v; }
extern "C" float sinf(float);

// Inferred, as are the two returns, which give the two last branches of the outer condition their retail order.
static inline bool isDriven(Vehicle *vehicle)
{
    if (vehicle->getDriver())
        return true;
    return false;
}

void Vehicle::_updateNPCEngine(const vector3df &position, int elapsed)
{
    SoundManager *sound = SoundManager::getInstance();
    if (!npcEngineSound.empty() && !npcSecondEngineSound.empty()
        && (!Player::s_player->getVehicle() || Player::s_player->getVehicle()->unknown_1aa)
        && (isDriven(this) || unknown_7e0)) {
        float volume = sound->getSfxVolume();
        unknown_45c -= elapsed;
        if (unknown_45c <= 0)
            unknown_45c = 8000;
        const float cycle = unknown_45c;
        const bool settling = cycle / 8000.0f > 0.2;
        const float blend = speed * 0.3f;
        const bool moving = blend > 0.0f;

        float amount = 0.0f;
        float pitch = 1.0f;
        if (moving) {
            const float range = maxSpeed * 0.35f;
            const float current = speed > range ? range : speed;
            pitch = current * 1.2f / range + 0.5f;
            amount = current * 0.5f / range;
        }

        // About sin(1600 / 3500 * PI / 2): the two halves of the cycle meet at this value.
        const float turn = 0.65793872f;
        float swing;
        if (settling) {
            const float progress = (cycle - 1600.0f) / 6400.0f;
            swing = (1.0f - progress) * (1.0f - turn) + turn;
        } else
            swing = sinf((1600.0f - cycle) / 3500.0f * 1.5707963705062866f);
        if (gearProfiles[gearProfile].gearCount <= 1)
            swing = 1.0f;
        pitch += amount * swing;

        if (!sound->isSoundPlaying(npcEngineHandle) && !sound->isSoundPlaying(npcSecondEngineHandle))
            unknown_458 = 2000;
        else
            unknown_458 = clip(unknown_458 - elapsed, 0, 2000);
        const float fade = unknown_458 / 2000.0f;
        float gain = 1.0f - fade;
        switch (seatCount > 0 && seats[0].occupant ? 1 : 0) {
        case 0:
            if (unknown_7e0) {
                unknown_458 = 0;
                volume *= 5.0f;
                gain = 1.0f;
            }
            break;
        }
        if (blend >= 1.0f) {
            sound->stop(npcEngineHandle, 0.0f);
            if (!sound->isSoundPlaying(npcSecondEngineHandle) && !sound->IsSoundPaused(npcSecondEngineHandle)) {
                if (canPlayNPCEngineSound())
                    sound->playEmitter(npcSecondEngineHandle, position);
            } else {
                sound->setSourcePos(npcSecondEngineHandle, position);
            }
            sound->setPitch(npcSecondEngineHandle, pitch);
            sound->setVolume(npcSecondEngineHandle, gain * volume);
            sound->setVelocity(npcSecondEngineHandle, velocity);
        } else if (moving) {
            if (!sound->isSoundPlaying(npcSecondEngineHandle) && !sound->IsSoundPaused(npcSecondEngineHandle)) {
                if (canPlayNPCEngineSound())
                    sound->playEmitter(npcSecondEngineHandle, position);
            } else {
                sound->setSourcePos(npcSecondEngineHandle, position);
            }
            if (!sound->isSoundPlaying(npcEngineHandle) && !sound->IsSoundPaused(npcEngineHandle)) {
                if (canPlayNPCEngineSound())
                    sound->playEmitter(npcEngineHandle, position);
            } else {
                sound->setSourcePos(npcEngineHandle, position);
            }
            sound->setVolume(npcSecondEngineHandle, blend * gain * volume);
            sound->setVelocity(npcSecondEngineHandle, velocity);
            sound->setPitch(npcSecondEngineHandle, pitch);
        } else {
            sound->stop(npcSecondEngineHandle, 0.0f);
            if (!sound->isSoundPlaying(npcEngineHandle) && !sound->IsSoundPaused(npcEngineHandle)) {
                if (canPlayNPCEngineSound())
                    sound->playEmitter(npcEngineHandle, position);
            } else {
                sound->setSourcePos(npcEngineHandle, position);
            }
            sound->setVolume(npcEngineHandle, gain * volume);
            sound->setVelocity(npcEngineHandle, velocity);
        }
    } else {
        unknown_45c = 0;
        sound->stop(npcEngineHandle, 0.5f);
        sound->stop(npcSecondEngineHandle, 0.5f);
        sound->resetEmitterHandle(npcEngineHandle);
        sound->resetEmitterHandle(npcSecondEngineHandle);
    }
}
