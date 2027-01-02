// FLAGS: -fno-strict-aliasing
//
// Script commands couple IScriptCommand with the data record that the command
// reads from a script stream. This file holds the members of that template for
// every record; the records' own readers belong to Data.

template <class T> class GameAllocator;

namespace std {

template <class C> struct char_traits;

// The reference-counted libstdc++ string, reduced to its default constructor.
template <class C, class Traits, class Allocator> class basic_string {
    struct Rep_base {
        unsigned int length;
        unsigned int capacity;
        int references;
    };

    struct _Rep : Rep_base {
        static unsigned int _S_empty_rep_storage[];

        static _Rep &empty() { return *reinterpret_cast<_Rep *>(&_S_empty_rep_storage); }
        C *text() { return reinterpret_cast<C *>(this + 1); }
    };

    C *data;

public:
    basic_string() : data(_Rep::empty().text()) {}
    ~basic_string();
};

}

typedef std::basic_string<char, std::char_traits<char>, GameAllocator<char> > GameString;

class IStreamBase {
public:
    virtual ~IStreamBase();
    virtual unsigned long long size() const = 0;
    virtual bool canRead() const = 0;
    virtual bool canWrite() const = 0;
    virtual unsigned long long read(unsigned char *destination, unsigned long long size) = 0;
    virtual unsigned long long write(const unsigned char *source, unsigned long long size) = 0;
};

class Script;

namespace Endian {

template <class T> void SwapFromLittleToSystem(T *value);

// The same conversion, expanded where retail expanded it.
template <class T> inline void SwapInPlace(T *value)
{
    int probe = 1;
    if (*reinterpret_cast<unsigned char *>(&probe) == 0) {
        unsigned char *head = reinterpret_cast<unsigned char *>(value);
        unsigned char *tail = head + sizeof(T) - 1;
        while (head < tail) {
            *head ^= *tail;
            *tail ^= *head;
            *head ^= *tail;
            ++head;
            --tail;
        }
    }
}

}

class IScriptCommand {
public:
    explicit IScriptCommand(Script *owner) : script(owner) {}

    virtual void setup();
    virtual void skip();
    virtual void skipInGame();
    virtual bool update(int elapsed);
    virtual void exit();
    virtual void revert();
    virtual void suspend();
    virtual void resume();
    virtual int getType() const = 0;
    virtual void readData(IStreamBase *stream) = 0;
    virtual const char *getName() const = 0;
    virtual void print(int indent, bool verbose) const;

protected:
    Script *script;
};

namespace Data {

class ScriptCommandPure {
public:
    ScriptCommandPure() : type(0) {}

    virtual void finalize();
    virtual void read(IStreamBase *stream);

