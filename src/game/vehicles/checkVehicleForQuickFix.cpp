// Only the call through vtable offset 0x94 is observed here; it is
// Vehicle::getHealth in the retail vtable.
class Vehicle {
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
    virtual void unknown_6c();
    virtual void unknown_70();
    virtual void unknown_74();
    virtual void unknown_78();
    virtual void unknown_7c();
    virtual void unknown_80();
    virtual void unknown_84();
    virtual void unknown_88();
    virtual void unknown_8c();
    virtual void unknown_90();
    virtual int getHealth() const;
    void repair(bool unknown);
};

class Player {
public:
    static Player *s_player;

    unsigned char unknown_00[2956];
    Vehicle *lastVehicle;
};

void checkVehicleForQuickFix()
{
    Vehicle *vehicle = Player::s_player->lastVehicle;
    if (vehicle && vehicle->getHealth() < 10)
        vehicle->repair(true);
}
