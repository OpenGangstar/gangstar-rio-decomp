// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
// Script command records: the data that each script command reads from the
// script stream. Field names shared with Miami Vindication's records are
// provisional; the others are unknown. Four-byte fields without an observed
// use are declared as int, although some may be enumerations or floats.

// Keeps the readers independent of the inliner's budget for this file.
#define ALWAYS_INLINE inline __attribute__((always_inline))

class IStreamBase {
public:
    virtual ~IStreamBase();
    virtual unsigned long long size() const = 0;
    virtual bool canRead() const = 0;
    virtual bool canWrite() const = 0;
    virtual unsigned long long read(unsigned char* destination, unsigned long long size) = 0;
    virtual unsigned long long write(const unsigned char* source, unsigned long long size) = 0;
};

class StreamReader {
public:
    static bool readStringEx(IStreamBase* stream, char* text, unsigned long long length);
};

void* CustomAlloc(unsigned int size, const char* file, int line, int type);
void operator delete[](void* pointer);

#define COMMANDS_READ_FILE "../../data/build_data/pydata/strct/ScriptCommands_pystruct_read.h"

template <class T> class GameAllocator {
public:
    GameAllocator() {}
};

namespace std {

template <class C> struct char_traits;

template <class C, class Traits, class Allocator> class basic_string {
public:
    ~basic_string() { reinterpret_cast<_Rep*>(data)[-1]._M_dispose(Allocator()); }

    void resize(unsigned int length);
    C* begin();

private:
    struct _Rep {
        unsigned int length;
        unsigned int capacity;
        int references;

        void _M_dispose(const Allocator& allocator);
    };

    C* data;
};

}

typedef std::basic_string<char, std::char_traits<char>, GameAllocator<char> > GameString;

namespace Endian {

template <class T> void SwapFromLittleToSystem(T* value);

template <class T> ALWAYS_INLINE void swapInline(T* value)
{
    int one = 1;
    if (*reinterpret_cast<char*>(&one) == 0) {
        unsigned char* first = reinterpret_cast<unsigned char*>(value);
        // Written from the end of the value: for one-byte values the compiler then
        // drops the loop only after inlining, which decides the operand order of
        // the comparison in the other loops of the same reader.
        unsigned char* last = reinterpret_cast<unsigned char*>(value + 1) - 1;
        while (first < last) {
            *first ^= *last;
            *last ^= *first;
            *first ^= *last;
            ++first;
            --last;
        }
    }
}

}

template <class T> ALWAYS_INLINE void readRaw(IStreamBase* stream, T& value)
{
    stream->read(reinterpret_cast<unsigned char*>(&value), sizeof(value));
}

ALWAYS_INLINE void readFlag(IStreamBase* stream, bool& value)
{
    readRaw(stream, value);
    Endian::swapInline(&value);
}

// Retail calls SwapFromLittleToSystem in some places and expands it in others.
// The choice looks like the inliner's budget for the original unit, which this
// file cannot reproduce, so the two forms are spelled out here.
template <class T> ALWAYS_INLINE void readValue(IStreamBase* stream, T& value)
{
    readRaw(stream, value);
    Endian::SwapFromLittleToSystem(&value);
}

template <class T> ALWAYS_INLINE void readValueInline(IStreamBase* stream, T& value)
{
    readRaw(stream, value);
    Endian::swapInline(&value);
}

ALWAYS_INLINE void readString(IStreamBase* stream, GameString& value, unsigned int& length)
{
    readValue(stream, length);
    value.resize(length);
    StreamReader::readStringEx(stream, value.begin(), length);
}

namespace Data {

class ScriptCommandPure {
public:
    virtual void finalize();
    virtual void read(IStreamBase* stream);

    int type;
};

void ScriptCommandPure::finalize()
{
}

void ScriptCommandPure::read(IStreamBase* stream)
{
    readValue(stream, type);
}

class ActorActivateScriptedBehaviorScript : public ScriptCommandPure {
public:
    virtual void finalize();
    virtual void read(IStreamBase* stream);

    GameString unknown_08;
    bool unknown_0c;
};

void ActorActivateScriptedBehaviorScript::finalize()
{
}

void ActorActivateScriptedBehaviorScript::read(IStreamBase* stream)
{
    unsigned int unknown_08Length;

    readValueInline(stream, type);
    readString(stream, unknown_08, unknown_08Length);
    readFlag(stream, unknown_0c);
}

class ActorAimTarget : public ScriptCommandPure {
public:
    virtual void finalize();
    virtual void read(IStreamBase* stream);

    GameString unknown_08;
};

void ActorAimTarget::finalize()
{
}

void ActorAimTarget::read(IStreamBase* stream)
{
    unsigned int unknown_08Length;

    readValue(stream, type);
    readString(stream, unknown_08, unknown_08Length);
}

class ActorAllowCatchup : public ScriptCommandPure {
public:
    virtual void finalize();
    virtual void read(IStreamBase* stream);

    GameString actorName;
};

void ActorAllowCatchup::finalize()
{
}

void ActorAllowCatchup::read(IStreamBase* stream)
{
    unsigned int actorNameLength;

    readValueInline(stream, type);
    readString(stream, actorName, actorNameLength);
}

class ActorApproachIntersection : public ScriptCommandPure {
public:
    virtual void finalize();
    virtual void read(IStreamBase* stream);

    bool unknown_08;
    GameString unknown_0c;
};

void ActorApproachIntersection::finalize()
{
}

void ActorApproachIntersection::read(IStreamBase* stream)
{
    unsigned int unknown_0cLength;

    readValue(stream, type);
    readFlag(stream, unknown_08);
    readString(stream, unknown_0c, unknown_0cLength);
}

class ActorArrestTarget : public ScriptCommandPure {
public:
    virtual void finalize();
    virtual void read(IStreamBase* stream);

    GameString actorName;
};

void ActorArrestTarget::finalize()
{
}

void ActorArrestTarget::read(IStreamBase* stream)
{
    unsigned int actorNameLength;

    readValueInline(stream, type);
    readString(stream, actorName, actorNameLength);
}

class ActorAttack : public ScriptCommandPure {
public:
    virtual void finalize();
    virtual void read(IStreamBase* stream);

    bool unknown_08;
    int unknown_0c;
    GameString unknown_10;
    GameString unknown_14;
};

void ActorAttack::finalize()
{
}

void ActorAttack::read(IStreamBase* stream)
{
    unsigned int unknown_10Length;
    unsigned int unknown_14Length;

    readValueInline(stream, type);
    readFlag(stream, unknown_08);
    readValue(stream, unknown_0c);
    readString(stream, unknown_10, unknown_10Length);
    readString(stream, unknown_14, unknown_14Length);
}

class ActorBumpManeuver : public ScriptCommandPure {
public:
    virtual void finalize();
    virtual void read(IStreamBase* stream);

    GameString actorName;
};

void ActorBumpManeuver::finalize()
{
}

void ActorBumpManeuver::read(IStreamBase* stream)
{
    unsigned int actorNameLength;

    readValue(stream, type);
    readString(stream, actorName, actorNameLength);
}

class ActorCanCombatMove : public ScriptCommandPure {
public:
    virtual void finalize();
    virtual void read(IStreamBase* stream);

    bool unknown_08;
    GameString unknown_0c;
};

void ActorCanCombatMove::finalize()
{
}

void ActorCanCombatMove::read(IStreamBase* stream)
{
    unsigned int unknown_0cLength;

    readValueInline(stream, type);
    readFlag(stream, unknown_08);
    readString(stream, unknown_0c, unknown_0cLength);
}

class ActorCanFight : public ScriptCommandPure {
public:
    virtual void finalize();
    virtual void read(IStreamBase* stream);

    bool canFight;
    bool canFightPlayer;
    GameString actorName;
};

void ActorCanFight::finalize()
{
}

void ActorCanFight::read(IStreamBase* stream)
{
    unsigned int actorNameLength;

    readValueInline(stream, type);
    readFlag(stream, canFight);
    readFlag(stream, canFightPlayer);
    readString(stream, actorName, actorNameLength);
}

class ActorCanGetOut : public ScriptCommandPure {
public:
    virtual void finalize();
    virtual void read(IStreamBase* stream);

    bool unknown_08;
    GameString unknown_0c;
};

void ActorCanGetOut::finalize()
{
}

void ActorCanGetOut::read(IStreamBase* stream)
{
    unsigned int unknown_0cLength;

    readValueInline(stream, type);
    readFlag(stream, unknown_08);
    readString(stream, unknown_0c, unknown_0cLength);
}

class ActorCanUseCoversInCombat : public ScriptCommandPure {
public:
    virtual void finalize();
    virtual void read(IStreamBase* stream);

    bool unknown_08;
    GameString unknown_0c;
};

void ActorCanUseCoversInCombat::finalize()
{
}

void ActorCanUseCoversInCombat::read(IStreamBase* stream)
{
    unsigned int unknown_0cLength;

    readValueInline(stream, type);
    readFlag(stream, unknown_08);
    readString(stream, unknown_0c, unknown_0cLength);
}

class ActorCanUseVehiclesInCombat : public ScriptCommandPure {
public:
    virtual void finalize();
    virtual void read(IStreamBase* stream);

    bool unknown_08;
    GameString unknown_0c;
};

void ActorCanUseVehiclesInCombat::finalize()
{
}

void ActorCanUseVehiclesInCombat::read(IStreamBase* stream)
{
    unsigned int unknown_0cLength;

    readValue(stream, type);
    readFlag(stream, unknown_08);
    readString(stream, unknown_0c, unknown_0cLength);
}

class ActorCombat : public ScriptCommandPure {
public:
    virtual void finalize();
    virtual void read(IStreamBase* stream);

    GameString actorName;
};

void ActorCombat::finalize()
{
}

void ActorCombat::read(IStreamBase* stream)
{
    unsigned int actorNameLength;

    readValueInline(stream, type);
    readString(stream, actorName, actorNameLength);
}

class ActorCopStop : public ScriptCommandPure {
public:
    virtual void finalize();
    virtual void read(IStreamBase* stream);

    GameString actorName;
};

void ActorCopStop::finalize()
{
}

void ActorCopStop::read(IStreamBase* stream)
{
    unsigned int actorNameLength;

    readValueInline(stream, type);
    readString(stream, actorName, actorNameLength);
}

class ActorCorrectCrash : public ScriptCommandPure {
public:
    virtual void finalize();
    virtual void read(IStreamBase* stream);

    GameString actorName;
};

void ActorCorrectCrash::finalize()
{
}

void ActorCorrectCrash::read(IStreamBase* stream)
{
    unsigned int actorNameLength;

    readValueInline(stream, type);
    readString(stream, actorName, actorNameLength);
}

class ActorCutoffManeuver : public ScriptCommandPure {
public:
    virtual void finalize();
    virtual void read(IStreamBase* stream);

    GameString actorName;
};

void ActorCutoffManeuver::finalize()
{
}

void ActorCutoffManeuver::read(IStreamBase* stream)
{
    unsigned int actorNameLength;

    readValueInline(stream, type);
    readString(stream, actorName, actorNameLength);
}

class ActorDie : public ScriptCommandPure {
public:
    virtual void finalize();
    virtual void read(IStreamBase* stream);

    bool silent;
    bool instant;
    GameString actorName;
};

void ActorDie::finalize()
{
}

void ActorDie::read(IStreamBase* stream)
{
    unsigned int actorNameLength;

    readValueInline(stream, type);
    readFlag(stream, silent);
    readFlag(stream, instant);
    readString(stream, actorName, actorNameLength);
}

class ActorDown : public ScriptCommandPure {
public:
    virtual void finalize();
    virtual void read(IStreamBase* stream);

    GameString actorName;
};

void ActorDown::finalize()
{
}

void ActorDown::read(IStreamBase* stream)
{
    unsigned int actorNameLength;

    readValueInline(stream, type);
    readString(stream, actorName, actorNameLength);
}

class ActorDrive : public ScriptCommandPure {
public:
    virtual void finalize();
    virtual void read(IStreamBase* stream);

    GameString actorName;
};

void ActorDrive::finalize()
{
}

void ActorDrive::read(IStreamBase* stream)
{
    unsigned int actorNameLength;

    readValue(stream, type);
    readString(stream, actorName, actorNameLength);
}

class ActorDriveRecklessly : public ScriptCommandPure {
public:
    virtual void finalize();
    virtual void read(IStreamBase* stream);

    bool enable;
    GameString actorName;
};

void ActorDriveRecklessly::finalize()
{
}

void ActorDriveRecklessly::read(IStreamBase* stream)
{
    unsigned int actorNameLength;

    readValueInline(stream, type);
    readFlag(stream, enable);
    readString(stream, actorName, actorNameLength);
}

class ActorDriveTo : public ScriptCommandPure {
public:
    virtual void finalize();
    virtual void read(IStreamBase* stream);

    GameString targetName;
    GameString actorName;
};

void ActorDriveTo::finalize()
{
}

void ActorDriveTo::read(IStreamBase* stream)
{
    unsigned int targetNameLength;
    unsigned int actorNameLength;

    readValueInline(stream, type);
    readString(stream, targetName, targetNameLength);
    readString(stream, actorName, actorNameLength);
}

class ActorEquipMeleeWeapon : public ScriptCommandPure {
public:
    virtual void finalize();
    virtual void read(IStreamBase* stream);

    GameString actorName;
};

void ActorEquipMeleeWeapon::finalize()
{
}

void ActorEquipMeleeWeapon::read(IStreamBase* stream)
{
    unsigned int actorNameLength;

    readValueInline(stream, type);
    readString(stream, actorName, actorNameLength);
}

class ActorEquipWeapon : public ScriptCommandPure {
public:
    virtual void finalize();
    virtual void read(IStreamBase* stream);

    GameString actorName;
};

void ActorEquipWeapon::finalize()
{
}

void ActorEquipWeapon::read(IStreamBase* stream)
{
    unsigned int actorNameLength;

    readValueInline(stream, type);
    readString(stream, actorName, actorNameLength);
}

class ActorExitClimb : public ScriptCommandPure {
public:
    virtual void finalize();
    virtual void read(IStreamBase* stream);

    GameString actorName;
};

void ActorExitClimb::finalize()
{
}

void ActorExitClimb::read(IStreamBase* stream)
{
    unsigned int actorNameLength;

    readValueInline(stream, type);
    readString(stream, actorName, actorNameLength);
}

class ActorFaceTarget : public ScriptCommandPure {
public:
    virtual void finalize();
    virtual void read(IStreamBase* stream);

    bool aimOnly;
    GameString actorName;
};

void ActorFaceTarget::finalize()
{
}

void ActorFaceTarget::read(IStreamBase* stream)
{
    unsigned int actorNameLength;

    readValue(stream, type);
    readFlag(stream, aimOnly);
    readString(stream, actorName, actorNameLength);
}

class ActorFlee : public ScriptCommandPure {
public:
    virtual void finalize();
    virtual void read(IStreamBase* stream);

