// FLAGS: -O3 -fno-strict-aliasing -fsigned-char -fno-tree-vrp -fno-unit-at-a-time
// -fno-tree-vrp is fitted, a stand-in for a source form that is not known.
// -fno-unit-at-a-time is fitted, a stand-in for a source form that is not known.
// Without -fno-tree-vrp the constructor and UpdateCurrentLane compare in another operand order; every other function
// here matches with or without it. That retail used this flag is not proved.
// -fno-unit-at-a-time compiles the functions in source order. CreateStaticCollisions needs it, because a new expression
// in front of it changes how GCC partitions the memory; it is not proved either.
// Partly adapted from the Miami Vindication and West Coast Hustle reconstructions of the same class.
#include "PhysicAttributes.h"

#define PHYSIC_ATTRIBUTES_FILE "e:\\HRP\\GangstarRio\\project_vs2008/../sources_spec/Game/World/PhysicAttributes.cpp"

namespace glf {
namespace Console {
void Println(const char *format, ...);
}
} // namespace glf

PhysicAttributes::PhysicAttributes(int count, b2Body *body, bool pooled) : m_poolId(-1), m_waterLevel(0.0f)
{
    m_infoCount = count;
    m_infos = new (PHYSIC_ATTRIBUTES_FILE, 2555, 2) PhysicInfo[count];
    m_pathLength = 0;
    m_pathIndex = 0;
    unknown_91 = false;
    m_pathTarget = vector3df(0.0f, 0.0f, 0.0f);
    m_pathTargetTriangle = TriangleUID();
    m_body = body;
    if (pooled) {
        for (int i = 0; i < POOL_SIZE; ++i) {
            if (!s_PoolID[i]) {
                m_poolId = i;
                s_PoolID[i] = true;
                break;
            }
        }
    }
    unknown_2c = false;
    m_up = vector3df(0.0f, 0.0f, 1.0f);
    m_minHeight = -999999.0f;
    unknown_60 = 0.0f;
    unknown_8c = -1;
    unknown_64 = false;
    unknown_65 = false;
    unknown_66 = false;
    unknown_6c = 0.0f;
    unknown_68 = 0.0f;
    unknown_74 = 0.0f;
    unknown_84 = false;
    unknown_85 = false;
    unknown_70 = 0.0f;
    m_maxHeight = 999999.0f;
    unknown_88 = 0;
    unknown_90 = false;
}

// Retail calls the TriangleList destructor on the early return below, and inlines it at the end of the function.
template std::vector<TriangleUID, GameAllocator<TriangleUID> >::~vector();

PhysicAttributes::~PhysicAttributes()
{
    if (m_poolId < 0)
        return;
    s_PoolID[m_poolId] = false;
    for (int i = 0; i < m_infoCount; ++i) {
        for (int j = 0; j < PhysicInfo::BODY_COUNT; ++j)
            ::DestroyBody(s_world, m_infos[i].bodies[j], true);
    }
    deleteArray(m_infos);
}

void PhysicAttributes::Init(const vector3df &position, float height)
{
    m_infos->position = position;
    GetHeight(position, height, 0, 0.0f);
    m_infos->position = position;
    m_infos->lastPosition = position;
    ResetPlaneGrounds();
    m_timer = -1;
}

int PhysicAttributes::FindMaterialID(TriangleUID triangle)
{
    if (triangle.isValid()) {
        const int layer = triangle.getLayerIndex();
        const HeightmapSegment &segment = triangle.getSegment();
        for (int i = 0; i < 8; ++i) {
            if (segment.materials[i] == layer)
                return i;
        }
    }
    return 8;
}

float PhysicAttributes::GetHeightFrom(int source, float height, const vector3df &position, int index)
{
    const PhysicInfo &from = m_infos[source];
    if (from.triangle.getValue() != 0xffff) {
        PhysicInfo &to = m_infos[index];
        to.triangle = from.triangle;
        to.vertex0 = from.vertex0;
        to.vertex1 = from.vertex1;
        to.vertex2 = from.vertex2;
        to.pathEdge = from.pathEdge;
        to.pathTriangle = from.pathTriangle;
        to.position = from.position;
    }
    return GetHeight(position, height, index, 0.0f);
}

float PhysicAttributes::GetWaterHeight(const vector3df &position)
{
    return sinf(fmodf((float)((unsigned int)(s_waterDt * 1000.0f) % 6000) / 6000.0f * 2500.0f
                   + __builtin_fabsf(position.v[0]), 2500.0f)
               / 2500.0f * 6.28318548f)
        * 15.0f
        + m_waterLevel;
}

