// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
#define PHYSIC_VECTOR_OPERATORS_CALLED
#define PHYSIC_CROSS_PRODUCT_CALLED
#include "PhysicAttributes.h"

static inline const float &min_(const float &a, const float &b) { return a < b ? a : b; }

static inline const float &max_(const float &a, const float &b) { return a < b ? b : a; }

static inline vector3df difference(const vector3df a, const vector3df b)
{
    vector3df result(a);
    result.v[0] -= b.v[0];
    result.v[1] -= b.v[1];
    result.v[2] -= b.v[2];
    return result;
}

// The copies that the inlined arguments leave decide the registers of the vectors below.
static inline vector3df copyOf(const vector3df value) { return value; }

// "used" keeps this for the late inliner, as retail's own accessor is inlined only at these two calls.
// Stand-in for callers elsewhere in the retail file: without used PhysicAttributes::SetHeightAttributes does not match.
__attribute__((used)) static inline NeighborsFlag *flagsOf(const TriangleUID &triangle)
{
    return triangle.getFlags();
}

static inline bool isBlocked(const NeighborsFlag &flags) { return flags.unknown_1 || flags.unknown_2; }

static inline bool isOutside(const vector3df &position, float minimumX, float minimumY, float maximumX, float maximumY)
{
    return minimumX > position.v[0] || position.v[0] > maximumX || minimumY > position.v[1] || position.v[1] > maximumY;
}

