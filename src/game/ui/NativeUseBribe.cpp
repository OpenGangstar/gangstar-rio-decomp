// FLAGS: -fno-strict-aliasing -fsigned-char
namespace gameswf {

struct ASValue {
    bool toBool() const;
    unsigned char unknown_00[12];
};

struct ASEnvironment {
    ASValue *stack;
};

struct FunctionCall {
    const ASValue &arg(int index) const { return environment->stack[firstArgument - index]; }

    ASValue *result;
    unsigned char unknown_04[8];
    ASEnvironment *environment;
    int argumentCount;
    int firstArgument;
};

}

class MenuMgr {
public:
    static MenuMgr *getInstance();

    void setBribeAnswer(bool accepted)
    {
        bribeAnswered = true;
        bribeResult = accepted ? 2 : 1;
    }

private:
    unsigned char unknown_00[188];
    bool bribeAnswered;
    int bribeResult;
};

void NativeUseBribe(const gameswf::FunctionCall &call)
{
    MenuMgr::getInstance()->setBribeAnswer(call.arg(0).toBool());
}