    int type;
};

// A record whose reader is defined with the other Data members.
#define DATA_RECORD(Name)                       \
    class Name : public ScriptCommandPure {     \
    public:                                     \
        virtual void finalize();                \
        virtual void read(IStreamBase *stream); \
    }

// A record without fields of its own: only the command type is read.
#define EMPTY_RECORD(Name)                                                       \
    class Name : public ScriptCommandPure {                                      \
    public:                                                                      \
        virtual void finalize();                                                 \
        virtual void read(IStreamBase *stream)                                   \
        {                                                                        \
            stream->read(reinterpret_cast<unsigned char *>(&type), sizeof type); \
            Endian::SwapFromLittleToSystem(&type);                               \
        }                                                                        \
    }

#define EMPTY_RECORD_SWAPPED_IN_PLACE(Name)                                      \
    class Name : public ScriptCommandPure {                                      \
    public:                                                                      \
        virtual void finalize();                                                 \
        virtual void read(IStreamBase *stream)                                   \
        {                                                                        \
            stream->read(reinterpret_cast<unsigned char *>(&type), sizeof type); \
            Endian::SwapInPlace(&type);                                          \
        }                                                                        \
    }

// Records that own one string.
#define NAMED_RECORD(Name)                      \
    class Name : public ScriptCommandPure {     \
    public:                                     \
        virtual void finalize();                \
        virtual void read(IStreamBase *stream); \
        virtual ~Name() { delete[] name; }      \
                                                \
        unsigned int nameLength;                \
        char *name;                             \
    }

DATA_RECORD(ActorActivateScriptedBehaviorScript);
DATA_RECORD(ActorAimTarget);
DATA_RECORD(ActorAllowCatchup);
DATA_RECORD(ActorApproachIntersection);
DATA_RECORD(ActorArrestTarget);
DATA_RECORD(ActorAttack);
DATA_RECORD(ActorBumpManeuver);
DATA_RECORD(ActorCanCombatMove);
DATA_RECORD(ActorCanFight);
DATA_RECORD(ActorCanGetOut);
DATA_RECORD(ActorCanUseCoversInCombat);
DATA_RECORD(ActorCanUseVehiclesInCombat);
DATA_RECORD(ActorCombat);
DATA_RECORD(ActorCopStop);
DATA_RECORD(ActorCorrectCrash);
DATA_RECORD(ActorCutoffManeuver);
DATA_RECORD(ActorDie);
DATA_RECORD(ActorDown);
DATA_RECORD(ActorDrive);
DATA_RECORD(ActorDriveRecklessly);
DATA_RECORD(ActorDriveTo);
DATA_RECORD(ActorEquipMeleeWeapon);
DATA_RECORD(ActorEquipWeapon);
DATA_RECORD(ActorExitClimb);
DATA_RECORD(ActorFaceTarget);
DATA_RECORD(ActorFlee);
DATA_RECORD(ActorFollow);
DATA_RECORD(ActorFollowPath);
DATA_RECORD(ActorFollowTarget);
DATA_RECORD(ActorGetIn);
DATA_RECORD(ActorGetInCover);
DATA_RECORD(ActorGetOut);
DATA_RECORD(ActorGuard);
DATA_RECORD(ActorInteractWithVehicle);
DATA_RECORD(ActorLeaveCover);
DATA_RECORD(ActorLowerWeapon);
DATA_RECORD(ActorMeleeAttack);
DATA_RECORD(ActorMeleeHit);
DATA_RECORD(ActorMeleeKick);
DATA_RECORD(ActorMeleeReset);
DATA_RECORD(ActorMove);
DATA_RECORD(ActorMoveCovered);
DATA_RECORD(ActorOvertakeManeuver);
DATA_RECORD(ActorPitManeuver);
DATA_RECORD(ActorRaiseWeapon);
DATA_RECORD(ActorReload);
DATA_RECORD(ActorReloadWeapon);
DATA_RECORD(ActorRun);
DATA_RECORD(ActorRunTo);
DATA_RECORD(ActorSail);
DATA_RECORD(ActorSearchForWanted);
DATA_RECORD(ActorSetAnim);
DATA_RECORD(ActorSetAnim2);
DATA_RECORD(ActorSetBusted);
DATA_RECORD(ActorSetDetectionRadius);
DATA_RECORD(ActorSetFaction);
DATA_RECORD(ActorSetGuard);
DATA_RECORD(ActorSetHijackable);
DATA_RECORD(ActorSetInTurret);
DATA_RECORD(ActorSetMinimumRange);
DATA_RECORD(ActorSetMood);
DATA_RECORD(ActorSetMoveAnimation);
DATA_RECORD(ActorSetPath);
DATA_RECORD(ActorSetPathDestination);
DATA_RECORD(ActorSetScriptedBehavior);
DATA_RECORD(ActorSetThrowable);
DATA_RECORD(ActorSetWeapon);
DATA_RECORD(ActorShoot);
DATA_RECORD(ActorShutdown);
DATA_RECORD(ActorSneakFrom);
DATA_RECORD(ActorSpyTarget);
DATA_RECORD(ActorStartClimb);
DATA_RECORD(ActorStartHurdle);
DATA_RECORD(ActorStayWithin);
DATA_RECORD(ActorSteerTowardDeepWater);
DATA_RECORD(ActorStop);
DATA_RECORD(ActorStopForObject);
DATA_RECORD(ActorStopShooting);
DATA_RECORD(ActorStunned);
DATA_RECORD(ActorTakeCover);
DATA_RECORD(ActorTurnToward);
DATA_RECORD(ActorUnequipWeapon);
DATA_RECORD(ActorUpdateHurdle);
DATA_RECORD(ActorWaitAndSet);
DATA_RECORD(ActorWaitCurrentAnimAndSet);
DATA_RECORD(ActorWaitGetIn);
DATA_RECORD(ActorWaitGetOut);
DATA_RECORD(ActorWaitStop);
DATA_RECORD(ActorWalk);
DATA_RECORD(ActorWalkTo);
DATA_RECORD(BehaviorDebug);
DATA_RECORD(BehaviorMonitorAnimationForExit);
DATA_RECORD(BehaviorUpdateTriggers);
DATA_RECORD(CamDefault);
DATA_RECORD(CamSet);
DATA_RECORD(CamToggleSniperScope);
DATA_RECORD(CineEnd);
DATA_RECORD(CineExplosion);
DATA_RECORD(CineFadeIn);
DATA_RECORD(CineFadeOut);
DATA_RECORD(CinePlay);
DATA_RECORD(CineStart);
DATA_RECORD(ControlsSetLock);
DATA_RECORD(Dialog);
DATA_RECORD(FactionStatus);
DATA_RECORD(GhettoBlasterLockTune);
DATA_RECORD(GhettoBlasterUnlockTune);
DATA_RECORD(HudHighlight);
DATA_RECORD(IngameTextSet);
DATA_RECORD(IngameTextSetVar);
DATA_RECORD(ItemPlace);
DATA_RECORD(MissionChapterEndAchievement);
DATA_RECORD(MissionObjective);
DATA_RECORD(MissionReward);
DATA_RECORD(MissionStart);
DATA_RECORD(MissionStop);
DATA_RECORD(MissionStoreID);
DATA_RECORD(ObjectAlias);
DATA_RECORD(ObjectApplyDamage);
DATA_RECORD(ObjectAssign);
DATA_RECORD(ObjectCatchUp);
DATA_RECORD(ObjectDisable);
DATA_RECORD(ObjectDisableCollisions);
DATA_RECORD(ObjectEnable);
DATA_RECORD(ObjectEnableCollisions);
DATA_RECORD(ObjectFindClosestByName);
DATA_RECORD(ObjectFindClosestCheckpoint);
DATA_RECORD(ObjectFindRandom);
DATA_RECORD(ObjectGiveHealth);
DATA_RECORD(ObjectHighlight);
DATA_RECORD(ObjectMoveTo);
DATA_RECORD(ObjectPlayParticleFX);
DATA_RECORD(ObjectPlayProjectileExplosionSound);
DATA_RECORD(ObjectPlaySFX);
DATA_RECORD(ObjectPlaySFXWithWeaponCondition);
DATA_RECORD(ObjectPlayVFX);
DATA_RECORD(ObjectRelease);
DATA_RECORD(ObjectReleaseWhenDead);
DATA_RECORD(ObjectRemoveAlias);
DATA_RECORD(ObjectSetBehavior);
DATA_RECORD(ObjectSetImmobilized);
DATA_RECORD(ObjectSetIndestructible);
DATA_RECORD(ObjectSetInteraction);
DATA_RECORD(ObjectSetNearestWaterEdgeDestination);
DATA_RECORD(ObjectSetPath);
DATA_RECORD(ObjectSetProperty);
DATA_RECORD(ObjectSetRandomDestination);
DATA_RECORD(ObjectSetTargetable);
DATA_RECORD(ObjectSetVisible);
DATA_RECORD(ObjectStop);
DATA_RECORD(ObjectToEscape);
DATA_RECORD(ObjectToProtect);
DATA_RECORD(ObjectUse);
DATA_RECORD(PlayerBuy);
DATA_RECORD(PlayerEquip);
DATA_RECORD(PlayerGiveCash);
DATA_RECORD(PlayerLock);
DATA_RECORD(PlayerSetInInputs);
DATA_RECORD(PlayerSetLevel);
DATA_RECORD(PlayerSetName);
DATA_RECORD(PlayerSetUnlimitedAmmo);
DATA_RECORD(PlayerSwitch);
DATA_RECORD(PlayerUnbuy);
DATA_RECORD(PlayerUnequip);
DATA_RECORD(PlayerUnlock);
DATA_RECORD(PlayerWaitForTargetInSniperSight);
DATA_RECORD(PropAttach);
DATA_RECORD(PropShoot);
DATA_RECORD(PropStopShoot);
DATA_RECORD(PropThrow);
DATA_RECORD(RaceAddRival);
DATA_RECORD(RaceStart);
DATA_RECORD(ScriptAssign);
DATA_RECORD(ScriptLock);
DATA_RECORD(ScriptPlay);
DATA_RECORD(ScriptUnlock);
DATA_RECORD(ScriptUnlockIfVar);
DATA_RECORD(StoryDropWanted);
DATA_RECORD(StoryEnableWantedForActors);
DATA_RECORD(StoryFail);
DATA_RECORD(StoryLockWantedLevel);
DATA_RECORD(StoryRaiseWanted);
DATA_RECORD(StorySetWanted);
DATA_RECORD(StorySetWantedLevelRange);
DATA_RECORD(StoryTimer);
DATA_RECORD(StoryWait);
DATA_RECORD(StoryWaitBeaten);
DATA_RECORD(StoryWaitCheckpoint);
DATA_RECORD(StoryWaitCheckpointVehicle);
DATA_RECORD(StoryWaitLevel);
DATA_RECORD(StoryWaitObjectRelease);
DATA_RECORD(StoryWaitPhoto);
DATA_RECORD(StoryWaitScript);
DATA_RECORD(StoryWaitStolen);
DATA_RECORD(StoryWaitWantedLevel);
DATA_RECORD(SystemActivateHud);
DATA_RECORD(SystemActivateSpawn);
DATA_RECORD(SystemActivateStreaming);
DATA_RECORD(SystemCloseMenu);
DATA_RECORD(SystemDebug);
DATA_RECORD(SystemOpenMenu);
DATA_RECORD(SystemOpenShop);
DATA_RECORD(SystemPlayMusic);
DATA_RECORD(SystemPlaySfx);
DATA_RECORD(SystemPreventSpawnInFrontOfVehicle);
DATA_RECORD(SystemPushMenu);
DATA_RECORD(SystemRandom);
DATA_RECORD(SystemRepeatRandom);
DATA_RECORD(SystemSetLightZone);
DATA_RECORD(SystemSpawnEnable);
DATA_RECORD(SystemStopMusic);
DATA_RECORD(SystemStopSfx);
DATA_RECORD(SystemSwitchLocation);
DATA_RECORD(SystemWaitForStreaming);
DATA_RECORD(TimeSet);
DATA_RECORD(TimeStop);
DATA_RECORD(TimeWait);
DATA_RECORD(TrainSetPosition);
DATA_RECORD(TrainSetSpeed);
DATA_RECORD(TutorialPop);
DATA_RECORD(TutorialShow);
DATA_RECORD(VarInc);
DATA_RECORD(VarSet);
DATA_RECORD(VarWait);
DATA_RECORD(VehicleBounce);
DATA_RECORD(VehicleChasePlayer);
DATA_RECORD(VehicleDestroy);
DATA_RECORD(VehicleEnableRadio);
DATA_RECORD(VehicleLockDoors);
DATA_RECORD(VehicleSetLock);
DATA_RECORD(VehicleSetSpeed);
DATA_RECORD(VehicleUnlockDoors);

EMPTY_RECORD(ActorRelinquishToken);
EMPTY_RECORD(ActorRequestToken);
EMPTY_RECORD(ActorStartDriving);
EMPTY_RECORD(ActorStopDriving);
EMPTY_RECORD(Ber);
EMPTY_RECORD(CineStop);
EMPTY_RECORD(ItemRemoveAll);
EMPTY_RECORD(PlayerRestorePosition);
EMPTY_RECORD(PlayerStorePosition);
EMPTY_RECORD(ScriptRewindStop);
EMPTY_RECORD(StoryRemAllFail);
EMPTY_RECORD(StoryWaitDetected);
EMPTY_RECORD(StoryWaitEscape);
EMPTY_RECORD(SystemCloseShop);
EMPTY_RECORD(SystemSkipCurrentMission);
EMPTY_RECORD(TrainDisableAll);
EMPTY_RECORD(TrainEnableAll);
EMPTY_RECORD(TutorialHide);
EMPTY_RECORD(WaitForPlayerLanding);

EMPTY_RECORD_SWAPPED_IN_PLACE(GameSave);
EMPTY_RECORD_SWAPPED_IN_PLACE(PlayerRecordFakePosition);
EMPTY_RECORD_SWAPPED_IN_PLACE(RaceWaitEnded);
EMPTY_RECORD_SWAPPED_IN_PLACE(TimeSleep);

NAMED_RECORD(ActorDriveBad);
NAMED_RECORD(ActorDriveWell);
NAMED_RECORD(ScriptPlayRandom);

class ObjectSpawnFromList : public ScriptCommandPure {
public:
    virtual void finalize();
    virtual void read(IStreamBase *stream);
    virtual ~ObjectSpawnFromList();
};

// Records with ten strings; the meaning of the individual members is unknown.
#define STRING_LIST_RECORD(Name, Type)          \
    class Name : public ScriptCommandPure {     \
    public:                                     \
        Name() : unknown_08(0) {}               \
                                                \
        virtual void finalize();                \
        virtual void read(IStreamBase *stream); \
                                                \
        Type unknown_08;                        \
        GameString string0;                     \
        GameString string1;                     \
        GameString string2;                     \
        GameString string3;                     \
        GameString string4;                     \
        GameString string5;                     \
        GameString string6;                     \
        GameString string7;                     \
        GameString string8;                     \
        GameString string9;                     \
    }

STRING_LIST_RECORD(StoryWaitCondition, int);
STRING_LIST_RECORD(StoryWaitKilled, bool);

}

