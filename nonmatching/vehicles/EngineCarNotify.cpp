// FLAGS: -O3 -fno-strict-aliasing -fsigned-char -fno-early-inlining
// NONMATCHING: EngineCar::notifyDespawned: 424 bytes, retail 416. The only difference is at +0x14c: GCC copies the
// compare with the end of the vector and its branch behind the block that returns the fourth element; retail jumps to
// the first copy. Searching for a TrainCar * in a local variable gives 416 bytes, but then the operands of the 13
// compares with the elements are swapped. The chain of else ifs is needed: with || GCC joins the type tests in pairs.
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
            TrainCarList::iterator car = std::find(cars.begin(), cars.end(), object);
            if (car != cars.end())
                cars.erase(car);
        }
    }
    GameObject::notifyDespawned(object);
}