vector3df PhysicAttributes::GetTriCenter(TriangleUID triangle)
{
    vector3df a, b, c;
    triangle.getHeightmapPositions(a, b, c);
    a += b;
    a += c;
    return a * (1.0f / 3.0f);
}

void PhysicAttributes::ResetPhysicInfo()
{
    for (int i = 0; i < m_infoCount; ++i) {
        m_infos[i].Reset(s_world);
        const bool first = i == 0;
        m_infos[i].onGround = first;
        m_infos[i].wasOnGround = first;
    }
}

void PhysicAttributes::ResetPlaneGrounds()
{
    m_up = vector3df(0.0f, 0.0f, 1.0f);
    m_waterLevel = 0.0f;
}

glitch::scene::ISceneNode *PhysicAttributes::GetSceneNodeFromID(glitch::scene::ISceneNode *node, int id)
{
    glitch::scene::ISceneNode::ChildIterator child = node->childrenBegin();
    if (node->getID() == id)
        return node;
    for (; child != node->childrenEnd(); ++child) {
        glitch::scene::ISceneNode *found = GetSceneNodeFromID(*child, id);
        if (found)
            return found;
    }
    return 0;
}

AStarNode PhysicAttributes::FindLowerCostNode(std::list<AStarNode, GameAllocator<AStarNode> > &nodes,
                                              std::_List_iterator<AStarNode> *lowest)
{
    float lowestCost = 3.4028235e+38f;
    for (std::_List_iterator<AStarNode> node = nodes.begin(); node != nodes.end(); ++node) {
        if (node->cost < lowestCost) {
            lowestCost = node->cost;
            *lowest = node;
        }
    }
    return **lowest;
}

// Octile distance in the ground plane.
float PhysicAttributes::AStarHeuristic(vector3df from, vector3df to)
{
    const float x = __builtin_fabsf(from.v[0] - to.v[0]);
    const float y = __builtin_fabsf(from.v[1] - to.v[1]);
    if (x > y)
        return y * 1.4f + (x - y);
    return x * 1.4f + (y - x);
}

NeighborsFlag *PhysicAttributes::GetNeighborsFlag(int segment, int layer, int triangle)
{
    return TriangleUID(segment, layer, triangle).getFlags();
}

bool PhysicAttributes::GetPathPosTriangle(int index, TriangleUID &triangle)
{
    if (index >= m_pathLength - 1)
        return false;
    triangle = m_path[index];
    return true;
}

static inline bool hasNeighborInLayer(const HeightmapTriangle &triangle, unsigned char layer)
{
    return triangle.getNeighborLayer(0) == layer || triangle.getNeighborLayer(1) == layer ||
           triangle.getNeighborLayer(2) == layer;
}

static inline bool isSameLaneCount(int a, int b)
{
    return a == b;
}

// Picks a random lane when the number of lanes changes along the path.
bool PhysicAttributes::UpdateCurrentLane()
{
    if (m_pathIndex >= m_pathLength - 1)
        return false;
    const unsigned int direction = m_pathDirections[m_pathIndex];
    if (direction > 2)
        return false;
    TriangleUID current = m_path[m_pathIndex];
    TriangleUID next = m_path[m_pathIndex + 1];
    int laneCount;
    if (current.getLayer().hasIntersections) {
        laneCount = current.getTriangle().wrongWay.secondLaneCount;
        if (current.isIntersection()) {
            if (direction == static_cast<unsigned int>(current.getWrongWay().direction - 1))
                laneCount = current.getWrongWay().firstLaneCount;
            else if (direction == static_cast<unsigned int>(current.getWrongWay().direction % 3))
                laneCount = current.getWrongWay().secondLaneCount;
            else if (next.getLayer().hasIntersections) {
                const HeightmapTriangle &triangle = current.getTriangle();
                if (hasNeighborInLayer(triangle, current.getSegment().materials[0]))
                    laneCount = next.getWrongWay().firstLaneCount;
                else
                    laneCount = next.getWrongWay().secondLaneCount;
            }
        }
        if (laneCount == 0)
            laneCount = 1;
    } else {
        const unsigned int crossing = current.getSegment().materials[1];
        laneCount = crossing == current.getLayerIndex() ? 2 : 1;
    }
    if (!isSameLaneCount(laneCount, m_infos->laneCount)) {
        m_infos->laneCount = laneCount;
        m_infos->lane = lrand48() % laneCount + 1;
        return true;
    }
    return false;
}

