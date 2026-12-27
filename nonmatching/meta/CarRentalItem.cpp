// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
// NONMATCHING: Buy is 852 bytes against 848: registers differ and the block that parks a boat comes before the other two instead of after them.
// The other functions here also exist in src/game and match.
extern "C" {
void __assert2(const char *file, int line, const char *function, const char *expression);
int memcmp(const void *left, const void *right, unsigned int size);
}

void CustomFree(void *memory, int pool);

// Unnamed in the retail symbol table: returns the old value.
extern int exchangeAndAdd(volatile int *value, int amount);
extern void atomicAdd(volatile int *value, int amount);

template <class T> class GameAllocator {
public:
    void deallocate(T *memory, unsigned int) { CustomFree(memory, 0); }
};

namespace std {
template <class C> struct char_traits {
    static int compare(const C *left, const C *right, unsigned int count) { return memcmp(left, right, count); }
};

template <class T> inline const T &min(const T &a, const T &b) { return b < a ? b : a; }

// The parts of the libstdc++ copy-on-write string that are used here. The names
// with a leading underscore are fixed by retail symbols.
template <class C, class Traits, class Allocator>
class basic_string {
    struct _Rep {
        unsigned int length;
        unsigned int capacity;
        int references;

        static unsigned int _S_empty_rep_storage[];
        static _Rep &_S_empty_rep() { return *reinterpret_cast<_Rep *>(&_S_empty_rep_storage); }

        C *characters() { return reinterpret_cast<C *>(this + 1); }
        C *_M_clone(const Allocator &allocator, unsigned int extra);

        C *grab(const Allocator &allocator)
        {
            if (references < 0)
                return _M_clone(allocator, 0);
            if (__builtin_expect(this != &_S_empty_rep(), false))
                atomicAdd(&references, 1);
            return characters();
        }

        void dispose(const Allocator &)
        {
            if (__builtin_expect(this != &_S_empty_rep(), false)) {
                if (exchangeAndAdd(&references, -1) <= 0)
                    Allocator().deallocate(reinterpret_cast<C *>(this), 0);
            }
        }
    };

public:
    basic_string(const basic_string &other) : data(other.rep()->grab(Allocator())) {}
    basic_string(const C *text, const Allocator &allocator = Allocator());
    ~basic_string() { rep()->dispose(Allocator()); }

    const C *c_str() const { return data; }
    unsigned int size() const { return rep()->length; }

    int compare(const basic_string &other) const
    {
        const unsigned int size = this->size();
        const unsigned int otherSize = other.size();
        const int result = Traits::compare(data, other.data, min(size, otherSize));
        return result ? result : int(size - otherSize);
    }

private:
    _Rep *rep() const { return &reinterpret_cast<_Rep *>(data)[-1]; }

    C *data;
};

template <class C, class Traits, class Allocator>
inline bool operator==(const basic_string<C, Traits, Allocator> &left, const basic_string<C, Traits, Allocator> &right)
{
    return left.compare(right) == 0;
}
}

typedef std::basic_string<char, std::char_traits<char>, GameAllocator<char> > GameString;

namespace glitch {
// Retail reaches the counter in one step from a virtual base, as for a second base class.
class ReferenceCounter {
public:
    void grab() const { __sync_add_and_fetch(&references, 1); }

private:
    mutable int references;
};

class IReferenceCountedBase {
public:
    virtual ~IReferenceCountedBase();
};

class IReferenceCounted : public IReferenceCountedBase, public ReferenceCounter {
};

void intrusive_ptr_release(const IReferenceCounted *object);
}

namespace boost {
template <class T> class intrusive_ptr {
public:
    intrusive_ptr(const intrusive_ptr &other) : px(other.px)
    {
        if (px != 0)
            intrusive_ptr_add_ref(px);
    }
    ~intrusive_ptr()
    {
        if (px != 0)
            intrusive_ptr_release(px);
    }
    T *operator->() const
    {
        if (!(px != 0))
            __assert2("../../lib/glitch/include/boost/smart_ptr/intrusive_ptr.hpp", 166, __PRETTY_FUNCTION__, "px != 0");
        return px;
    }
    T *get() const { return px; }

private:
    T *px;
};
}

