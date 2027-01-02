// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
// Not matching: 3,500 bytes, retail 3,472. The set of calls is the same.
//
// Sections (offset in retail), none exact:
//   0x000 loop head, player and visibility tests   same shape, other registers
//   0x1a4 bounding box, distance and its limits    different: retail tests 300 before 1; written in that order, GCC
//                                                  moves the block of 300 instead of making conditional moves
//   0x240 centre, enlarged box, debug lists        same shape, other registers
//   0x2e0 segment against the X planes             same shape; retail keeps 0.0 in s24, ours keeps 300.0 in a register
//   0x36c segment against the Y and Z planes       same shape, other registers
//   0x464 ray test and distances                   different: other order of the stores and loads
//   0x5b8 cold halves of the plane tests           same shape, other registers
//   0x8b0 growth of the two lists                  same shape, one more value on the stack
// intersectsWithLine_impl_1d is a retail function (0x40e28c). Alone, this body differs from it in the final comparison.
// Tried: the three axes written out, a loop over the axes, nine bodies of the helper, nine ways to build the enlarged
// box, five ways to copy the first box, fourteen forms of the limits, and 13 flags (none reaches 3,472).
// Nearest in size: -fno-early-inlining -fno-gcse with 3,476 bytes, but fewer instructions agree.
// Round 11: "used" on operator+ delays its expansion, so that the edges of the box get their names after the ends of the
// segment; that gives the comparisons the order of operands that retail has. Computing the direction before "hit" and
// "normal" lets GCC reuse the three differences of the plane tests, as retail does (16 bytes less); but retail has the
// direction below those two on the stack, so its source declares it after them.
// Tried in round 11: 11 sets of delayed members, 9 forms of the limits, 5 of the enlarged box, 2 orders of the locals.
// Later in round 11, with the vector of the real libstdc++ 4.4.3 headers: also 3,500 bytes, so the partial vector is not the cause.
// Attempts there: limits 4 (20 forms here and 46 in a small test), order of the locals 2, enlarged box 1 (6 more forms, 3,508 to
// 3,528 bytes), without GCSE 1. In the small test only -fno-gcse gives the conditional moves with 300 tested first: GCC's constant
// propagation puts 300 into the assignment, and a load from the constant pool is too expensive for the move. In this
// function that flag does not give them.
// Round 12, one attempt: explicit instances of eight geometry members, 20 sets with and without "used". The instance of operator+
// gives the same code as "used" and replaces it. An instance of intersectsWithSegment undoes that; the others change nothing.
#define GAME_VECTOR_GROWTH
#include "../../src/game/core/LibraryContainers.h"

extern "C" float sqrtf(float value);

namespace glitch {
namespace core {
template <typename T>
class vector3d {
public:
    vector3d() : X(0), Y(0), Z(0) {}
    vector3d(T x, T y, T z) : X(x), Y(y), Z(z) {}
    vector3d(const vector3d &other) : X(other.X), Y(other.Y), Z(other.Z) {}
    vector3d &operator=(const vector3d &other)
    {
        X = other.X;
        Y = other.Y;
        Z = other.Z;
        return *this;
    }
    vector3d operator+(const vector3d &other) const { return vector3d(X + other.X, Y + other.Y, Z + other.Z); }
    vector3d operator-(const vector3d &other) const { return vector3d(X - other.X, Y - other.Y, Z - other.Z); }
    vector3d operator*(T scale) const { return vector3d(X * scale, Y * scale, Z * scale); }
    vector3d &normalize()
    {
        const T length = X * X + Y * Y + Z * Z;
        if (length != 0) {
            const T scale = 1 / sqrtf(length);
            X *= scale;
            Y *= scale;
            Z *= scale;
        }
        return *this;
    }
    T getLengthSQ() const { return X * X + Y * Y + Z * Z; }
    T getDistanceFromSQ(const vector3d &other) const { return vector3d(X - other.X, Y - other.Y, Z - other.Z).getLengthSQ(); }

    T X;
    T Y;
    T Z;
};

template <typename T>
class line3d {
public:
    line3d() {}
    line3d(const line3d<T> &other) : start(other.start), end(other.end) {}
    vector3d<T> getVector() const { return end - start; }

    vector3d<T> start;
    vector3d<T> end;
};

template <class T> inline const T &max_(const T &a, const T &b) { return a < b ? b : a; }
template <class T> inline const T &min_(const T &a, const T &b) { return b < a ? b : a; }
template <class T> inline T clamp(const T &value, const T &low, const T &high)
{
    return value < low ? low : value > high ? high : value;
}

template <typename T>
class aabbox3d {
public:
    aabbox3d() {}
    aabbox3d(const vector3d<T> &minimum, const vector3d<T> &maximum) : MinEdge(minimum), MaxEdge(maximum) {}
    vector3d<T> getCenter() const { return (MinEdge + MaxEdge) * 0.5f; }

