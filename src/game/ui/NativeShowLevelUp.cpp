namespace gameswf {

class ASValue {
public:
    explicit ASValue(bool value) : type(BOOLEAN), flags(0) { data.boolean = value; }
    explicit ASValue(double value) : type(NUMBER), flags(0) { data.number = value; }
    ~ASValue() { dropRefs(); }
    ASValue &operator=(const ASValue &other);
    double toNumber() const;
    void dropRefs();

private:
    enum Type { BOOLEAN = 1, NUMBER = 2 };

    unsigned char type;
    unsigned char flags;
    union {
        bool boolean;
        double number;
    } __attribute__((packed, aligned(4))) data;
};

struct FunctionCall {
    ASValue *result;
};

}

class Player {
public:
    static Player *s_player;

    unsigned char unknown_000[0xbb0];
    bool showLevelUp;
};

// Reports a pending level-up to the menu and clears it.
void NativeShowLevelUp(const gameswf::FunctionCall &call)
{
    *call.result = gameswf::ASValue(Player::s_player->showLevelUp);
    Player::s_player->showLevelUp = false;
}