    bool unknown_08;
    GameString unknown_0c;
};

void ActorFlee::finalize()
{
}

void ActorFlee::read(IStreamBase* stream)
{
    unsigned int unknown_0cLength;

    readValueInline(stream, type);
    readFlag(stream, unknown_08);
    readString(stream, unknown_0c, unknown_0cLength);
}

class ActorFollow : public ScriptCommandPure {
public:
    virtual void finalize();
    virtual void read(IStreamBase* stream);

    GameString actorName;
    GameString targetName;
};

void ActorFollow::finalize()
{
}

void ActorFollow::read(IStreamBase* stream)
{
    unsigned int actorNameLength;
    unsigned int targetNameLength;

    readValue(stream, type);
    readString(stream, actorName, actorNameLength);
    readString(stream, targetName, targetNameLength);
}

class ActorFollowPath : public ScriptCommandPure {
public:
    virtual void finalize();
    virtual void read(IStreamBase* stream);

    GameString actorName;
};

void ActorFollowPath::finalize()
{
}

void ActorFollowPath::read(IStreamBase* stream)
{
    unsigned int actorNameLength;

    readValueInline(stream, type);
    readString(stream, actorName, actorNameLength);
}

class ActorFollowTarget : public ScriptCommandPure {
public:
    virtual void finalize();
    virtual void read(IStreamBase* stream);

    GameString actorName;
};

void ActorFollowTarget::finalize()
{
}

void ActorFollowTarget::read(IStreamBase* stream)
{
    unsigned int actorNameLength;

    readValue(stream, type);
    readString(stream, actorName, actorNameLength);
}

class ActorGetIn : public ScriptCommandPure {
public:
    virtual void finalize();
    virtual void read(IStreamBase* stream);

    int unknown_08;
    bool unknown_0c;
    GameString unknown_10;
    bool unknown_14;
    GameString unknown_18;
};

void ActorGetIn::finalize()
{
}

void ActorGetIn::read(IStreamBase* stream)
{
    unsigned int unknown_10Length;
    unsigned int unknown_18Length;

    readValueInline(stream, type);
    readValue(stream, unknown_08);
    readFlag(stream, unknown_0c);
    readString(stream, unknown_10, unknown_10Length);
    readFlag(stream, unknown_14);
    readString(stream, unknown_18, unknown_18Length);
}

class ActorGetInCover : public ScriptCommandPure {
public:
    virtual void finalize();
    virtual void read(IStreamBase* stream);

    bool unknown_08;
    GameString unknown_0c;
};

void ActorGetInCover::finalize()
{
}

void ActorGetInCover::read(IStreamBase* stream)
{
    unsigned int unknown_0cLength;

    readValueInline(stream, type);
    readFlag(stream, unknown_08);
    readString(stream, unknown_0c, unknown_0cLength);
}

class ActorGetOut : public ScriptCommandPure {
public:
    virtual void finalize();
    virtual void read(IStreamBase* stream);

    int unknown_08;
    GameString unknown_0c;
    bool unknown_10;
};

void ActorGetOut::finalize()
{
}

void ActorGetOut::read(IStreamBase* stream)
{
    unsigned int unknown_0cLength;

    readValue(stream, type);
    readValue(stream, unknown_08);
    readString(stream, unknown_0c, unknown_0cLength);
    readFlag(stream, unknown_10);
}

class ActorGuard : public ScriptCommandPure {
public:
    virtual void finalize();
    virtual void read(IStreamBase* stream);

    GameString actorName;
};

void ActorGuard::finalize()
{
}

void ActorGuard::read(IStreamBase* stream)
{
    unsigned int actorNameLength;

    readValueInline(stream, type);
    readString(stream, actorName, actorNameLength);
}

class ActorInteractWithVehicle : public ScriptCommandPure {
public:
    virtual void finalize();
    virtual void read(IStreamBase* stream);

    int unknown_08;
    GameString unknown_0c;
    GameString unknown_10;
};

void ActorInteractWithVehicle::finalize()
{
}

void ActorInteractWithVehicle::read(IStreamBase* stream)
{
    unsigned int unknown_0cLength;
    unsigned int unknown_10Length;

    readValueInline(stream, type);
    readValue(stream, unknown_08);
    readString(stream, unknown_0c, unknown_0cLength);
    readString(stream, unknown_10, unknown_10Length);
}

class ActorLeaveCover : public ScriptCommandPure {
public:
    virtual void finalize();
    virtual void read(IStreamBase* stream);

    bool unknown_08;
};

void ActorLeaveCover::finalize()
{
}

void ActorLeaveCover::read(IStreamBase* stream)
{
    readValueInline(stream, type);
    readFlag(stream, unknown_08);
}

class ActorLowerWeapon : public ScriptCommandPure {
public:
    virtual void finalize();
    virtual void read(IStreamBase* stream);

    GameString actorName;
};

void ActorLowerWeapon::finalize()
{
}

void ActorLowerWeapon::read(IStreamBase* stream)
{
    unsigned int actorNameLength;

    readValueInline(stream, type);
    readString(stream, actorName, actorNameLength);
}

class ActorMeleeAttack : public ScriptCommandPure {
public:
    virtual void finalize();
    virtual void read(IStreamBase* stream);

    GameString actorName;
};

void ActorMeleeAttack::finalize()
{
}

void ActorMeleeAttack::read(IStreamBase* stream)
{
    unsigned int actorNameLength;

    readValueInline(stream, type);
    readString(stream, actorName, actorNameLength);
}

class ActorMeleeHit : public ScriptCommandPure {
public:
    virtual void finalize();
    virtual void read(IStreamBase* stream);

    GameString actorName;
};

void ActorMeleeHit::finalize()
{
}

void ActorMeleeHit::read(IStreamBase* stream)
{
    unsigned int actorNameLength;

    readValueInline(stream, type);
    readString(stream, actorName, actorNameLength);
}

class ActorMeleeKick : public ScriptCommandPure {
public:
    virtual void finalize();
    virtual void read(IStreamBase* stream);

    GameString actorName;
};

void ActorMeleeKick::finalize()
{
}

void ActorMeleeKick::read(IStreamBase* stream)
{
    unsigned int actorNameLength;

    readValueInline(stream, type);
    readString(stream, actorName, actorNameLength);
}

class ActorMeleeReset : public ScriptCommandPure {
public:
    virtual void finalize();
    virtual void read(IStreamBase* stream);

    GameString unknown_08;
};

void ActorMeleeReset::finalize()
{
}

void ActorMeleeReset::read(IStreamBase* stream)
{
    unsigned int unknown_08Length;

    readValueInline(stream, type);
    readString(stream, unknown_08, unknown_08Length);
}

class ActorMove : public ScriptCommandPure {
public:
    virtual void finalize();
    virtual void read(IStreamBase* stream);

    GameString unknown_08;
};

void ActorMove::finalize()
{
}

void ActorMove::read(IStreamBase* stream)
{
    unsigned int unknown_08Length;

    readValueInline(stream, type);
    readString(stream, unknown_08, unknown_08Length);
}

class ActorMoveCovered : public ScriptCommandPure {
public:
    virtual void finalize();
    virtual void read(IStreamBase* stream);

    int unknown_08;
    int unknown_0c;
};

void ActorMoveCovered::finalize()
{
}

void ActorMoveCovered::read(IStreamBase* stream)
{
    readValueInline(stream, type);
    readValueInline(stream, unknown_08);
    readValueInline(stream, unknown_0c);
}

class ActorOvertakeManeuver : public ScriptCommandPure {
public:
    virtual void finalize();
    virtual void read(IStreamBase* stream);

    GameString unknown_08;
};

void ActorOvertakeManeuver::finalize()
{
}

void ActorOvertakeManeuver::read(IStreamBase* stream)
{
    unsigned int unknown_08Length;

    readValueInline(stream, type);
    readString(stream, unknown_08, unknown_08Length);
}

class ActorPitManeuver : public ScriptCommandPure {
public:
    virtual void finalize();
    virtual void read(IStreamBase* stream);

    GameString actorName;
};

void ActorPitManeuver::finalize()
{
}

void ActorPitManeuver::read(IStreamBase* stream)
{
    unsigned int actorNameLength;

    readValueInline(stream, type);
    readString(stream, actorName, actorNameLength);
}

class ActorRaiseWeapon : public ScriptCommandPure {
public:
    virtual void finalize();
    virtual void read(IStreamBase* stream);

    GameString actorName;
};

void ActorRaiseWeapon::finalize()
{
}

void ActorRaiseWeapon::read(IStreamBase* stream)
{
    unsigned int actorNameLength;

    readValueInline(stream, type);
    readString(stream, actorName, actorNameLength);
}

class ActorRelinquishToken : public ScriptCommandPure {
public:
    virtual void finalize();
    virtual void read(IStreamBase* stream);
};

void ActorRelinquishToken::finalize()
{
}

void ActorRelinquishToken::read(IStreamBase* stream)
{
    readValue(stream, type);
}

class ActorReload : public ScriptCommandPure {
public:
    virtual void finalize();
    virtual void read(IStreamBase* stream);

    GameString actorName;
};

void ActorReload::finalize()
{
}

void ActorReload::read(IStreamBase* stream)
{
    unsigned int actorNameLength;

    readValueInline(stream, type);
    readString(stream, actorName, actorNameLength);
}

class ActorReloadWeapon : public ScriptCommandPure {
public:
    virtual void finalize();
    virtual void read(IStreamBase* stream);

    GameString actorName;
};

void ActorReloadWeapon::finalize()
{
}

void ActorReloadWeapon::read(IStreamBase* stream)
{
    unsigned int actorNameLength;

    readValue(stream, type);
    readString(stream, actorName, actorNameLength);
}

class ActorRequestToken : public ScriptCommandPure {
public:
    virtual void finalize();
    virtual void read(IStreamBase* stream);
};

void ActorRequestToken::finalize()
{
}

void ActorRequestToken::read(IStreamBase* stream)
{
    readValueInline(stream, type);
}

class ActorRun : public ScriptCommandPure {
public:
    virtual void finalize();
    virtual void read(IStreamBase* stream);

    GameString unknown_08;
};

void ActorRun::finalize()
{
}

void ActorRun::read(IStreamBase* stream)
{
    unsigned int unknown_08Length;

    readValueInline(stream, type);
    readString(stream, unknown_08, unknown_08Length);
}

class ActorRunTo : public ScriptCommandPure {
public:
    virtual void finalize();
    virtual void read(IStreamBase* stream);

    GameString targetName;
    GameString actorName;
};

void ActorRunTo::finalize()
{
}

void ActorRunTo::read(IStreamBase* stream)
{
    unsigned int targetNameLength;
    unsigned int actorNameLength;

    readValue(stream, type);
    readString(stream, targetName, targetNameLength);
    readString(stream, actorName, actorNameLength);
}

class ActorSail : public ScriptCommandPure {
public:
    virtual void finalize();
    virtual void read(IStreamBase* stream);

    GameString actorName;
};

void ActorSail::finalize()
{
}

void ActorSail::read(IStreamBase* stream)
{
    unsigned int actorNameLength;

    readValue(stream, type);
    readString(stream, actorName, actorNameLength);
}

class ActorSearchForWanted : public ScriptCommandPure {
public:
    virtual void finalize();
    virtual void read(IStreamBase* stream);

    GameString actorName;
};

void ActorSearchForWanted::finalize()
{
}

void ActorSearchForWanted::read(IStreamBase* stream)
{
    unsigned int actorNameLength;

    readValue(stream, type);
    readString(stream, actorName, actorNameLength);
}

class ActorSetAnim : public ScriptCommandPure {
public:
    virtual void finalize();
    virtual void read(IStreamBase* stream);

    int animation;
    int random;
    float speed;
    GameString actorName;
};

void ActorSetAnim::finalize()
{
}

void ActorSetAnim::read(IStreamBase* stream)
{
    unsigned int actorNameLength;

    readValue(stream, type);
    readValue(stream, animation);
    readValue(stream, random);
    readValueInline(stream, speed);
    readString(stream, actorName, actorNameLength);
}

class ActorSetAnim2 : public ScriptCommandPure {
public:
    virtual void finalize();
    virtual void read(IStreamBase* stream);

    int firstAnimation;
    int animation;
    GameString actorName;
};

void ActorSetAnim2::finalize()
{
}

void ActorSetAnim2::read(IStreamBase* stream)
{
    unsigned int actorNameLength;

    readValueInline(stream, type);
    readValue(stream, firstAnimation);
    readValue(stream, animation);
    readString(stream, actorName, actorNameLength);
}

class ActorSetBusted : public ScriptCommandPure {
public:
    virtual void finalize();
    virtual void read(IStreamBase* stream);

    bool unknown_08;
    GameString unknown_0c;
};

void ActorSetBusted::finalize()
{
}

void ActorSetBusted::read(IStreamBase* stream)
{
    unsigned int unknown_0cLength;

    readValue(stream, type);
    readFlag(stream, unknown_08);
    readString(stream, unknown_0c, unknown_0cLength);
}

class ActorSetDetectionRadius : public ScriptCommandPure {
public:
    virtual void finalize();
    virtual void read(IStreamBase* stream);

    int unknown_08;
    GameString unknown_0c;
};

void ActorSetDetectionRadius::finalize()
{
}

void ActorSetDetectionRadius::read(IStreamBase* stream)
{
    unsigned int unknown_0cLength;

    readValue(stream, type);
    readValueInline(stream, unknown_08);
    readString(stream, unknown_0c, unknown_0cLength);
}

class ActorSetFaction : public ScriptCommandPure {
public:
    virtual void finalize();
    virtual void read(IStreamBase* stream);

    int unknown_08;
    GameString unknown_0c;
};

void ActorSetFaction::finalize()
{
}

void ActorSetFaction::read(IStreamBase* stream)
{
    unsigned int unknown_0cLength;

    readValueInline(stream, type);
    readValue(stream, unknown_08);
    readString(stream, unknown_0c, unknown_0cLength);
}

class ActorSetGuard : public ScriptCommandPure {
public:
    virtual void finalize();
    virtual void read(IStreamBase* stream);

    int unknown_08;
    int unknown_0c;
    bool unknown_10;
    GameString unknown_14;
};

void ActorSetGuard::finalize()
{
}

class ActorSetHijackable : public ScriptCommandPure {
public:
    virtual void finalize();
    virtual void read(IStreamBase* stream);

