// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
// EngineCar::notifyDespawned, apart from EngineCar.cpp because the search and erase must have the structure of
// libstdc++, as in world/SpawnMgrRemove.cpp. The class views are partial.
typedef __SIZE_TYPE__ size_t;

extern "C" void *memmove(void *destination, const void *source, size_t size);

namespace __gnu_cxx {

template <class Pointer, class Container>
class __normal_iterator {
public:
    explicit __normal_iterator(const Pointer &pointer) : current(pointer) {}
    const Pointer &base() const { return current; }
    __typeof__(*Pointer()) &operator*() const { return *current; }
    __normal_iterator &operator++()
    {
        ++current;
        return *this;
    }
    __normal_iterator operator+(const int &count) const { return __normal_iterator(current + count); }

private:
    Pointer current;
};

template <class Pointer, class Container>
inline bool operator!=(const __normal_iterator<Pointer, Container> &left,
                       const __normal_iterator<Pointer, Container> &right)
{
    return left.base() != right.base();
}

template <class Pointer, class Container>
inline int operator-(const __normal_iterator<Pointer, Container> &left,
                     const __normal_iterator<Pointer, Container> &right)
{
    return left.base() - right.base();
}

}

namespace std {

struct random_access_iterator_tag {};

// For element types that memmove may copy.
template <class Iterator>
inline Iterator copy(Iterator first, Iterator last, Iterator result)
{
    const int count = last - first;
    memmove(result.base(), first.base(), count * sizeof(*first));
    return result + count;
}

template <class Iterator, class T>
inline Iterator __find(Iterator first, Iterator last, const T &value, random_access_iterator_tag)
{
    for (int trips = (last - first) >> 2; trips > 0; --trips) {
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
    switch (last - first) {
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

template <class Iterator, class T>
inline Iterator find(Iterator first, Iterator last, const T &value)
{
    return __find(first, last, value, random_access_iterator_tag());
}

template <class T>
class vector {
public:
    typedef __gnu_cxx::__normal_iterator<T *, vector> iterator;

    iterator begin() { return iterator(first); }
    iterator end() { return iterator(last); }
    iterator erase(iterator position)
    {
        if (position + 1 != end())
            copy(position + 1, end(), position);
        --last;
        return position;
    }

private:
    T *first;
    T *last;
    T *limit;
};

}

class LevelObject {
public:
    unsigned char unknown_00[80];
    int metatype;
};

class GameObject : public LevelObject {
public:
    void notifyDespawned(LevelObject *object);
};

class TrainCar : public GameObject {
};

class EngineCar : public TrainCar {
public:
    void notifyDespawned(LevelObject *object);

    unsigned char unknown_54[284];
    std::vector<TrainCar *> cars;
};

// The metatypes that a train can contain. The name is inferred.
static inline bool isTrainCar(const LevelObject *object)
{
    const int metatype = object->metatype;
    if (metatype == 505)
        return true;
    if (metatype == 214)
        return true;
    if (metatype == 344)
        return true;
    if (metatype == 236)
        return true;
    if (metatype == 77)
        return true;
    return false;
}

// Takes a despawned car out of the train.
void EngineCar::notifyDespawned(LevelObject *object)
{
    if (cars.begin() != cars.end() && isTrainCar(object)) {
        std::vector<TrainCar *>::iterator car = std::find(cars.begin(), cars.end(), object);
        if (car != cars.end())
            cars.erase(car);
    }
    GameObject::notifyDespawned(object);
}
