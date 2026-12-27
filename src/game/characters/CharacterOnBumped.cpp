// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
#include "CharacterInternal.h"

void Character::onBumped(Character *other, Vector3 direction)
{
    if (!GS3DStuff::isInGame() || other->isCurrentMainAnimation(119))
        return;
    if (unknown_625 || (vehicleFlags & 16))
        return;
    const bool hard = other->isSprinting;
    unknown_628 = other;
    unknown_62c = hard ? 3 : unknown_62c + 1;
    float strongest = 0.0f;
    int bump;
    int fall = 30;
    int recover = 28;
    float strength = GetFront().dotProduct(Vector3(-direction.X, -direction.Y, -direction.Z));
    if (strongest < strength) {
        strongest = strength;
        if (hard) {
            unknown_890 = 3;
            bump = 26;
        } else {
            bump = 20;
        }
    }
    strength = GetRight().dotProduct(Vector3(-direction.X, -direction.Y, -direction.Z));
    if (strongest < strength) {
        strongest = strength;
        if (hard) {
            unknown_890 = 7;
            bump = 34;
            fall = 36;
            recover = 35;
        } else {
            bump = 22;
        }
    }
    strength = GetFront().dotProduct(direction);
    if (strongest < strength) {
        strongest = strength;
        if (hard) {
            unknown_890 = 2;
            bump = 31;
            fall = 33;
            recover = 32;
        } else {
            bump = 21;
        }
    }
    strength = GetRight().dotProduct(direction);
    if (strongest < strength) {
        if (hard) {
            unknown_890 = 5;
            bump = 37;
            fall = 39;
            recover = 38;
        } else {
            bump = 23;
        }
    }
    other->playSFX(17);
    if (hard) {
        setAction(70, bump);
        setAction(65, fall);
        setAction(67, recover);
        fallDown();
    } else {
        setAction(19, bump);
        if (mass == 0.00005f)
            setMass(0.000001f);
        unknown_625 = true;
    }
}
