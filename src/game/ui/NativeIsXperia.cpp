namespace glf {
class App {
public:
    static App *GetInstance();
    bool isXperia() const;
};
}

namespace gameswf {
class ASValue {
public:
    ASValue(bool value) : type(BOOLEAN), unknown_01(0) { boolean = value; }
    ~ASValue() { dropRefs(); }
    void operator=(const ASValue &other);
    void dropRefs();

private:
    enum { BOOLEAN = 1 };
    unsigned char type;
    unsigned char unknown_01;
    union {
        bool boolean;
        unsigned int words[2];
    };
};

class FunctionCall {
public:
    ASValue *result;
};
}

void NativeIsXperia(const gameswf::FunctionCall &call)
{
    *call.result = gameswf::ASValue(glf::App::GetInstance()->isXperia());
}