    bool unknown_08;
    GameString unknown_0c;
};

void ActorSetHijackable::finalize()
{
}

void ActorSetHijackable::read(IStreamBase* stream)
{
    unsigned int unknown_0cLength;

    readValueInline(stream, type);
    readFlag(stream, unknown_08);
    readString(stream, unknown_0c, unknown_0cLength);
}

class ActorSetInTurret : public ScriptCommandPure {
public:
    virtual void finalize();
    virtual void read(IStreamBase* stream);

    GameString unknown_08;
    GameString unknown_0c;
};

void ActorSetInTurret::finalize()
{
}

void ActorSetInTurret::read(IStreamBase* stream)
{
    unsigned int unknown_08Length;
    unsigned int unknown_0cLength;

    readValueInline(stream, type);
    readString(stream, unknown_08, unknown_08Length);
    readString(stream, unknown_0c, unknown_0cLength);
}

class ActorSetMinimumRange : public ScriptCommandPure {
public:
    virtual void finalize();
    virtual void read(IStreamBase* stream);

    int unknown_08;
    GameString unknown_0c;
};

void ActorSetMinimumRange::finalize()
{
}

void ActorSetMinimumRange::read(IStreamBase* stream)
{
    unsigned int unknown_0cLength;

    readValueInline(stream, type);
    readValue(stream, unknown_08);
    readString(stream, unknown_0c, unknown_0cLength);
}

class ActorSetMood : public ScriptCommandPure {
public:
    virtual void finalize();
    virtual void read(IStreamBase* stream);

    int animationSet;
    GameString actorName;
};

void ActorSetMood::finalize()
{
}

void ActorSetMood::read(IStreamBase* stream)
{
    unsigned int actorNameLength;

    readValue(stream, type);
    readValue(stream, animationSet);
    readString(stream, actorName, actorNameLength);
}

class ActorSetMoveAnimation : public ScriptCommandPure {
public:
    virtual void finalize();
    virtual void read(IStreamBase* stream);

    bool unknown_08;
    int unknown_0c;
    GameString unknown_10;
};

void ActorSetMoveAnimation::finalize()
{
}

void ActorSetMoveAnimation::read(IStreamBase* stream)
{
    unsigned int unknown_10Length;

    readValue(stream, type);
    readFlag(stream, unknown_08);
    readValueInline(stream, unknown_0c);
    readString(stream, unknown_10, unknown_10Length);
}

class ActorSetPath : public ScriptCommandPure {
public:
    virtual void finalize();
    virtual void read(IStreamBase* stream);

    bool unknown_08;
    bool unknown_09;
    GameString unknown_0c;
    bool unknown_10;
    GameString unknown_14;
    int unknown_18;
};

void ActorSetPath::finalize()
{
}

void ActorSetPath::read(IStreamBase* stream)
{
    unsigned int unknown_0cLength;
    unsigned int unknown_14Length;

    readValueInline(stream, type);
    readFlag(stream, unknown_08);
    readFlag(stream, unknown_09);
    readString(stream, unknown_0c, unknown_0cLength);
    readFlag(stream, unknown_10);
    readString(stream, unknown_14, unknown_14Length);
    readValue(stream, unknown_18);
}

class ActorSetPathDestination : public ScriptCommandPure {
public:
    virtual void finalize();
    virtual void read(IStreamBase* stream);

    bool unknown_08;
};

void ActorSetPathDestination::finalize()
{
}

void ActorSetPathDestination::read(IStreamBase* stream)
{
    readValueInline(stream, type);
    readFlag(stream, unknown_08);
}

class ActorSetScriptedBehavior : public ScriptCommandPure {
public:
    virtual void finalize();
    virtual void read(IStreamBase* stream);

    bool unknown_08;
    int unknown_0c;
    GameString unknown_10;
    bool unknown_14;
};

void ActorSetScriptedBehavior::finalize()
{
}

void ActorSetScriptedBehavior::read(IStreamBase* stream)
{
    unsigned int unknown_10Length;

    readValueInline(stream, type);
    readFlag(stream, unknown_08);
    readValue(stream, unknown_0c);
    readString(stream, unknown_10, unknown_10Length);
    readFlag(stream, unknown_14);
}

class ActorSetThrowable : public ScriptCommandPure {
public:
    virtual void finalize();
    virtual void read(IStreamBase* stream);

    GameString unknown_08;
    bool unknown_0c;
};

void ActorSetThrowable::finalize()
{
}

void ActorSetThrowable::read(IStreamBase* stream)
{
    unsigned int unknown_08Length;

    readValueInline(stream, type);
    readString(stream, unknown_08, unknown_08Length);
    readFlag(stream, unknown_0c);
}

class ActorSetWeapon : public ScriptCommandPure {
public:
    virtual void finalize();
    virtual void read(IStreamBase* stream);

    int unknown8;
    GameString actorName;
    int weapon;
};

void ActorSetWeapon::finalize()
{
}

void ActorSetWeapon::read(IStreamBase* stream)
{
    unsigned int actorNameLength;

    readValueInline(stream, type);
    readValue(stream, unknown8);
    readString(stream, actorName, actorNameLength);
    readValue(stream, weapon);
}

class ActorShoot : public ScriptCommandPure {
public:
    virtual void finalize();
    virtual void read(IStreamBase* stream);

    GameString actorName;
};

void ActorShoot::finalize()
{
}

void ActorShoot::read(IStreamBase* stream)
{
    unsigned int actorNameLength;

    readValueInline(stream, type);
    readString(stream, actorName, actorNameLength);
}

class ActorShutdown : public ScriptCommandPure {
public:
    virtual void finalize();
    virtual void read(IStreamBase* stream);

    GameString actorName;
};

void ActorShutdown::finalize()
{
}

void ActorShutdown::read(IStreamBase* stream)
{
    unsigned int actorNameLength;

    readValue(stream, type);
    readString(stream, actorName, actorNameLength);
}

class ActorSneakFrom : public ScriptCommandPure {
public:
    virtual void finalize();
    virtual void read(IStreamBase* stream);

    bool unknown_08;
    bool unknown_09;
    GameString unknown_0c;
};

void ActorSneakFrom::finalize()
{
}

void ActorSneakFrom::read(IStreamBase* stream)
{
    unsigned int unknown_0cLength;

    readValueInline(stream, type);
    readFlag(stream, unknown_08);
    readFlag(stream, unknown_09);
    readString(stream, unknown_0c, unknown_0cLength);
}

class ActorSpyTarget : public ScriptCommandPure {
public:
    virtual void finalize();
    virtual void read(IStreamBase* stream);

    int minimum;
    int maximum;
    GameString targetName;
};

void ActorSpyTarget::finalize()
{
}

void ActorSpyTarget::read(IStreamBase* stream)
{
    unsigned int targetNameLength;

    readValueInline(stream, type);
    readValue(stream, minimum);
    readValue(stream, maximum);
    readString(stream, targetName, targetNameLength);
}

class ActorStartClimb : public ScriptCommandPure {
public:
    virtual void finalize();
    virtual void read(IStreamBase* stream);

    GameString actorName;
};

void ActorStartClimb::finalize()
{
}

void ActorStartClimb::read(IStreamBase* stream)
{
    unsigned int actorNameLength;

    readValue(stream, type);
    readString(stream, actorName, actorNameLength);
}

class ActorStartDriving : public ScriptCommandPure {
public:
    virtual void finalize();
    virtual void read(IStreamBase* stream);
};

void ActorStartDriving::finalize()
{
}

void ActorStartDriving::read(IStreamBase* stream)
{
    readValue(stream, type);
}

class ActorStartHurdle : public ScriptCommandPure {
public:
    virtual void finalize();
    virtual void read(IStreamBase* stream);

    GameString actorName;
};

void ActorStartHurdle::finalize()
{
}

void ActorStartHurdle::read(IStreamBase* stream)
{
    unsigned int actorNameLength;

    readValue(stream, type);
    readString(stream, actorName, actorNameLength);
}

class ActorStayWithin : public ScriptCommandPure {
public:
    virtual void finalize();
    virtual void read(IStreamBase* stream);

    int unknown_08;
    int unknown_0c;
    bool unknown_10;
    int unknown_14;
    int unknown_18;
    GameString unknown_1c;
};

void ActorStayWithin::finalize()
{
}

void ActorStayWithin::read(IStreamBase* stream)
{
    unsigned int unknown_1cLength;

    readValueInline(stream, type);
    readValue(stream, unknown_08);
    readValue(stream, unknown_0c);
    readFlag(stream, unknown_10);
    readValue(stream, unknown_14);
    readValue(stream, unknown_18);
    readString(stream, unknown_1c, unknown_1cLength);
}

class ActorSteerTowardDeepWater : public ScriptCommandPure {
public:
    virtual void finalize();
    virtual void read(IStreamBase* stream);

    GameString actorName;
};

void ActorSteerTowardDeepWater::finalize()
{
}

void ActorSteerTowardDeepWater::read(IStreamBase* stream)
{
    unsigned int actorNameLength;

    readValueInline(stream, type);
    readString(stream, actorName, actorNameLength);
}

class ActorStop : public ScriptCommandPure {
public:
    virtual void finalize();
    virtual void read(IStreamBase* stream);

    GameString actorName;
};

void ActorStop::finalize()
{
}

void ActorStop::read(IStreamBase* stream)
{
    unsigned int actorNameLength;

    readValueInline(stream, type);
    readString(stream, actorName, actorNameLength);
}

class ActorStopDriving : public ScriptCommandPure {
public:
    virtual void finalize();
    virtual void read(IStreamBase* stream);
};

void ActorStopDriving::finalize()
{
}

void ActorStopDriving::read(IStreamBase* stream)
{
    readValue(stream, type);
}

class ActorStopForObject : public ScriptCommandPure {
public:
    virtual void finalize();
    virtual void read(IStreamBase* stream);

    GameString actorName;
};

void ActorStopForObject::finalize()
{
}

void ActorStopForObject::read(IStreamBase* stream)
{
    unsigned int actorNameLength;

    readValueInline(stream, type);
    readString(stream, actorName, actorNameLength);
}

class ActorStopShooting : public ScriptCommandPure {
public:
    virtual void finalize();
    virtual void read(IStreamBase* stream);

    GameString actorName;
};

void ActorStopShooting::finalize()
{
}

void ActorStopShooting::read(IStreamBase* stream)
{
    unsigned int actorNameLength;

    readValueInline(stream, type);
    readString(stream, actorName, actorNameLength);
}

class ActorStunned : public ScriptCommandPure {
public:
    virtual void finalize();
    virtual void read(IStreamBase* stream);

    GameString actorName;
};

void ActorStunned::finalize()
{
}

void ActorStunned::read(IStreamBase* stream)
{
    unsigned int actorNameLength;

    readValueInline(stream, type);
    readString(stream, actorName, actorNameLength);
}

class ActorTakeCover : public ScriptCommandPure {
public:
    virtual void finalize();
    virtual void read(IStreamBase* stream);

    bool unknown_08;
};

void ActorTakeCover::finalize()
{
}

void ActorTakeCover::read(IStreamBase* stream)
{
    readValue(stream, type);
    readFlag(stream, unknown_08);
}

class ActorTurnToward : public ScriptCommandPure {
public:
    virtual void finalize();
    virtual void read(IStreamBase* stream);

    int unknown_08;
};

void ActorTurnToward::finalize()
{
}

void ActorTurnToward::read(IStreamBase* stream)
{
    readValue(stream, type);
    readValue(stream, unknown_08);
}

class ActorUnequipWeapon : public ScriptCommandPure {
public:
    virtual void finalize();
    virtual void read(IStreamBase* stream);

    GameString actorName;
};

void ActorUnequipWeapon::finalize()
{
}

void ActorUnequipWeapon::read(IStreamBase* stream)
{
    unsigned int actorNameLength;

    readValueInline(stream, type);
    readString(stream, actorName, actorNameLength);
}

class ActorUpdateHurdle : public ScriptCommandPure {
public:
    virtual void finalize();
    virtual void read(IStreamBase* stream);

    GameString actorName;
};

void ActorUpdateHurdle::finalize()
{
}

void ActorUpdateHurdle::read(IStreamBase* stream)
{
    unsigned int actorNameLength;

    readValueInline(stream, type);
    readString(stream, actorName, actorNameLength);
}

class ActorWaitAndSet : public ScriptCommandPure {
public:
    virtual void finalize();
    virtual void read(IStreamBase* stream);

    int property;
    GameString actorName;
    int value;
    int delay;
};

void ActorWaitAndSet::finalize()
{
}

void ActorWaitAndSet::read(IStreamBase* stream)
{
    unsigned int actorNameLength;

    readValueInline(stream, type);
    readValue(stream, property);
    readString(stream, actorName, actorNameLength);
    readValue(stream, value);
    readValue(stream, delay);
}

class ActorWaitCurrentAnimAndSet : public ScriptCommandPure {
public:
    virtual void finalize();
    virtual void read(IStreamBase* stream);

    int property;
    bool subAnimation;
    GameString actorName;
    int value;
};

void ActorWaitCurrentAnimAndSet::finalize()
{
}

void ActorWaitCurrentAnimAndSet::read(IStreamBase* stream)
{
    unsigned int actorNameLength;

    readValue(stream, type);
    readValue(stream, property);
    readFlag(stream, subAnimation);
    readString(stream, actorName, actorNameLength);
    readValue(stream, value);
}

class ActorWaitGetIn : public ScriptCommandPure {
public:
    virtual void finalize();
    virtual void read(IStreamBase* stream);

    GameString actorName;
    GameString vehicleName;
};

void ActorWaitGetIn::finalize()
{
}

void ActorWaitGetIn::read(IStreamBase* stream)
{
    unsigned int actorNameLength;
    unsigned int vehicleNameLength;

    readValue(stream, type);
    readString(stream, actorName, actorNameLength);
    readString(stream, vehicleName, vehicleNameLength);
}

class ActorWaitGetOut : public ScriptCommandPure {
public:
    virtual void finalize();
    virtual void read(IStreamBase* stream);

    GameString actorName;
};

void ActorWaitGetOut::finalize()
{
}

void ActorWaitGetOut::read(IStreamBase* stream)
{
    unsigned int actorNameLength;

    readValueInline(stream, type);
    readString(stream, actorName, actorNameLength);
}

class ActorWaitStop : public ScriptCommandPure {
public:
    virtual void finalize();
    virtual void read(IStreamBase* stream);

    GameString actorName;
};

void ActorWaitStop::finalize()
{
}

void ActorWaitStop::read(IStreamBase* stream)
{
    unsigned int actorNameLength;

    readValueInline(stream, type);
    readString(stream, actorName, actorNameLength);
}

class ActorWalk : public ScriptCommandPure {
public:
    virtual void finalize();
    virtual void read(IStreamBase* stream);

