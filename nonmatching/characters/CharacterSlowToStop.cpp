// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
#define VECTOR_SUM_OUT_OF_LINE
#include "../../src/game/characters/CharacterInternal.h"

// Difference (slowToStop): one block of two instructions. Retail puts "found = begin"
// (the copy for an empty queue or a hit on the first node) at the end of the function,
// here it stands before the copy "found = end"; all other instructions, registers and
// stack slots agree. Round 11: 6 (limit). What helped: begin() and end() called at each
// use keep the test that retail does not thread, push_back() as insert(end(), driver)
// keeps the search result in r3, and the order "pass, wait, add" gives the stack slots.
// Round 12: 3 searches (the tests in front of the search, the condition on speed and distance, a helper that
// finds the intersection), none better. Cause, from -fdump-rtl-bbro-details: the block that compares the
// first node has the estimated frequency 466. From 500 on it would join the trace of the block before it;
// that block would no longer end a trace, and "found = begin" would lose its bonus and come last.
// Round 13: 2 attempts. std::list and std::find from the original library headers give exactly the code below, so
// the list and the search are right. findDriver with "used" stays a call, and with more callers nothing changes.
// Of eleven forms of the search loop, those with an explicit break raise the block to 524 and move "found = begin"
// behind the other blocks, but GCC then turns the loop round (200 words).
extern bool gDebugIntersectionQueue;

namespace GS3DStuff {
extern float s_dt;
void drawBox(Vector3 center, const glitch::video::SColor &color);
}

inline void *operator new(size_t, void *memory) throw() { return memory; }

namespace std {
// Linked list of the retail GCC C++ library; only the members used here.
struct _List_node_base {
    void hook(_List_node_base *position);
    void unhook();

    _List_node_base *next;
    _List_node_base *previous;
};
}

// Names inferred: the drivers that wait at one intersection.
struct IntersectionQueue : public std::_List_node_base {
    struct Node : public std::_List_node_base {
        Character *driver;
    };

    struct DriverIterator begin() const;
    struct DriverIterator end() const;
    bool empty() const { return next == this; }
    void insert(struct DriverIterator position, Character *driver);
    void push_back(Character *driver);

    void erase(std::_List_node_base *node)
    {
        node->unhook();
        operator delete(node);
    }

    unsigned char unknown_08[16];
};

struct IntersectionLayer {
    unsigned char unknown_00[12];
    unsigned short *intersections;
    unsigned short *intersectionsEnd;
    unsigned char unknown_14[8];
};

struct IntersectionMgr {
    size_t getQueueCount() const { return queuesEnd - queues; }

    IntersectionQueue *queues;
    IntersectionQueue *queuesEnd;
};

// Names inferred.
struct DriverIterator {
    explicit DriverIterator(std::_List_node_base *node) : node(node) {}
    Character *&operator*() const { return static_cast<IntersectionQueue::Node *>(node)->driver; }
    DriverIterator &operator++()
    {
        node = node->next;
        return *this;
    }
    bool operator==(const DriverIterator &other) const { return node == other.node; }
    bool operator!=(const DriverIterator &other) const { return node != other.node; }

    std::_List_node_base *node;
};

inline DriverIterator IntersectionQueue::begin() const { return DriverIterator(next); }
inline DriverIterator IntersectionQueue::end() const { return DriverIterator(const_cast<IntersectionQueue *>(this)); }

inline void IntersectionQueue::insert(DriverIterator position, Character *driver)
{
    Node *node = static_cast<Node *>(operator new(sizeof(Node)));
    new (&node->driver) Character *(driver);
    node->hook(position.node);
}
inline void IntersectionQueue::push_back(Character *driver) { insert(end(), driver); }

inline DriverIterator findDriver(DriverIterator first, DriverIterator last, Character *const &driver)
{
    while (first != last && !(*first == driver))
        ++first;
    return first;
}

