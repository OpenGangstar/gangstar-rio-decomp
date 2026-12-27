// FLAGS: -fno-strict-aliasing -fsigned-char

namespace gameswf {

class ASValue {
public:
    explicit ASValue(int value) : type(NUMBER), flags(0)
    {
        double number = value;
        __builtin_memcpy(data.number, &number, sizeof number);
    }
    ~ASValue() { dropRefs(); }
    ASValue &operator=(const ASValue &other);
    void dropRefs();

private:
    enum Type { NUMBER = 2 };

    unsigned char type;
    unsigned char flags;
    union {
        bool boolean;
        unsigned char number[8]; // An unaligned double.
        void *object;
    } data;
};

struct FunctionCall {
    ASValue *result;
};

}

class Player {
public:
    static Player *s_player;

    unsigned char unknown_000[0x67c];
    int level;
};

void NativeGetPlayerLevel(const gameswf::FunctionCall &call)
{
    *call.result = gameswf::ASValue(Player::s_player->level);
}
