// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
// Not matching: 3,472 bytes as in retail, 6 of 868 words differ. All of them are registers or the order of operands.
// Open:
//   - In the last branch of the Y axis the difference "minimum - start" uses the register of "start" instead of the one of
//     the edge (two words).
//   - The operands of two comparisons of pointers in front of and in the last copy loop (two words, and two calls of the
//     library that differ in name only). That is a question of SSA numbers; moving "padded" corrected it in round 20.
// Round 21, six attempts (24 words became 6):
//   - Solved: all float registers but one. IRA takes the values in the order of their use frequencies, so what counts is
//     the sum of the block frequencies: limit "first" above the X length, and Y "start" above Y length above Y "end".
//     The plain test misses the first by 2 percent. isInside() as an inline function adds to the blocks behind it, because
//     GCC threads the jump without correcting the frequencies. Its two returns matter: with one "&&" the order of
//     Y "start" and Y length is lost. The function is inferred from these frequencies.
//   - The same helper for the other direction too corrects the difference above, but exchanges two cold blocks (52 words).
//     20 other forms of that second test give 6 to 58 words.
//   - The instance of getVector() of round 20 worked only through the frequency of the blocks behind the test (4241 for 4855).
//   - No effect: by-reference and combined helpers for the two limits (by-value ones are worse); nested conditions; "return" at the end of
//     the loop. Worse: the visibility test in a helper, one variable for the result.
// Round 20, six attempts (26 words became 24):
//   - Solved: the order of the operands in "padding * Z". One vector serves for both offsets from the centre, and the
//     padding comes from an inline function (by value). Either change alone is not enough. The padded box is declared
//     in front of the centre and assigned later; that gives the comparison of the last copy loop.
//   - An explicit instance of line3d<float>::getVector() puts s12 and s13 right, but exchanges s10 and s11 (Y axis) and
//     turns the comparison of the last copy loop: 33 words. This is the next place to work on.
//   - No effect: the padding as a second variable, assigned later, or doubled through a reference; the order of the
//     declarations; minimum, maximum and centre assigned later; the limits of the segment in the caller or in an
//     overload with two references; 11 other forms of the axis length and of the direction.
//   - Larger: the length computed in both branches (+12 bytes) or written out in each division (+52), the direction
//     taken before the test (+100) or as an argument (+116), "last" tested before "first" (-28).
// Round 19, section a (vector growth), two attempts, solved:
//   - The declared specialisation of BoxList::size() was wrong. Retail only calls its shared copy because GCC does not
//     expand it there; with the ordinary member the copy loops of both growths continue as in retail (+16 bytes).
//   - 13 forms of push_back(), _M_check_len(), _M_allocate() and the copy helpers in a scratch header change nothing.
// Round 19, section b (registers and operands), six attempts:
//   - "lower" and "upper" declared first and assigned later: the comparison in front of the copy loops is right.
//   - intersectsWithLine_impl_1d() now equals retail's own copy (0x40e28c) when it is compiled alone: the last test is
//     "!(outEnd < outStart)". It changes nothing in this function.
//   - No effect: 16 further forms of the one-axis test, 13 of the segment test and the vector operators, 23 of
//     normalize(), the padding and the products, 22 sets of instances that retail holds. An explicit instance of
//     operator- makes GCC read the ray again (+24 instructions).
// Round 18, twelve attempts (two sections):
//   - From gangstar-mv-decomp (src/game/hud/Screen.cpp): the two corners as named constants, "upper" times the padding
//     in front.
//   - TestRay() takes the direction by value, as its retail name says. This gives the stack order of the three vectors.
//   - getVector() works on a copy of "start". Without it GCC reads the ray again after it has stored the direction (+24
//     instructions). The form of the copy is inferred; an operator- with its argument by value does the same, but
//     retail's name of that operator has a reference.
//   - clamp() tests the upper limit first. Before the other changes this moved the block of 300; now it is right.
//   - isCharacter() as a member, or a bool for the whole condition, gives the head of the loop.
//   - "return !(outStart > outEnd)" corrected s11 and s14.
//   - No effect on the growths: 46 forms of the copy loop, the capacity test, the iterators and explicit library
//     instances in a scratch copy of the header, and 25 compiler flags as a diagnosis. An explicit instance of the
//     iterators' operator- stays a call here. 23 forms of the one-axis test leave s12 and s13 as they are.
// Earlier rounds (11 and 12): the explicit instance of operator+ below delays its expansion, so that the edges of the
// box get their names after the ends of the segment; that gives the comparisons retail's order of operands. Flags were
// tried without success.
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
    vector3d<T> getVector() const
    {
        // The copy makes GCC read all of "start" before it stores the result.
        return end - vector3d<T>(start);
    }

    vector3d<T> start;
    vector3d<T> end;
};

// Whether the part from "low" to "high" touches the one between the limits.
template <class T> inline bool isInside(T low, T high, T minimum, T maximum)
{
    if (low > maximum)
        return false;
    return !(high < minimum);
}
template <class T> inline const T &max_(const T &a, const T &b) { return a < b ? b : a; }
template <class T> inline const T &min_(const T &a, const T &b) { return b < a ? b : a; }
template <class T> inline T clamp(const T &value, const T &low, const T &high)
{
    return value > high ? high : value < low ? low : value;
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
            if (!isInside(start, end, minimum, maximum))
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
        return !(outEnd < outStart);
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

    bool isCharacter() const { return type->category == ObjectType::CATEGORY_CHARACTER; }
    bool isEnabled() const;
    bool isVisibleOnScreen();
    bool TestRay(const vector3df &start, vector3df direction, bool unknown1, bool unknown2, bool unknown3,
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


extern bool gDebugScreenTargeting;
extern BoxList boxes;
extern BoxList tboxes;

// Characters get twice the padding when the player has the first flag.
inline float paddingFor(float padding, bool doubled) { return doubled ? padding * 2.0f : padding; }

// Returns the first object whose enlarged bounding box the ray meets and that the player can see.
// The box grows with the distance.
LevelObject *HudScreen::getClickedTarget(glitch::core::line3d<float> ray, bool charactersOnly) const
{
    for (LevelObject *object = GameObjectManager::sGom.GetFirst(0); object; object = object->next) {
        if (charactersOnly && !object->isCharacter())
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
        const float padding = paddingFor(glitch::core::clamp(object->GetPosition().getDistanceFromSQ(ray.start) / 40000.0f, 1.0f, 300.0f), object->type->category == ObjectType::CATEGORY_CHARACTER && (Player::s_player->characterFlags & 1));
        if (gDebugScreenTargeting)
            boxes.push_back(box);
        vector3df offset;
        Box padded;
        const vector3df center = box.getCenter();
        offset = box.MinEdge - center;
        const vector3df minimum = box.MinEdge + offset.normalize() * padding;
        offset = box.MaxEdge - center;
        const vector3df maximum = offset.normalize() * padding + box.MaxEdge;
        padded = Box(minimum, maximum);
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
