// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
// Not matching: 2988 bytes, retail 3000. Sections, by retail offset:
//   0x000 marks the triangle, reads the corners           different, 4 of 70 instructions
//   0x118 position outside the first and second edge      different, 34 of 99 instructions
//   0x2a4 no triangle yet, start of the neighbour loop    different, 85 of 138 instructions
//   0x4cc position outside the third edge                 different, 19 of 51 instructions
//   0x598 neighbour, equal corners, height in the triangle different, 38 of 99 instructions
//   0x724 box and edge tests, height in the neighbour     different, 65 of 179 instructions
//   0x9f0 stores the ground or the plane                  different, 30 of 114 instructions
// Tried: the corners read once into locals, differences assigned to variables of the function (both nearer to retail),
// box limits as values and as references, both orders of the first condition, both orders of the box tests.
#define PHYSIC_VECTOR_OPERATORS_CALLED
#define PHYSIC_CROSS_PRODUCT_CALLED
#include "../../src/game/characters/PhysicAttributes.h"

static inline const float &min_(const float &a, const float &b) { return a < b ? a : b; }
static inline const float &max_(const float &a, const float &b) { return a < b ? b : a; }

// The side of the edge from `a` to `b` on which the position lies. Negative values are outside.
static inline float edgeSide(const vector3df &position, const vector3df &a, const vector3df &b)
{
    return (position.Y - a.Y) * (b.X - a.X) - (position.X - a.X) * (b.Y - a.Y);
}

static inline bool isBlocked(const NeighborsFlag &flags) { return flags.unknown_1 || flags.unknown_2; }

