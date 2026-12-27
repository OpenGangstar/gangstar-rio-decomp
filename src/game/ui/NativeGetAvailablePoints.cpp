// FLAGS: -fno-strict-aliasing
extern "C" void *memcpy(void *destination, const void *source, unsigned int size);


namespace gameswf {

class ASValue {
public:
    explicit ASValue(bool value) : type(TYPE_BOOL), flags(0) { data.boolean = value; }
    explicit ASValue(double value) : type(TYPE_NUMBER), flags(0) { memcpy(data.number, &value, sizeof(value)); }
    explicit ASValue(int value) : type(TYPE_NUMBER), flags(0)
    {
        double number = value;
        memcpy(data.number, &number, sizeof(number));
    }
    ~ASValue() { dropRefs(); }
    ASValue &operator=(const ASValue &other);
    void dropRefs();
    bool toBool() const;
    double toNumber() const;
    int toInt() const { return static_cast<int>(toNumber()); }

private:
    enum { TYPE_BOOL = 1, TYPE_NUMBER = 2 };

    unsigned char type;
    unsigned char flags;
    union {
        bool boolean;
        unsigned char number[8]; // an unaligned double
        void *object;
    } data;
};

struct FunctionCall {
    const ASValue &arg(int index) const { return (*stack)[firstArgument + index]; }

    ASValue *result;
    void *thisPointer;
    void *environment;
    ASValue **stack;
    int argumentCount;
    int firstArgument;
};

}

class Skills {
public:
    int GetAvailableSkillPoints();

private:
    int unknown_00;
};

class PlayerBase {
    unsigned char unknown_000[2832];
};

class Player : public PlayerBase, public Skills {
public:
    static Player *s_player;
};

void NativeGetAvailablePoints(const gameswf::FunctionCall &call)
{
    *call.result = gameswf::ASValue(static_cast<Skills *>(Player::s_player)->GetAvailableSkillPoints());
}
