namespace gameswf {

class ASValue {
public:
    bool toBool() const;

private:
    unsigned char unknown_00[12];
};

struct Environment {
    ASValue *stack;
};

struct FunctionCall {
    const ASValue &arg(int index) const { return environment->stack[firstArgument - index]; }

    ASValue *result;
    unsigned char unknown_04[8];
    Environment *environment;
    int argumentCount;
    int firstArgument;
};

}

class MenuMgr {
public:
    static MenuMgr *getInstance();

    unsigned char unknown_00[0xc4];
    bool legendTabIsOpen;
};

void NativeSetLegendTabIsOpen(const gameswf::FunctionCall &call)
{
    MenuMgr::getInstance()->legendTabIsOpen = call.arg(0).toBool();
}
