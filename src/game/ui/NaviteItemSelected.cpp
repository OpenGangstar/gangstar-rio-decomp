// FLAGS: -O3 -fno-strict-aliasing
namespace gameswf {

class ASValue {
public:
    ASValue(double value) : type(NUMBER), unknown_01(0) { __builtin_memcpy(number, &value, sizeof(value)); }
    ~ASValue() { dropRefs(); }
    ASValue &operator=(const ASValue &other);
    void dropRefs();

private:
    enum { NUMBER = 2 };

    unsigned char type;
    unsigned char unknown_01;
    int number[2]; // a double that is only aligned to four bytes
};

struct FunctionCall {
    ASValue *result;
};

}

extern int s_ItemSelected;

void NaviteItemSelected(const gameswf::FunctionCall &call)
{
    *call.result = gameswf::ASValue(s_ItemSelected);
}