b2Body *PhysicAttributes::CreateFixtureForTri(vector3df &a, vector3df &b, vector3df &c, vector3df &d)
{
    b2BodyDef definition;
    definition.position.Set(a.v[0] / 100.0f, a.v[1] / 100.0f);
    const float minimumHeight = d.v[2] < c.v[2] ? d.v[2] : c.v[2];
    const float maximumHeight = a.v[2] < b.v[2] ? b.v[2] : a.v[2];
    Box2DUserInfo *info = new (PHYSIC_ATTRIBUTES_FILE, 5325, 1) Box2DUserInfo;
    info->minimumHeight = minimumHeight;
    info->maximumHeight = maximumHeight;
    definition.userData = info;
    b2Body *body = s_world->CreateBody(&definition);
    b2FixtureDef fixture;
    b2PolygonShape shape;
    b2Vec2 vertices[2];
    vertices[0].Set(0.0f, 0.0f);
    vertices[1].x = (b.v[0] - a.v[0]) / 100.0f;
    vertices[1].y = (b.v[1] - a.v[1]) / 100.0f;
    float heights[4];
    heights[0] = a.v[2] / 100.0f;
    heights[1] = b.v[2] / 100.0f;
    heights[2] = c.v[2] / 100.0f;
    heights[3] = d.v[2] / 100.0f;
    shape.Set(vertices, 2, heights);
    fixture.density = 1.0f;
    fixture.restitution = 0.0f;
    fixture.categoryBits = 1;
    fixture.maskBits = 0xffff;
    fixture.groupIndex = 0;
    fixture.shape = &shape;
    body->CreateFixture(&fixture);
    return body;
}

void PhysicAttributes::Update(int elapsed, aabbox3df box)
{
    if (m_timer > 0)
        m_timer -= elapsed;
    s_aabb = box;
    const vector3df margin(gCollisionInstancingRadius, gCollisionInstancingRadius, gCollisionInstancingRadius);
    s_aabb.MaxEdge = s_aabb.MaxEdge + margin;
    s_aabb.MinEdge = s_aabb.MinEdge - margin;
    QueryAABBKdTree(s_KDTree);
}

// Starts a new pass over the triangles. NeighborsFlag::lastUsed has ten bits.
static inline void advanceUseCounter()
{
    const int next = static_cast<unsigned short>(s_currentUsed + 1);
    s_currentUsed = next;
    if (next >= 1024)
        s_currentUsed = 0;
}

// Makes the collision shapes of all triangles whose flags name them as solid.
void PhysicAttributes::CreateStaticCollisions()
{
    const int bodyCount = s_world->GetBodyCount();
    int count = 0;
    for (int i = 0; i < gPhysicMgr.segments.size(); i++) {
        for (int j = 0; j < gPhysicMgr.segments[i].layers.size(); j++) {
            for (int k = 0; k < gPhysicMgr.segments[i].layers[j].triangles.size(); k++) {
                const TriangleUID triangle(i, j, k);
                const HeightmapTriangle &data = triangle.getTriangle();
                const NeighborsFlag &flags = gPhysicMgr.neighborsFlags[data.neighborsFlag];
                if (flags.unknown_1 && !flags.unknown_2) {
                    CreateCollisionForTri(triangle);
                    ++count;
                }
            }
        }
    }
    glf::Console::Println("CreateCollisionForTri called: %d\n", count);
    glf::Console::Println("collisions created: %d\n", s_world->GetBodyCount() - bodyCount);
}

// Creates the bodies of the triangles that came into range and deletes those of the triangles that left it.
void PhysicAttributes::UpdateStaticCollisions()
{
    s_newTriangles.swap(s_oldTriangles);
    advanceUseCounter();
    const int newCount = s_newTriangles.size();
    for (int i = 0; i != newCount; ++i) {
        NeighborsFlag *flags = s_newTriangles[i].getFlags();
        if (!flags->hasCollision && CreateCollisionForTri(s_newTriangles[i]))
            flags->hasCollision = true;
        flags->lastUsed = s_currentUsed;
    }
    const int oldCount = s_oldTriangles.size();
    for (int i = 0; i != oldCount; ++i) {
        const TriangleUID &triangle = s_oldTriangles[i];
        NeighborsFlag *flags = triangle.getFlags();
        if (flags->lastUsed != s_currentUsed && flags->hasCollision) {
            flags->hasCollision = false;
            DeleteCollisionForTri(triangle);
        }
    }
    s_oldTriangles.clear();
}

extern vector3df s_start;
extern vector3df s_dir;
extern vector3df s_intersection;
extern vector3df s_currentA;
extern vector3df s_currentB;
extern vector3df s_currentC;
extern float s_currentT;
extern bool s_doHeightmapCollisionTest;

static inline vector3df difference(const vector3df &a, const vector3df &b)
{
    vector3df result(a);
    result.v[0] -= b.v[0];
    result.v[1] -= b.v[1];
    result.v[2] -= b.v[2];
    return result;
}

