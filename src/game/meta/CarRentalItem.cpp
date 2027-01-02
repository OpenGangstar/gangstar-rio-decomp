// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
// Virtual functions carry the names and parameters of retail's vtables. Return types are not part of those names: they
// are inferred, and void may also stand for an unknown one.
// LevelObject also holds slots that retail adds in the derived classes.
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
namespace memory {
enum E_MEMORY_HINT { EMH_DEFAULT = 0 };
}
}
namespace glitch {
namespace core {
template <class T, glitch::memory::E_MEMORY_HINT Hint> class SAllocator;
template <class T> class CMatrix4;
template <class T> class aabbox3d;
}
namespace io {
class IAttributes;
class SAttributeReadWriteOptions;
}
namespace scene {
class ICullingDataConsumer;
class ISceneNode;
class ISceneNodeAnimator;
class SRenderTree;
}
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
    virtual void serializeAttributes(io::IAttributes *, io::SAttributeReadWriteOptions *) const;
    virtual void deserializeAttributes(io::IAttributes *, io::SAttributeReadWriteOptions *);
    virtual ~ISceneNode();
    virtual bool onRegisterSceneNode(const void *pass);
    virtual void onRegisterSceneNodeCompile(const void *pass);
    virtual void onAnimate(float time);
    virtual void onAnimate(unsigned int);
    virtual void onUpdateTime(float time);
    virtual void onUpdateTime(unsigned int);
    virtual void render(void *pass);
    virtual void renderCompile(void *pass);
    virtual void getRenderTree(SRenderTree *tree);
    virtual unsigned int getRenderVertexCount(void *pass) const;
    virtual const char *getName() const;
    virtual void setName(const char *name);
    virtual void setName(
        const std::basic_string<char, std::char_traits<char>, core::SAllocator<char, memory::EMH_DEFAULT> > &);
    virtual const core::aabbox3d<float> &getBoundingBox() const;
    virtual core::aabbox3d<float> getTransformedBoundingBox() const;
    virtual void getTransformedBoundingBox(const void *, core::aabbox3d<float> &) const;
    virtual const core::CMatrix4<float> &getAbsoluteTransformation() const;
    virtual void setVisible(bool visible);
    virtual bool isVisible(const void *pass) const;
    virtual void getCullingData(ICullingDataConsumer &consumer);
    virtual int getID() const;
    virtual void setID(int id);
    virtual const char *getUID() const;
    virtual unsigned int getScopeID() const;
    virtual void addChild(boost::intrusive_ptr<ISceneNode> child);
    virtual bool removeChild(const boost::intrusive_ptr<ISceneNode> &child);
    virtual void removeAll();
    virtual void remove();
    virtual void addAnimator(const boost::intrusive_ptr<ISceneNodeAnimator> &animator);
    virtual void removeAnimator(const boost::intrusive_ptr<ISceneNodeAnimator> &animator);
    virtual void removeAnimators();
    virtual void getMaterial(unsigned int) const;
    virtual unsigned int getMaterialCount() const;
    virtual void getScale() const;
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

class Character;
class LevelObject;
namespace glf {
class Rtti;
}
namespace glitch {
namespace video {
class IVideoDriver;
}
}

// Views of the object classes; the slots follow the retail virtual tables.
class LevelObject {
public:
    virtual const glf::Rtti *GetRtti() const;
    virtual glitch::scene::ISceneNode *grabSceneNode(int id, void ***parameters, bool unknown);
    virtual void dropSceneNode();
    virtual void setupSceneNode(int id, glitch::scene::ISceneNode *node, int unknown, void **parameters);
    virtual void enable();
    virtual void disable();
    virtual ~LevelObject();
    virtual void Release();
    virtual int getProperty(int property) const;
    virtual void setProperty(int property, int value);
    virtual bool isTaggedForKill() const;
    virtual void notify(int event, LevelObject *source);
    virtual float getTargetingOffset() const;
    virtual void loadSceneNode(bool forced);
    virtual void WarmUp();
    virtual void OnSpawn();
    virtual void OnDespawn();
    virtual void setSpawnType(int type);
    virtual int getSpawnType();
    virtual int getReputationReward() const;
    virtual int getHighlightOffset() const;
    virtual unsigned short GetMeshID() const;
    virtual unsigned short GetMatID() const;
    virtual unsigned short GetTriID() const;
    virtual int GetTriUID() const;
    virtual bool IsVisible() const;
    virtual glitch::core::vector3d<float> GetPosition() const;
    virtual const glitch::core::quaternion &GetRotation() const;
    virtual glitch::core::vector3d<float> GetRight() const;
    virtual glitch::core::vector3d<float> GetFront() const;
    virtual void SetPosition(const glitch::core::vector3d<float> &position);
    virtual void SetRotation(const glitch::core::vector3d<float> &direction);
    virtual void SetRotation(const glitch::core::quaternion &rotation);
    virtual void moveTo(LevelObject *target);
    virtual const void *getBody() const;
    virtual int getMaxHealth() const;
    virtual int getHealth() const;
    virtual bool isDead() const;
    virtual bool isAlive() const;
    virtual float getSpeed() const;
    virtual glitch::core::vector3d<float> getLinearVelocity() const;
    virtual float getHeight() const;
    virtual float getLockScale() const;
    virtual float getLockOffset() const;
    virtual void notifyTargeted(bool targeted, Character *character);
    virtual glitch::scene::ISceneNode *getSkinMesh();
    virtual const glitch::core::aabbox3d<float> &getBoundingBox();
    virtual void Update(int elapsed);
    virtual void Stop();
    virtual void init();
    virtual void clean();
    virtual int applyDamage(int damage, int kind, LevelObject *source, int unknown);
    virtual void debug(glitch::video::IVideoDriver *driver);
    virtual int playSFX(int sound);
    virtual void hide(bool update);
    virtual void show(bool update);
    virtual void notifyDespawned(LevelObject *object);
    virtual void *getSunOcclusion();
    virtual float updateSunOcclusion();
    virtual void onSetLod(unsigned char);
    virtual bool hasLod() const;
    virtual bool canDelete() const;
    virtual void addToDebugger();
    virtual void removeFromDebugger();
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
    virtual bool isInSnipingHUD() const;
    virtual void unknown_188();
    virtual void unknown_18c();
    virtual void unknown_190();
    virtual void unknown_194();
    virtual float getThreatFactor(LevelObject *object);
    virtual void unknown_19c();
    virtual void unknown_1a0();
    virtual void unknown_1a4();
    virtual void unknown_1a8();
    virtual void unknown_1ac();
    virtual void unknown_1b0();
    virtual void unknown_1b4();
    virtual void unknown_1b8();
    virtual void endEjectVehicle();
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
    // Retail expands every call; without the attribute this file stays below the size where GCC does so.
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
    const bool isParked = player->rentedVehicle && player->rentedVehicle->metatype == metatype && !isFirst;
    if (!isParked) {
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
            if (!SaveGame::s_isLoadingSaveGame) {
                if (metatype == METATYPE_SPAWNED_ON_ROAD)
                    park(player, player->initClosestRentCarSpawnPoint(), isRental);
                else
                    park(player, player->initClosestRentAirSpawnPoint(), isRental);
            }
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
