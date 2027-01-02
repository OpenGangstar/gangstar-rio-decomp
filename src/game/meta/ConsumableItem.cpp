// FLAGS: -O3 -fno-strict-aliasing -fsigned-char

extern "C" long lrand48();

class Player;

class ConsumableItem {
public:
    ConsumableItem(Player *player, int type);
    virtual ~ConsumableItem();
    virtual bool use() = 0; // name inferred from the consumables that override it

    bool addOne();
    bool subOne();
    bool isMaxed();
    int getAmount();
    void setAmount(int amount);
    bool isEmpty();

private:
    void encode();
    void decode();

    int m_key;
    int m_encodedAmount;
    Player *m_player;
    int m_amount;
    int m_type;
};

ConsumableItem::ConsumableItem(Player *player, int type)
    : m_player(player), m_amount(0), m_type(type)
{
    encode();
}

ConsumableItem::~ConsumableItem()
{
}

bool ConsumableItem::addOne()
{
    decode();
    m_amount++;
    encode();
    return true;
}

bool ConsumableItem::subOne()
{
    decode();
    m_amount--;
    encode();
    return true;
}

bool ConsumableItem::isMaxed()
{
    decode();
    return m_amount == 5;
}

int ConsumableItem::getAmount()
{
    decode();
    return m_amount;
}

void ConsumableItem::setAmount(int amount)
{
    decode();
    m_amount = amount;
    encode();
}

bool ConsumableItem::isEmpty()
{
    decode();
    return m_amount == 0;
}

void ConsumableItem::encode()
{
    int keys[] = {13, 17, 19, 29, 31, 57, 97};
    m_key = keys[lrand48() % 7];
    m_encodedAmount = m_amount * m_key;
}

void ConsumableItem::decode()
{
    int amount = m_encodedAmount / m_key;
    if (m_amount != amount)
        m_amount = amount;
}
