// FLAGS: -fno-strict-aliasing
namespace gameswf {

// Partial layout of a 12-byte script value.
class ASValue {
public:
    const char *toCStr() const;
    bool isString() const { return type == 3 || type == 4; }

private:
    unsigned char type;
    unsigned char unknown_01[11];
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

extern bool IsPopupShow;

void NativeShowPopup(const gameswf::FunctionCall &call)
{
    const gameswf::ASValue &argument = call.arg(0);
    const char *text = argument.isString() ? argument.toCStr() : 0;
    if (*text == '\0')
        IsPopupShow = false;
    else
        IsPopupShow = true;
}
