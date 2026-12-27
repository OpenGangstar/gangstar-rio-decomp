namespace glitch { namespace scene { class ITimelineController; } }

// Partial view of the object registered as the callback's user data.
struct FlameAnimationOwner {
    unsigned char unknown_00[156];
    int animationState; // one while the animation is playing; the name is inferred
};

void WeaponFlameAnimCallback(glitch::scene::ITimelineController *, void *userData)
{
    FlameAnimationOwner *owner = static_cast<FlameAnimationOwner *>(userData);
    if (owner->animationState == 1)
        owner->animationState = 0;
}