// Finds the ground below a position, starts with the triangle that the record holds and stores the triangle, its
// corners and its normal in the record. `calls` counts the nested calls.
float PhysicAttributes::SetHeightAttributes(const vector3df &position, PhysicInfo &info, float offset, int &calls)
{
    float height = -999999.0f;
    vector3df a(0.0f, 0.0f, 0.0f);
    vector3df b(0.0f, 0.0f, 0.0f);
    vector3df c(0.0f, 0.0f, 0.0f);
    ++calls;
    TriangleUID triangle = info.triangle;
    if (!triangle.isValid()) {
        triangle = GetTriangleFromPos(position, height);
        if (height == 999999.0f)
            return position.Z;
        info.triangle = triangle;
        triangle.getHeightmapPositions(info.vertex0, info.vertex1, info.vertex2);
    } else {
        info.triangle.getFlags()->lastUsed = s_currentUsed;
        const vector3df v0 = info.vertex0;
        const vector3df v1 = info.vertex1;
        const vector3df v2 = info.vertex2;
        if (edgeSide(position, v0, v1) < 0.0f) {
            TriangleUID next = triangle.getTriangle().neighbors[0];
            if (!next.isValid() || isBlocked(*next.getNeighborsFlag())
                || next.getNeighborsFlag()->lastUsed == s_currentUsed) {
                next = GetTriangleFromPos(position, height);
                if (height == 999999.0f)
                    return position.Z;
            }
            info.triangle = next;
            next.getHeightmapPositions(info.vertex0, info.vertex1, info.vertex2);
            return SetHeightAttributes(position, info, offset, calls);
        }
        if (edgeSide(position, v1, v2) < 0.0f) {
            TriangleUID next = triangle.getTriangle().neighbors[1];
            if (!next.isValid() || isBlocked(*next.getNeighborsFlag())
                || next.getNeighborsFlag()->lastUsed == s_currentUsed) {
                next = GetTriangleFromPos(position, height);
                if (height == 999999.0f)
                    return position.Z;
            }
            info.triangle = next;
            next.getHeightmapPositions(info.vertex0, info.vertex1, info.vertex2);
            return SetHeightAttributes(position, info, offset, calls);
        }
        if (edgeSide(position, v2, v0) < 0.0f) {
            TriangleUID next = triangle.getTriangle().neighbors[2];
            if (!next.isValid() || isBlocked(*next.getNeighborsFlag())
                || next.getNeighborsFlag()->lastUsed == s_currentUsed) {
                next = GetTriangleFromPos(position, height);
                if (height == 999999.0f)
                    return position.Z;
            }
            info.triangle = next;
            next.getHeightmapPositions(info.vertex0, info.vertex1, info.vertex2);
            return SetHeightAttributes(position, info, offset, calls);
        }
        const float inverse = 1.0f / ((v1.Y - v0.Y) * (v0.X - v2.X)
                                      - (v0.Y - v2.Y) * (v1.X - v0.X));
        const float u = ((position.X - v1.X) * (v1.Y - v2.Y)
                         - (v1.X - v2.X) * (position.Y - v1.Y)) * inverse;
        const float v = ((position.X - v2.X) * (v2.Y - v0.Y)
                         - (v2.X - v0.X) * (position.Y - v2.Y)) * inverse;
        height = v0.Z + v * (v1.Z - v0.Z)
                 - (1.0f - v - u) * (v0.Z - v2.Z);
    }

    // The plane of the lowest blocked triangle above the position.
    info.maxHeight = 999999.0f;
    info.planeNormal.set(0.0f, 0.0f, -1.0f);
    const HeightmapTriangle &ground = triangle.getTriangle();
    const int count = ground.cornerNeighborCount;
    const TriangleUID *const corners = count ? &gPhysicMgr.cornerNeighbors[ground.firstCornerNeighbor] : 0;
    TriangleUID next;
    vector3df pa, pb, pc, ab, bc, ca;
    for (int i = 0; i < 3 + count; ++i) {
        if (i < 3)
            next = triangle.getTriangle().neighbors[i];
        else
            next = corners[i - 3];
        if (next.isValid() && isBlocked(*next.getFlags())) {
            next.getHeightmapPositions(a, c, b);
        } else {
            if (i < 3)
                continue;
            next.getHeightmapPositions(a, b, c);
        }
        if (a == b || a == c || b == c)
            continue;
        const float minimumX = min_(min_(c.X, b.X), a.X);
        const float minimumY = min_(min_(c.Y, b.Y), a.Y);
        const float maximumX = max_(a.X, max_(b.X, c.X));
        const float maximumY = max_(a.Y, max_(b.Y, c.Y));
        if (position.X < minimumX || position.X > maximumX || position.Y < minimumY || position.Y > maximumY)
            continue;
        pa = position - a;
        pb = position - b;
        pc = position - c;
        ab = b - a;
        bc = c - b;
        ca = a - c;
        if (pa.Y * ab.X - pa.X * ab.Y < 0.0f || pb.Y * bc.X - pb.X * bc.Y < 0.0f || pc.Y * ca.X - pc.X * ca.Y < 0.0f)
            continue;
        const float area = ab.X * -ca.Y + ab.Y * ca.X;
        if (area == 0.0f)
            continue;
        const float inverse = 1.0f / area;
        const float u = ((position.X - b.X) * (b.Y - c.Y) - (b.X - c.X) * (position.Y - b.Y)) * inverse;
        const float v = ((position.X - c.X) * (c.Y - a.Y) - (c.X - a.X) * (position.Y - c.Y)) * inverse;
        const float nextHeight = a.Z + v * ab.Z - (1.0f - v - u) * ca.Z;
        const float distance = position.Z + offset - nextHeight;
        if (isBlocked(*next.getNeighborsFlag())) {
            if (distance < offset * 0.5f) {
                const float best = position.Z + offset - info.maxHeight;
                if (distance > best || best < 0.0f) {
                    info.maxHeight = nextHeight;
                    const vector3df normal = (c - b).crossProduct(a - b).normalize();
                    info.planeNormal.set(-normal.X, -normal.Y, -normal.Z);
                }
            }
        } else if (distance > 0.0f) {
            const float best = position.Z + offset - height;
            if (distance < best || best < 0.0f) {
                height = nextHeight;
                info.active = true;
                info.triangle = next;
                info.vertex0 = a;
                info.vertex1 = b;
                info.vertex2 = c;
                info.position = position;
            }
        }
    }
    info.normal = (info.vertex2 - info.vertex1).crossProduct(info.vertex0 - info.vertex1).normalize();
    return height;
}