namespace glitch {
namespace core {
class quaternion;

template <class T> class vector3d {
public:
    vector3d(T x, T y, T z) : X(x), Y(y), Z(z) {}
    vector3d(const vector3d &other) : X(other.X), Y(other.Y), Z(other.Z) {}
    vector3d operator+(const vector3d &other) const { return vector3d(X + other.X, Y + other.Y, Z + other.Z); }
    vector3d &operator+=(const vector3d &other)
    {
        X += other.X;
        Y += other.Y;
        Z += other.Z;
        return *this;
    }

    T X, Y, Z;
};
}

namespace scene {
class ISceneNode : public virtual IReferenceCounted {
public:
    virtual void unknown_00();
    virtual void unknown_04();
    virtual void unknown_08();
    virtual void unknown_0c();
    virtual void unknown_10();
    virtual void unknown_14();
    virtual void unknown_18();
    virtual void unknown_1c();
    virtual void unknown_20();
    virtual void unknown_24();
    virtual void unknown_28();
    virtual void unknown_2c();
    virtual void unknown_30();
    virtual void unknown_34();
    virtual void unknown_38();
    virtual void unknown_3c();
    virtual void unknown_40();
    virtual void unknown_44();
    virtual void unknown_48();
    virtual void unknown_4c();
    virtual void unknown_50();
    virtual void unknown_54();
    virtual void unknown_58();
    virtual void unknown_5c();
    virtual void unknown_60();
    virtual void unknown_64();
    virtual void unknown_68();
    virtual void unknown_6c();
    virtual void addChild(boost::intrusive_ptr<ISceneNode> child);
    virtual void unknown_74();
    virtual void unknown_78();
    virtual void remove();
    virtual void unknown_80();
    virtual void unknown_84();
    virtual void unknown_88();
    virtual void unknown_8c();
    virtual void unknown_90();
    virtual void unknown_94();
    virtual void setScale(const core::vector3d<float> &scale);
};

inline void intrusive_ptr_add_ref(const ISceneNode *node) { node->grab(); }

class CSceneManager {
public:
    int unknown_00;
    boost::intrusive_ptr<ISceneNode> root;
};
}
}

struct Metatype {
    unsigned char unknown_00[32];
    bool isVehicle; // Name inferred.
};

// Views of the object classes; the slots follow the retail virtual tables.
class LevelObject {
public:
    virtual void unknown_00();
    virtual void unknown_04();
    virtual void unknown_08();
    virtual void unknown_0c();
    virtual void unknown_10();
    virtual void unknown_14();
    virtual void unknown_18();
    virtual void unknown_1c();
    virtual void unknown_20();
    virtual void unknown_24();
    virtual void unknown_28();
    virtual void unknown_2c();
    virtual void unknown_30();
    virtual void unknown_34();
    virtual void unknown_38();
    virtual void unknown_3c();
    virtual void OnSpawn();
    virtual void unknown_44();
    virtual void unknown_48();
    virtual void unknown_4c();
    virtual void unknown_50();
    virtual void unknown_54();
    virtual void unknown_58();
    virtual void unknown_5c();
    virtual void unknown_60();
    virtual void unknown_64();
    virtual void unknown_68();
    virtual glitch::core::vector3d<float> GetPosition() const;
    virtual const glitch::core::quaternion &GetRotation() const;
    virtual void unknown_74();
    virtual void unknown_78();
    virtual void SetPosition(const glitch::core::vector3d<float> &position);
    virtual void unknown_80();
    virtual void SetRotation(const glitch::core::quaternion &rotation);
    virtual void unknown_88();
    virtual void unknown_8c();
    virtual void unknown_90();
    virtual void unknown_94();
    virtual void unknown_98();
    virtual void unknown_9c();
    virtual void unknown_a0();
    virtual void unknown_a4();
    virtual void unknown_a8();
    virtual void unknown_ac();
    virtual void unknown_b0();
    virtual void unknown_b4();
    virtual void unknown_b8();
    virtual void unknown_bc();
    virtual void Update(int elapsed);
    virtual void Stop();
    virtual void unknown_c8();
    virtual void unknown_cc();
    virtual void unknown_d0();
    virtual void unknown_d4();
    virtual void unknown_d8();
    virtual void unknown_dc();
    virtual void unknown_e0();
    virtual void unknown_e4();
    virtual void unknown_e8();
    virtual void unknown_ec();
    virtual void unknown_f0();
    virtual void unknown_f4();
    virtual void unknown_f8();
    virtual void unknown_fc();
    virtual void unknown_100();
    virtual void unknown_104();
    virtual void unknown_108();
    virtual void unknown_10c();
    virtual void unknown_110();
    virtual void unknown_114();
    virtual void unknown_118();
    virtual void unknown_11c();
    virtual void unknown_120();
    virtual void unknown_124();
    virtual void unknown_128();
    virtual void unknown_12c();
    virtual void unknown_130();
    virtual void unknown_134();
    virtual void unknown_138();
    virtual void unknown_13c();
    virtual void unknown_140();
    virtual void unknown_144();
    virtual void unknown_148();
    virtual void unknown_14c();
    virtual void unknown_150();
    virtual void unknown_154();
    virtual void unknown_158();
    virtual void unknown_15c();
    virtual void unknown_160();
    virtual void unknown_164();
    virtual void unknown_168();
    virtual void unknown_16c();
    virtual void unknown_170();
    virtual void unknown_174();
    virtual void unknown_178();
    virtual void unknown_17c();
    virtual void unknown_180();
    virtual void unknown_184();
    virtual void unknown_188();
    virtual void unknown_18c();
    virtual void unknown_190();
    virtual void unknown_194();
    virtual void unknown_198();
    virtual void unknown_19c();
    virtual void unknown_1a0();
    virtual void unknown_1a4();
    virtual void unknown_1a8();
    virtual void unknown_1ac();
    virtual void unknown_1b0();
    virtual void unknown_1b4();
    virtual void unknown_1b8();
    virtual void unknown_1bc();
    virtual void unknown_1c0();
    virtual void unknown_1c4();
    virtual void unknown_1c8();
    virtual void unknown_1cc();

