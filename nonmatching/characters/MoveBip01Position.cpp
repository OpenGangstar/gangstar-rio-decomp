// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
// NOT MATCHING: same size (112), 10 of 28 words differ, first at +0x28; only the VFP registers differ. Retail loads the
// copied coordinates Z, X, Y into s15, s13, s14, this code into s15, s14, s15. Tried: operators and constructors of
// vector3d, separate float locals, other orders of the assignments and helpers, and scheduling flags.

namespace glitch {

namespace core {
struct vector3d {
    float X;
    float Y;
    float Z;
};
}

namespace scene {
class ISceneNode {
public:
    virtual void slot_00();
    virtual void slot_04();
    virtual void slot_08();
    virtual void slot_0c();
    virtual void slot_10();
    virtual void slot_14();
    virtual void slot_18();
    virtual void slot_1c();
    virtual void slot_20();
    virtual void slot_24();
    virtual void slot_28();
    virtual void slot_2c();
    virtual void slot_30();
    virtual void slot_34();
    virtual void slot_38();
    virtual void slot_3c();
    virtual void slot_40();
    virtual void slot_44();
    virtual void slot_48();
    virtual void slot_4c();
    virtual void slot_50();
    virtual void slot_54();
    virtual void slot_58();
    virtual void slot_5c();
    virtual void slot_60();
    virtual void slot_64();
    virtual void slot_68();
    virtual void slot_6c();
    virtual void slot_70();
    virtual void slot_74();
    virtual void slot_78();
    virtual void slot_7c();
    virtual void slot_80();
    virtual void slot_84();
    virtual void slot_88();
    virtual void slot_8c();
    virtual void slot_90();
    virtual void slot_94();
    virtual void slot_98();
    virtual void slot_9c();
    virtual void slot_a0();
    virtual const core::vector3d &getPosition() const;
    virtual void setPosition(const core::vector3d &position);
};
}

namespace collada {
class CAnimationTrackEx;

namespace animation_track {
struct CApplicatorInfo;
}

struct SAnimationTrackHandlingType {
    int unknown_00;
};
}

}
// Moves a node horizontally by the animated translation; the height is taken from the animation alone. The names of the last three parameters are inferred.
void MoveBip01Position(const glitch::collada::CAnimationTrackEx *, void *target,
                       glitch::collada::animation_track::CApplicatorInfo *,
                       glitch::collada::SAnimationTrackHandlingType, void *value, void *)
{
    glitch::scene::ISceneNode *node = static_cast<glitch::scene::ISceneNode *>(target);
    const glitch::core::vector3d &translation = *static_cast<const glitch::core::vector3d *>(value);
    const glitch::core::vector3d &current = node->getPosition();
    glitch::core::vector3d position;
    position.X = translation.X;
    position.Y = translation.Y;
    position.Z = translation.Z;
    position.X += current.X;
    position.Y += current.Y;
    node->setPosition(position);
}
