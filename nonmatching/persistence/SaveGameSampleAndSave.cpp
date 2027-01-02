// FLAGS: -O3 -fno-strict-aliasing -fsigned-char -fstack-protector --param large-unit-insns=0 --param inline-unit-growth=0
// Not matching: the size and all instructions agree except the bottom test of one collectible loop, which
// compares (end, iterator) here and (iterator, end) in retail. GCC orders the
// operands by SSA version; the version of the new induction variable depends on how many names were freed.
// Without one of the _Destroy loops, or with the current weapon chosen by a conditional expression, a third loop
// turns as well, so retail freed more names before this point, not fewer. The size tests (!= 0, > 0), postfix
// iterator steps, a shared iterator and a named loop count change nothing.
// Round 8, four attempts: with the real headers of libstdc++ 4.4.3 the same loops turn, so the containers are not the
// cause. ivopts takes names from the list of freed names, and the cash loop comes first: in retail the car and ball
// loops also got old names with low numbers. The loop over the four consumables, which GCC unrolls just before
// ivopts, frees more names and gives the same bytes as four written statements; other forms of that loop, of the choice
// of the current weapon, of the sums and of the return path changed nothing or more.
// Round 9, six attempts: explicit instances of the members that retail shares (size() of the three pointer vectors, the
// string constructor, compare, append, both assignments, _M_dispose and _M_grab) and 40 forms of the six iterator loops
// change nothing. vrp2 numbers the tested iterator with the last freed names. The outfit as a loop over three parts,
// together with an unsigned index for the consumables, frees them in another order and turns one of the two loops; one
// word is left. Of 42 variants on top of that none turned the last one.
// The size limits of the inliner are fitted: retail calls WeaponManager::getInstance() at the start and expands
// it in the WEPN loop.
// Adapted from gangstar-mv-decomp, src/game/persistence/SaveGame.cpp. Rio writes into a buffer first, encrypts it
// with the key of the header, and adds the device identifier, the outfit, the skills, the vehicles and the jumps.
#include "SaveGameState.h"

class CustomItem;
class CarRentalItem;

namespace std {
// The library destroys the elements in a loop, which stays empty for pointers.
template <>
inline void _Destroy(CustomItem **first, CustomItem **last, GameAllocator<CustomItem *> &allocator)
{
    for (; first != last; ++first)
        allocator.destroy(&*first);
}

template <>
inline void _Destroy(CarRentalItem **first, CarRentalItem **last, GameAllocator<CarRentalItem *> &allocator)
{
    for (; first != last; ++first)
        allocator.destroy(&*first);
}
}

namespace std {
// Called out of line in retail.
template <> GameString &GameString::operator=(const GameString &other);
}

class Item {
public:
    int getId() const;

    unsigned char unknown_00[156];
    unsigned char unknown_9c;

    static std::vector<Item *, GameAllocator<Item *> > s_ballCollectibles;
    static std::vector<Item *, GameAllocator<Item *> > s_carCollectibles;
    static std::vector<Item *, GameAllocator<Item *> > s_cashCollectibles;
};

namespace std {
// Called out of line in retail.
template <> unsigned int vector<Item *, GameAllocator<Item *> >::size() const;
}

class CustomItem {
public:
    unsigned char unknown_00[12];
    int id;
};

class CarRentalItem {
public:
    unsigned char unknown_00[12];
    int id;
};

class ShopItemManager {
public:
    void GetAllOwnedClothes(std::vector<CustomItem *, GameAllocator<CustomItem *> > &items);
    void GetAllOwnedVehicles(std::vector<CarRentalItem *, GameAllocator<CarRentalItem *> > &items);
    CarRentalItem *GetRentedCar();
    CarRentalItem *GetRentedBoat();
    CarRentalItem *GetRentedAir();
};

class Application {
public:
    static bool isGameLoaded();

    unsigned char unknown_00000[97004];
    ShopItemManager *shopItemManager;

    static Application *s_application;
    static bool s_reviewPopup_update;
};