    unsigned char unknownData_04[32];
    boost::intrusive_ptr<glitch::scene::ISceneNode> sceneNode;
    unsigned char unknownData_28[36];
    Metatype *type;
    int metatype;
    unsigned char unknownData_54[1712];
    float baseOffset; // Name inferred.
    float groundOffset; // Name inferred.
};

class Vehicle : public LevelObject {
public:
    void rent(bool rented);
};

class SpawnPoint;

class Player : public LevelObject {
public:
    SpawnPoint *initClosestRentCarSpawnPoint();
    SpawnPoint *initClosestRentBoatSpawnPoint();
    SpawnPoint *initClosestRentAirSpawnPoint();
    Vehicle *parkRentedVehicle(SpawnPoint *spawnPoint, int metatype, const GameString &category);
    void setLastUsedVehicle(Vehicle *vehicle);

    unsigned char unknownData_70c[1492];
    int rentedCar;
    int rentedBoat;
    int rentedAircraft;
    unsigned char unknownData_cec[12];
    LevelObject *rentedVehicle;
    int unknownData_cfc; // Cleared when a car is rented; the next two likewise.
    int unknownData_d00;
    int unknownData_d04;
};

class GameObjectManager {
public:
    LevelObject *CreateGameObjectFromMetatype(int metatype);
    void Add(LevelObject *object, int unknown);
    LevelObject *disable(LevelObject *object, bool unknown);
    void despawn(LevelObject *object);

    static GameObjectManager sGom;
};

class ScriptManager {
public:
    static LevelObject *findObject(const GameString &name);
};

class SaveGame {
public:
    static bool s_isLoadingSaveGame;
};

class GSCarRentalMenu {
public:
    static bool s_firstBuy;
};

class CarRentalItem;

class ShopItemManager {
public:
    CarRentalItem *GetRentedCar();
    CarRentalItem *GetRentedBoat();
    CarRentalItem *GetRentedAir();

    unsigned char unknown_00[72];
    GameString airCategory;
    GameString boatCategory;
    GameString carCategory;
};

// The object shown in the shop. The class names are inferred.
struct ShopPreview {
    unsigned char unknown_00[24];
    LevelObject *object;
    CarRentalItem *item;
};

struct ShopScene {
    unsigned char unknown_00[16];
    ShopPreview *preview;
};

class Application {
public:
    static Application *s_application;
    static glitch::scene::CSceneManager *s_sceneManagerMenu;

    unsigned char unknown_00000[0x17aec];
    ShopItemManager *shopItemManager;
    ShopScene *shopScene;
};

glitch::core::vector3d<float> getShopModelOffsetForUpdate3(int metatype);

namespace Structs {
struct ShopItem {
    unsigned char unknown_00[16];
    GameString category;
};
}

class ShopItem {
public:
    ShopItem(Structs::ShopItem *data, int index);

    virtual bool isBought(Player *) const;
    virtual bool Buy(Player *, bool);
    virtual void ThrowOut(Player *);
    virtual bool isLocked(Player *) const;
    virtual void Lock(Player *);
    virtual void Unlock(Player *);
    virtual bool isEquipped(Player *) const;
    virtual void Equip(Player *);
    virtual void Unequip(Player *);
    virtual bool isNew(Player *) const;
    virtual void New(Player *);
    virtual void Old(Player *);
    virtual void Preview(Player *);
    virtual void ClearPreview(Player *);

protected:
    int nameId;
    int price;
    int index;
    bool bought;
    bool locked;
    bool equipped;
    bool isNewItem;
    int unknown_14;
    int unknown_18;
    int metatype;
    int descriptionId;
    int previewScale; // In percent.
    bool hasLockedDescription;
    int lockedMetatype;
    int lockedPreviewScale;
    int lockedDescriptionId;
};

