// FLAGS: -O3 -fno-strict-aliasing -fsigned-char -fstack-protector
//
// ShopItemManager::Load, apart from ShopItemManager.cpp because it needs the library containers in
// full. Member names are inferred from use; unknown_ members are named after their offset.

#define GAME_INLINE_STRING_RELEASE
#include "../core/LibraryContainers.h"

typedef std::basic_string<char, std::char_traits<char>, GameAllocator<char> > GameString;

class Stream {
public:
    virtual ~Stream() {}
    virtual void Close();
    virtual int Read(void *destination, int size) = 0;
    virtual int Write(const void *source, int size) = 0;
    virtual void Seek(int offset, int origin) = 0;
    virtual int Tell() const = 0;
    virtual void Write(Stream &source, int size);
    virtual int Peek(void *destination, int size);

protected:
    bool isOpen;
};

class BufferStream : public Stream {
public:
    virtual ~BufferStream();
    virtual void Close();
    virtual int Read(void *destination, int size);
    virtual int Write(const void *source, int size);
    virtual void Seek(int offset, int origin);
    virtual int Tell() const;
    virtual void Write(Stream &source, int size);

private:
    char localBuffer[1024];
    int mode;
    char *data;
    int size;
    int capacity;
    int position;
    bool ownsBuffer;
};

class ResStream : public BufferStream {
public:
    ResStream(const char *file, int mode);
    virtual ~ResStream();
};

class DataStream : public Stream {
public:
    enum endian { LittleEndian, BigEndian };

    DataStream(Stream &stream, endian order);
    virtual ~DataStream() {}
    virtual int Read(void *destination, int size);
    virtual int Write(const void *source, int size);
    virtual void Seek(int offset, int origin);
    virtual int Tell() const;
    void Skip(int size);
    int ReadInt();
    bool ReadBoolean();
    void ReadString(GameString &text);

private:
    Stream *stream;
    bool swapBytes;
};

// Retail's compiler split off a local copy of vector<int>::resize() with the zero value folded in (0x419dec). It has
// no symbol, so the name is inferred.
void resizeZeroed(std::vector<int, GameAllocator<int> > &values, size_t count);

namespace Structs {

// One entry of the shop item table.
struct ShopItem {
    void Read(DataStream &stream);

    int ammoType; // Name inferred.
    std::vector<int, GameAllocator<int> > unknown_04;
    GameString category;
    int price;
    int unknown_18;
    int descriptionId;
    int unknown_20;
    bool hasLockedDescription;
    int unknown_28;
    int lockedDescriptionId;
    int unknown_30;
    int unknown_34;
    int metatype; // Name inferred.
    GameString skin; // Name inferred.
    int nameId;
    int unknown_44;
    int unknown_48;
    int type;
    int unknown_50;
};

inline void ShopItem::Read(DataStream &stream)
{
    stream.Skip(4);
    ammoType = stream.ReadInt();
    resizeZeroed(unknown_04, stream.ReadInt());
    for (int i = 0; static_cast<size_t>(i) < unknown_04.size(); ++i)
        unknown_04[i] = stream.ReadInt();
    stream.ReadString(category);
    price = stream.ReadInt();
    unknown_18 = stream.ReadInt();
    descriptionId = stream.ReadInt();
    unknown_20 = stream.ReadInt();
    hasLockedDescription = stream.ReadBoolean();
    unknown_28 = stream.ReadInt();
    lockedDescriptionId = stream.ReadInt();
    unknown_30 = stream.ReadInt();
    unknown_34 = stream.ReadInt();
    metatype = stream.ReadInt();
    stream.ReadString(skin);
    nameId = stream.ReadInt();
    unknown_44 = stream.ReadInt();
    unknown_48 = stream.ReadInt();
    type = stream.ReadInt();
    unknown_50 = stream.ReadInt();
}

}

class Player;

class ShopItem {
public:
    ShopItem(Structs::ShopItem *data, int index);
    virtual bool isBought(Player *player) const;

private:
    int nameId;
    int price;
    int index;
    bool bought;
    bool locked;
    bool equipped;
    bool isNewItem;
    int iconId; // Name inferred.
    int trackingId; // Name inferred.
    int metatype; // Name inferred.
    int descriptionId;
    int previewScale; // Name inferred.
    bool hasLockedDescription;
    int lockedMetatype; // Name inferred.
    int lockedPreviewScale; // Name inferred.
    int lockedDescriptionId;
};

