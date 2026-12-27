namespace gameswf {
struct FunctionCall;
}

struct Rtti {
    const char *m_name;
    const Rtti *m_parent;
};

class CustomItem;

struct PlayerCustoms {
    unsigned char unknown_00[16];
    CustomItem *unknown_10;
    CustomItem *unknown_14;
    CustomItem *unknown_18;
};

class Player {
public:
    PlayerCustoms *getCustoms() const;

    static Player *s_player;
};

class State {
public:
    virtual ~State();
    virtual const Rtti *GetRtti() const;

    template <class T>
    bool is()
    {
        if (this) {
            for (const Rtti *rtti = GetRtti(); rtti; rtti = rtti->m_parent) {
                if (rtti == &T::sRtti)
                    return true;
            }
        }
        return false;
    }
};

class StateMachine {
public:
    static StateMachine *getInstance();
    State *getState();
};

class GSCustomShopMenu : public State {
public:
    void SetBackUpCustomItem(CustomItem *item);

    static const Rtti sRtti;
};

GSCustomShopMenu *GetShopState();

void NativeInitShop(const gameswf::FunctionCall &)
{
    if (!Player::s_player)
        return;
    PlayerCustoms *customs = Player::s_player->getCustoms();
    if (!customs)
        return;
    if (!StateMachine::getInstance()->getState()->is<GSCustomShopMenu>())
        return;
    GetShopState()->SetBackUpCustomItem(customs->unknown_10);
    GetShopState()->SetBackUpCustomItem(customs->unknown_14);
    GetShopState()->SetBackUpCustomItem(customs->unknown_18);
}