class CarRentalItem : public ShopItem {
public:
    CarRentalItem(Structs::ShopItem *data, int index);
    virtual bool Buy(Player *player, bool isRental);
    virtual void ThrowOut(Player *player);
    virtual void Preview(Player *player);
    virtual void ClearPreview(Player *player);

private:
    __attribute__((always_inline)) void park(Player *player, SpawnPoint *spawnPoint, bool isRental)
    {
        Vehicle *vehicle = player->parkRentedVehicle(spawnPoint, metatype, category);
        player->setLastUsedVehicle(vehicle);
        if (isRental)
            vehicle->rent(true);
        vehicle->Stop();
    }

    GameString category;
};

CarRentalItem::CarRentalItem(Structs::ShopItem *data, int index) : ShopItem(data, index), category(data->category)
{
}

// Replaces the rented vehicle of the same category. Returns whether the item is new.
bool CarRentalItem::Buy(Player *player, bool isRental)
{
    enum { METATYPE_SPAWNED_ON_ROAD = 285 };

    ShopItemManager *items = Application::s_application->shopItemManager;
    const bool isFirst = GSCarRentalMenu::s_firstBuy;
    if (!player->rentedVehicle || player->rentedVehicle->metatype != metatype || isFirst) {
        if (player->rentedVehicle)
            GameObjectManager::sGom.despawn(player->rentedVehicle);

        CarRentalItem *previous = 0;
        if (category == items->carCategory) {
            previous = items->GetRentedCar();
            if (!SaveGame::s_isLoadingSaveGame)
                park(player, player->initClosestRentCarSpawnPoint(), isRental);
            player->rentedCar = metatype;
            player->unknownData_cfc = 0;
        } else if (category == items->boatCategory) {
            previous = items->GetRentedBoat();
            if (!SaveGame::s_isLoadingSaveGame)
                park(player, player->initClosestRentBoatSpawnPoint(), isRental);
            player->rentedBoat = metatype;
            player->unknownData_d00 = 0;
        } else if (category == items->airCategory) {
            previous = items->GetRentedAir();
            if (!SaveGame::s_isLoadingSaveGame)
                park(player,
                     metatype == METATYPE_SPAWNED_ON_ROAD ? player->initClosestRentCarSpawnPoint()
                                                          : player->initClosestRentAirSpawnPoint(),
                     isRental);
            player->rentedAircraft = metatype;
            player->unknownData_d04 = 0;
        }
        GSCarRentalMenu::s_firstBuy = false;
        if (previous)
            previous->Unequip(player);
    }
    equipped = true;
    if (!isBought(player)) {
        bought = true;
        return true;
    }
    return false;
}

void CarRentalItem::ThrowOut(Player *player)
{
    bought = false;
    player->rentedVehicle = 0;
}

// Shows the vehicle at the marker of the rental shop.
void CarRentalItem::Preview(Player *)
{
    LevelObject *marker = ScriptManager::findObject("Marker_SHOP_CARRENTAL_00");
    if (!marker)
        return;

    int model = metatype;
    int scale = previewScale;
    if (hasLockedDescription && locked && lockedMetatype != -1) {
        model = lockedMetatype;
        scale = lockedPreviewScale;
    }
    LevelObject *object = GameObjectManager::sGom.CreateGameObjectFromMetatype(model);
    ShopPreview *preview = Application::s_application->shopScene->preview;
    preview->item = this;
    GameObjectManager::sGom.Add(object, 0);
    object->OnSpawn();
    object->SetPosition(marker->GetPosition() + getShopModelOffsetForUpdate3(model) +
                        glitch::core::vector3d<float>(0.0f, 0.0f, 90.0f));
    object->SetRotation(marker->GetRotation());
    object->Update(0);
    if (object->sceneNode.get()) {
        const float factor = scale / 100.0f;
        object->sceneNode.get()->setScale(glitch::core::vector3d<float>(factor, factor, factor));
    }
    object->Update(15);
    preview->object = object;
    Application::s_sceneManagerMenu->root->addChild(preview->object->sceneNode);
    if (object->type->isVehicle) {
        glitch::core::vector3d<float> position = object->GetPosition();
        position.Z -= object->baseOffset;
        position += glitch::core::vector3d<float>(0.0f, 0.0f, object->groundOffset);
        object->SetPosition(position);
        object->unknown_1cc();
    }
}

void CarRentalItem::ClearPreview(Player *)
{
    ShopPreview *preview = Application::s_application->shopScene->preview;
    if (preview->object) {
        preview->object->sceneNode.get()->remove();
        GameObjectManager::sGom.disable(preview->object, true);
        preview->object = 0;
    }
}
