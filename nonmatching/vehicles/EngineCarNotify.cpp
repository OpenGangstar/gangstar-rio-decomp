// FLAGS: -O3 -fno-strict-aliasing -fsigned-char -fno-early-inlining
// NONMATCHING: EngineCar::notifyDespawned: 416 bytes, 11 of 104 words differ, first at +0x74. The operands of eleven
// of the compares with the elements are swapped (cmp r4, r1 for cmp r1, r4); all else is exact. The operand order does
// not follow the source: writing the compare as value == *first changes nothing. Passing the parameter itself to find
// gives the right operands, but 424 bytes, because GCC then copies the compare with the end of the vector behind the
// block that returns the fourth element. A local TrainCar * gives 13 different words. Also tried: helpers for the
// erasure and for the type test, a copy of the value in find, other emptiness tests, and find with early inlining.
// The chain of else ifs is needed: with || GCC joins the type tests in pairs.
// With the parameter itself also tried: the attribute "used" on find and __find (424 bytes, 416 without the flag but
// with 87 different words), a helper with early returns for the types (420), size() for the emptiness test (420), both
// together (416, 87 different words). The copied block is one compare and one branch, reached from the fourth element.
#include "../../src/game/vehicles/EngineCar.h"

namespace std {
struct input_iterator_tag {};
struct forward_iterator_tag : public input_iterator_tag {};
struct bidirectional_iterator_tag : public forward_iterator_tag {};
struct random_access_iterator_tag : public bidirectional_iterator_tag {};

template <typename Iterator, typename T>
inline Iterator __find(Iterator first, Iterator last, const T &value, random_access_iterator_tag)
{
    int trips = (last.base() - first.base()) >> 2;
    for (; trips > 0; --trips) {
        if (*first == value)
            return first;
        ++first;
        if (*first == value)
            return first;
        ++first;
        if (*first == value)
            return first;
        ++first;
        if (*first == value)
            return first;
        ++first;
    }
    switch (last.base() - first.base()) {
    case 3:
        if (*first == value)
            return first;
        ++first;
    case 2:
        if (*first == value)
            return first;
        ++first;
    case 1:
        if (*first == value)
            return first;
        ++first;
    case 0:
    default:
        return last;
    }
}
template <typename Iterator, typename T>
inline Iterator find(Iterator first, Iterator last, const T &value)
{
    return std::__find(first, last, value, random_access_iterator_tag());
}
}

void EngineCar::notifyDespawned(LevelObject *object)
{
    if (!cars.empty()) {
        int type = object->metatype;
        bool isCar = false;
        if (type == 505)
            isCar = true;
        else if (type == 214)
            isCar = true;
        else if (type == 344)
            isCar = true;
        else if (type == 236)
            isCar = true;
        else if (type == 77)
            isCar = true;
        if (isCar) {
            GameObject *wanted = static_cast<GameObject *>(object);
            TrainCarList::iterator car = std::find(cars.begin(), cars.end(), wanted);
            if (car != cars.end())
                cars.erase(car);
        }
    }
    GameObject::notifyDespawned(object);
}
