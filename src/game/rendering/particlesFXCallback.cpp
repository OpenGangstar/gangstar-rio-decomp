// Adapted from the Miami Vindication reconstruction of the same function.
namespace glitch {
namespace scene {

// Only the slots used below are known; the others are placeholders.
class ITimelineController {
public:
    virtual void unknown_00();
    virtual void unknown_04();
    virtual void unknown_08();
    virtual void unknown_0c();
    virtual void setTime(int time);
    virtual void unknown_14();
    virtual void unknown_18();
    virtual void unknown_1c();
    virtual void unknown_20();
    virtual void unknown_24();
    virtual void unknown_28();
    virtual void unknown_2c();
    virtual void unknown_30();
    virtual void unknown_34();
    virtual void unknown_38();
    virtual void unknown_3c();
    virtual void unknown_40();
    virtual void unknown_44();
    virtual bool getLoop() const;
    virtual void setScale(float scale);

    int unknown_member_04[4];
    int endTime;
};

}
}

class LevelObject {
public:
    class AttachedParticleSystem {
    public:
        void drop();

        unsigned char unknown_00[12];
        bool dropWhenFinished;
    };
};

void particlesFXCallback(glitch::scene::ITimelineController *controller, void *data)
{
    if (!controller || controller->getLoop())
        return;
    controller->setTime(controller->endTime);
    controller->setScale(0.0f);
    LevelObject::AttachedParticleSystem *particles = static_cast<LevelObject::AttachedParticleSystem *>(data);
    if (particles->dropWhenFinished)
        particles->drop();
}
