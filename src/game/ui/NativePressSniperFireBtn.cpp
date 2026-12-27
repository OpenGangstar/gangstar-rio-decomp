namespace gameswf { struct FunctionCall; }

class Character {
public:
    void useWeapon();
};

class Player : public Character {
public:
    static Player *s_player;
};

void NativePressSniperFireBtn(const gameswf::FunctionCall &)
{
    Player::s_player->useWeapon();
}