class WeaponManager {
public:
    WeaponManager();
    ~WeaponManager();
    static WeaponManager *getInstance()
    {
        static WeaponManager s_weaponManager;
        return &s_weaponManager;
    }

    int getAmmo(int type, WeaponInfos &infos);
    Weapon *getWeaponInList(int id, WeaponInfos &infos);
    unsigned long getWeaponID(const Weapon &weapon) const;
    bool hasWeapon(int id, WeaponInfos &infos) const;

    unsigned char unknown_00[4]; // the real size is not known here
};

class AchievementManager {
public:
    class Stat {
    public:
        int getValue();

        unsigned char unknown_00[36];
    };

    static Stat *s_stats;
    static int s_statCount;
};

class MissionProgress {
public:
    // Name inferred: keeps the quotient of the two protected numbers.
    int getCount()
    {
        const int value = scaled / scale;
        if (value != count)
            count = value;
        return value;
    }

    unsigned char unknown_00[40];
    int count;
    int scale;
    int scaled;
};

class StoryManager {
public:
    static StoryManager *getInstance();
    int getBestWavesSurvived() const;

    unsigned char unknown_00[4];
    Mission *mission;
    MissionProgress *progress;

    static bool s_reviewPopup;
};

class ObjectAttributes {
public:
    unsigned char unknown_00[24];
    unsigned long long flags;
};

class GameObject {
public:
    virtual void unknown_slot_00();
    virtual void unknown_slot_04();
    virtual void unknown_slot_08();
    virtual void unknown_slot_0c();
    virtual void unknown_slot_10();
    virtual void unknown_slot_14();
    virtual void unknown_slot_18();
    virtual void unknown_slot_1c();
    virtual void unknown_slot_20();
    virtual void unknown_slot_24();
    virtual void unknown_slot_28();
    virtual void unknown_slot_2c();
    virtual void unknown_slot_30();
    virtual void unknown_slot_34();
    virtual void unknown_slot_38();
    virtual void unknown_slot_3c();
    virtual void unknown_slot_40();
    virtual void unknown_slot_44();
    virtual void unknown_slot_48();
    virtual void unknown_slot_4c();
    virtual void unknown_slot_50();
    virtual void unknown_slot_54();
    virtual void unknown_slot_58();
    virtual void unknown_slot_5c();
    virtual void unknown_slot_60();
    virtual void unknown_slot_64();
    virtual void unknown_slot_68();
    virtual void unknown_slot_6c();
    virtual void unknown_slot_70();
    virtual void unknown_slot_74();
    virtual void unknown_slot_78();
    virtual void unknown_slot_7c();
    virtual void unknown_slot_80();
    virtual void unknown_slot_84();
    virtual void unknown_slot_88();
    virtual void unknown_slot_8c();
    virtual void unknown_slot_90();
    virtual void unknown_slot_94();
    virtual void unknown_slot_98();
    virtual void unknown_slot_9c();
    virtual void unknown_slot_a0();
    virtual void unknown_slot_a4();
    virtual void unknown_slot_a8();
    virtual void unknown_slot_ac();
    virtual void unknown_slot_b0();
    virtual void unknown_slot_b4();
    virtual void unknown_slot_b8();
    virtual void unknown_slot_bc();
    virtual void unknown_slot_c0();
    virtual void unknown_slot_c4();
    virtual void unknown_slot_c8();
    virtual void unknown_slot_cc();
    virtual void unknown_slot_d0();
    virtual void unknown_slot_d4();
    virtual void unknown_slot_d8();
    virtual void unknown_slot_dc();
    virtual void unknown_slot_e0();
    virtual void unknown_slot_e4();
    virtual void unknown_slot_e8();
    virtual void unknown_slot_ec();
    virtual void unknown_slot_f0();
    virtual void unknown_slot_f4();
    virtual void unknown_slot_f8();
    virtual void unknown_slot_fc();
    virtual void unknown_slot_100();
    virtual void unknown_slot_104();
    virtual void unknown_slot_108();
    virtual void unknown_slot_10c();
    virtual void unknown_slot_110();
    virtual void unknown_slot_114();
    virtual float unknown_slot_118();
    virtual float unknown_slot_11c();