    GameString unknown_08;
};

void ActorWalk::finalize()
{
}

void ActorWalk::read(IStreamBase* stream)
{
    unsigned int unknown_08Length;

    readValueInline(stream, type);
    readString(stream, unknown_08, unknown_08Length);
}

class ActorWalkTo : public ScriptCommandPure {
public:
    virtual void finalize();
    virtual void read(IStreamBase* stream);

    GameString targetName;
    GameString actorName;
};

void ActorWalkTo::finalize()
{
}

void ActorWalkTo::read(IStreamBase* stream)
{
    unsigned int targetNameLength;
    unsigned int actorNameLength;

    readValueInline(stream, type);
    readString(stream, targetName, targetNameLength);
    readString(stream, actorName, actorNameLength);
}

class BehaviorDebug : public ScriptCommandPure {
public:
    virtual void finalize();
    virtual void read(IStreamBase* stream);

    GameString unknown_08;
    int unknown_0c;
};

void BehaviorDebug::finalize()
{
}

void BehaviorDebug::read(IStreamBase* stream)
{
    unsigned int unknown_08Length;

    readValueInline(stream, type);
    readString(stream, unknown_08, unknown_08Length);
    readValue(stream, unknown_0c);
}

class BehaviorMonitorAnimationForExit : public ScriptCommandPure {
public:
    virtual void finalize();
    virtual void read(IStreamBase* stream);

    int unknown_08;
    GameString unknown_0c;
    bool unknown_10;
};

void BehaviorMonitorAnimationForExit::finalize()
{
}

void BehaviorMonitorAnimationForExit::read(IStreamBase* stream)
{
    unsigned int unknown_0cLength;

    readValue(stream, type);
    readValue(stream, unknown_08);
    readString(stream, unknown_0c, unknown_0cLength);
    readFlag(stream, unknown_10);
}

class BehaviorUpdateTriggers : public ScriptCommandPure {
public:
    virtual void finalize();
    virtual void read(IStreamBase* stream);

    int unknown_08;
};

void BehaviorUpdateTriggers::finalize()
{
}

void BehaviorUpdateTriggers::read(IStreamBase* stream)
{
    readValueInline(stream, type);
    readValue(stream, unknown_08);
}

class Ber : public ScriptCommandPure {
public:
    virtual void finalize();
    virtual void read(IStreamBase* stream);
};

void Ber::finalize()
{
}

void Ber::read(IStreamBase* stream)
{
    readValue(stream, type);
}

class CamDefault : public ScriptCommandPure {
public:
    virtual void finalize();
    virtual void read(IStreamBase* stream);

    int blendTime;
};

void CamDefault::finalize()
{
}

void CamDefault::read(IStreamBase* stream)
{
    readValueInline(stream, type);
    readValue(stream, blendTime);
}

class CamSet : public ScriptCommandPure {
public:
    virtual void finalize();
    virtual void read(IStreamBase* stream);

    GameString unknown_08;
    bool unknown_0c;
    GameString unknown_10;
    int unknown_14;
};

void CamSet::finalize()
{
}

void CamSet::read(IStreamBase* stream)
{
    unsigned int unknown_08Length;
    unsigned int unknown_10Length;

    readValueInline(stream, type);
    readString(stream, unknown_08, unknown_08Length);
    readFlag(stream, unknown_0c);
    readString(stream, unknown_10, unknown_10Length);
    readValue(stream, unknown_14);
}

class CamToggleSniperScope : public ScriptCommandPure {
public:
    virtual void finalize();
    virtual void read(IStreamBase* stream);

    bool enable;
};

void CamToggleSniperScope::finalize()
{
}

void CamToggleSniperScope::read(IStreamBase* stream)
{
    readValueInline(stream, type);
    readFlag(stream, enable);
}

class CineEnd : public ScriptCommandPure {
public:
    virtual void finalize();
    virtual void read(IStreamBase* stream);

    int unknown_08;
};

void CineEnd::finalize()
{
}

void CineEnd::read(IStreamBase* stream)
{
    readValueInline(stream, type);
    readValue(stream, unknown_08);
}

class CineExplosion : public ScriptCommandPure {
public:
    virtual void finalize();
    virtual void read(IStreamBase* stream);

    GameString objectName;
};

void CineExplosion::finalize()
{
}

void CineExplosion::read(IStreamBase* stream)
{
    unsigned int objectNameLength;

    readValueInline(stream, type);
    readString(stream, objectName, objectNameLength);
}

class CineFadeIn : public ScriptCommandPure {
public:
    virtual void finalize();
    virtual void read(IStreamBase* stream);

    int duration;
};

void CineFadeIn::finalize()
{
}

void CineFadeIn::read(IStreamBase* stream)
{
    readValueInline(stream, type);
    readValue(stream, duration);
}

class CineFadeOut : public ScriptCommandPure {
public:
    virtual void finalize();
    virtual void read(IStreamBase* stream);

    int duration;
};

void CineFadeOut::finalize()
{
}

void CineFadeOut::read(IStreamBase* stream)
{
    readValueInline(stream, type);
    readValue(stream, duration);
}

class CinePlay : public ScriptCommandPure {
public:
    virtual void finalize();
    virtual void read(IStreamBase* stream);

    GameString unknown_08;
    GameString unknown_0c;
    GameString unknown_10;
};

void CinePlay::finalize()
{
}

void CinePlay::read(IStreamBase* stream)
{
    unsigned int unknown_08Length;
    unsigned int unknown_0cLength;
    unsigned int unknown_10Length;

    readValueInline(stream, type);
    readString(stream, unknown_08, unknown_08Length);
    readString(stream, unknown_0c, unknown_0cLength);
    readString(stream, unknown_10, unknown_10Length);
}

class CineStart : public ScriptCommandPure {
public:
    virtual void finalize();
    virtual void read(IStreamBase* stream);

    bool useSnipingTransition;
};

void CineStart::finalize()
{
}

void CineStart::read(IStreamBase* stream)
{
    readValueInline(stream, type);
    readFlag(stream, useSnipingTransition);
}

class CineStop : public ScriptCommandPure {
public:
    virtual void finalize();
    virtual void read(IStreamBase* stream);
};

void CineStop::finalize()
{
}

void CineStop::read(IStreamBase* stream)
{
    readValue(stream, type);
}

class ControlsSetLock : public ScriptCommandPure {
public:
    virtual void finalize();
    virtual void read(IStreamBase* stream);

    bool locked;
};

void ControlsSetLock::finalize()
{
}

void ControlsSetLock::read(IStreamBase* stream)
{
    readValueInline(stream, type);
    readFlag(stream, locked);
}

class Dialog : public ScriptCommandPure {
public:
    virtual void finalize();
    virtual void read(IStreamBase* stream);

    int unknown_08;
    int unknown_0c;
    GameString unknown_10;
    GameString unknown_14;
    int unknown_18;
    int unknown_1c;
    int unknown_20;
    int unknown_24;
};

void Dialog::finalize()
{
}

void Dialog::read(IStreamBase* stream)
{
    unsigned int unknown_10Length;
    unsigned int unknown_14Length;

    readValueInline(stream, type);
    readValue(stream, unknown_08);
    readValue(stream, unknown_0c);
    readString(stream, unknown_10, unknown_10Length);
    readString(stream, unknown_14, unknown_14Length);
    readValue(stream, unknown_18);
    readValue(stream, unknown_1c);
    readValue(stream, unknown_20);
    readValue(stream, unknown_24);
}

class FactionStatus : public ScriptCommandPure {
public:
    virtual void finalize();
    virtual void read(IStreamBase* stream);

    bool status;
    int faction;
};

void FactionStatus::finalize()
{
}

void FactionStatus::read(IStreamBase* stream)
{
    readValueInline(stream, type);
    readFlag(stream, status);
    readValue(stream, faction);
}

class GameSave : public ScriptCommandPure {
public:
    virtual void finalize();
    virtual void read(IStreamBase* stream);
};

void GameSave::finalize()
{
}

void GameSave::read(IStreamBase* stream)
{
    readValue(stream, type);
}

class GhettoBlasterLockTune : public ScriptCommandPure {
public:
    virtual void finalize();
    virtual void read(IStreamBase* stream);

    GameString unknown_08;
    GameString unknown_0c;
};

void GhettoBlasterLockTune::finalize()
{
}

void GhettoBlasterLockTune::read(IStreamBase* stream)
{
    unsigned int unknown_08Length;
    unsigned int unknown_0cLength;

    readValue(stream, type);
    readString(stream, unknown_08, unknown_08Length);
    readString(stream, unknown_0c, unknown_0cLength);
}

class GhettoBlasterUnlockTune : public ScriptCommandPure {
public:
    virtual void finalize();
    virtual void read(IStreamBase* stream);

    GameString unknown_08;
};

void GhettoBlasterUnlockTune::finalize()
{
}

void GhettoBlasterUnlockTune::read(IStreamBase* stream)
{
    unsigned int unknown_08Length;

    readValueInline(stream, type);
    readString(stream, unknown_08, unknown_08Length);
}

class HudHighlight : public ScriptCommandPure {
public:
    virtual void finalize();
    virtual void read(IStreamBase* stream);

    int element;
};

void HudHighlight::finalize()
{
}

void HudHighlight::read(IStreamBase* stream)
{
    readValueInline(stream, type);
    readValue(stream, element);
}

class IngameTextSet : public ScriptCommandPure {
public:
    virtual void finalize();
    virtual void read(IStreamBase* stream);

    int unknown_08;
};

void IngameTextSet::finalize()
{
}

void IngameTextSet::read(IStreamBase* stream)
{
    readValueInline(stream, type);
    readValue(stream, unknown_08);
}

class IngameTextSetVar : public ScriptCommandPure {
public:
    virtual void finalize();
    virtual void read(IStreamBase* stream);

    int unknown_08;
    int unknown_0c;
};

void IngameTextSetVar::finalize()
{
}

void IngameTextSetVar::read(IStreamBase* stream)
{
    readValueInline(stream, type);
    readValue(stream, unknown_08);
    readValue(stream, unknown_0c);
}

class ItemPlace : public ScriptCommandPure {
public:
    virtual void finalize();
    virtual void read(IStreamBase* stream);

    GameString unknown_08;
    int unknown_0c;
};

void ItemPlace::finalize()
{
}

void ItemPlace::read(IStreamBase* stream)
{
    unsigned int unknown_08Length;

    readValueInline(stream, type);
    readString(stream, unknown_08, unknown_08Length);
    readValue(stream, unknown_0c);
}

class ItemRemoveAll : public ScriptCommandPure {
public:
    virtual void finalize();
    virtual void read(IStreamBase* stream);
};

void ItemRemoveAll::finalize()
{
}

void ItemRemoveAll::read(IStreamBase* stream)
{
    readValue(stream, type);
}

class MissionChapterEndAchievement : public ScriptCommandPure {
public:
    virtual void finalize();
    virtual void read(IStreamBase* stream);

    int chapterID;
};

void MissionChapterEndAchievement::finalize()
{
}

void MissionChapterEndAchievement::read(IStreamBase* stream)
{
    readValueInline(stream, type);
    readValue(stream, chapterID);
}

class MissionObjective : public ScriptCommandPure {
public:
    virtual void finalize();
    virtual void read(IStreamBase* stream);

    int objective;
};

void MissionObjective::finalize()
{
}

void MissionObjective::read(IStreamBase* stream)
{
    readValueInline(stream, type);
    readValue(stream, objective);
}

class MissionReward : public ScriptCommandPure {
public:
    virtual void finalize();
    virtual void read(IStreamBase* stream);

    int unknown_08;
    int unknown_0c;
    GameString unknown_10;
};

void MissionReward::finalize()
{
}

void MissionReward::read(IStreamBase* stream)
{
    unsigned int unknown_10Length;

    readValueInline(stream, type);
    readValue(stream, unknown_08);
    readValue(stream, unknown_0c);
    readString(stream, unknown_10, unknown_10Length);
}

class MissionStart : public ScriptCommandPure {
public:
    virtual void finalize();
    virtual void read(IStreamBase* stream);

    int unknown_08;
    bool unknown_0c;
    bool unknown_0d;
};

void MissionStart::finalize()
{
}

void MissionStart::read(IStreamBase* stream)
{
    readValueInline(stream, type);
    readValue(stream, unknown_08);
    readFlag(stream, unknown_0c);
    readFlag(stream, unknown_0d);
}

class MissionStop : public ScriptCommandPure {
public:
    virtual void finalize();
    virtual void read(IStreamBase* stream);

    bool unknown_08;
};

void MissionStop::finalize()
{
}

void MissionStop::read(IStreamBase* stream)
{
    readValue(stream, type);
    readFlag(stream, unknown_08);
}

class MissionStoreID : public ScriptCommandPure {
public:
    virtual void finalize();
    virtual void read(IStreamBase* stream);

    int missionID;
};

void MissionStoreID::finalize()
{
}

void MissionStoreID::read(IStreamBase* stream)
{
    readValue(stream, type);
    readValue(stream, missionID);
}

class ObjectAlias : public ScriptCommandPure {
public:
    virtual void finalize();
    virtual void read(IStreamBase* stream);

    GameString unknown_08;
    GameString unknown_0c;
};

void ObjectAlias::finalize()
{
}

void ObjectAlias::read(IStreamBase* stream)
{
    unsigned int unknown_08Length;
    unsigned int unknown_0cLength;

    readValue(stream, type);
    readString(stream, unknown_08, unknown_08Length);
    readString(stream, unknown_0c, unknown_0cLength);
}

class ObjectApplyDamage : public ScriptCommandPure {
public:
    virtual void finalize();
    virtual void read(IStreamBase* stream);

    int amount;
    int damageType;
    GameString objectName;
};

void ObjectApplyDamage::finalize()
{
}

void ObjectApplyDamage::read(IStreamBase* stream)
{
    unsigned int objectNameLength;

    readValueInline(stream, type);
    readValue(stream, amount);
    readValue(stream, damageType);
    readString(stream, objectName, objectNameLength);
}

class ObjectAssign : public ScriptCommandPure {
public:
    virtual void finalize();
    virtual void read(IStreamBase* stream);

    int unknown_08;
    int unknown_0c;
};

void ObjectAssign::finalize()
{
}

void ObjectAssign::read(IStreamBase* stream)
{
    readValue(stream, type);
    readValue(stream, unknown_08);
    readValue(stream, unknown_0c);
}

class ObjectCatchUp : public ScriptCommandPure {
public:
    virtual void finalize();
    virtual void read(IStreamBase* stream);

    int unknown_08;
    int unknown_0c;
    int unknown_10;
    GameString unknown_14;
    GameString unknown_18;
};

void ObjectCatchUp::finalize()
{
}

void ObjectCatchUp::read(IStreamBase* stream)
{
    unsigned int unknown_14Length;
    unsigned int unknown_18Length;

    readValueInline(stream, type);
    readValue(stream, unknown_08);
    readValue(stream, unknown_0c);
    readValue(stream, unknown_10);
    readString(stream, unknown_14, unknown_14Length);
    readString(stream, unknown_18, unknown_18Length);
}

class ObjectDisable : public ScriptCommandPure {
public:
    virtual void finalize();
    virtual void read(IStreamBase* stream);