// Returns false and gives the hit point and the triangle normal when the segment meets the height map.
bool PhysicAttributes::IntersectSegmentWithHeightMap(const vector3df &start, const vector3df &direction,
                                                     vector3df *point, vector3df *normal, bool testHeightmap)
{
    advanceUseCounter();
    s_start = start;
    s_dir = direction;
    s_currentT = 1.0f;
    s_doHeightmapCollisionTest = testHeightmap;
    if (TraverseKDTree(s_KDTree, 0.0f, 1.0f)) {
        if (point)
            *point = s_intersection;
        if (normal) {
            const vector3df ab = difference(s_currentB, s_currentA);
            const vector3df ac = difference(s_currentC, s_currentA);
            *normal = ab.crossProduct(ac).normalize();
        }
        return false;
    }
    return true;
}

// The corners of s_aabb, addressed by axis.
struct AxisBounds {
    float minimum[3];
    float maximum[3];
};

// Collects the triangles of the leaves that s_aabb touches.
void PhysicAttributes::QueryAABBKdTree(KDTreeNode *node)
{
    if (node->isInner) {
        const AxisBounds &bounds = reinterpret_cast<const AxisBounds &>(s_aabb);
        const bool onRight = bounds.minimum[node->axis] > node->split && node->split < bounds.maximum[node->axis];
        if (onRight) {
            QueryAABBKdTree(node->right);
        } else {
            const bool onLeft = bounds.minimum[node->axis] <= node->split && node->split >= bounds.maximum[node->axis];
            if (onLeft) {
                QueryAABBKdTree(node->left);
            } else {
                QueryAABBKdTree(node->right);
                QueryAABBKdTree(node->left);
            }
        }
    } else {
        const unsigned int count = node->triangleCount;
        const TriangleUID *triangles = &s_kdTreeTriangles[node->firstTriangle];
        for (unsigned int i = 0; i < count; ++i) {
            const TriangleUID &leafTriangle = triangles[i];
            TriangleUID triangle(leafTriangle);
            const NeighborsFlag *flags = triangle.getFlags();
            if (flags->unknown_1 && !flags->unknown_2)
                s_oldTriangles.push_back(triangle);
        }
    }
}

void PhysicAttributes::StartIntersectionTimer()
{
}

void PhysicAttributes::InitWorld()
{
    const b2Vec2 gravity(0.0f, 0.0f);
    s_world = new (PHYSIC_ATTRIBUTES_FILE, 5626, 1) b2World(gravity, true);
    s_world->SetWarmStarting(true);
    s_world->SetContinuousPhysics(false);
    s_world->SetContactListener(&s_contactListener);
    s_world->SetContactFilter(&s_contactFilter);
    s_world->SetDestructionListener(&s_destructionListener);
    b2BodyDef definition;
    s_groundBody = s_world->CreateBody(&definition);
    s_world->SetNonStaticBodyStart(s_groundBody);
    for (int i = 0; i < 10; ++i)
        gDestructibles[i].Init();
}

void PhysicAttributes::CleanWorld()
{
    if (s_world && s_groundBody) {
        b2Body *body = s_world->GetBodyList();
        while (body) {
            b2Body *next = body->GetNext();
            s_world->DestroyBody(body);
            body = next;
        }
    }
    if (s_world) {
        delete s_world;
        s_world = 0;
    }
    __builtin_memset(s_PoolID, 0, sizeof(s_PoolID));
    for (int i = 0; i < 10; ++i)
        gDestructibles[i].Deinit();
}

void PhysicAttributes::SetPhysicInfo(const PhysicAttributes &other, int source, int target)
{
    const PhysicInfo &from = other.m_infos[source];
    m_infos[target].vertex0 = from.vertex0;
    m_infos[target].vertex1 = from.vertex1;
    m_infos[target].vertex2 = from.vertex2;
    m_infos[target].triangle = from.triangle;
    m_infos[target].normal = from.normal;
    m_infos[target].active = true;
    m_infos[target].position = from.position;
    m_infos[target].lastPosition = from.lastPosition;
    m_up = other.m_up;
}

void PhysicAttributes::SetIsOnGround(int index, bool value)
{
    m_infos[index].wasOnGround = m_infos[index].onGround;
    m_infos[index].onGround = value;
}

int PhysicAttributes::GetPhysicInfoCount()
{
    return m_infoCount;
}

bool PhysicAttributes::IntersectRayCapping(const vector3df &, const vector3df &, b2PolygonShape *, Box2DUserInfo *,
                                           float *, vector3df *, vector3df *)
{
    return false;
}

void PhysicAttributes::Clean()
{
}
