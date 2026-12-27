namespace gameswf {

class ASValue {
public:
    ASValue(bool value) : type(1), flags(0), boolean(value) {}
    ~ASValue() { dropRefs(); }
    ASValue &operator=(const ASValue &other);
    void dropRefs();

private:
    unsigned char type;
    unsigned char flags;
    union {
        bool boolean;
        int unknown_04[2];
    };
};

struct FunctionCall {
    ASValue *result;
};

}

extern bool IsPopupShow;

void NativeIsPopupShow(const gameswf::FunctionCall &call)
{
    *call.result = gameswf::ASValue(IsPopupShow);
}