    unsigned char unknown_04[16];
    GameObject *next;
    unsigned char unknown_18[24];
    const char *name;
    unsigned char unknown_34[24];
    ObjectAttributes *attributes;
    unsigned char unknown_50[168];
    int unknown_f8;
    unsigned char unknown_fc;

    static std::vector<GameObject *, GameAllocator<GameObject *> > s_parrotCollectibles;
};

class GameObjectManager {
public:
    GameObject *GetFirst(int list) const;

    static GameObjectManager sGom;
};

class WantedLevelManager {
public:
    static bool s_bTutoWantedLevel;
};

class GSFailure {
public:
    static bool s_bCutsceneDie;
    static bool s_bCutsceneBusted;
    static bool s_bCutsceneMissionFailed;
};

class CControlManager {
public:
    static bool s_cameraTutorial;
    static bool s_sniperTutorial;
};

class Moto {
public:
    static bool s_motoTutorial;
};

class Helicopter {
public:
    static bool s_helicopterTutorial;
};

extern int g_JumpCount;
extern bool *g_isJumpCompleted;

unsigned int Hash(const void *data, int size, int seed);
void Encrypt(char *data, int size, int unknown, unsigned char *key);

// Unnamed in the retail symbol table (0x101f995); the name is inferred.
extern __attribute__((visibility("hidden"))) bool g_scriptsSaved;