    GameString objectName;
};

void ObjectDisable::finalize()
{
}

void ObjectDisable::read(IStreamBase* stream)
{
    unsigned int objectNameLength;

    readValue(stream, type);
    readString(stream, objectName, objectNameLength);
}

class ObjectDisableCollisions : public ScriptCommandPure {
public:
    virtual void finalize();
    virtual void read(IStreamBase* stream);

    GameString objectName;
};

void ObjectDisableCollisions::finalize()
{
}

void ObjectDisableCollisions::read(IStreamBase* stream)
{
    unsigned int objectNameLength;

    readValueInline(stream, type);
    readString(stream, objectName, objectNameLength);
}

class ObjectEnable : public ScriptCommandPure {
public:
    virtual void finalize();
    virtual void read(IStreamBase* stream);

    GameString unknown_08;
    GameString unknown_0c;
    GameString unknown_10;
    bool unknown_14;
    bool unknown_15;
};

void ObjectEnable::finalize()
{
}

void ObjectEnable::read(IStreamBase* stream)
{
    unsigned int unknown_08Length;
    unsigned int unknown_0cLength;
    unsigned int unknown_10Length;

    readValueInline(stream, type);
    readString(stream, unknown_08, unknown_08Length);
    readString(stream, unknown_0c, unknown_0cLength);
    readString(stream, unknown_10, unknown_10Length);
    readFlag(stream, unknown_14);
    readFlag(stream, unknown_15);
}

class ObjectEnableCollisions : public ScriptCommandPure {
public:
    virtual void finalize();
    virtual void read(IStreamBase* stream);

    GameString objectName;
};

void ObjectEnableCollisions::finalize()
{
}

void ObjectEnableCollisions::read(IStreamBase* stream)
{
    unsigned int objectNameLength;

    readValueInline(stream, type);
    readString(stream, objectName, objectNameLength);
}

class ObjectFindClosestByName : public ScriptCommandPure {
public:
    virtual void finalize();
    virtual void read(IStreamBase* stream);

    GameString unknown_08;
    GameString unknown_0c;
    GameString unknown_10;
};

void ObjectFindClosestByName::finalize()
{
}

void ObjectFindClosestByName::read(IStreamBase* stream)
{
    unsigned int unknown_08Length;
    unsigned int unknown_0cLength;
    unsigned int unknown_10Length;

    readValue(stream, type);
    readString(stream, unknown_08, unknown_08Length);
    readString(stream, unknown_0c, unknown_0cLength);
    readString(stream, unknown_10, unknown_10Length);
}

class ObjectFindClosestCheckpoint : public ScriptCommandPure {
public:
    virtual void finalize();
    virtual void read(IStreamBase* stream);

    GameString unknown_08;
    GameString unknown_0c;
    GameString unknown_10;
};

void ObjectFindClosestCheckpoint::finalize()
{
}

void ObjectFindClosestCheckpoint::read(IStreamBase* stream)
{
    unsigned int unknown_08Length;
    unsigned int unknown_0cLength;
    unsigned int unknown_10Length;

    readValue(stream, type);
    readString(stream, unknown_08, unknown_08Length);
    readString(stream, unknown_0c, unknown_0cLength);
    readString(stream, unknown_10, unknown_10Length);
}

class ObjectFindRandom : public ScriptCommandPure {
public:
    virtual void finalize();
    virtual void read(IStreamBase* stream);

    GameString unknown_08;
    int unknown_0c;
    GameString unknown_10;
    int unknown_14;
};

void ObjectFindRandom::finalize()
{
}

void ObjectFindRandom::read(IStreamBase* stream)
{
    unsigned int unknown_08Length;
    unsigned int unknown_10Length;

    readValueInline(stream, type);
    readString(stream, unknown_08, unknown_08Length);
    readValue(stream, unknown_0c);
    readString(stream, unknown_10, unknown_10Length);
    readValue(stream, unknown_14);
}

class ObjectGiveHealth : public ScriptCommandPure {
public:
    virtual void finalize();
    virtual void read(IStreamBase* stream);

    bool unknown_08;
    int unknown_0c;
    GameString unknown_10;
};

void ObjectGiveHealth::finalize()
{
}

void ObjectGiveHealth::read(IStreamBase* stream)
{
    unsigned int unknown_10Length;

    readValueInline(stream, type);
    readFlag(stream, unknown_08);
    readValue(stream, unknown_0c);
    readString(stream, unknown_10, unknown_10Length);
}

class ObjectHighlight : public ScriptCommandPure {
public:
    virtual void finalize();
    virtual void read(IStreamBase* stream);

    int unknown_08;
    GameString unknown_0c;
};

void ObjectHighlight::finalize()
{
}

void ObjectHighlight::read(IStreamBase* stream)
{
    unsigned int unknown_0cLength;

    readValueInline(stream, type);
    readValue(stream, unknown_08);
    readString(stream, unknown_0c, unknown_0cLength);
}

class ObjectMoveTo : public ScriptCommandPure {
public:
    virtual void finalize();
    virtual void read(IStreamBase* stream);

    GameString targetName;
    GameString objectName;
};

void ObjectMoveTo::finalize()
{
}

void ObjectMoveTo::read(IStreamBase* stream)
{
    unsigned int targetNameLength;
    unsigned int objectNameLength;

    readValueInline(stream, type);
    readString(stream, targetName, targetNameLength);
    readString(stream, objectName, objectNameLength);
}

class ObjectPlayParticleFX : public ScriptCommandPure {
public:
    virtual void finalize();
    virtual void read(IStreamBase* stream);

    int unknown_08;
    GameString unknown_0c;
};

void ObjectPlayParticleFX::finalize()
{
}

void ObjectPlayParticleFX::read(IStreamBase* stream)
{
    unsigned int unknown_0cLength;

    readValueInline(stream, type);
    readValue(stream, unknown_08);
    readString(stream, unknown_0c, unknown_0cLength);
}

class ObjectPlayProjectileExplosionSound : public ScriptCommandPure {
public:
    virtual void finalize();
    virtual void read(IStreamBase* stream);

    GameString unknown_08;
};

void ObjectPlayProjectileExplosionSound::finalize()
{
}

void ObjectPlayProjectileExplosionSound::read(IStreamBase* stream)
{
    unsigned int unknown_08Length;

    readValueInline(stream, type);
    readString(stream, unknown_08, unknown_08Length);
}

class ObjectPlaySFX : public ScriptCommandPure {
public:
    virtual void finalize();
    virtual void read(IStreamBase* stream);

    int sound;
    GameString objectName;
};

void ObjectPlaySFX::finalize()
{
}

void ObjectPlaySFX::read(IStreamBase* stream)
{
    unsigned int objectNameLength;

    readValueInline(stream, type);
    readValue(stream, sound);
    readString(stream, objectName, objectNameLength);
}

class ObjectPlaySFXWithWeaponCondition : public ScriptCommandPure {
public:
    virtual void finalize();
    virtual void read(IStreamBase* stream);

    bool unknown_08;
    int unknown_0c;
    int unknown_10;
    GameString unknown_14;
    int unknown_18;
};

void ObjectPlaySFXWithWeaponCondition::finalize()
{
}

void ObjectPlaySFXWithWeaponCondition::read(IStreamBase* stream)
{
    unsigned int unknown_14Length;

    readValue(stream, type);
    readFlag(stream, unknown_08);
    readValue(stream, unknown_0c);
    readValue(stream, unknown_10);
    readString(stream, unknown_14, unknown_14Length);
    readValue(stream, unknown_18);
}

class ObjectPlayVFX : public ScriptCommandPure {
public:
    virtual void finalize();
    virtual void read(IStreamBase* stream);

    int effect;
    GameString objectName;
};

void ObjectPlayVFX::finalize()
{
}

void ObjectPlayVFX::read(IStreamBase* stream)
{
    unsigned int objectNameLength;

    readValueInline(stream, type);
    readValue(stream, effect);
    readString(stream, objectName, objectNameLength);
}

class ObjectRelease : public ScriptCommandPure {
public:
    virtual void finalize();
    virtual void read(IStreamBase* stream);

    GameString objectName;
};

void ObjectRelease::finalize()
{
}

void ObjectRelease::read(IStreamBase* stream)
{
    unsigned int objectNameLength;

    readValueInline(stream, type);
    readString(stream, objectName, objectNameLength);
}

class ObjectReleaseWhenDead : public ScriptCommandPure {
public:
    virtual void finalize();
    virtual void read(IStreamBase* stream);

    GameString unknown_08;
};

void ObjectReleaseWhenDead::finalize()
{
}

void ObjectReleaseWhenDead::read(IStreamBase* stream)
{
    unsigned int unknown_08Length;

    readValueInline(stream, type);
    readString(stream, unknown_08, unknown_08Length);
}

class ObjectRemoveAlias : public ScriptCommandPure {
public:
    virtual void finalize();
    virtual void read(IStreamBase* stream);

    GameString unknown_08;
};

void ObjectRemoveAlias::finalize()
{
}

void ObjectRemoveAlias::read(IStreamBase* stream)
{
    unsigned int unknown_08Length;

    readValue(stream, type);
    readString(stream, unknown_08, unknown_08Length);
}

class ObjectSetBehavior : public ScriptCommandPure {
public:
    virtual void finalize();
    virtual void read(IStreamBase* stream);

    int behavior;
    GameString objectName;
};

void ObjectSetBehavior::finalize()
{
}

void ObjectSetBehavior::read(IStreamBase* stream)
{
    unsigned int objectNameLength;

    readValue(stream, type);
    readValue(stream, behavior);
    readString(stream, objectName, objectNameLength);
}

class ObjectSetImmobilized : public ScriptCommandPure {
public:
    virtual void finalize();
    virtual void read(IStreamBase* stream);

    bool unknown_08;
    GameString unknown_0c;
};

void ObjectSetImmobilized::finalize()
{
}

void ObjectSetImmobilized::read(IStreamBase* stream)
{
    unsigned int unknown_0cLength;

    readValueInline(stream, type);
    readFlag(stream, unknown_08);
    readString(stream, unknown_0c, unknown_0cLength);
}

class ObjectSetIndestructible : public ScriptCommandPure {
public:
    virtual void finalize();
    virtual void read(IStreamBase* stream);

    bool unknown_08;
    GameString unknown_0c;
};

void ObjectSetIndestructible::finalize()
{
}

void ObjectSetIndestructible::read(IStreamBase* stream)
{
    unsigned int unknown_0cLength;

    readValue(stream, type);
    readFlag(stream, unknown_08);
    readString(stream, unknown_0c, unknown_0cLength);
}

class ObjectSetInteraction : public ScriptCommandPure {
public:
    virtual void finalize();
    virtual void read(IStreamBase* stream);

    int unknown_08;
    int unknown_0c;
    int unknown_10;
    int unknown_14;
    GameString unknown_18;
    int unknown_1c;
};

void ObjectSetInteraction::finalize()
{
}

void ObjectSetInteraction::read(IStreamBase* stream)
{
    unsigned int unknown_18Length;

    readValueInline(stream, type);
    readValue(stream, unknown_08);
    readValue(stream, unknown_0c);
    readValue(stream, unknown_10);
    readValue(stream, unknown_14);
    readString(stream, unknown_18, unknown_18Length);
    readValue(stream, unknown_1c);
}

class ObjectSetNearestWaterEdgeDestination : public ScriptCommandPure {
public:
    virtual void finalize();
    virtual void read(IStreamBase* stream);

    GameString objectName;
};

void ObjectSetNearestWaterEdgeDestination::finalize()
{
}

void ObjectSetNearestWaterEdgeDestination::read(IStreamBase* stream)
{
    unsigned int objectNameLength;

    readValueInline(stream, type);
    readString(stream, objectName, objectNameLength);
}

class ObjectSetPath : public ScriptCommandPure {
public:
    virtual void finalize();
    virtual void read(IStreamBase* stream);

    bool loop;
    GameString pathName;
    GameString objectName;
};

void ObjectSetPath::finalize()
{
}

void ObjectSetPath::read(IStreamBase* stream)
{
    unsigned int pathNameLength;
    unsigned int objectNameLength;

    readValue(stream, type);
    readFlag(stream, loop);
    readString(stream, pathName, pathNameLength);
    readString(stream, objectName, objectNameLength);
}

class ObjectSetProperty : public ScriptCommandPure {
public:
    virtual void finalize();
    virtual void read(IStreamBase* stream);

    int property;
    GameString objectName;
    int value;
};

void ObjectSetProperty::finalize()
{
}

void ObjectSetProperty::read(IStreamBase* stream)
{
    unsigned int objectNameLength;

    readValueInline(stream, type);
    readValue(stream, property);
    readString(stream, objectName, objectNameLength);
    readValue(stream, value);
}

class ObjectSetRandomDestination : public ScriptCommandPure {
public:
    virtual void finalize();
    virtual void read(IStreamBase* stream);

    GameString objectName;
};

void ObjectSetRandomDestination::finalize()
{
}

void ObjectSetRandomDestination::read(IStreamBase* stream)
{
    unsigned int objectNameLength;

    readValue(stream, type);
    readString(stream, objectName, objectNameLength);
}

class ObjectSetTargetable : public ScriptCommandPure {
public:
    virtual void finalize();
    virtual void read(IStreamBase* stream);

    GameString unknown_08;
    bool unknown_0c;
};

void ObjectSetTargetable::finalize()
{
}

void ObjectSetTargetable::read(IStreamBase* stream)
{
    unsigned int unknown_08Length;

    readValueInline(stream, type);
    readString(stream, unknown_08, unknown_08Length);
    readFlag(stream, unknown_0c);
}

class ObjectSetVisible : public ScriptCommandPure {
public:
    virtual void finalize();
    virtual void read(IStreamBase* stream);

    GameString unknown_08;
    bool unknown_0c;
};

void ObjectSetVisible::finalize()
{
}

void ObjectSetVisible::read(IStreamBase* stream)
{
    unsigned int unknown_08Length;

    readValue(stream, type);
    readString(stream, unknown_08, unknown_08Length);
    readFlag(stream, unknown_0c);
}

class ObjectStop : public ScriptCommandPure {
public:
    virtual void finalize();
    virtual void read(IStreamBase* stream);

    GameString objectName;
};

void ObjectStop::finalize()
{
}

void ObjectStop::read(IStreamBase* stream)
{
    unsigned int objectNameLength;

    readValueInline(stream, type);
    readString(stream, objectName, objectNameLength);
}

class ObjectToEscape : public ScriptCommandPure {
public:
    virtual void finalize();
    virtual void read(IStreamBase* stream);

