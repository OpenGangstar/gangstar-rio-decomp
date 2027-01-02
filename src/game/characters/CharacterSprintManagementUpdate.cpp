// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
#include "CharacterInternal.h"

// Names inferred. "used" makes GCC expand isRecovering only after it has estimated the branches.
// Stand-in for callers elsewhere in the retail file: without used Character::SprintManagement::Update has 388 bytes in place
// of 392.
__attribute__((used)) inline bool isRecovering(const Character::SprintManagement *sprint)
{
    if (!sprint->exhausted && !(sprint->stamina < 1.0f))
        return false;
    return true;
}

inline bool isBoosted(const Player *player, const Character *character)
{
    if (character != player)
        return false;
    return player->unknown_b40 > 0;
}

void Character::SprintManagement::Update(bool &sprinting, Character *owner)
{
    if (sprinting) {
        const float used = (float(currentTime()) - float(startTime)) / float(duration);
        // The local copy gives retail's early load.
        const Player *player = Player::s_player;
        if (!(stamina - used <= 0.0f))
            return;
        if (isBoosted(player, owner))
            return;
        exhausted = true;
        stamina = 0.0f;
        sprinting = false;
        if (!stopTime)
            stopTime = Application::getTime();
        return;
    }
    if (isRecovering(this)) {
        const float restored = (float(currentTime()) - float(stopTime)) / float((unsigned int)unknown_0c) + stamina;
        if (restored >= 1.0f) {
            stamina = 1.0f;
            if (exhausted)
                exhausted = false;
        }
    }
}