static inline const TriangleUID &cornerAt(const TriangleUID *corners, int index)
{
    return corners[index];
}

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
            return position.v[2];
        info.triangle = triangle;
        triangle.getHeightmapPositions(info.vertex0, info.vertex1, info.vertex2);
    } else {
        flagsOf(info.triangle)->lastUsed = s_currentUsed;
        const vector3df p0 = difference(position, info.vertex0);
        const vector3df p1 = difference(position, info.vertex1);
        const vector3df p2 = difference(position, info.vertex2);
        const vector3df e0 = difference(info.vertex1, info.vertex0);
        const vector3df e1 = difference(info.vertex2, info.vertex1);
        const vector3df e2 = difference(info.vertex0, info.vertex2);
        if (p0.v[1] * e0.v[0] - p0.v[0] * e0.v[1] < 0.0f) {
            TriangleUID next = triangle.getTriangle().neighbors[0];
            if (!next.isValid() || isBlocked(*next.getNeighborsFlag())
                || next.getNeighborsFlag()->lastUsed == s_currentUsed) {
                next = GetTriangleFromPos(position, height);
                if (height == 999999.0f)
                    return position.v[2];
            }
            info.triangle = next;
            next.getHeightmapPositions(info.vertex0, info.vertex1, info.vertex2);
            return SetHeightAttributes(position, info, offset, calls);
        }
        if (p1.v[1] * e1.v[0] - p1.v[0] * e1.v[1] < 0.0f) {
            TriangleUID next = triangle.getTriangle().neighbors[1];
            if (!next.isValid() || isBlocked(*next.getNeighborsFlag())
                || next.getNeighborsFlag()->lastUsed == s_currentUsed) {
                next = GetTriangleFromPos(position, height);
                if (height == 999999.0f)
                    return position.v[2];
            }
            info.triangle = next;
            next.getHeightmapPositions(info.vertex0, info.vertex1, info.vertex2);
            return SetHeightAttributes(position, info, offset, calls);
        }
        if (p2.v[1] * e2.v[0] - p2.v[0] * e2.v[1] < 0.0f) {
            TriangleUID next = triangle.getTriangle().neighbors[2];
            if (!next.isValid() || isBlocked(*next.getNeighborsFlag())
                || next.getNeighborsFlag()->lastUsed == s_currentUsed) {
                next = GetTriangleFromPos(position, height);
                if (height == 999999.0f)
                    return position.v[2];
            }
            info.triangle = next;
            next.getHeightmapPositions(info.vertex0, info.vertex1, info.vertex2);
            return SetHeightAttributes(position, info, offset, calls);
        }
        const float inverse = 1.0f / ((info.vertex1.v[0] - info.vertex0.v[0]) * -(info.vertex0.v[1] - info.vertex2.v[1])
                                      + (info.vertex1.v[1] - info.vertex0.v[1]) * (info.vertex0.v[0] - info.vertex2.v[0]));
        const float u = ((position.v[0] - info.vertex1.v[0]) * (info.vertex1.v[1] - info.vertex2.v[1])
                         - (info.vertex1.v[0] - info.vertex2.v[0]) * (position.v[1] - info.vertex1.v[1])) * inverse;
        const float v = ((position.v[0] - info.vertex2.v[0]) * (info.vertex2.v[1] - info.vertex0.v[1])
                         - (info.vertex2.v[0] - info.vertex0.v[0]) * (position.v[1] - info.vertex2.v[1])) * inverse;
        height = info.vertex0.v[2] + v * (info.vertex1.v[2] - info.vertex0.v[2])
                 - (1.0f - v - u) * (info.vertex0.v[2] - info.vertex2.v[2]);
    }

    // The plane of the lowest blocked triangle above the position.
    info.maxHeight = 999999.0f;
    info.planeNormal.set(0.0f, 0.0f, -1.0f);
    const HeightmapTriangle &ground = triangle.getTriangle();
    const int count = ground.cornerNeighborCount;
    const int total = count + 3;
    const TriangleUID *const corners = count ? &gPhysicMgr.cornerNeighbors[ground.firstCornerNeighbor] : 0;
    TriangleUID next;
    for (int i = 0; i < total; ++i) {
        if (i < 3)
            next = triangle.getTriangle().neighbors[i];
        else
            next = cornerAt(corners, i - 3);
        if (!next.isValid() || !isBlocked(*flagsOf(next))) {
            if (i < 3)
                continue;
            next.getHeightmapPositions(a, b, c);
        } else {
            next.getHeightmapPositions(a, c, b);
        }
        if (a == b || a == c || b == c)
            continue;
        const float minimumX = min_(min_(c.v[0], b.v[0]), a.v[0]);
        const float minimumY = min_(min_(c.v[1], b.v[1]), a.v[1]);
        const float maximumX = max_(a.v[0], max_(b.v[0], c.v[0]));
        const float maximumY = max_(a.v[1], max_(b.v[1], c.v[1]));
        if (isOutside(position, minimumX, minimumY, maximumX, maximumY))
            continue;
        const vector3df pa = copyOf(position - a);
        const vector3df pb = copyOf(position - b);
        const vector3df pc = copyOf(position - c);
        const vector3df ab = copyOf(b - a);
        const vector3df bc = copyOf(c - b);
        const vector3df ca = copyOf(a - c);
        if (pa.v[1] * ab.v[0] - pa.v[0] * ab.v[1] < 0.0f || pb.v[1] * bc.v[0] - pb.v[0] * bc.v[1] < 0.0f || pc.v[1] * ca.v[0] - pc.v[0] * ca.v[1] < 0.0f)
            continue;
        const float area = ab.v[0] * -ca.v[1] + ab.v[1] * ca.v[0];
        if (area == 0.0f)
            continue;
        const float inverse = 1.0f / area;
        const float u = ((position.v[0] - b.v[0]) * (b.v[1] - c.v[1]) - (b.v[0] - c.v[0]) * (position.v[1] - b.v[1])) * inverse;
        const float v = ((position.v[0] - c.v[0]) * (c.v[1] - a.v[1]) - (c.v[0] - a.v[0]) * (position.v[1] - c.v[1])) * inverse;
        const float nextHeight = a.v[2] + v * ab.v[2] - (1.0f - v - u) * ca.v[2];
        const float distance = position.v[2] + offset - nextHeight;
        if (!isBlocked(*next.getNeighborsFlag())) {
            const float best = position.v[2] + offset - height;
            if (distance > 0.0f && (distance < best || best < 0.0f)) {
                height = nextHeight;
                info.active = true;
                info.triangle = next;
                info.vertex0 = a;
                info.vertex1 = b;
                info.vertex2 = c;
                info.position = position;
            }
        } else {
            const float best = position.v[2] + offset - info.maxHeight;
            if (offset * 0.5f > distance && (distance > best || best < 0.0f)) {
                info.maxHeight = nextHeight;
                const vector3df &normal = (c - b).crossProduct(a - b).normalize();
                info.planeNormal.set(-normal.v[0], -normal.v[1], -normal.v[2]);
            }
        }
    }
    info.normal = (info.vertex2 - info.vertex1).crossProduct(info.vertex0 - info.vertex1).normalize();
    return height;
}
