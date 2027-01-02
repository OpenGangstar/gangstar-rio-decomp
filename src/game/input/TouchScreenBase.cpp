// FLAGS: -O3 -fno-strict-aliasing -fsigned-char -fstack-protector
// Adapted from the Miami Vindication reconstruction of the same class.
#include "TouchScreenBase.h"

void operator delete(void *memory) throw();

namespace std {

// Retail keeps both helpers out of line.
template <typename Iterator, typename Size>
void __introsort_loop(Iterator first, Iterator last, Size depthLimit);
template <typename Iterator>
void __insertion_sort(Iterator first, Iterator last);

// The following helpers follow the libstdc++ sort.
template <typename Size>
inline Size lg(Size n)
{
    return sizeof(Size) * 8 - 1 - __builtin_clz(n);
}

template <typename Iterator, typename T>
inline void unguardedLinearInsert(Iterator last, T value)
{
    Iterator next = last;
    --next;
    while (value < *next) {
        *last = *next;
        last = next;
        --next;
    }
    *last = value;
}

template <typename Iterator>
inline void sort(Iterator first, Iterator last)
{
    enum { THRESHOLD = 16 };
    if (first != last) {
        __introsort_loop(first, last, lg(last - first) * 2);
        if (last - first > THRESHOLD) {
            __insertion_sort(first, first + THRESHOLD);
            for (Iterator i = first + THRESHOLD; i != last; ++i)
                unguardedLinearInsert(i, *i);
        } else {
            __insertion_sort(first, last);
        }
    }
}

}

TouchScreenBase::TouchScreenBase()
{
    enabled = true;
    slotCount = 0;
    currentTime = 0.0;
}

TouchScreenBase::~TouchScreenBase()
{
    clear();
}

void TouchScreenBase::_trace(const char *) const
{
}

void TouchScreenBase::clear()
{
    for (int i = 0; i < TOUCH_COUNT; ++i)
        points[i].active = false;
}

void TouchScreenBase::clearTouchPoint(long id)
{
    points[id].active = false;
}

void TouchScreenBase::touchEnded(const glf::Point<short> &point, long id, int type)
{
    _trace("Finger removal detected");
    if (type == TOUCH_RIGHT_PAD || type == TOUCH_LEFT_PAD) {
        if (type == TOUCH_RIGHT_PAD) {
            if (StateMachine::s_isInInGameMenu || StateMachine::s_isInMainMenu) {
                gameswf::ASValue arguments[2] = { -606 - point.y, point.x };
                if (MenuMgr::getInstance()->unknown_18)
                    MenuMgr::getInstance()->unknown_18->renderFX->getRootHandle().invokeMethod("UpdateMenuAchievOnRelease", arguments, 2);
                else if (MenuMgr::getInstance()->unknown_10)
                    MenuMgr::getInstance()->unknown_10->renderFX->getRootHandle().invokeMethod("UpdateMenuAchievOnRelease", arguments, 2);
            } else if (Player::s_player->getVehicle()) {
                m_KeyboardTurnXpe = 0;
                m_AccelerationTurnXpe = 0;
                m_AccelerationLeanXpe = 0;
                Player::s_player->getVehicle()->keyboardTurn = 0.0f;
                Player::s_player->getVehicle()->turn = 0.0f;
                Player::s_player->getVehicle()->lean = 0.0f;
            } else {
                leftTouchId = -1;
                EventManager::getInstance()->raise(EvStickReleased(m_angle, m_intensity));
            }
        } else {
            CHudManager::getInstance()->unknown_bc->unknown_6a = false;
            xpe_firstTouch.x = 0;
            xpe_firstTouch.y = 0;
            xpe_vecTouch.x = 0;
            xpe_vecTouch.y = 0;
        }
        return;
    }
    touchCancelled(point, id, type);
}

void TouchScreenBase::touchCancelled(const glf::Point<short> &, long id, int)
{
    _trace("INTERRUPTED");
    points[id].active = false;
    points[id].externalId = -1;
    if (slotCount - 1 == id)
        --slotCount;
}

static inline bool containsPoint(const glitch::core::rect<float> &region, const glf::Point<short> &point)
{
    return region.isPointInside(glitch::core::vector2d<float>(point.x, point.y));
}

bool TouchScreenBase::isRegionPressed(const glitch::core::rect<float> &region) const
{
    for (int i = 0; i < slotCount; ++i) {
        const TouchPoint &slot = points[i];
        if (containsPoint(region, slot.current) && slot.hasPoints && slot.active)
            return true;
    }
    return false;
}

long TouchScreenBase::getTouchIDInitiatedInRegion(const glitch::core::rect<float> &region) const
{
    for (int i = 0; i < slotCount; ++i) {
        const TouchPoint &slot = points[i];
        if (containsPoint(region, slot.first) && slot.hasPoints && slot.active)
            return i;
    }
    return -1;
}

long TouchScreenBase::getTouchIDInRegion(const glitch::core::rect<float> &region) const
{
    for (int i = 0; i < slotCount; ++i) {
        const TouchPoint &slot = points[i];
        if (containsPoint(region, slot.current) && slot.hasPoints && slot.active)
            return i;
    }
    return -1;
}

glf::Point<short> *TouchScreenBase::getTouchPoint(long id)
{
    if (points[id].active && points[id].hasPoints)
        return &points[id].current;
    return 0;
}

int TouchScreenBase::getTouchType(long id)
{
    if (points[id].active && points[id].hasPoints)
        return points[id].type;
    return 0;
}

glf::Point<short> *TouchScreenBase::getFirstTouchPoint(long id)
{
    if (points[id].active && points[id].hasPoints)
        return &points[id].first;
    return 0;
}

int TouchScreenBase::getNumPoints(long id) const
{
    if (points[id].active && points[id].hasPoints)
        return points[id].numPoints;
    return 0;
}

glf::Point<short> TouchScreenBase::getTouchDisplacement(long id) const
{
    short y = 0;
    short x = 0;
    if (points[id].active && points[id].hasPoints) {
        const TouchPoint &slot = points[id];
        if (slot.current.x == slot.first.x && slot.current.y == slot.first.y) {
            x = slot.current.x - slot.first.x;
            y = slot.current.y - slot.first.y;
        } else {
            y = slot.displacement.y;
            x = slot.displacement.x;
        }
    }
    return glf::Point<short>(x, y);
}

int TouchScreenBase::getSwipeDirection(long id) const
{
    if (points[id].active && points[id].hasPoints)
        return points[id].swipeDirection;
    return 0;
}

unsigned int TouchScreenBase::getTouchIDList(long *ids, unsigned int capacity) const
{
    unsigned int count = 0;
    for (int i = 0; i < TOUCH_COUNT; ++i) {
        if (points[i].active && count < capacity)
            ids[count++] = i;
    }
    std::sort(ids, ids + count);
    return count;
}

// Returns the slot of the touch, or takes the first free one for it.
long TouchScreenBase::getID(long externalId)
{
    long freeSlot = -1;
    for (long i = 0; i < TOUCH_COUNT; ++i) {
        if (points[i].externalId == externalId)
            return i;
        if (!points[i].active && freeSlot == -1)
            freeSlot = i;
    }
    if (freeSlot != -1)
        points[freeSlot].externalId = externalId;
    return freeSlot;
}

void TouchScreenBase::enable()
{
    enabled = true;
}

void TouchScreenBase::disable()
{
    enabled = false;
}

bool TouchScreenBase::isEnabled() const
{
    return enabled;
}

const double TouchScreenBase::CLEAN_UP_DELAY = 0.5; // seconds
