// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
// Positions on the current path.
#define PHYSIC_VECTOR_OPERATORS_CALLED
#include "../../src/game/characters/PhysicAttributes.h"

// Partial views. The names of the flags are not known.
struct CharacterType {
    enum { TYPE_FLAG_02 = 0x2 };

    unsigned char unknown_00[24];
    unsigned long long flags;
};

class Character {
public:
    enum { STATE_100 = 0x100, STATE_800000 = 0x800000 };

    // The switch keeps the second test out of line, as in retail.
    bool isDriving() const
    {
        switch (hasState(STATE_100)) {
        case false:
            return false;
        default:
            return hasState(STATE_800000);
        }
    }
    bool hasState(unsigned long long state) const { return (m_state & state) == state; }
    bool isDriver() const { return (m_type->flags & CharacterType::TYPE_FLAG_02) != 0; }

private:
    unsigned char unknown_00[76];
    CharacterType *m_type;
    unsigned char unknown_50[2152];
    unsigned long long m_state; // 0x8b8
};

static inline bool hasNoNeighborInLayer(const HeightmapTriangle &triangle, unsigned char layer)
{
    return triangle.getNeighborLayer(0) != layer && triangle.getNeighborLayer(1) != layer &&
           triangle.getNeighborLayer(2) != layer;
}

static inline bool isRoadLayer(const TriangleUID &triangle)
{
    const HeightmapSegment &segment = triangle.getSegment();
    const int layer = triangle.getLayerIndex();
    return layer == segment.materials[1] || layer == segment.materials[2] || layer == segment.materials[3];
}

// Not matching: retail loads the segment array into r0 before the last layer test, this into r2; 2 of 330 words.
// The allocator joins the array's start with the pointer to the segment, which is in r2, because a copy links them and
// they do not conflict. In retail the start conflicts with r2. Tried: 11 forms of the layer test with accessors, a
// pointer to the materials, a loop, exchanged operands and a helper per material.
// Round 11, three attempts (117 forms), no effect: a local for the array's start, the manager, the element or the materials;
// "used" helpers for them; named conditions for the lane test, whole and in parts.
// Round 12, two attempts (24 and 48 forms) with -fno-unit-at-a-time, no effect: other bodies of vector::operator[] and of
// getSegment(), other layer tests, the triangle by value. In one file with the other functions of the class it is no closer.
// Round 14, one attempt (48 forms), no effect or more differences: the layer test with several returns, a local flag or in
// steps; the whole condition as a flag, inverted or nested; extern template for vector::operator[].
// Round 16, one attempt (48 forms), no effect or more differences: other forms of the three returns, which come last in the
// function, with other forms of the layer test. The allocator gives the pointer r2 first; the array's start then takes r2
// as the cheapest register, because nothing keeps the two apart. What makes them conflict in retail is not known.
// The point where the path crosses into the next triangle: in the middle of the shared edge, or in the current lane.
vector3df PhysicAttributes::GetPathPos(int index, vector3df, bool useLane)
{
    if (index >= m_pathLength - 1)
        return m_pathTarget;
    const TriangleUID current = m_path[index];
    const TriangleUID next = m_path[index + 1];
    const unsigned char edge = m_pathDirections[index];
    if (edge > 2)
        return GetTriCenter(current);
    const vector3df a = current.getHeightmapPosition(edge);
    const vector3df b = current.getHeightmapPosition((edge + 1) % 3);
    if (useLane) {
        int laneCount;
        if (current.getLayer().hasIntersections) {
            laneCount = current.getWrongWay().secondLaneCount;
            if (current.isIntersection()) {
                if (edge == current.getWrongWay().direction - 1) {
                    laneCount = current.getWrongWay().firstLaneCount;
                } else if (edge == current.getWrongWay().direction % 3) {
                    laneCount = current.getWrongWay().secondLaneCount;
                } else {
                    switch (next.getLayer().hasIntersections) {
                    case false:
                        break;
                    default:
                        const HeightmapTriangle &triangle = current.getTriangle();
                        if (!hasNoNeighborInLayer(triangle, current.getSegment().materials[0]))
                            laneCount = next.getWrongWay().firstLaneCount;
                        else
                            laneCount = next.getWrongWay().secondLaneCount;
                    }
                }
            }
            if (laneCount == 0)
                laneCount = 1;
        } else {
            const unsigned int crossing = current.getSegment().materials[1];
            laneCount = crossing == current.getLayerIndex() ? 2 : 1;
        }
        if (!m_body || !m_body->GetUserData() || !m_body->GetUserData()->object ||
            !m_body->GetUserData()->object->isDriver() || m_body->GetUserData()->object->isDriving() ||
            isRoadLayer(current))
            return a + (b - a) * (m_infos->lane * 2.0f - 1.0f) / (laneCount * 2.0f) + vector3df(0.0f, 0.0f, 3.0f);
        return a + (b - a) * 1.0f / (laneCount * 2.0f * 8.33333f) + vector3df(0.0f, 0.0f, 3.0f);
    }
    return (a + b) / 2.0f + vector3df(0.0f, 0.0f, 3.0f);
}
