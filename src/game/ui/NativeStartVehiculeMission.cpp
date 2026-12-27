// FLAGS: -O3 -fno-strict-aliasing
namespace gameswf {
class ASValue {
public:
    bool toBool() const;
    double toNumber() const;
    const char *toCStr() const;

private:
    unsigned char unknown_00[12];
};

struct Environment {
    ASValue *stack;
};

class FunctionCall {
public:
    const ASValue &arg(int index) const { return environment->stack[firstArgument - index]; }

    ASValue *result;            // +0x00
    unsigned char unknown_04[8];
    Environment *environment;   // +0x0c
    int argumentCount;          // +0x10
    int firstArgument;          // +0x14
};
}

class MenuMgr {
public:
    static MenuMgr *getInstance();
    void startVehicleMission(bool accepted)
    {
        unknown_bc = true;
        unknown_c0 = accepted ? 2 : 1;
    }

private:
    unsigned char unknown_00[0xbc];
    bool unknown_bc;
    int unknown_c0;
};

void NativeStartVehiculeMission(const gameswf::FunctionCall &call)
{
    MenuMgr *menu = MenuMgr::getInstance();
    menu->startVehicleMission(call.arg(0).toBool());
}