class WeaponItem : public ShopItem {
public:
    WeaponItem(Structs::ShopItem *data, int index);
    virtual bool isBought(Player *player) const;

private:
    int ammoType;
    int armorPercentage; // Name inferred.
    int amount; // Name inferred.
    bool full;
    int metatype;
    int requiredItem; // Name inferred.
};

class CustomItem : public ShopItem {
public:
    CustomItem(Structs::ShopItem *data, int index);
    CustomItem(const CustomItem &other);
    ~CustomItem();
    virtual bool isBought(Player *player) const;

private:
    int unknown_38[6];
};

class CarRentalItem : public ShopItem {
public:
    CarRentalItem(Structs::ShopItem *data, int index);
    // Marked used so that GCC inlines it late, which decides the order of two temporaries in Load.
    // Stand-in for callers elsewhere in the retail file: without used ShopItemManager::Load does not match.
    __attribute__((used)) CarRentalItem(const CarRentalItem &other) : ShopItem(other), m_category(other.m_category) {}
    virtual bool isBought(Player *player) const;

private:
    GameString m_category;
};

namespace std {
template <>
void vector<CustomItem, GameAllocator<CustomItem> >::push_back(const CustomItem &value);
}

class ShopItemManager {
public:
    void Load(const GameString &file);

private:
    // Role of an entry in the shop item table; the names are inferred from the classes made for them.
    enum { TYPE_CAR_RENTAL, TYPE_CUSTOM, TYPE_WEAPON };
    enum { NO_AMMO_TYPE = -1 };

    std::vector<WeaponItem> m_weapons;
    std::vector<WeaponItem> m_ammunitions;
    std::vector<CustomItem> m_customs1;
    std::vector<CustomItem> m_customs2;
    std::vector<CustomItem> m_customs3;
    std::vector<CarRentalItem> m_vehicles;
    GameString m_airCategory;
    GameString m_boatCategory;
    GameString m_carCategory;
    GameString m_string54;
    GameString m_string58;
    GameString m_string5c;
    int clipBonusFactor; // Name inferred.
    int unknown_64;
    int playerBonusFactor; // Name inferred.
    int unknown_6c;
    int wantedBonusFactor; // Name inferred.
    int unknown_74;
    int ammoBonus; // Name inferred.
    int unknown_7c;
};

// The instantiations make GCC inline these calls late, which decides the registers of Load.
template void GameAllocator<WeaponItem>::construct(WeaponItem *, const WeaponItem &);
template void GameAllocator<CarRentalItem>::construct(CarRentalItem *, const CarRentalItem &);

// Reads the shop item table and sorts its entries by kind.
void ShopItemManager::Load(const GameString &file)
{
    ResStream resource(file.data(), 1);
    DataStream stream(resource, DataStream::LittleEndian);

    stream.Skip(4);
    clipBonusFactor = stream.ReadInt();
    unknown_64 = stream.ReadInt();
    playerBonusFactor = stream.ReadInt();
    unknown_6c = stream.ReadInt();
    wantedBonusFactor = stream.ReadInt();
    unknown_74 = stream.ReadInt();
    ammoBonus = stream.ReadInt();
    unknown_7c = stream.ReadInt();
    stream.Skip(4);
    stream.ReadString(m_string54);
    stream.ReadString(m_string58);
    stream.ReadString(m_string5c);

    const int count = stream.ReadInt();
    if (count > 0) {
        for (int i = 0; i < count; ++i) {
            Structs::ShopItem data;
            data.Read(stream);
            switch (data.type) {
            case TYPE_CAR_RENTAL:
                m_vehicles.push_back(CarRentalItem(&data, i));
                break;
            case TYPE_CUSTOM:
                if (data.category == m_string54)
                    m_customs1.push_back(CustomItem(&data, i));
                if (data.category == m_string5c)
                    m_customs2.push_back(CustomItem(&data, i));
                if (data.category == m_string58)
                    m_customs3.push_back(CustomItem(&data, i));
                break;
            case TYPE_WEAPON:
                if (data.ammoType != NO_AMMO_TYPE)
                    m_ammunitions.push_back(WeaponItem(&data, i));
                else
                    m_weapons.push_back(WeaponItem(&data, i));
                break;
            }
        }
    }

    stream.Skip(4);
    stream.ReadString(m_airCategory);
    stream.ReadString(m_boatCategory);
    stream.ReadString(m_carCategory);
}