void Character::slowToStop(bool approaching)
{
    PhysicAttributes::Ground *ground = physicAttributes->ground;
    const Vector3 position = vehicle->GetPosition();
    const Vector3 front = vehicle->GetFront();
    const float vehicleLength = getVehicle()->unknown_328;
    const Vector3 delta = ground->unknown_60 - translated(position, scaled(scaled(front, vehicleLength), 0.5f));
    const float distance = delta.getLength() / 100.0f;
    const float speed = vehicle->forwardSpeed;

    if (physicAttributes->unknown_91) {
        if ((speed > 0.5f || distance > 0.5f) && delta.dotProduct(vehicle->GetFront()) > 0.0f) {
            if (speed >= distance)
                vehicle->brake(glitch::core::clamp((speed - distance) * 30.0f / (unsigned int)GS3DStuff::s_dt, 0.0f, 1.0f));
            else
                vehicle->accelerate(glitch::core::clamp((distance - speed) * 30.0f / (unsigned int)GS3DStuff::s_dt, 0.0f, 1.0f));
        } else if (speed > 0.1f) {
            vehicle->brake(1.0f);
        } else {
            physicAttributes->unknown_91 = false;
            setProperty(76, 0);
            hasDestination(false);
        }
    } else if (approaching) {
        if (speed > 40.0f) {
            if (distance < 250000.0f)
                vehicle->brake(0.5f);
            else if (distance < 2000000.0f)
                vehicle->brake(((distance - 360000.0f) / -1640000.0f + 1.0f) * 0.5f);
        } else {
            setProperty(76, 0);
        }
    } else if ((speed > 0.5f || distance > 0.5f) && delta.dotProduct(vehicle->GetFront()) > 0.0f) {
        if (speed >= distance)
            vehicle->brake(glitch::core::clamp((speed - distance) * 30.0f / (unsigned int)GS3DStuff::s_dt, 0.0f, 1.0f));
        else
            vehicle->accelerate(glitch::core::clamp((distance - speed) * 30.0f / (unsigned int)GS3DStuff::s_dt, 0.0f, 1.0f));
        if (gDebugIntersectionQueue)
            glf::Console::Println("%s speed: %f length: %f\n", getIdString().c_str(), speed, distance);
    } else if (ground->unknown_6c.value != -1) {
        const TriangleUID &triangle = ground->unknown_6c;
        IntersectionMgr &manager = reinterpret_cast<IntersectionMgr &>(gPhysicMgr);
        IntersectionLayer &layer = reinterpret_cast<IntersectionLayer *>(gPhysicMgr.segments[triangle.segment].layers)[triangle.layer];
        const int edge = triangle.triangle;
        if (layer.intersections == layer.intersectionsEnd)
            return;
        const unsigned int index = layer.intersections[edge];
        if (index >= manager.getQueueCount())
            return;
        IntersectionQueue &queue = manager.queues[index];
        DriverIterator found = findDriver(queue.begin(), queue.end(), this);
        if (queue.begin() != queue.end() && queue.begin() == found) {
            if (gDebugIntersectionQueue) {
                glf::Console::Println("%s can pass intersection %i\n", getIdString().c_str(), layer.intersections[triangle.triangle]);
                GS3DStuff::drawBox(vehicle->GetPosition() + Vector3(0.0f, 0.0f, 300.0f), glitch::video::SColor(0, 255, 0, 255));
            }
            setProperty(76, 0);
        } else if (found != queue.end()) {
            if (gDebugIntersectionQueue) {
                glf::Console::Println("%s is waiting at intersection %i\n", getIdString().c_str(), layer.intersections[triangle.triangle]);
                GS3DStuff::drawBox(vehicle->GetPosition() + Vector3(0.0f, 0.0f, 300.0f), glitch::video::SColor(255, 0, 0, 255));
            }
            vehicle->brake(1.0f);
        } else {
            if (gDebugIntersectionQueue)
                glf::Console::Println("%s is added in wait queue for intersection %i\n", getIdString().c_str(), layer.intersections[triangle.triangle]);
            queue.push_back(this);
            physicAttributes->intersectionQueue = &queue;
            physicAttributes->intersection = layer.intersections[triangle.triangle];
            physicAttributes->isQueued = true;
            vehicle->brake(1.0f);
        }
    }
}
