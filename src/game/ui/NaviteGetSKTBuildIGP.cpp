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

extern bool isSKTIGP;

namespace glf {
class App {
public:
    static App *GetInstance();
    bool isSKTBuildIGP() const { return isSKTIGP; }
};
}

void NaviteGetSKTBuildIGP(const gameswf::FunctionCall &call)
{
    *call.result = gameswf::ASValue(glf::App::GetInstance()->isSKTBuildIGP());
}
