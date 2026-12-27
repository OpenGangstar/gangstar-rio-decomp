// FLAGS: -O3 -fno-strict-aliasing -fsigned-char

#include "../../src/game/core/Structs.h"

extern "C" size_t strlen(const char *text);

namespace std {

// Retail inlines the constructor from a C string here.
template <>
inline String::basic_string(const char *text, const GameAllocator<char> &allocator)
    : data(_S_construct(text, text ? text + strlen(text) : text + size_t(-1), allocator))
{
}

}

namespace gameswf {

class ASValue {
public:
    enum { STRING = 3, STRING_OBJECT = 4 }; // Names inferred.

    bool isString() const { return type == STRING || type == STRING_OBJECT; }
    const char *toCStr() const;
    const char *toString() const { return isString() ? toCStr() : 0; } // Name inferred.

private:
    unsigned char type;
    unsigned char unknown_01[11];
};

struct ASEnvironment {
    ASValue *values;
};

class FunctionCall {
public:
    const ASValue &arg(int index) const { return environment->values[firstArgument + index]; }

private:
    unsigned char unknown_00[12];
    ASEnvironment *environment;
    int unknown_10;
    int firstArgument;
};

}

class CustomItem;

class ShopItemManager {
public:
    enum BodyPart { BODY_PART_0, BODY_PART_1, BODY_PART_2, BODY_PART_COUNT };
};

class PlayerCustoms {
public:
    void RevertPrevisualize(int part);
    void Equip(CustomItem *item);

    unsigned char unknown_00[32];
    CustomItem *previewed[ShopItemManager::BODY_PART_COUNT]; // Name inferred.
};

class Player {
public:
    PlayerCustoms *getCustoms() const;

    static Player *s_player;
};

class GSCustomShopMenu {
public:
    CustomItem *GetBackUpCustomItem(ShopItemManager::BodyPart part);
};

GSCustomShopMenu *GetShopState();
void NativeSwitchShopFromIGM(int shop);

class MenuMgr {
public:
    static MenuMgr *getInstance();

    unsigned char unknown_00[20];
    void *unknown_14;
    int unknown_18;
    void *unknown_1c;
    int unknown_20[2];
    void *unknown_28;
    unsigned char unknown_2c[156];
    bool unknown_c8;
};

extern int typeBegFor;
extern bool g_openWithIgm;

// 17 of 123 words differ: retail sets the null text on the shared path at +0x30 and places the call
// of toCStr() after the MenuMgr branch; this build uses a conditional move and places it before.
void NativeBuyMoneyWithMoney(const gameswf::FunctionCall &call)
{
    const String type(call.arg(0).toString());
    typeBegFor = type.compare("XP") != 0;
    if (Player::s_player) {
        PlayerCustoms *customs = Player::s_player->getCustoms();
        if (customs) {
            for (int i = 0; i < ShopItemManager::BODY_PART_COUNT; ++i) {
                if (customs->previewed[i]) {
                    customs->RevertPrevisualize(i);
                    customs->Equip(GetShopState()->GetBackUpCustomItem(ShopItemManager::BodyPart(i)));
                }
            }
        }
    }
    if (!g_openWithIgm) {
        MenuMgr::getInstance()->unknown_c8 = true;
        return;
    }
    if (MenuMgr::getInstance()->unknown_14 || MenuMgr::getInstance()->unknown_1c
        || MenuMgr::getInstance()->unknown_28)
        NativeSwitchShopFromIGM(type.compare("XP") == 0 ? 3 : 4);
}
