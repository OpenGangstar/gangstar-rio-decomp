// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
#define PHYSIC_VECTOR_OPERATORS_CALLED
#define PHYSIC_CROSS_PRODUCT_CALLED
#include "PhysicAttributes.h"

static inline const float &min_(const float &a, const float &b) { return a < b ? a : b; }

static inline const float &max_(const float &a, const float &b) { return a < b ? b : a; }

static inline vector3df difference(const vector3df a, const vector3df b)
{
    vector3df result(a);
    result.X -= b.X;
    result.Y -= b.Y;
    result.Z -= b.Z;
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
    return minimumX > position.X || position.X > maximumX || minimumY > position.Y || position.Y > maximumY;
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
            return position.Z;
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
        if (p0.Y * e0.X - p0.X * e0.Y < 0.0f) {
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
        if (p1.Y * e1.X - p1.X * e1.Y < 0.0f) {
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
        if (p2.Y * e2.X - p2.X * e2.Y < 0.0f) {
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
        const float inverse = 1.0f / ((info.vertex1.X - info.vertex0.X) * -(info.vertex0.Y - info.vertex2.Y)
                                      + (info.vertex1.Y - info.vertex0.Y) * (info.vertex0.X - info.vertex2.X));
        const float u = ((position.X - info.vertex1.X) * (info.vertex1.Y - info.vertex2.Y)
                         - (info.vertex1.X - info.vertex2.X) * (position.Y - info.vertex1.Y)) * inverse;
        const float v = ((position.X - info.vertex2.X) * (info.vertex2.Y - info.vertex0.Y)
                         - (info.vertex2.X - info.vertex0.X) * (position.Y - info.vertex2.Y)) * inverse;
        height = info.vertex0.Z + v * (info.vertex1.Z - info.vertex0.Z)
                 - (1.0f - v - u) * (info.vertex0.Z - info.vertex2.Z);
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
        const float minimumX = min_(min_(c.X, b.X), a.X);
        const float minimumY = min_(min_(c.Y, b.Y), a.Y);
        const float maximumX = max_(a.X, max_(b.X, c.X));
        const float maximumY = max_(a.Y, max_(b.Y, c.Y));
        if (isOutside(position, minimumX, minimumY, maximumX, maximumY))
            continue;
        const vector3df pa = copyOf(position - a);
        const vector3df pb = copyOf(position - b);
        const vector3df pc = copyOf(position - c);
        const vector3df ab = copyOf(b - a);
        const vector3df bc = copyOf(c - b);
        const vector3df ca = copyOf(a - c);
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
        if (!isBlocked(*next.getNeighborsFlag())) {
            const float best = position.Z + offset - height;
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
            const float best = position.Z + offset - info.maxHeight;
            if (offset * 0.5f > distance && (distance > best || best < 0.0f)) {
                info.maxHeight = nextHeight;
                const vector3df &normal = (c - b).crossProduct(a - b).normalize();
                info.planeNormal.set(-normal.X, -normal.Y, -normal.Z);
            }
        }
    }
    info.normal = (info.vertex2 - info.vertex1).crossProduct(info.vertex0 - info.vertex1).normalize();
    return height;
}