    static bool intersectsWithLine_impl_1d(T minimum, T maximum, T start, T end, T &outStart, T &outEnd)
    {
        T first;
        T last;
        const T length = end - start;
        if (start < end) {
            if (start > maximum || end < minimum)
                return false;
            first = start < minimum ? (minimum - start) / length : 0;
            last = end > maximum ? (maximum - start) / length : 1;
        } else {
            if (end > maximum || start < minimum)
                return false;
            first = start > maximum ? (maximum - start) / length : 0;
            last = end < minimum ? (minimum - start) / length : 1;
        }
        if (first > outStart)
            outStart = first;
        if (last < outEnd)
            outEnd = last;
        if (outStart > outEnd)
            return false;
        return true;
    }
    bool intersectsWithSegment(const line3d<T> &segment) const
    {
        T first = 0;
        T last = 1;
        return intersectsWithLine_impl_1d(MinEdge.X, MaxEdge.X, segment.start.X, segment.end.X, first, last)
            && intersectsWithLine_impl_1d(MinEdge.Y, MaxEdge.Y, segment.start.Y, segment.end.Y, first, last)
            && intersectsWithLine_impl_1d(MinEdge.Z, MaxEdge.Z, segment.start.Z, segment.end.Z, first, last);
    }

    vector3d<T> MinEdge;
    vector3d<T> MaxEdge;
};
}

// Delays the expansion of this operator, as "used" did in round 11.
template core::vector3d<float> core::vector3d<float>::operator+(const core::vector3d<float> &) const;

namespace scene {
class ISceneNode {
public:
    virtual void unknown_slot_000();
    virtual void unknown_slot_004();
    virtual void unknown_slot_008();
    virtual void unknown_slot_00c();
    virtual void unknown_slot_010();
    virtual void unknown_slot_014();
    virtual void unknown_slot_018();
    virtual void unknown_slot_01c();
    virtual void unknown_slot_020();
    virtual void unknown_slot_024();
    virtual void unknown_slot_028();
    virtual void unknown_slot_02c();
    virtual void unknown_slot_030();
    virtual void unknown_slot_034();
    virtual void unknown_slot_038();
    virtual void unknown_slot_03c();
    virtual void unknown_slot_040();
    virtual void unknown_slot_044();
    virtual const core::aabbox3d<float> &getTransformedBoundingBox() const;
};
}
}

typedef glitch::core::vector3d<float> vector3df;

// Description shared by all objects of a type.
struct ObjectType {
    enum { CATEGORY_CHARACTER = 10 };

    unsigned char unknown_00[16];
    int category;
};

class b2Fixture {
public:
    unsigned char unknown_00[32];
    void *body;
};

class LevelObject {
public:
    virtual void unknown_slot_000();
    virtual void unknown_slot_004();
    virtual void unknown_slot_008();
    virtual void unknown_slot_00c();
    virtual void unknown_slot_010();
    virtual void unknown_slot_014();
    virtual void unknown_slot_018();
    virtual void unknown_slot_01c();
    virtual void unknown_slot_020();
    virtual void unknown_slot_024();
    virtual void unknown_slot_028();
    virtual void unknown_slot_02c();
    virtual void unknown_slot_030();
    virtual void unknown_slot_034();
    virtual void unknown_slot_038();
    virtual void unknown_slot_03c();
    virtual void unknown_slot_040();
    virtual void unknown_slot_044();
    virtual void unknown_slot_048();
    virtual void unknown_slot_04c();
    virtual void unknown_slot_050();
    virtual void unknown_slot_054();
    virtual void unknown_slot_058();
    virtual void unknown_slot_05c();
    virtual void unknown_slot_060();
    virtual void unknown_slot_064();
    virtual bool IsVisible() const;
    virtual vector3df GetPosition() const;
    virtual void unknown_slot_070();
    virtual void unknown_slot_074();
    virtual void unknown_slot_078();
    virtual void unknown_slot_07c();
    virtual void unknown_slot_080();
    virtual void unknown_slot_084();
    virtual void unknown_slot_088();
    virtual void *getBody() const;
    virtual void unknown_slot_090();
    virtual void unknown_slot_094();
    virtual bool isDead() const;
    virtual void unknown_slot_09c();
    virtual void unknown_slot_0a0();
    virtual void unknown_slot_0a4();
    virtual void unknown_slot_0a8();
    virtual void unknown_slot_0ac();
    virtual void unknown_slot_0b0();
    virtual void unknown_slot_0b4();
    virtual glitch::scene::ISceneNode *getSkinMesh();
    virtual const glitch::core::aabbox3d<float> &getBoundingBox();
    virtual void unknown_slot_0c0();
    virtual void unknown_slot_0c4();
    virtual void unknown_slot_0c8();
    virtual void unknown_slot_0cc();
    virtual void unknown_slot_0d0();
    virtual void unknown_slot_0d4();
    virtual void unknown_slot_0d8();
    virtual void unknown_slot_0dc();
    virtual void unknown_slot_0e0();
    virtual void unknown_slot_0e4();
    virtual void unknown_slot_0e8();
    virtual void unknown_slot_0ec();
    virtual void unknown_slot_0f0();
    virtual void unknown_slot_0f4();
    virtual void unknown_slot_0f8();
    virtual void unknown_slot_0fc();
    virtual void unknown_slot_100();

