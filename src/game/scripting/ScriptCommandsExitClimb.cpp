// FLAGS: -O3 -fno-strict-aliasing -fsigned-char -fno-tree-ter
// -fno-tree-ter is fitted and stands for something in retail's source that is not known: without it 47 of the 100 words
// of ScriptCommands::ActorExitClimb::setup() differ.
//
// ActorExitClimb::setup() alone: retail finishes the arithmetic for the offset
// before it calls GetPosition(). The compiler does that only without the
// replacement of temporary expressions, which the other commands need.
#include "ScriptCommands.h"

namespace ScriptCommands {

void ActorExitClimb::setup()
{
    Character *actor = script->findCharacter(actorName);
    actor->resetCollisions();
    actor->setClimbing(false);
    vec3 offset = actor->GetRotation() * actor->body->getVelocity();
    offset.Z = actor->climbHeight;
    actor->SetPosition(offset + actor->GetPosition());
    actor->body->setVelocity(vec3(0.0f, 0.0f, actor->climbSpeed));
    actor->unknown_520 = true;
    actor->unknown_521 = true;
    actor->setAnimation(79, 1.0f, 500, Character::onAnimationEnd, false);
    actor->climbInterpolated = false;
    actor->climbSpeed = 0.0f;
    actor->climbHeight = 0.0f;
}

}
