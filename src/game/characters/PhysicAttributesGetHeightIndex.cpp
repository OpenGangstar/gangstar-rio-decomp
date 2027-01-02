// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
// Adapted from the Miami Vindication reconstruction.
#include "PhysicAttributes.h"

namespace glf {
class Console {
public:
    static void Println(const char *format, ...);
};
} // namespace glf

// The names of the three helpers are inferred.
static inline vector3df difference(const vector3df &a, const vector3df &b)
{
    vector3df result(a);
    result.X -= b.X;
    result.Y -= b.Y;
    result.Z -= b.Z;
    return result;
}

static inline vector3df getCenter(const vector3df &a, const vector3df &b, const vector3df &c)
{
    vector3df sum(a.X + b.X, a.Y + b.Y, a.Z + b.Z);
    sum += c;
    return sum / 3.0f;
}

// Fitted: the null test is repeated here. GCC removes it as well.
static inline vector3df getCenter(const PhysicInfo *info)
{
    if (!info)
        return vector3df();
    return getCenter(info->vertex0, info->vertex1, info->vertex2);
}

// The height of the ground below a position, seen from the triangle that the record holds. When the position has left
// the triangle, the search goes on in the neighbour behind the crossed edge.
float PhysicAttributes::GetHeight(int index, const vector3df &position, bool crossing, bool exact)
{
    PhysicInfo *const info = &m_infos[index];
    const vector3df pa = difference(position, info->vertex0);
    const vector3df pb = difference(position, info->vertex1);
    const vector3df pc = difference(position, info->vertex2);
    const vector3df ab = difference(info->vertex1, info->vertex0);
    const vector3df bc = difference(info->vertex2, info->vertex1);
    const vector3df ca = difference(info->vertex0, info->vertex2);

    info->triangle.getFlags()->lastUsed = s_currentUsed;

    float height;
    if (pa.Y * ab.X - pa.X * ab.Y < 0.0f &&
        (!crossing || SegmentsIntersect(info->position, position, info->vertex0, info->vertex1))) {
        height = GetHeightForTriangleUID(index, info->triangle.getTriangle().neighbors[0], info, position, crossing);
        if (height != 999999.0f)
            return height;
    }
    if (pb.Y * bc.X - pb.X * bc.Y < 0.0f &&
        (!crossing || SegmentsIntersect(info->position, position, info->vertex1, info->vertex2))) {
        height = GetHeightForTriangleUID(index, info->triangle.getTriangle().neighbors[1], info, position, crossing);
        if (height != 999999.0f)
            return height;
    }
    if (pc.Y * ca.X - pc.X * ca.Y < 0.0f &&
        (!crossing || SegmentsIntersect(info->position, position, info->vertex2, info->vertex0))) {
        height = GetHeightForTriangleUID(index, info->triangle.getTriangle().neighbors[2], info, position, crossing);
        if (height != 999999.0f)
            return height;
    }

    const float inverse = 1.0f / (ab.X * -ca.Y + ab.Y * ca.X);
    const float u = ((position.X - info->vertex1.X) * (info->vertex1.Y - info->vertex2.Y) -
                     (info->vertex1.X - info->vertex2.X) * (position.Y - info->vertex1.Y)) * inverse;
    const float v = ((position.X - info->vertex2.X) * (info->vertex2.Y - info->vertex0.Y) -
                     (info->vertex2.X - info->vertex0.X) * (position.Y - info->vertex2.Y)) * inverse;
    const float w = 1.0f - v - u;
    if (u < 0.0f || u > 1.0f || v < 0.0f || v > 1.0f || w < 0.0f || w > 1.0f) {
        // Fitted: GCC removes the null test, since the record was read before. It only lowers the estimate for
        // the message block.
        if (info && (index == 0 || !exact)) {
            const vector3df center = getCenter(info);
            glf::Console::Println("ERROR: barycentric coord found is outside current triangle. "
                                  "Current triangle center pos is: %f %f %f\n",
                                  center.X, center.Y, center.Z);
            int material = 0;
            SetHeightAttributes(position, *info, 0.0f, material);
        }
        return 999999.0f;
    }
    return ab.Z * v + info->vertex0.Z - w * ca.Z;
}
