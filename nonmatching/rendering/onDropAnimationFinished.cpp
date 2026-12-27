// Not matching: 3 of 17 words. Rio loads item->amount (r2) before it moves 79 into r0;
// this source moves 79 first. Started from gangstar-mv-decomp src/game/meta/Item.cpp.
// FLAGS: -fno-strict-aliasing

namespace glitch {
namespace core {

template <typename T>
class vector3d {
public:
    T X;
    T Y;
    T Z;

    vector3d(const vector3d<T> &other) : X(other.X), Y(other.Y), Z(other.Z) {}
};

}

namespace scene {
class ITimelineController;
}
}

// Only the call through vtable offset 0x6c is observed here; it is
// LevelObject::GetPosition in the retail vtable.
class ItemBase {
public:
    virtual void unknown_00();
    virtual void unknown_04();
    virtual void unknown_08();
    virtual void unknown_0c();
    virtual void unknown_10();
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
    virtual void unknown_48();
    virtual void unknown_4c();
    virtual void unknown_50();
    virtual void unknown_54();
    virtual void unknown_58();
    virtual void unknown_5c();
    virtual void unknown_60();
    virtual void unknown_64();
    virtual void unknown_68();
    virtual glitch::core::vector3d<float> GetPosition() const;
};

class Item : public ItemBase {
public:
    static void drop(int type, glitch::core::vector3d<float> position, int amount, bool unknown);
    void lock();

    unsigned char unknown_04[148];
    short amount;
};

void onDropAnimationFinished(glitch::scene::ITimelineController *, void *data)
{
    Item *item = static_cast<Item *>(data);
    Item::drop(79, item->GetPosition(), item->amount, false);
    item->lock();
}
