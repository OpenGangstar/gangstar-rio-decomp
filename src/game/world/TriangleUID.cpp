// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
#include "TriangleUID.h"

bool TriangleUID::isIntersection() const
{
    return isValid() && getLayer().hasIntersections && m_layer != getSegment().mainLayer;
}

const unsigned short &TriangleUID::getWrongWay() const
{
    return getTriangle().wrongWay;
}

unsigned short *TriangleUID::getNeighborsFlag() const
{
    return &gPhysicMgr.neighborsFlags[getTriangle().neighborsFlag];
}

vector3df TriangleUID::getHeightmapPosition(int corner) const
{
    const unsigned short *vertices = getTriangle().vertices;
    return getSegment().vertices[vertices[corner]].toPosition();
}

void TriangleUID::getHeightmapPositions(vector3df &a, vector3df &b, vector3df &c) const
{
    readHeightmapPositions(a, b, c);
}

void GetPos(TriangleUID id, vector3df &a, vector3df &b, vector3df &c)
{
    id.readHeightmapPositions(a, b, c);
}