    bool highlight;
    int distance;
    GameString objectName;
};

void ObjectToEscape::finalize()
{
}

void ObjectToEscape::read(IStreamBase* stream)
{
    unsigned int objectNameLength;

    readValue(stream, type);
    readFlag(stream, highlight);
    readValue(stream, distance);
    readString(stream, objectName, objectNameLength);
}

class ObjectToProtect : public ScriptCommandPure {
public:
    virtual void finalize();
    virtual void read(IStreamBase* stream);

    int unknown_08;
    bool unknown_0c;
    GameString unknown_10;
};

void ObjectToProtect::finalize()
{
}

void ObjectToProtect::read(IStreamBase* stream)
{
    unsigned int unknown_10Length;

    readValue(stream, type);
    readValue(stream, unknown_08);
    readFlag(stream, unknown_0c);
    readString(stream, unknown_10, unknown_10Length);
}

class ObjectUse : public ScriptCommandPure {
public:
    virtual void finalize();
    virtual void read(IStreamBase* stream);

    GameString unknown_08;
};

void ObjectUse::finalize()
{
}

void ObjectUse::read(IStreamBase* stream)
{
    unsigned int unknown_08Length;

    readValue(stream, type);
    readString(stream, unknown_08, unknown_08Length);
}

class PlayerBuy : public ScriptCommandPure {
public:
    virtual void finalize();
    virtual void read(IStreamBase* stream);

    int unknown_08;
};

void PlayerBuy::finalize()
{
}

void PlayerBuy::read(IStreamBase* stream)
{
    readValueInline(stream, type);
    readValue(stream, unknown_08);
}

class PlayerEquip : public ScriptCommandPure {
public:
    virtual void finalize();
    virtual void read(IStreamBase* stream);

    int unknown_08;
};

void PlayerEquip::finalize()
{
}

void PlayerEquip::read(IStreamBase* stream)
{
    readValue(stream, type);
    readValue(stream, unknown_08);
}

class PlayerGiveCash : public ScriptCommandPure {
public:
    virtual void finalize();
    virtual void read(IStreamBase* stream);

    int unknown_08;
};

void PlayerGiveCash::finalize()
{
}

void PlayerGiveCash::read(IStreamBase* stream)
{
    readValueInline(stream, type);
    readValue(stream, unknown_08);
}

class PlayerLock : public ScriptCommandPure {
public:
    virtual void finalize();
    virtual void read(IStreamBase* stream);

    int unknown_08;
};

void PlayerLock::finalize()
{
}

void PlayerLock::read(IStreamBase* stream)
{
    readValue(stream, type);
    readValue(stream, unknown_08);
}

class PlayerRecordFakePosition : public ScriptCommandPure {
public:
    virtual void finalize();
    virtual void read(IStreamBase* stream);
};

void PlayerRecordFakePosition::finalize()
{
}

void PlayerRecordFakePosition::read(IStreamBase* stream)
{
    readValue(stream, type);
}

class PlayerRestorePosition : public ScriptCommandPure {
public:
    virtual void finalize();
    virtual void read(IStreamBase* stream);
};

void PlayerRestorePosition::finalize()
{
}

void PlayerRestorePosition::read(IStreamBase* stream)
{
    readValue(stream, type);
}

class PlayerSetInInputs : public ScriptCommandPure {
public:
    virtual void finalize();
    virtual void read(IStreamBase* stream);

    bool unknown_08;
};

void PlayerSetInInputs::finalize()
{
}

void PlayerSetInInputs::read(IStreamBase* stream)
{
    readValueInline(stream, type);
    readFlag(stream, unknown_08);
}

class PlayerSetLevel : public ScriptCommandPure {
public:
    virtual void finalize();
    virtual void read(IStreamBase* stream);

    int unknown_08;
};

void PlayerSetLevel::finalize()
{
}

void PlayerSetLevel::read(IStreamBase* stream)
{
    readValueInline(stream, type);
    readValue(stream, unknown_08);
}

class PlayerSetName : public ScriptCommandPure {
public:
    virtual void finalize();
    virtual void read(IStreamBase* stream);

    int unknown_08;
};

void PlayerSetName::finalize()
{
}

void PlayerSetName::read(IStreamBase* stream)
{
    readValueInline(stream, type);
    readValue(stream, unknown_08);
}

class PlayerSetUnlimitedAmmo : public ScriptCommandPure {
public:
    virtual void finalize();
    virtual void read(IStreamBase* stream);

    bool unknown_08;
};

void PlayerSetUnlimitedAmmo::finalize()
{
}

void PlayerSetUnlimitedAmmo::read(IStreamBase* stream)
{
    readValueInline(stream, type);
    readFlag(stream, unknown_08);
}

class PlayerStorePosition : public ScriptCommandPure {
public:
    virtual void finalize();
    virtual void read(IStreamBase* stream);
};

void PlayerStorePosition::finalize()
{
}

void PlayerStorePosition::read(IStreamBase* stream)
{
    readValue(stream, type);
}

class PlayerSwitch : public ScriptCommandPure {
public:
    virtual void finalize();
    virtual void read(IStreamBase* stream);

    GameString playerName;
};

void PlayerSwitch::finalize()
{
}

void PlayerSwitch::read(IStreamBase* stream)
{
    unsigned int playerNameLength;

    readValueInline(stream, type);
    readString(stream, playerName, playerNameLength);
}

class PlayerUnbuy : public ScriptCommandPure {
public:
    virtual void finalize();
    virtual void read(IStreamBase* stream);

    int unknown_08;
};

void PlayerUnbuy::finalize()
{
}

void PlayerUnbuy::read(IStreamBase* stream)
{
    readValue(stream, type);
    readValue(stream, unknown_08);
}

class PlayerUnequip : public ScriptCommandPure {
public:
    virtual void finalize();
    virtual void read(IStreamBase* stream);

    int unknown_08;
};

void PlayerUnequip::finalize()
{
}

void PlayerUnequip::read(IStreamBase* stream)
{
    readValue(stream, type);
    readValue(stream, unknown_08);
}

class PlayerUnlock : public ScriptCommandPure {
public:
    virtual void finalize();
    virtual void read(IStreamBase* stream);

    int unknown_08;
};

void PlayerUnlock::finalize()
{
}

void PlayerUnlock::read(IStreamBase* stream)
{
    readValue(stream, type);
    readValue(stream, unknown_08);
}

class PlayerWaitForTargetInSniperSight : public ScriptCommandPure {
public:
    virtual void finalize();
    virtual void read(IStreamBase* stream);

    bool unknown_08;
    GameString unknown_0c;
};

void PlayerWaitForTargetInSniperSight::finalize()
{
}

void PlayerWaitForTargetInSniperSight::read(IStreamBase* stream)
{
    unsigned int unknown_0cLength;

    readValueInline(stream, type);
    readFlag(stream, unknown_08);
    readString(stream, unknown_0c, unknown_0cLength);
}

class PropAttach : public ScriptCommandPure {
public:
    virtual void finalize();
    virtual void read(IStreamBase* stream);

    int prop;
    GameString actorName;
};

void PropAttach::finalize()
{
}

void PropAttach::read(IStreamBase* stream)
{
    unsigned int actorNameLength;

    readValueInline(stream, type);
    readValue(stream, prop);
    readString(stream, actorName, actorNameLength);
}

class PropShoot : public ScriptCommandPure {
public:
    virtual void finalize();
    virtual void read(IStreamBase* stream);

    GameString unknown_08;
};

void PropShoot::finalize()
{
}

void PropShoot::read(IStreamBase* stream)
{
    unsigned int unknown_08Length;

    readValueInline(stream, type);
    readString(stream, unknown_08, unknown_08Length);
}

class PropStopShoot : public ScriptCommandPure {
public:
    virtual void finalize();
    virtual void read(IStreamBase* stream);

    GameString unknown_08;
};

void PropStopShoot::finalize()
{
}

void PropStopShoot::read(IStreamBase* stream)
{
    unsigned int unknown_08Length;

    readValueInline(stream, type);
    readString(stream, unknown_08, unknown_08Length);
}

class PropThrow : public ScriptCommandPure {
public:
    virtual void finalize();
    virtual void read(IStreamBase* stream);

    GameString unknown_08;
};

void PropThrow::finalize()
{
}

void PropThrow::read(IStreamBase* stream)
{
    unsigned int unknown_08Length;

    readValueInline(stream, type);
    readString(stream, unknown_08, unknown_08Length);
}

class RaceAddRival : public ScriptCommandPure {
public:
    virtual void finalize();
    virtual void read(IStreamBase* stream);

    GameString vehicleName;
    GameString pathName;
    int speed;
};

void RaceAddRival::finalize()
{
}

void RaceAddRival::read(IStreamBase* stream)
{
    unsigned int vehicleNameLength;
    unsigned int pathNameLength;

    readValue(stream, type);
    readString(stream, vehicleName, vehicleNameLength);
    readString(stream, pathName, pathNameLength);
    readValue(stream, speed);
}

class RaceStart : public ScriptCommandPure {
public:
    virtual void finalize();
    virtual void read(IStreamBase* stream);

    GameString pathName;
};

void RaceStart::finalize()
{
}

void RaceStart::read(IStreamBase* stream)
{
    unsigned int pathNameLength;

    readValueInline(stream, type);
    readString(stream, pathName, pathNameLength);
}

class RaceWaitEnded : public ScriptCommandPure {
public:
    virtual void finalize();
    virtual void read(IStreamBase* stream);
};

void RaceWaitEnded::finalize()
{
}

void RaceWaitEnded::read(IStreamBase* stream)
{
    readValue(stream, type);
}

class ScriptAssign : public ScriptCommandPure {
public:
    virtual void finalize();
    virtual void read(IStreamBase* stream);

    GameString objectName;
    GameString role;
};

void ScriptAssign::finalize()
{
}

void ScriptAssign::read(IStreamBase* stream)
{
    unsigned int objectNameLength;
    unsigned int roleLength;

    readValueInline(stream, type);
    readString(stream, objectName, objectNameLength);
    readString(stream, role, roleLength);
}

class ScriptLock : public ScriptCommandPure {
public:
    virtual void finalize();
    virtual void read(IStreamBase* stream);

    int scriptID;
};

void ScriptLock::finalize()
{
}

void ScriptLock::read(IStreamBase* stream)
{
    readValueInline(stream, type);
    readValue(stream, scriptID);
}

class ScriptPlay : public ScriptCommandPure {
public:
    virtual void finalize();
    virtual void read(IStreamBase* stream);

    int scriptID;
};

void ScriptPlay::finalize()
{
}

void ScriptPlay::read(IStreamBase* stream)
{
    readValue(stream, type);
    readValue(stream, scriptID);
}

class ScriptRewindStop : public ScriptCommandPure {
public:
    virtual void finalize();
    virtual void read(IStreamBase* stream);
};

void ScriptRewindStop::finalize()
{
}

void ScriptRewindStop::read(IStreamBase* stream)
{
    readValue(stream, type);
}

class ScriptUnlock : public ScriptCommandPure {
public:
    virtual void finalize();
    virtual void read(IStreamBase* stream);

    int scriptID;
};

void ScriptUnlock::finalize()
{
}

void ScriptUnlock::read(IStreamBase* stream)
{
    readValue(stream, type);
    readValue(stream, scriptID);
}

class ScriptUnlockIfVar : public ScriptCommandPure {
public:
    virtual void finalize();
    virtual void read(IStreamBase* stream);

    int unknown_08;
    int unknown_0c;
    int unknown_10;
    int unknown_14;
};

void ScriptUnlockIfVar::finalize()
{
}

void ScriptUnlockIfVar::read(IStreamBase* stream)
{
    readValueInline(stream, type);
    readValue(stream, unknown_08);
    readValue(stream, unknown_0c);
    readValue(stream, unknown_10);
    readValue(stream, unknown_14);
}

class StoryDropWanted : public ScriptCommandPure {
public:
    virtual void finalize();
    virtual void read(IStreamBase* stream);

    int level;
};

void StoryDropWanted::finalize()
{
}

void StoryDropWanted::read(IStreamBase* stream)
{
    readValue(stream, type);
    readValue(stream, level);
}

class StoryEnableWantedForActors : public ScriptCommandPure {
public:
    virtual void finalize();
    virtual void read(IStreamBase* stream);

    bool unknown_08;
};

void StoryEnableWantedForActors::finalize()
{
}

void StoryEnableWantedForActors::read(IStreamBase* stream)
{
    readValue(stream, type);
    readFlag(stream, unknown_08);
}

class StoryFail : public ScriptCommandPure {
public:
    virtual void finalize();
    virtual void read(IStreamBase* stream);

    int unknown_08;
};

void StoryFail::finalize()
{
}

void StoryFail::read(IStreamBase* stream)
{
    readValueInline(stream, type);
    readValue(stream, unknown_08);
}

class StoryLockWantedLevel : public ScriptCommandPure {
public:
    virtual void finalize();
    virtual void read(IStreamBase* stream);

    bool locked;
    int maximum;
    int minimum;
};

void StoryLockWantedLevel::finalize()
{
}

void StoryLockWantedLevel::read(IStreamBase* stream)
{
    readValue(stream, type);
    readFlag(stream, locked);
    readValue(stream, maximum);
    readValue(stream, minimum);
}

class StoryRaiseWanted : public ScriptCommandPure {
public:
    virtual void finalize();
    virtual void read(IStreamBase* stream);

    int level;
};

void StoryRaiseWanted::finalize()
{
}

void StoryRaiseWanted::read(IStreamBase* stream)
{
    readValueInline(stream, type);
    readValue(stream, level);
}

class StoryRemAllFail : public ScriptCommandPure {
public:
    virtual void finalize();
    virtual void read(IStreamBase* stream);
};

void StoryRemAllFail::finalize()
{
}

void StoryRemAllFail::read(IStreamBase* stream)
{
    readValue(stream, type);
}

class StorySetWanted : public ScriptCommandPure {
public:
    virtual void finalize();
    virtual void read(IStreamBase* stream);

    int level;
};

void StorySetWanted::finalize()
{
}

void StorySetWanted::read(IStreamBase* stream)
{
    readValueInline(stream, type);
    readValue(stream, level);
}

class StorySetWantedLevelRange : public ScriptCommandPure {
public:
    virtual void finalize();
    virtual void read(IStreamBase* stream);

    int unknown_08;
    int unknown_0c;
};

void StorySetWantedLevelRange::finalize()
{
}

void StorySetWantedLevelRange::read(IStreamBase* stream)
{
    readValue(stream, type);
    readValue(stream, unknown_08);
    readValue(stream, unknown_0c);
}

class StoryTimer : public ScriptCommandPure {
public:
    virtual void finalize();
    virtual void read(IStreamBase* stream);