    bool isEnabled() const;
    bool isVisibleOnScreen();
    bool TestRay(const vector3df &start, const vector3df &direction, bool unknown1, bool unknown2, bool unknown3,
                 bool unknown4, vector3df *hit, vector3df *normal, b2Fixture **fixture, int *unknown5);

    int unknown_04;
    unsigned int flags;
    unsigned char unknown_0c[8];
    LevelObject *next;
    unsigned char unknown_18[0x4c - 0x18];
    const ObjectType *type;
    unsigned char unknown_50[0x884 - 0x50];
};

class Vehicle : public LevelObject {
};

class Character : public LevelObject {
public:
    virtual void unknown_slot_104();
    virtual void unknown_slot_108();
    virtual void unknown_slot_10c();
    virtual void unknown_slot_110();
    virtual void unknown_slot_114();
    virtual void unknown_slot_118();
    virtual void unknown_slot_11c();
    virtual void unknown_slot_120();
    virtual void unknown_slot_124();
    virtual void unknown_slot_128();
    virtual void unknown_slot_12c();
    virtual void unknown_slot_130();
    virtual void unknown_slot_134();
    virtual void unknown_slot_138();
    virtual void unknown_slot_13c();
    virtual Vehicle *getVehicle() const;

    bool hasFlags(unsigned long long mask) const { return (characterFlags & mask) == mask; }

    int unknown_884;
    unsigned char unknown_888[0x8b8 - 0x888];
    unsigned long long characterFlags;
};

class Player : public Character {
public:
    static Player *s_player;
};

class GameObjectManager {
public:
    LevelObject *GetFirst(int list) const;

    static GameObjectManager sGom;
};

class HudScreen {
public:
    LevelObject *getClickedTarget(glitch::core::line3d<float> ray, bool charactersOnly) const;
};

typedef glitch::core::aabbox3d<float> Box;
typedef std::vector<Box, GameAllocator<Box> > BoxList;

namespace std {
// Retail calls the shared copy.
template <> size_t BoxList::size() const;
}

extern bool gDebugScreenTargeting;
extern BoxList boxes;
extern BoxList tboxes;

// Returns the first object whose enlarged bounding box the ray meets and that the player can see.
// The box grows with the distance.
LevelObject *HudScreen::getClickedTarget(glitch::core::line3d<float> ray, bool charactersOnly) const
{
    for (LevelObject *object = GameObjectManager::sGom.GetFirst(0); object; object = object->next) {
        if (charactersOnly && object->type->category != ObjectType::CATEGORY_CHARACTER)
            continue;
        // The results of these calls are not used.
        object->isEnabled();
        object->IsVisible();
        object->isVisibleOnScreen();
        Player::s_player->getVehicle();
        object->isDead();
        if (!object->isEnabled() || !object->IsVisible() || !object->isVisibleOnScreen() || !(object->flags & 4)
            || object == Player::s_player->getVehicle() || object->isDead())
            continue;
        if (object->type->category == ObjectType::CATEGORY_CHARACTER && static_cast<Character *>(object)->unknown_884
            && static_cast<Character *>(object)->hasFlags(0x100))
            continue;
        glitch::scene::ISceneNode *mesh = object->getSkinMesh();
        Box box;
        if (mesh)
            box = mesh->getTransformedBoundingBox();
        else
            box = object->getBoundingBox();
        float padding = glitch::core::clamp(object->GetPosition().getDistanceFromSQ(ray.start) / 40000.0f, 1.0f, 300.0f);
        if (object->type->category == ObjectType::CATEGORY_CHARACTER && (Player::s_player->characterFlags & 1))
            padding *= 2.0f;
        if (gDebugScreenTargeting)
            boxes.push_back(box);
        const vector3df center = box.getCenter();
        vector3df lower = box.MinEdge - center;
        lower.normalize();
        vector3df upper = box.MaxEdge - center;
        upper.normalize();
        Box padded(box);
        padded.MinEdge = box.MinEdge + lower * padding;
        padded.MaxEdge = box.MaxEdge + upper * padding;
        if (gDebugScreenTargeting)
            tboxes.push_back(padded);
        if (!padded.intersectsWithSegment(ray))
            continue;
        const vector3df direction = ray.getVector();
        vector3df hit;
        vector3df normal;
        b2Fixture *fixture = 0;
        Player::s_player->TestRay(ray.start, direction, true, true, false, true, &hit, &normal, &fixture, 0);
        if (!fixture || fixture->body == object->getBody())
            return object;
        float hitDistance = hit.getDistanceFromSQ(Player::s_player->GetPosition());
        float distance = object->GetPosition().getDistanceFromSQ(Player::s_player->GetPosition());
        if (distance <= hitDistance)
            return object;
    }
    return 0;
}
