// FLAGS: -fno-strict-aliasing
class Weapon {
public:
    virtual void unknown_00();
    virtual void unknown_04();
    virtual void unknown_08();
    virtual void unknown_0c();
    virtual void unknown_10();
    virtual void unknown_14();
    virtual void unknown_18();
    virtual void unknown_1c();
    virtual void destroy(); // name inferred: the slot is cleared afterwards
};

class WeaponInfos {
public:
    WeaponInfos();
    ~WeaponInfos();

private:
    enum { WEAPON_COUNT = 44 };

    Weapon *weapons[WEAPON_COUNT];
    int unknown_0b0[6];
    unsigned char unknown_0c8[92];
    int unknown_124;
    bool unknown_128;
    bool unknown_129;
    unsigned char unknown_12a;
    bool unknown_12b;
    float unknown_12c;
    int unknown_130;
};

WeaponInfos::WeaponInfos()
    : unknown_124(-1), unknown_12c(0.0f)
{
    unknown_0b0[0] = 0;
    unknown_0b0[1] = 0;
    unknown_0b0[2] = 0;
    unknown_0b0[3] = 0;
    unknown_0b0[4] = 0;
    unknown_0b0[5] = 0;
    unknown_130 = 0;
    unknown_128 = false;
    unknown_12b = false;
    unknown_129 = false;
    for (int i = 0; i < WEAPON_COUNT; ++i)
        weapons[i] = 0;
}

WeaponInfos::~WeaponInfos()
{
    for (int i = 0; i < WEAPON_COUNT; ++i) {
        if (weapons[i]) {
            weapons[i]->destroy();
            weapons[i] = 0;
        }
    }
}
