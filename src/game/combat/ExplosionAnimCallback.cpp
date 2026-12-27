// FLAGS: -fno-strict-aliasing
namespace glitch { namespace scene { class ITimelineController; } }

// Slots 0-20 are not observed here.
class Explosion {
public:
    virtual void slot0();
    virtual void slot1();
    virtual void slot2();
    virtual void slot3();
    virtual void slot4();
    virtual void slot5();
    virtual void slot6();
    virtual void slot7();
    virtual void slot8();
    virtual void slot9();
    virtual void slot10();
    virtual void slot11();
    virtual void slot12();
    virtual void slot13();
    virtual void slot14();
    virtual void slot15();
    virtual void slot16();
    virtual void slot17();
    virtual void slot18();
    virtual void slot19();
    virtual void slot20();
    virtual void setEnabled(bool enabled); // Name provisional.
};

void ExplosionAnimCallback(glitch::scene::ITimelineController *, void *userData)
{
    static_cast<Explosion *>(userData)->setEnabled(false);
}