// Writes every saved value of the running game as a sequence of blocks.
bool SaveGame::SampleAndSave(const char *name)
{
    g_scriptsSaved = true;
    if (!Application::isGameLoaded())
        return false;

    BlockString deviceId;
    const bool hasDeviceId = GetDeviceId(deviceId);
    BufferStream buffer(3, 4096, 0);
    DataStream stream(buffer, DataStream::LittleEndian);
    SetDataStream(&stream);
    WeaponManager *const weapons = WeaponManager::getInstance();

    BlockHeader3 header;
    header.id = -3;
    header.version = 0x01010530;
    header.unknown_10 = 1;
    header.time = glf::GetTicks();
    memcpy(header.key, &gEncryptionKey, sizeof(header.key));
    WriteBlock(header);

    const int start = buffer.getPosition();
    deviceId.id = DeviceIdTag;
    if (!hasDeviceId)
        deviceId.value = glot::GetDeviceHDIDFV();
    WriteBlock(deviceId);

    BlockInt cash;
    cash.id = 0x43415348; // CASH
    cash.value = Player::s_player->getCash();
    WriteBlock(cash);

    BlockIntPair armor;
    armor.id = 0x41524d52; // ARMR
    armor.first = 0;
    armor.second = Player::s_player->armor;
    WriteBlock(armor);

    BlockV3D position;
    position.id = 0x50504f53; // PPOS
    const glitch::core::vector3d<float> value = Player::s_player->getPosition();
    position.x = value.X;
    position.y = value.Y;
    position.z = value.Z;
    WriteBlock(position);

    BlockInt skipped;
    skipped.id = 0x534b4950; // SKIP
    skipped.value = StoryManager::getInstance()->mission->getSkipped();
    WriteBlock(skipped);

    BlockInt level;
    level.id = 0x4c564c20; // LVL 
    level.value = Player::s_player->level;
    WriteBlock(level);

    BlockCustoms customs;
    customs.id = 0x50435553; // PCUS
    for (int i = 0; i < 3; ++i)
        customs.parts[i] = Player::s_player->getCustoms()->parts[i]->id;
    WriteBlock(customs);

    BlockSkills skills;
    skills.id = 0x50534b49; // PSKI
    skills.unknown_20 = Player::s_player->getReputation();
    skills.unknown_1c = Player::s_player->skills.GetAvailableSkillPoints();
    skills.unknown_0c = Player::s_player->skills.GetSkill("health").level;
    skills.unknown_10 = Player::s_player->skills.GetSkill("strength").level;
    skills.unknown_14 = Player::s_player->skills.GetSkill("driving").level;
    skills.unknown_18 = Player::s_player->skills.GetSkill("shooting").level;
    WriteBlock(skills);

    std::vector<CustomItem *, GameAllocator<CustomItem *> > clothes;
    Application::s_application->shopItemManager->GetAllOwnedClothes(clothes);
    for (std::vector<CustomItem *, GameAllocator<CustomItem *> >::iterator it = clothes.begin(); it != clothes.end(); ++it) {
        BlockInt block;
        block.id = 0x4f434c54; // OCLT
        block.value = (*it)->id;
        WriteBlock(block);
    }

    std::vector<CarRentalItem *, GameAllocator<CarRentalItem *> > vehicles;
    Application::s_application->shopItemManager->GetAllOwnedVehicles(vehicles);
    for (std::vector<CarRentalItem *, GameAllocator<CarRentalItem *> >::iterator it = vehicles.begin(); it != vehicles.end(); ++it) {
        BlockInt block;
        block.id = 0x52434152; // RCAR
        block.value = (*it)->id;
        WriteBlock(block);
    }

    BlockInt rented;
    if (Application::s_application->shopItemManager->GetRentedCar()) {
        rented.id = 0x45434152; // ECAR
        rented.value = Application::s_application->shopItemManager->GetRentedCar()->id;
        WriteBlock(rented);
    }
    if (Application::s_application->shopItemManager->GetRentedBoat()) {
        rented.id = 0x45434152; // ECAR
        rented.value = Application::s_application->shopItemManager->GetRentedBoat()->id;
        WriteBlock(rented);
    }
    if (Application::s_application->shopItemManager->GetRentedAir()) {
        rented.id = 0x45434152; // ECAR
        rented.value = Application::s_application->shopItemManager->GetRentedAir()->id;
        WriteBlock(rented);
    }

    BlockInt contact;
    contact.id = 0x54434f4e; // TCON
    contact.value = ScriptManager::s_bTutoCallContact;
    WriteBlock(contact);

    BlockInt wanted;
    wanted.id = 0x5457414e; // TWAN
    wanted.value = WantedLevelManager::s_bTutoWantedLevel;
    WriteBlock(wanted);

    BlockInt missionsDone;
    missionsDone.id = 0x4d444f4e; // MDON
    missionsDone.value = StoryManager::getInstance()->mission->getDone();
    WriteBlock(missionsDone);

    BlockInt sideMissionsDone;
    sideMissionsDone.id = 0x534d444e; // SMDN
    sideMissionsDone.value = StoryManager::getInstance()->mission->getSideDone();
    WriteBlock(sideMissionsDone);

    BlockInt racesDone;
    racesDone.id = 0x52444f4e; // RDON
    racesDone.value = StoryManager::getInstance()->progress->getCount();
    WriteBlock(racesDone);

    BlockIntPair stat;
    stat.id = 0x53544154; // STAT
    const int statCount = AchievementManager::s_statCount;
    for (int i = 0; i < statCount; ++i) {
        stat.first = i;
        stat.second = AchievementManager::s_stats[i].getValue();
        WriteBlock(stat);
    }

    BlockString object;
    object.id = UnknownTag_5045474f;
    for (GameObject *it = GameObjectManager::sGom.GetFirst(0); it; it = it->next) {
        if ((it->attributes->flags & 8) && it->unknown_slot_11c() != 0.0f && it->unknown_slot_118() != 0.0f) {
            object.value = GameString(it->name);
            WriteBlock(object);
        }
    }
    for (GameObject *it = GameObjectManager::sGom.GetFirst(1); it; it = it->next) {
        if ((it->attributes->flags & 8) && it->unknown_slot_11c() != 0.0f && it->unknown_slot_118() != 0.0f) {
            object.value = GameString(it->name);
            WriteBlock(object);
        }
    }
    for (GameObject *it = GameObjectManager::sGom.GetFirst(2); it; it = it->next) {
        if ((it->attributes->flags & 8) && it->unknown_slot_11c() != 0.0f && it->unknown_slot_118() != 0.0f) {
            object.value = GameString(it->name);
            WriteBlock(object);
        }
    }

    BlockInt cutscene;
    cutscene.id = 0x43444945; // CDIE
    cutscene.value = GSFailure::s_bCutsceneDie;
    WriteBlock(cutscene);
    cutscene.id = 0x43425553; // CBUS
    cutscene.value = GSFailure::s_bCutsceneBusted;
    WriteBlock(cutscene);
    cutscene.id = 0x4346414c; // CFAL
    cutscene.value = GSFailure::s_bCutsceneMissionFailed;
    WriteBlock(cutscene);

    BlockInt context;
    context.id = 0x50434f4e; // PCON
    context.value = Player::s_player->context;
    WriteBlock(context);

    BlockInt limited;
    limited.id = 0x574c494d; // WLIM
    limited.value = 0;
    WriteBlock(limited);

    BlockInt weaponTutorial;
    weaponTutorial.id = 0x54574550; // TWEP
    weaponTutorial.value = Player::s_weaponTutoPopped;
    WriteBlock(weaponTutorial);

    BlockInt saveTutorial;
    saveTutorial.id = 0x54534156; // TSAV
    saveTutorial.value = Player::s_minisaveTutoPopped;
    WriteBlock(saveTutorial);

    BlockInt camera;
    camera.id = 0x5443414d; // TCAM
    camera.value = CControlManager::s_cameraTutorial;
    WriteBlock(camera);

    BlockInt sniper;
    sniper.id = 0x54534e49; // TSNI
    sniper.value = CControlManager::s_sniperTutorial;
    WriteBlock(sniper);

    BlockInt moto;
    moto.id = 0x544d4f54; // TMOT
    moto.value = Moto::s_motoTutorial;
    WriteBlock(moto);

    BlockInt helicopter;
    helicopter.id = 0x5448454c; // THEL
    helicopter.value = Helicopter::s_helicopterTutorial;
    WriteBlock(helicopter);

    BlockInt cover;
    cover.id = 0x54434f56; // TCOV
    cover.value = Player::s_coverTutoPopped;
    WriteBlock(cover);

    BlockBool review;
    review.id = 0x52455645; // REVE
    review.value = StoryManager::s_reviewPopup | Application::s_reviewPopup_update;
    WriteBlock(review);

    BlockInt weaponVersion;
    weaponVersion.id = 0x57455056; // WEPV
    weaponVersion.value = 2;
    WriteBlock(weaponVersion);

    BlockAmmo ammo;
    ammo.id = 0x414d4d4f; // AMMO
    BlockWeapon weaponBlock;
    weaponBlock.id = 0x5745504e; // WEPN
    BlockWeaponEquip equipment;
    equipment.id = 0x57455155; // WEQU
    WeaponInfos &infos = *Player::s_player->getWeaponInfos();
    for (int type = 0; type < 23; ++type) {
        ammo.type = type;
        ammo.context = 0;
        ammo.count = weapons->getAmmo(type, *Player::s_player->getWeaponInfos());
        WriteBlock(ammo);
    }
    for (int id = 1; id < 44; ++id) {
        Weapon *const weapon = weapons->getWeaponInList(id, *Player::s_player->getWeaponInfos());
        if (weapon) {
            weaponBlock.locked = weapon->isLocked();
            weaponBlock.weaponId = WeaponManager::getInstance()->getWeaponID(*weapon);
            weaponBlock.context = 0;
            weaponBlock.clip = weapon->clip;
            weaponBlock.clipSize = weapon->getClipSize();
            WriteBlock(weaponBlock);
        }
    }
    int current = 1;
    if (Player::s_player->getCurrentWeapon())
        current = Player::s_player->getCurrentWeapon()->getWeaponType();
    for (int id = 1; id < 44; ++id) {
        Weapon *const weapon = weapons->getWeaponInList(id, *Player::s_player->getWeaponInfos());
        if (weapon && !weapon->isLocked()) {
            equipment.unknown_0c = weapons->getWeaponID(*weapon);
            equipment.unknown_10 = weapons->hasWeapon(id, infos);
            equipment.unknown_11 = id == current;
            WriteBlock(equipment);
        }
    }

    BlockJump jump;
    jump.id = 0x4a554d50; // JUMP
    for (int i = 0; i < g_JumpCount; ++i) {
        jump.unknown_0c = i;
        jump.unknown_10 = g_isJumpCompleted[i];
        WriteBlock(jump);
    }

    BlockInt ballItem;
    ballItem.id = 0x42434f4c; // BCOL
    if (Item::s_ballCollectibles.size()) {
        for (std::vector<Item *, GameAllocator<Item *> >::iterator it = Item::s_ballCollectibles.begin(); it != Item::s_ballCollectibles.end(); ++it) {
            ballItem.value = ((*it)->getId() << 4) + (*it)->unknown_9c;
            WriteBlock(ballItem);
        }
    }

    BlockInt carItem;
    carItem.id = 0x43434f4c; // CCOL
    if (Item::s_carCollectibles.size()) {
        for (std::vector<Item *, GameAllocator<Item *> >::iterator it = Item::s_carCollectibles.begin(); it != Item::s_carCollectibles.end(); ++it) {
            carItem.value = ((*it)->getId() << 4) + (*it)->unknown_9c;
            WriteBlock(carItem);
        }
    }

    BlockInt cashItem;
    cashItem.id = 0x4341434f; // CACO
    if (Item::s_cashCollectibles.size()) {
        for (std::vector<Item *, GameAllocator<Item *> >::iterator it = Item::s_cashCollectibles.begin(); it != Item::s_cashCollectibles.end(); ++it) {
            cashItem.value = ((*it)->getId() << 4) + (*it)->unknown_9c;
            WriteBlock(cashItem);
        }
    }

    BlockInt parrot;
    parrot.id = 0x50434f4c; // PCOL
    if (GameObject::s_parrotCollectibles.size()) {
        for (std::vector<GameObject *, GameAllocator<GameObject *> >::iterator it = GameObject::s_parrotCollectibles.begin(); it != GameObject::s_parrotCollectibles.end(); ++it) {
            parrot.value = ((*it)->unknown_f8 << 4) + (*it)->unknown_fc;
            WriteBlock(parrot);
        }
    }

    BlockInt nameId;
    nameId.id = 0x504e4944; // PNID
    nameId.value = Player::s_player->getNameStrID();
    WriteBlock(nameId);

    BlockInt arab;
    arab.id = 0x41524142; // ARAB
    arab.value = Player::s_player->unknown_60c;
    WriteBlock(arab);

    BlockInt nitro;
    nitro.id = 0x4e495452; // NITR
    nitro.value = Player::s_player->getNitro();
    WriteBlock(nitro);

    BlockInt consumable;
    consumable.id = 0x43534d42; // CSMB
    for (unsigned int i = 0; i < 4; ++i) {
        consumable.value = Player::s_player->consumables[i]->getAmount() << 16 | i;
        WriteBlock(consumable);
    }

    BlockInt waves;
    waves.id = 0x57415645; // WAVE
    waves.value = StoryManager::getInstance()->getBestWavesSurvived();
    WriteBlock(waves);

    BlockInt end;
    end.id = EndTag;
    end.value = Hash(buffer.getData(), buffer.getPosition(), 0);
    WriteBlock(end);

    // The encrypted part is filled up to a multiple of eight bytes.
    const int size = buffer.getPosition() - start;
    int padded = size;
    if (size != 0)
        padded = (size + 7) & ~7;
    if (size != padded) {
        for (int i = 0; i < padded - size; ++i)
            stream.WriteByte(1);
    }
    SetDataStream(0);
    Encrypt(buffer.getData() + start, padded, header.unknown_10, reinterpret_cast<unsigned char *>(&gEncryptionKey));

    FileStream file(name, 176);
    if (!file.IsValid())
        return false;
    file.Write(buffer.getData(), buffer.getSize());
    file.Close();
    return true;
}
