// FLAGS: -fno-strict-aliasing -fsigned-char
namespace gameswf {

// Partial layout of a 12-byte script value.
class ASValue {
public:
    double toNumber() const;
    bool toBool() const;

private:
    int unknown_00[3];
};

struct ArgumentStack {
    ASValue *values;
};

struct FunctionCall {
    const ASValue &arg(int index) const { return stack->values[first_argument - index]; }

    ASValue *result;
    void *unknown_04;
    void *unknown_08;
    ArgumentStack *stack;
    int argument_count;
    int first_argument;
};

}

extern int InitIAP;

void NativeSetIAPState(const gameswf::FunctionCall &call)
{
    InitIAP = static_cast<int>(call.arg(0).toNumber());
}
