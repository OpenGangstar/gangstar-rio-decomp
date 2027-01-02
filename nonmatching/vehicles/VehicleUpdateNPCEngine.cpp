// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
//
// Vehicle::_updateNPCEngine has the retail size (1,576 bytes), 91 of 394 words differ. Volume and pitch are in
// s19 and s18, retail has them in s18 and s19. The blocks that reset the fade time are conditional
// instructions here and branches in retail.
// Round 9, by dump: the third if-conversion pass converts them here because they hold at most five instructions. In
// retail that pass left them alone, as it did in Vehicle::_processAccel; retail also has a second copy of the comparison
// of the blend with 1.0 at the end of the block for a vehicle without driver, which only a real branch allows.
// Retail also keeps the fade time in r7 in both branches, where 2000 joins behind the store. One attempt in round 9 (32
// variants): a local for the fade time gives 1,584 bytes, getDriver() in the test of the driver 1,568, and another
// order of the three assignments in the reset block changes nothing.
// Round 10, one attempt: helpers for five of the tests, alone and in pairs, used or not (28 variants), give 91 words at
// best.
// Round 19, three attempts (88 variants), 91 words at best. In retail the last if-conversion pass converted "add r5, r4, #992" but
// neither the block that resets the fade time nor the one that sets it to 2000. Without that pass (-fno-if-conversion2, as a
// diagnosis) the function has 1,568 bytes, and the addition is a branch, so retail did run it. Locals for the fade time, five forms of
// the limit, 16 forms of the reset and of the comparison with 1.0 do not keep the branches. A second variable for the
// volume needs one more register (d10).
// Round 20, one attempt (27 variants), not adopted: branch hints, as a diagnosis, on the reset block, the block that sets 2000 and the
// comparison with 1.0. The first two change nothing, the third gives 1,564 or 1,568 bytes. The estimate is not the cause.

#include "../../src/game/vehicles/Vehicle.h"

static inline int clip(int v, int l, int h) { return v > h ? h : v < l ? l : v; }
extern "C" float sinf(float);

template <class T> static inline const T &smaller(const T &a, const T &b) { return b < a ? b : a; }


static inline int most(int a, int b) { return a > b ? a : b; }
void Vehicle::_updateNPCEngine(const vector3df &position, int elapsed)
{
    SoundManager *sound = SoundManager::getInstance();
    if (!npcEngineSound.empty() && !npcSecondEngineSound.empty()
        && (!Player::s_player->getVehicle() || Player::s_player->getVehicle()->unknown_1aa)
        && (getDriver() || unknown_7e0)) {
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

        if (sound->isSoundPlaying(npcEngineHandle) || sound->isSoundPlaying(npcSecondEngineHandle))
            unknown_458 = clip(unknown_458 - elapsed, 0, 2000);
        else
            unknown_458 = 2000;
        const float fade = unknown_458 / 2000.0f;
        float gain = 1.0f - fade;
        if ((seatCount <= 0 || !seats[0].occupant) && unknown_7e0) {
            unknown_458 = 0;
            volume *= 5.0f;
            gain = 1.0f;
        }
        if (blend >= 1.0f) {
            sound->stop(npcEngineHandle, 0.0f);
            if (sound->isSoundPlaying(npcSecondEngineHandle) || sound->IsSoundPaused(npcSecondEngineHandle))
                sound->setSourcePos(npcSecondEngineHandle, position);
            else if (canPlayNPCEngineSound())
                sound->playEmitter(npcSecondEngineHandle, position);
            sound->setPitch(npcSecondEngineHandle, pitch);
            sound->setVolume(npcSecondEngineHandle, gain * volume);
            sound->setVelocity(npcSecondEngineHandle, velocity);
        } else if (moving) {
            if (sound->isSoundPlaying(npcSecondEngineHandle) || sound->IsSoundPaused(npcSecondEngineHandle))
                sound->setSourcePos(npcSecondEngineHandle, position);
            else if (canPlayNPCEngineSound())
                sound->playEmitter(npcSecondEngineHandle, position);
            if (sound->isSoundPlaying(npcEngineHandle) || sound->IsSoundPaused(npcEngineHandle))
                sound->setSourcePos(npcEngineHandle, position);
            else if (canPlayNPCEngineSound())
                sound->playEmitter(npcEngineHandle, position);
            sound->setVolume(npcSecondEngineHandle, blend * gain * volume);
            sound->setVelocity(npcSecondEngineHandle, velocity);
            sound->setPitch(npcSecondEngineHandle, pitch);
        } else {
            sound->stop(npcSecondEngineHandle, 0.0f);
            if (sound->isSoundPlaying(npcEngineHandle) || sound->IsSoundPaused(npcEngineHandle))
                sound->setSourcePos(npcEngineHandle, position);
            else if (canPlayNPCEngineSound())
                sound->playEmitter(npcEngineHandle, position);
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