template <class T> class ScriptCommand : public IScriptCommand, public T {
public:
    explicit ScriptCommand(Script *owner) : IScriptCommand(owner), T() {}

    virtual int getType() const { return this->type; }
    virtual void readData(IStreamBase *stream) { T::read(stream); }
};

// Retail has these instances as separate functions.
#define COMMAND_MEMBERS(Name)                                    \
    template int ScriptCommand<Data::Name>::getType() const;     \
    template void ScriptCommand<Data::Name>::readData(IStreamBase *)

COMMAND_MEMBERS(ActorActivateScriptedBehaviorScript);
COMMAND_MEMBERS(ActorAimTarget);
COMMAND_MEMBERS(ActorAllowCatchup);
COMMAND_MEMBERS(ActorApproachIntersection);
COMMAND_MEMBERS(ActorArrestTarget);
COMMAND_MEMBERS(ActorAttack);
COMMAND_MEMBERS(ActorBumpManeuver);
COMMAND_MEMBERS(ActorCanCombatMove);
COMMAND_MEMBERS(ActorCanFight);
COMMAND_MEMBERS(ActorCanGetOut);
COMMAND_MEMBERS(ActorCanUseCoversInCombat);
COMMAND_MEMBERS(ActorCanUseVehiclesInCombat);
COMMAND_MEMBERS(ActorCombat);
COMMAND_MEMBERS(ActorCopStop);
COMMAND_MEMBERS(ActorCorrectCrash);
COMMAND_MEMBERS(ActorCutoffManeuver);
COMMAND_MEMBERS(ActorDie);
COMMAND_MEMBERS(ActorDown);
COMMAND_MEMBERS(ActorDrive);
COMMAND_MEMBERS(ActorDriveBad);
COMMAND_MEMBERS(ActorDriveRecklessly);
COMMAND_MEMBERS(ActorDriveTo);
COMMAND_MEMBERS(ActorDriveWell);
COMMAND_MEMBERS(ActorEquipMeleeWeapon);
COMMAND_MEMBERS(ActorEquipWeapon);
COMMAND_MEMBERS(ActorExitClimb);
COMMAND_MEMBERS(ActorFaceTarget);
COMMAND_MEMBERS(ActorFlee);
COMMAND_MEMBERS(ActorFollow);
COMMAND_MEMBERS(ActorFollowPath);
COMMAND_MEMBERS(ActorFollowTarget);
COMMAND_MEMBERS(ActorGetIn);
COMMAND_MEMBERS(ActorGetInCover);
COMMAND_MEMBERS(ActorGetOut);
COMMAND_MEMBERS(ActorGuard);
COMMAND_MEMBERS(ActorInteractWithVehicle);
COMMAND_MEMBERS(ActorLeaveCover);
COMMAND_MEMBERS(ActorLowerWeapon);
COMMAND_MEMBERS(ActorMeleeAttack);
COMMAND_MEMBERS(ActorMeleeHit);
COMMAND_MEMBERS(ActorMeleeKick);
COMMAND_MEMBERS(ActorMeleeReset);
COMMAND_MEMBERS(ActorMove);
COMMAND_MEMBERS(ActorMoveCovered);
COMMAND_MEMBERS(ActorOvertakeManeuver);
COMMAND_MEMBERS(ActorPitManeuver);
COMMAND_MEMBERS(ActorRaiseWeapon);
COMMAND_MEMBERS(ActorRelinquishToken);
COMMAND_MEMBERS(ActorReload);
COMMAND_MEMBERS(ActorReloadWeapon);
COMMAND_MEMBERS(ActorRequestToken);
COMMAND_MEMBERS(ActorRun);
COMMAND_MEMBERS(ActorRunTo);
COMMAND_MEMBERS(ActorSail);
COMMAND_MEMBERS(ActorSearchForWanted);
COMMAND_MEMBERS(ActorSetAnim);
COMMAND_MEMBERS(ActorSetAnim2);
COMMAND_MEMBERS(ActorSetBusted);
COMMAND_MEMBERS(ActorSetDetectionRadius);
COMMAND_MEMBERS(ActorSetFaction);
COMMAND_MEMBERS(ActorSetGuard);
COMMAND_MEMBERS(ActorSetHijackable);
COMMAND_MEMBERS(ActorSetInTurret);
COMMAND_MEMBERS(ActorSetMinimumRange);
COMMAND_MEMBERS(ActorSetMood);
COMMAND_MEMBERS(ActorSetMoveAnimation);
COMMAND_MEMBERS(ActorSetPath);
COMMAND_MEMBERS(ActorSetPathDestination);
COMMAND_MEMBERS(ActorSetScriptedBehavior);
COMMAND_MEMBERS(ActorSetThrowable);
COMMAND_MEMBERS(ActorSetWeapon);
COMMAND_MEMBERS(ActorShoot);
COMMAND_MEMBERS(ActorShutdown);
COMMAND_MEMBERS(ActorSneakFrom);
COMMAND_MEMBERS(ActorSpyTarget);
COMMAND_MEMBERS(ActorStartClimb);
COMMAND_MEMBERS(ActorStartDriving);
COMMAND_MEMBERS(ActorStartHurdle);
COMMAND_MEMBERS(ActorStayWithin);
COMMAND_MEMBERS(ActorSteerTowardDeepWater);
COMMAND_MEMBERS(ActorStop);
COMMAND_MEMBERS(ActorStopDriving);
COMMAND_MEMBERS(ActorStopForObject);
COMMAND_MEMBERS(ActorStopShooting);
COMMAND_MEMBERS(ActorStunned);
COMMAND_MEMBERS(ActorTakeCover);
COMMAND_MEMBERS(ActorTurnToward);
COMMAND_MEMBERS(ActorUnequipWeapon);
COMMAND_MEMBERS(ActorUpdateHurdle);
COMMAND_MEMBERS(ActorWaitAndSet);
COMMAND_MEMBERS(ActorWaitCurrentAnimAndSet);
COMMAND_MEMBERS(ActorWaitGetIn);
COMMAND_MEMBERS(ActorWaitGetOut);
COMMAND_MEMBERS(ActorWaitStop);
COMMAND_MEMBERS(ActorWalk);
COMMAND_MEMBERS(ActorWalkTo);
COMMAND_MEMBERS(BehaviorDebug);
COMMAND_MEMBERS(BehaviorMonitorAnimationForExit);
COMMAND_MEMBERS(BehaviorUpdateTriggers);
COMMAND_MEMBERS(Ber);
COMMAND_MEMBERS(CamDefault);
COMMAND_MEMBERS(CamSet);
COMMAND_MEMBERS(CamToggleSniperScope);
COMMAND_MEMBERS(CineEnd);
COMMAND_MEMBERS(CineExplosion);
COMMAND_MEMBERS(CineFadeIn);
COMMAND_MEMBERS(CineFadeOut);
COMMAND_MEMBERS(CinePlay);
COMMAND_MEMBERS(CineStart);
COMMAND_MEMBERS(CineStop);
COMMAND_MEMBERS(ControlsSetLock);
COMMAND_MEMBERS(Dialog);
COMMAND_MEMBERS(FactionStatus);
COMMAND_MEMBERS(GameSave);
COMMAND_MEMBERS(GhettoBlasterLockTune);
COMMAND_MEMBERS(GhettoBlasterUnlockTune);
COMMAND_MEMBERS(HudHighlight);
COMMAND_MEMBERS(IngameTextSet);
COMMAND_MEMBERS(IngameTextSetVar);
COMMAND_MEMBERS(ItemPlace);
COMMAND_MEMBERS(ItemRemoveAll);
COMMAND_MEMBERS(MissionChapterEndAchievement);
COMMAND_MEMBERS(MissionObjective);
COMMAND_MEMBERS(MissionReward);
COMMAND_MEMBERS(MissionStart);
COMMAND_MEMBERS(MissionStop);
COMMAND_MEMBERS(MissionStoreID);
COMMAND_MEMBERS(ObjectAlias);
COMMAND_MEMBERS(ObjectApplyDamage);
COMMAND_MEMBERS(ObjectAssign);
COMMAND_MEMBERS(ObjectCatchUp);
COMMAND_MEMBERS(ObjectDisable);
COMMAND_MEMBERS(ObjectDisableCollisions);
COMMAND_MEMBERS(ObjectEnable);
COMMAND_MEMBERS(ObjectEnableCollisions);
COMMAND_MEMBERS(ObjectFindClosestByName);
COMMAND_MEMBERS(ObjectFindClosestCheckpoint);
COMMAND_MEMBERS(ObjectFindRandom);
COMMAND_MEMBERS(ObjectGiveHealth);
COMMAND_MEMBERS(ObjectHighlight);
COMMAND_MEMBERS(ObjectMoveTo);
COMMAND_MEMBERS(ObjectPlayParticleFX);
COMMAND_MEMBERS(ObjectPlayProjectileExplosionSound);
COMMAND_MEMBERS(ObjectPlaySFX);
COMMAND_MEMBERS(ObjectPlaySFXWithWeaponCondition);
COMMAND_MEMBERS(ObjectPlayVFX);
COMMAND_MEMBERS(ObjectRelease);
COMMAND_MEMBERS(ObjectReleaseWhenDead);
COMMAND_MEMBERS(ObjectRemoveAlias);
COMMAND_MEMBERS(ObjectSetBehavior);
COMMAND_MEMBERS(ObjectSetImmobilized);
COMMAND_MEMBERS(ObjectSetIndestructible);
COMMAND_MEMBERS(ObjectSetInteraction);
COMMAND_MEMBERS(ObjectSetNearestWaterEdgeDestination);
COMMAND_MEMBERS(ObjectSetPath);
COMMAND_MEMBERS(ObjectSetProperty);
COMMAND_MEMBERS(ObjectSetRandomDestination);
COMMAND_MEMBERS(ObjectSetTargetable);
COMMAND_MEMBERS(ObjectSetVisible);
COMMAND_MEMBERS(ObjectSpawnFromList);
COMMAND_MEMBERS(ObjectStop);
COMMAND_MEMBERS(ObjectToEscape);
COMMAND_MEMBERS(ObjectToProtect);
COMMAND_MEMBERS(ObjectUse);
COMMAND_MEMBERS(PlayerBuy);
COMMAND_MEMBERS(PlayerEquip);
COMMAND_MEMBERS(PlayerGiveCash);
COMMAND_MEMBERS(PlayerLock);
COMMAND_MEMBERS(PlayerRecordFakePosition);
COMMAND_MEMBERS(PlayerRestorePosition);
COMMAND_MEMBERS(PlayerSetInInputs);
COMMAND_MEMBERS(PlayerSetLevel);
COMMAND_MEMBERS(PlayerSetName);
COMMAND_MEMBERS(PlayerSetUnlimitedAmmo);
COMMAND_MEMBERS(PlayerStorePosition);
COMMAND_MEMBERS(PlayerSwitch);
COMMAND_MEMBERS(PlayerUnbuy);
COMMAND_MEMBERS(PlayerUnequip);
COMMAND_MEMBERS(PlayerUnlock);
COMMAND_MEMBERS(PlayerWaitForTargetInSniperSight);
COMMAND_MEMBERS(PropAttach);
COMMAND_MEMBERS(PropShoot);
COMMAND_MEMBERS(PropStopShoot);
COMMAND_MEMBERS(PropThrow);
COMMAND_MEMBERS(RaceAddRival);
COMMAND_MEMBERS(RaceStart);
COMMAND_MEMBERS(RaceWaitEnded);
COMMAND_MEMBERS(ScriptAssign);
COMMAND_MEMBERS(ScriptLock);
COMMAND_MEMBERS(ScriptPlay);
COMMAND_MEMBERS(ScriptPlayRandom);
COMMAND_MEMBERS(ScriptRewindStop);
COMMAND_MEMBERS(ScriptUnlock);
COMMAND_MEMBERS(ScriptUnlockIfVar);
COMMAND_MEMBERS(StoryDropWanted);
COMMAND_MEMBERS(StoryEnableWantedForActors);
COMMAND_MEMBERS(StoryFail);
COMMAND_MEMBERS(StoryLockWantedLevel);
COMMAND_MEMBERS(StoryRaiseWanted);
COMMAND_MEMBERS(StoryRemAllFail);
COMMAND_MEMBERS(StorySetWanted);
COMMAND_MEMBERS(StorySetWantedLevelRange);
COMMAND_MEMBERS(StoryTimer);
COMMAND_MEMBERS(StoryWait);
COMMAND_MEMBERS(StoryWaitBeaten);
COMMAND_MEMBERS(StoryWaitCheckpoint);
COMMAND_MEMBERS(StoryWaitCheckpointVehicle);
COMMAND_MEMBERS(StoryWaitCondition);
COMMAND_MEMBERS(StoryWaitDetected);
COMMAND_MEMBERS(StoryWaitEscape);
COMMAND_MEMBERS(StoryWaitKilled);
COMMAND_MEMBERS(StoryWaitLevel);
COMMAND_MEMBERS(StoryWaitObjectRelease);
COMMAND_MEMBERS(StoryWaitPhoto);
COMMAND_MEMBERS(StoryWaitScript);
COMMAND_MEMBERS(StoryWaitStolen);
COMMAND_MEMBERS(StoryWaitWantedLevel);
COMMAND_MEMBERS(SystemActivateHud);
COMMAND_MEMBERS(SystemActivateSpawn);
COMMAND_MEMBERS(SystemActivateStreaming);
COMMAND_MEMBERS(SystemCloseMenu);
COMMAND_MEMBERS(SystemCloseShop);
COMMAND_MEMBERS(SystemDebug);
COMMAND_MEMBERS(SystemOpenMenu);
COMMAND_MEMBERS(SystemOpenShop);
COMMAND_MEMBERS(SystemPlayMusic);
COMMAND_MEMBERS(SystemPlaySfx);
COMMAND_MEMBERS(SystemPreventSpawnInFrontOfVehicle);
COMMAND_MEMBERS(SystemPushMenu);
COMMAND_MEMBERS(SystemRandom);
COMMAND_MEMBERS(SystemRepeatRandom);
COMMAND_MEMBERS(SystemSetLightZone);
COMMAND_MEMBERS(SystemSkipCurrentMission);
COMMAND_MEMBERS(SystemSpawnEnable);
COMMAND_MEMBERS(SystemStopMusic);
COMMAND_MEMBERS(SystemStopSfx);
COMMAND_MEMBERS(SystemSwitchLocation);
COMMAND_MEMBERS(SystemWaitForStreaming);
COMMAND_MEMBERS(TimeSet);
COMMAND_MEMBERS(TimeSleep);
COMMAND_MEMBERS(TimeStop);
COMMAND_MEMBERS(TimeWait);
COMMAND_MEMBERS(TrainDisableAll);
COMMAND_MEMBERS(TrainEnableAll);
COMMAND_MEMBERS(TrainSetPosition);
COMMAND_MEMBERS(TrainSetSpeed);
COMMAND_MEMBERS(TutorialHide);
COMMAND_MEMBERS(TutorialPop);
COMMAND_MEMBERS(TutorialShow);
COMMAND_MEMBERS(VarInc);
COMMAND_MEMBERS(VarSet);
COMMAND_MEMBERS(VarWait);
COMMAND_MEMBERS(VehicleBounce);
COMMAND_MEMBERS(VehicleChasePlayer);
COMMAND_MEMBERS(VehicleDestroy);
COMMAND_MEMBERS(VehicleEnableRadio);
COMMAND_MEMBERS(VehicleLockDoors);
COMMAND_MEMBERS(VehicleSetLock);
COMMAND_MEMBERS(VehicleSetSpeed);
COMMAND_MEMBERS(VehicleUnlockDoors);
COMMAND_MEMBERS(WaitForPlayerLanding);

// These four commands' destructors were emitted out of line.
template class ScriptCommand<Data::ActorDriveBad>;
template class ScriptCommand<Data::ActorDriveWell>;
template class ScriptCommand<Data::ScriptPlayRandom>;
template class ScriptCommand<Data::ObjectSpawnFromList>;

// Retail has these instances as separate functions.
template ScriptCommand<Data::StoryWaitCondition>::ScriptCommand(Script *);
template ScriptCommand<Data::StoryWaitKilled>::ScriptCommand(Script *);