    int unknown_08;
    int unknown_0c;
};

void StoryTimer::finalize()
{
}

void StoryTimer::read(IStreamBase* stream)
{
    readValueInline(stream, type);
    readValue(stream, unknown_08);
    readValue(stream, unknown_0c);
}

class StoryWait : public ScriptCommandPure {
public:
    virtual void finalize();
    virtual void read(IStreamBase* stream);

    int duration;
};

void StoryWait::finalize()
{
}

void StoryWait::read(IStreamBase* stream)
{
    readValue(stream, type);
    readValue(stream, duration);
}

class StoryWaitBeaten : public ScriptCommandPure {
public:
    virtual void finalize();
    virtual void read(IStreamBase* stream);

    GameString unknown_08;
    GameString unknown_0c;
    GameString unknown_10;
    GameString unknown_14;
    GameString unknown_18;
};

void StoryWaitBeaten::finalize()
{
}

void StoryWaitBeaten::read(IStreamBase* stream)
{
    unsigned int unknown_08Length;
    unsigned int unknown_0cLength;
    unsigned int unknown_10Length;
    unsigned int unknown_14Length;
    unsigned int unknown_18Length;

    readValueInline(stream, type);
    readString(stream, unknown_08, unknown_08Length);
    readString(stream, unknown_0c, unknown_0cLength);
    readString(stream, unknown_10, unknown_10Length);
    readString(stream, unknown_14, unknown_14Length);
    readString(stream, unknown_18, unknown_18Length);
}

class StoryWaitCheckpoint : public ScriptCommandPure {
public:
    virtual void finalize();
    virtual void read(IStreamBase* stream);

    GameString unknown_08;
    int unknown_0c;
    int unknown_10;
    bool unknown_14;
    bool unknown_15;
};

void StoryWaitCheckpoint::finalize()
{
}

void StoryWaitCheckpoint::read(IStreamBase* stream)
{
    unsigned int unknown_08Length;

    readValueInline(stream, type);
    readString(stream, unknown_08, unknown_08Length);
    readValue(stream, unknown_0c);
    readValue(stream, unknown_10);
    readFlag(stream, unknown_14);
    readFlag(stream, unknown_15);
}

class StoryWaitCheckpointVehicle : public ScriptCommandPure {
public:
    virtual void finalize();
    virtual void read(IStreamBase* stream);

    GameString unknown_08;
    int unknown_0c;
    int unknown_10;
    GameString unknown_14;
    int unknown_18;
};

void StoryWaitCheckpointVehicle::finalize()
{
}

void StoryWaitCheckpointVehicle::read(IStreamBase* stream)
{
    unsigned int unknown_08Length;
    unsigned int unknown_14Length;

    readValueInline(stream, type);
    readString(stream, unknown_08, unknown_08Length);
    readValue(stream, unknown_0c);
    readValue(stream, unknown_10);
    readString(stream, unknown_14, unknown_14Length);
    readValue(stream, unknown_18);
}

class StoryWaitCondition : public ScriptCommandPure {
public:
    virtual void finalize();
    virtual void read(IStreamBase* stream);

    int unknown_08;
    GameString unknown_0c;
    GameString unknown_10;
    GameString unknown_14;
    GameString unknown_18;
    GameString unknown_1c;
    GameString unknown_20;
    GameString unknown_24;
    GameString unknown_28;
    GameString unknown_2c;
    GameString unknown_30;
};

void StoryWaitCondition::finalize()
{
}

void StoryWaitCondition::read(IStreamBase* stream)
{
    unsigned int unknown_0cLength;
    unsigned int unknown_10Length;
    unsigned int unknown_14Length;
    unsigned int unknown_18Length;
    unsigned int unknown_1cLength;
    unsigned int unknown_20Length;
    unsigned int unknown_24Length;
    unsigned int unknown_28Length;
    unsigned int unknown_2cLength;
    unsigned int unknown_30Length;

    readValueInline(stream, type);
    readValue(stream, unknown_08);
    readString(stream, unknown_0c, unknown_0cLength);
    readString(stream, unknown_10, unknown_10Length);
    readString(stream, unknown_14, unknown_14Length);
    readString(stream, unknown_18, unknown_18Length);
    readString(stream, unknown_1c, unknown_1cLength);
    readString(stream, unknown_20, unknown_20Length);
    readString(stream, unknown_24, unknown_24Length);
    readString(stream, unknown_28, unknown_28Length);
    readString(stream, unknown_2c, unknown_2cLength);
    readString(stream, unknown_30, unknown_30Length);
}

class StoryWaitDetected : public ScriptCommandPure {
public:
    virtual void finalize();
    virtual void read(IStreamBase* stream);
};

void StoryWaitDetected::finalize()
{
}

void StoryWaitDetected::read(IStreamBase* stream)
{
    readValue(stream, type);
}

class StoryWaitEscape : public ScriptCommandPure {
public:
    virtual void finalize();
    virtual void read(IStreamBase* stream);
};

void StoryWaitEscape::finalize()
{
}

void StoryWaitEscape::read(IStreamBase* stream)
{
    readValue(stream, type);
}

class StoryWaitKilled : public ScriptCommandPure {
public:
    virtual void finalize();
    virtual void read(IStreamBase* stream);

    bool unknown_08;
    GameString unknown_0c;
    GameString unknown_10;
    GameString unknown_14;
    GameString unknown_18;
    GameString unknown_1c;
    GameString unknown_20;
    GameString unknown_24;
    GameString unknown_28;
    GameString unknown_2c;
    GameString unknown_30;
};

void StoryWaitKilled::finalize()
{
}

void StoryWaitKilled::read(IStreamBase* stream)
{
    unsigned int unknown_0cLength;
    unsigned int unknown_10Length;
    unsigned int unknown_14Length;
    unsigned int unknown_18Length;
    unsigned int unknown_1cLength;
    unsigned int unknown_20Length;
    unsigned int unknown_24Length;
    unsigned int unknown_28Length;
    unsigned int unknown_2cLength;
    unsigned int unknown_30Length;

    readValueInline(stream, type);
    readFlag(stream, unknown_08);
    readString(stream, unknown_0c, unknown_0cLength);
    readString(stream, unknown_10, unknown_10Length);
    readString(stream, unknown_14, unknown_14Length);
    readString(stream, unknown_18, unknown_18Length);
    readString(stream, unknown_1c, unknown_1cLength);
    readString(stream, unknown_20, unknown_20Length);
    readString(stream, unknown_24, unknown_24Length);
    readString(stream, unknown_28, unknown_28Length);
    readString(stream, unknown_2c, unknown_2cLength);
    readString(stream, unknown_30, unknown_30Length);
}

class StoryWaitLevel : public ScriptCommandPure {
public:
    virtual void finalize();
    virtual void read(IStreamBase* stream);

    int unknown_08;
};

void StoryWaitLevel::finalize()
{
}

void StoryWaitLevel::read(IStreamBase* stream)
{
    readValueInline(stream, type);
    readValue(stream, unknown_08);
}

class StoryWaitObjectRelease : public ScriptCommandPure {
public:
    virtual void finalize();
    virtual void read(IStreamBase* stream);

    GameString unknown_08;
};

void StoryWaitObjectRelease::finalize()
{
}

void StoryWaitObjectRelease::read(IStreamBase* stream)
{
    unsigned int unknown_08Length;

    readValueInline(stream, type);
    readString(stream, unknown_08, unknown_08Length);
}

class StoryWaitPhoto : public ScriptCommandPure {
public:
    virtual void finalize();
    virtual void read(IStreamBase* stream);

    GameString unknown_08;
};

void StoryWaitPhoto::finalize()
{
}

void StoryWaitPhoto::read(IStreamBase* stream)
{
    unsigned int unknown_08Length;

    readValueInline(stream, type);
    readString(stream, unknown_08, unknown_08Length);
}

class StoryWaitScript : public ScriptCommandPure {
public:
    virtual void finalize();
    virtual void read(IStreamBase* stream);

    int unknown_08;
};

void StoryWaitScript::finalize()
{
}

void StoryWaitScript::read(IStreamBase* stream)
{
    readValue(stream, type);
    readValue(stream, unknown_08);
}

class StoryWaitStolen : public ScriptCommandPure {
public:
    virtual void finalize();
    virtual void read(IStreamBase* stream);

    bool unknown_08;
    GameString unknown_0c;
};

void StoryWaitStolen::finalize()
{
}

void StoryWaitStolen::read(IStreamBase* stream)
{
    unsigned int unknown_0cLength;

    readValueInline(stream, type);
    readFlag(stream, unknown_08);
    readString(stream, unknown_0c, unknown_0cLength);
}

class StoryWaitWantedLevel : public ScriptCommandPure {
public:
    virtual void finalize();
    virtual void read(IStreamBase* stream);

    bool atLeast;
    int level;
};

void StoryWaitWantedLevel::finalize()
{
}

void StoryWaitWantedLevel::read(IStreamBase* stream)
{
    readValueInline(stream, type);
    readFlag(stream, atLeast);
    readValue(stream, level);
}

class SystemActivateHud : public ScriptCommandPure {
public:
    virtual void finalize();
    virtual void read(IStreamBase* stream);

    bool unknown_08;
};

void SystemActivateHud::finalize()
{
}

void SystemActivateHud::read(IStreamBase* stream)
{
    readValue(stream, type);
    readFlag(stream, unknown_08);
}

class SystemActivateSpawn : public ScriptCommandPure {
public:
    virtual void finalize();
    virtual void read(IStreamBase* stream);

    bool unknown_08;
};

void SystemActivateSpawn::finalize()
{
}

void SystemActivateSpawn::read(IStreamBase* stream)
{
    readValueInline(stream, type);
    readFlag(stream, unknown_08);
}

class SystemActivateStreaming : public ScriptCommandPure {
public:
    virtual void finalize();
    virtual void read(IStreamBase* stream);

    bool unknown_08;
};

void SystemActivateStreaming::finalize()
{
}

void SystemActivateStreaming::read(IStreamBase* stream)
{
    readValueInline(stream, type);
    readFlag(stream, unknown_08);
}

class SystemCloseMenu : public ScriptCommandPure {
public:
    virtual void finalize();
    virtual void read(IStreamBase* stream);

    GameString unknown_08;
};

void SystemCloseMenu::finalize()
{
}

void SystemCloseMenu::read(IStreamBase* stream)
{
    unsigned int unknown_08Length;

    readValue(stream, type);
    readString(stream, unknown_08, unknown_08Length);
}

class SystemCloseShop : public ScriptCommandPure {
public:
    virtual void finalize();
    virtual void read(IStreamBase* stream);
};

void SystemCloseShop::finalize()
{
}

void SystemCloseShop::read(IStreamBase* stream)
{
    readValue(stream, type);
}

class SystemDebug : public ScriptCommandPure {
public:
    virtual void finalize();
    virtual void read(IStreamBase* stream);

    GameString message;
};

void SystemDebug::finalize()
{
}

void SystemDebug::read(IStreamBase* stream)
{
    unsigned int messageLength;

    readValueInline(stream, type);
    readString(stream, message, messageLength);
}

class SystemOpenMenu : public ScriptCommandPure {
public:
    virtual void finalize();
    virtual void read(IStreamBase* stream);

    GameString unknown_08;
};

void SystemOpenMenu::finalize()
{
}

void SystemOpenMenu::read(IStreamBase* stream)
{
    unsigned int unknown_08Length;

    readValueInline(stream, type);
    readString(stream, unknown_08, unknown_08Length);
}

class SystemOpenShop : public ScriptCommandPure {
public:
    virtual void finalize();
    virtual void read(IStreamBase* stream);

    GameString unknown_08;
};

void SystemOpenShop::finalize()
{
}

void SystemOpenShop::read(IStreamBase* stream)
{
    unsigned int unknown_08Length;

    readValueInline(stream, type);
    readString(stream, unknown_08, unknown_08Length);
}

class SystemPlayMusic : public ScriptCommandPure {
public:
    virtual void finalize();
    virtual void read(IStreamBase* stream);

    int unknown_08;
    GameString unknown_0c;
};

void SystemPlayMusic::finalize()
{
}

void SystemPlayMusic::read(IStreamBase* stream)
{
    unsigned int unknown_0cLength;

    readValueInline(stream, type);
    readValue(stream, unknown_08);
    readString(stream, unknown_0c, unknown_0cLength);
}

class SystemPlaySfx : public ScriptCommandPure {
public:
    virtual void finalize();
    virtual void read(IStreamBase* stream);

    GameString unknown_08;
};

void SystemPlaySfx::finalize()
{
}

void SystemPlaySfx::read(IStreamBase* stream)
{
    unsigned int unknown_08Length;

    readValueInline(stream, type);
    readString(stream, unknown_08, unknown_08Length);
}

class SystemPreventSpawnInFrontOfVehicle : public ScriptCommandPure {
public:
    virtual void finalize();
    virtual void read(IStreamBase* stream);

    bool prevent;
    GameString vehicleName;
};

void SystemPreventSpawnInFrontOfVehicle::finalize()
{
}

void SystemPreventSpawnInFrontOfVehicle::read(IStreamBase* stream)
{
    unsigned int vehicleNameLength;

    readValue(stream, type);
    readFlag(stream, prevent);
    readString(stream, vehicleName, vehicleNameLength);
}

class SystemPushMenu : public ScriptCommandPure {
public:
    virtual void finalize();
    virtual void read(IStreamBase* stream);

    int unknown_08;
};

void SystemPushMenu::finalize()
{
}

void SystemPushMenu::read(IStreamBase* stream)
{
    readValueInline(stream, type);
    readValue(stream, unknown_08);
}

class SystemRandom : public ScriptCommandPure {
public:
    virtual void finalize();
    virtual void read(IStreamBase* stream);

    int maximum;
    int minimum;
    int property;
};

void SystemRandom::finalize()
{
}

void SystemRandom::read(IStreamBase* stream)
{
    readValueInline(stream, type);
    readValue(stream, maximum);
    readValue(stream, minimum);
    readValue(stream, property);
}

class SystemRepeatRandom : public ScriptCommandPure {
public:
    virtual void finalize();
    virtual void read(IStreamBase* stream);

    int interval;
    int maximum;
    int minimum;
};

void SystemRepeatRandom::finalize()
{
}

void SystemRepeatRandom::read(IStreamBase* stream)
{
    readValue(stream, type);
    readValue(stream, interval);
    readValue(stream, maximum);
    readValue(stream, minimum);
}

class SystemSetLightZone : public ScriptCommandPure {
public:
    virtual void finalize();
    virtual void read(IStreamBase* stream);

