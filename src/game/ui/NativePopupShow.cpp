// FLAGS: -fno-strict-aliasing -fsigned-char
namespace gameswf {

struct ASValue {
    bool isString() const { return type == 3 || type == 4; }
    const char *toCStr() const;
    bool toBool() const;

    unsigned char type;
    unsigned char unknown_01[11];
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

extern bool IsPopupShow;

void NativePopupShow(const gameswf::FunctionCall &call)
{
    // The first argument names the popup; retail reads the name and drops it.
    if (call.arg(0).isString())
        call.arg(0).toCStr();
    IsPopupShow = call.arg(1).toBool();
}
