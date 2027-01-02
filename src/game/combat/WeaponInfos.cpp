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
    virtual void Release(); // the slot is cleared afterwards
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
    int current; // Name inferred.
    bool usingFullList; // Name inferred.
    bool showSelector; // Name inferred.
    bool unlimitedAmmo; // Name inferred.
    bool used; // Name inferred.
    float clipBonus; // Name inferred.
    Weapon *altVehicleWeapon; // Name inferred.
};

WeaponInfos::WeaponInfos()
    : current(-1), clipBonus(0.0f)
{
    unknown_0b0[0] = 0;
    unknown_0b0[1] = 0;
    unknown_0b0[2] = 0;
    unknown_0b0[3] = 0;
    unknown_0b0[4] = 0;
    unknown_0b0[5] = 0;
    altVehicleWeapon = 0;
    usingFullList = false;
    used = false;
    showSelector = false;
    for (int i = 0; i < WEAPON_COUNT; ++i)
        weapons[i] = 0;
}

WeaponInfos::~WeaponInfos()
{
    for (int i = 0; i < WEAPON_COUNT; ++i) {
        if (weapons[i]) {
            weapons[i]->Release();
            weapons[i] = 0;
        }
    }
}