    int unknown_08;
    GameString unknown_0c;
};

void SystemSetLightZone::finalize()
{
}

void SystemSetLightZone::read(IStreamBase* stream)
{
    unsigned int unknown_0cLength;

    readValueInline(stream, type);
    readValue(stream, unknown_08);
    readString(stream, unknown_0c, unknown_0cLength);
}

class SystemSkipCurrentMission : public ScriptCommandPure {
public:
    virtual void finalize();
    virtual void read(IStreamBase* stream);
};

void SystemSkipCurrentMission::finalize()
{
}

void SystemSkipCurrentMission::read(IStreamBase* stream)
{
    readValue(stream, type);
}

class SystemSpawnEnable : public ScriptCommandPure {
public:
    virtual void finalize();
    virtual void read(IStreamBase* stream);

    bool enable;
};

void SystemSpawnEnable::finalize()
{
}

void SystemSpawnEnable::read(IStreamBase* stream)
{
    readValue(stream, type);
    readFlag(stream, enable);
}

class SystemStopMusic : public ScriptCommandPure {
public:
    virtual void finalize();
    virtual void read(IStreamBase* stream);

    GameString unknown_08;
};

void SystemStopMusic::finalize()
{
}

void SystemStopMusic::read(IStreamBase* stream)
{
    unsigned int unknown_08Length;

    readValueInline(stream, type);
    readString(stream, unknown_08, unknown_08Length);
}

class SystemStopSfx : public ScriptCommandPure {
public:
    virtual void finalize();
    virtual void read(IStreamBase* stream);

    GameString unknown_08;
};

void SystemStopSfx::finalize()
{
}

void SystemStopSfx::read(IStreamBase* stream)
{
    unsigned int unknown_08Length;

    readValueInline(stream, type);
    readString(stream, unknown_08, unknown_08Length);
}

class SystemSwitchLocation : public ScriptCommandPure {
public:
    virtual void finalize();
    virtual void read(IStreamBase* stream);

    int unknown_08;
};

void SystemSwitchLocation::finalize()
{
}

void SystemSwitchLocation::read(IStreamBase* stream)
{
    readValue(stream, type);
    readValue(stream, unknown_08);
}

class SystemWaitForStreaming : public ScriptCommandPure {
public:
    virtual void finalize();
    virtual void read(IStreamBase* stream);

    bool waitForStreaming;
};

void SystemWaitForStreaming::finalize()
{
}

void SystemWaitForStreaming::read(IStreamBase* stream)
{
    readValue(stream, type);
    readFlag(stream, waitForStreaming);
}

class TimeSet : public ScriptCommandPure {
public:
    virtual void finalize();
    virtual void read(IStreamBase* stream);

    int unknown_08;
    int unknown_0c;
};

void TimeSet::finalize()
{
}

void TimeSet::read(IStreamBase* stream)
{
    readValueInline(stream, type);
    readValue(stream, unknown_08);
    readValue(stream, unknown_0c);
}

class TimeSleep : public ScriptCommandPure {
public:
    virtual void finalize();
    virtual void read(IStreamBase* stream);
};

void TimeSleep::finalize()
{
}

void TimeSleep::read(IStreamBase* stream)
{
    readValueInline(stream, type);
}

class TimeStop : public ScriptCommandPure {
public:
    virtual void finalize();
    virtual void read(IStreamBase* stream);

    bool unknown_08;
};

void TimeStop::finalize()
{
}

void TimeStop::read(IStreamBase* stream)
{
    readValueInline(stream, type);
    readFlag(stream, unknown_08);
}

class TimeWait : public ScriptCommandPure {
public:
    virtual void finalize();
    virtual void read(IStreamBase* stream);

    int unknown_08;
    int unknown_0c;
    bool unknown_10;
};

void TimeWait::finalize()
{
}

void TimeWait::read(IStreamBase* stream)
{
    readValueInline(stream, type);
    readValue(stream, unknown_08);
    readValue(stream, unknown_0c);
    readFlag(stream, unknown_10);
}

class TrainDisableAll : public ScriptCommandPure {
public:
    virtual void finalize();
    virtual void read(IStreamBase* stream);
};

void TrainDisableAll::finalize()
{
}

void TrainDisableAll::read(IStreamBase* stream)
{
    readValue(stream, type);
}

class TrainEnableAll : public ScriptCommandPure {
public:
    virtual void finalize();
    virtual void read(IStreamBase* stream);
};

void TrainEnableAll::finalize()
{
}

void TrainEnableAll::read(IStreamBase* stream)
{
    readValue(stream, type);
}

class TrainSetPosition : public ScriptCommandPure {
public:
    virtual void finalize();
    virtual void read(IStreamBase* stream);

    int unknown_08;
    GameString unknown_0c;
};

void TrainSetPosition::finalize()
{
}

void TrainSetPosition::read(IStreamBase* stream)
{
    unsigned int unknown_0cLength;

    readValue(stream, type);
    readValue(stream, unknown_08);
    readString(stream, unknown_0c, unknown_0cLength);
}

class TrainSetSpeed : public ScriptCommandPure {
public:
    virtual void finalize();
    virtual void read(IStreamBase* stream);

    int unknown_08;
    GameString unknown_0c;
};

void TrainSetSpeed::finalize()
{
}

void TrainSetSpeed::read(IStreamBase* stream)
{
    unsigned int unknown_0cLength;

    readValue(stream, type);
    readValue(stream, unknown_08);
    readString(stream, unknown_0c, unknown_0cLength);
}

class TutorialHide : public ScriptCommandPure {
public:
    virtual void finalize();
    virtual void read(IStreamBase* stream);
};

void TutorialHide::finalize()
{
}

void TutorialHide::read(IStreamBase* stream)
{
    readValue(stream, type);
}

class TutorialPop : public ScriptCommandPure {
public:
    virtual void finalize();
    virtual void read(IStreamBase* stream);

    int second;
    int first;
};

void TutorialPop::finalize()
{
}

void TutorialPop::read(IStreamBase* stream)
{
    readValue(stream, type);
    readValue(stream, second);
    readValue(stream, first);
}

class TutorialShow : public ScriptCommandPure {
public:
    virtual void finalize();
    virtual void read(IStreamBase* stream);

    int second;
    int first;
};

void TutorialShow::finalize()
{
}

void TutorialShow::read(IStreamBase* stream)
{
    readValueInline(stream, type);
    readValue(stream, second);
    readValue(stream, first);
}

class VarInc : public ScriptCommandPure {
public:
    virtual void finalize();
    virtual void read(IStreamBase* stream);

    int unknown_08;
    int unknown_0c;
};

void VarInc::finalize()
{
}

void VarInc::read(IStreamBase* stream)
{
    readValueInline(stream, type);
    readValue(stream, unknown_08);
    readValue(stream, unknown_0c);
}

class VarSet : public ScriptCommandPure {
public:
    virtual void finalize();
    virtual void read(IStreamBase* stream);

    int variable;
    int value;
};

void VarSet::finalize()
{
}

void VarSet::read(IStreamBase* stream)
{
    readValueInline(stream, type);
    readValue(stream, variable);
    readValue(stream, value);
}

class VarWait : public ScriptCommandPure {
public:
    virtual void finalize();
    virtual void read(IStreamBase* stream);

    bool unknown_08;
    int unknown_0c;
    int unknown_10;
};

void VarWait::finalize()
{
}

void VarWait::read(IStreamBase* stream)
{
    readValueInline(stream, type);
    readFlag(stream, unknown_08);
    readValue(stream, unknown_0c);
    readValue(stream, unknown_10);
}

class VehicleBounce : public ScriptCommandPure {
public:
    virtual void finalize();
    virtual void read(IStreamBase* stream);

    int frontBounce;
    int rearBounce;
    GameString vehicleName;
};

void VehicleBounce::finalize()
{
}

void VehicleBounce::read(IStreamBase* stream)
{
    unsigned int vehicleNameLength;

    readValueInline(stream, type);
    readValue(stream, frontBounce);
    readValue(stream, rearBounce);
    readString(stream, vehicleName, vehicleNameLength);
}

class VehicleChasePlayer : public ScriptCommandPure {
public:
    virtual void finalize();
    virtual void read(IStreamBase* stream);

    GameString driverName;
    GameString vehicleName;
};

void VehicleChasePlayer::finalize()
{
}

void VehicleChasePlayer::read(IStreamBase* stream)
{
    unsigned int driverNameLength;
    unsigned int vehicleNameLength;

    readValue(stream, type);
    readString(stream, driverName, driverNameLength);
    readString(stream, vehicleName, vehicleNameLength);
}

class VehicleDestroy : public ScriptCommandPure {
public:
    virtual void finalize();
    virtual void read(IStreamBase* stream);

    bool unknown_08;
    bool unknown_09;
    GameString unknown_0c;
};

void VehicleDestroy::finalize()
{
}

void VehicleDestroy::read(IStreamBase* stream)
{
    unsigned int unknown_0cLength;

    readValueInline(stream, type);
    readFlag(stream, unknown_08);
    readFlag(stream, unknown_09);
    readString(stream, unknown_0c, unknown_0cLength);
}

class VehicleEnableRadio : public ScriptCommandPure {
public:
    virtual void finalize();
    virtual void read(IStreamBase* stream);

    bool unknown_08;
};

void VehicleEnableRadio::finalize()
{
}

void VehicleEnableRadio::read(IStreamBase* stream)
{
    readValue(stream, type);
    readFlag(stream, unknown_08);
}

class VehicleLockDoors : public ScriptCommandPure {
public:
    virtual void finalize();
    virtual void read(IStreamBase* stream);

    GameString unknown_08;
};

void VehicleLockDoors::finalize()
{
}

void VehicleLockDoors::read(IStreamBase* stream)
{
    unsigned int unknown_08Length;

    readValueInline(stream, type);
    readString(stream, unknown_08, unknown_08Length);
}

class VehicleSetLock : public ScriptCommandPure {
public:
    virtual void finalize();
    virtual void read(IStreamBase* stream);

    bool locked;
    GameString vehicleName;
};

void VehicleSetLock::finalize()
{
}

void VehicleSetLock::read(IStreamBase* stream)
{
    unsigned int vehicleNameLength;

    readValue(stream, type);
    readFlag(stream, locked);
    readString(stream, vehicleName, vehicleNameLength);
}

class VehicleSetSpeed : public ScriptCommandPure {
public:
    virtual void finalize();
    virtual void read(IStreamBase* stream);

    int speed;
    GameString vehicleName;
};

void VehicleSetSpeed::finalize()
{
}

void VehicleSetSpeed::read(IStreamBase* stream)
{
    unsigned int vehicleNameLength;

    readValueInline(stream, type);
    readValue(stream, speed);
    readString(stream, vehicleName, vehicleNameLength);
}

class VehicleUnlockDoors : public ScriptCommandPure {
public:
    virtual void finalize();
    virtual void read(IStreamBase* stream);

    GameString unknown_08;
};

void VehicleUnlockDoors::finalize()
{
}

void VehicleUnlockDoors::read(IStreamBase* stream)
{
    unsigned int unknown_08Length;

    readValueInline(stream, type);
    readString(stream, unknown_08, unknown_08Length);
}

class WaitForPlayerLanding : public ScriptCommandPure {
public:
    virtual void finalize();
    virtual void read(IStreamBase* stream);
};

void WaitForPlayerLanding::finalize()
{
}

void WaitForPlayerLanding::read(IStreamBase* stream)
{
    readValue(stream, type);
}

class ActorDriveBad : public ScriptCommandPure {
public:
    virtual void finalize();
    virtual void read(IStreamBase* stream);
    virtual ~ActorDriveBad() { delete[] items; }

    unsigned int count;
    int* items;
};

void ActorDriveBad::finalize()
{
    if (items) {
        delete[] items;
        items = 0;
        count = 0;
    }
}

void ActorDriveBad::read(IStreamBase* stream)
{
    readValueInline(stream, type);
    readValue(stream, count);
    delete[] items;
    items = static_cast<int*>(CustomAlloc(count << 2, COMMANDS_READ_FILE, 349, 2));
    for (unsigned int i = 0; i < count; ++i) {
        readRaw(stream, items[i]);
        Endian::swapInline(&items[i]);
    }
}

class ActorDriveWell : public ScriptCommandPure {
public:
    virtual void finalize();
    virtual void read(IStreamBase* stream);
    virtual ~ActorDriveWell() { delete[] items; }

    unsigned int count;
    int* items;
};

void ActorDriveWell::finalize()
{
    if (items) {
        delete[] items;
        items = 0;
        count = 0;
    }
}

void ActorDriveWell::read(IStreamBase* stream)
{
    readValueInline(stream, type);
    readValue(stream, count);
    delete[] items;
    items = static_cast<int*>(CustomAlloc(count << 2, COMMANDS_READ_FILE, 410, 2));
    for (unsigned int i = 0; i < count; ++i) {
        readRaw(stream, items[i]);
        Endian::swapInline(&items[i]);
    }
}

class ScriptPlayRandom : public ScriptCommandPure {
public:
    virtual void finalize();
    virtual void read(IStreamBase* stream);
    virtual ~ScriptPlayRandom() { delete[] items; }

    unsigned int count;
    int* items;
};

void ScriptPlayRandom::finalize()
{
    if (items) {
        delete[] items;
        items = 0;
        count = 0;
    }
}

void ScriptPlayRandom::read(IStreamBase* stream)
{
    readValueInline(stream, type);
    readValue(stream, count);
    delete[] items;
    items = static_cast<int*>(CustomAlloc(count << 2, COMMANDS_READ_FILE, 3243, 2));
    for (unsigned int i = 0; i < count; ++i) {
        readRaw(stream, items[i]);
        Endian::swapInline(&items[i]);
    }
}

class ObjectSpawnFromList : public ScriptCommandPure {
public:
    virtual void finalize();
    virtual void read(IStreamBase* stream);
    virtual ~ObjectSpawnFromList();

    GameString unknown_08;
    unsigned int count;
    int* items;
    GameString unknown_14;
};

ObjectSpawnFromList::~ObjectSpawnFromList()
{
    delete[] items;
}

void ObjectSpawnFromList::finalize()
{
    if (items) {
        delete[] items;
        items = 0;
        count = 0;
    }
}

void ObjectSpawnFromList::read(IStreamBase* stream)
{
    unsigned int unknown_08Length;
    unsigned int unknown_14Length;

    readValueInline(stream, type);
    readString(stream, unknown_08, unknown_08Length);
    readValue(stream, count);
    delete[] items;
    items = static_cast<int*>(CustomAlloc(count << 2, COMMANDS_READ_FILE, 2819, 2));
    for (unsigned int i = 0; i < count; ++i) {
        readRaw(stream, items[i]);
        Endian::swapInline(&items[i]);
    }
    readString(stream, unknown_14, unknown_14Length);
}

}
