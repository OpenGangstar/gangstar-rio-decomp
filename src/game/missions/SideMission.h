// The class layout and the inline code that the SideMission source files share.
// Reused from gangstar-mv-decomp (src/game/missions/SideMission.cpp) and adapted to Rio.
#ifndef GANGSTAR_RIO_SIDE_MISSION_H
#define GANGSTAR_RIO_SIDE_MISSION_H

extern "C" float sqrtf(float);
extern "C" long lrand48();
extern "C" int sprintf(char *buffer, const char *format, ...);

void *CustomAlloc(unsigned int size);
void CustomFree(void *pointer, int hint);

inline void *operator new(__SIZE_TYPE__, void *pointer) throw() { return pointer; }

template <typename T>
class GameAllocator {
public:
    typedef unsigned int size_type;
    typedef T *pointer;

    T *allocate(size_type count, const void * = 0) { return static_cast<T *>(CustomAlloc(count * sizeof(T))); }
    void deallocate(T *memory, size_type) { CustomFree(memory, 0); }
    void construct(T *at, const T &value) { ::new (static_cast<void *>(at)) T(value); }
    void destroy(T *at) { at->~T(); }
};

// The parts of the libstdc++ vector that this file uses, in the shape of GCC 4.4's headers.
// Functions that are only declared stay out of line in the game.
namespace __gnu_cxx {

template <typename Iterator, typename Container>
class __normal_iterator {
public:
    typedef int difference_type;

    explicit __normal_iterator(const Iterator &pointer) : current(pointer) {}
    __typeof__(**(Iterator *)0) &operator*() const { return *current; }
    __normal_iterator &operator++()
    {
        ++current;
        return *this;
    }
    __normal_iterator operator+(const difference_type &count) const { return __normal_iterator(current + count); }
    const Iterator &base() const { return current; }

private:
    Iterator current;
};

template <typename Iterator, typename Container>
inline typename __normal_iterator<Iterator, Container>::difference_type operator-(
    const __normal_iterator<Iterator, Container> &a, const __normal_iterator<Iterator, Container> &b)
{
    return a.base() - b.base();
}

template <typename Left, typename Right, typename Container>
inline bool operator!=(const __normal_iterator<Left, Container> &a, const __normal_iterator<Right, Container> &b)
{
    return a.base() != b.base();
}

}

namespace std {

void __throw_length_error(const char *message) __attribute__((noreturn)); // Unnamed in retail.

template <typename T>
inline const T &max(const T &a, const T &b)
{
    return a < b ? b : a;
}

struct random_access_iterator_tag;

template <bool IsMove, bool IsSimple, typename Category>
struct __copy_move {
    template <typename T>
    static T *__copy_m(const T *first, const T *last, T *result);
};

template <typename T>
struct __niter_base {
    static T get(T it) { return it; }
};

template <typename Iterator, typename Container>
struct __niter_base<__gnu_cxx::__normal_iterator<Iterator, Container> > {
    static Iterator get(__gnu_cxx::__normal_iterator<Iterator, Container> it) { return it.base(); }
};

template <typename T>
inline T *copy_pointers(T *first, T *last, T *result)
{
    return __copy_move<false, true, random_access_iterator_tag>::__copy_m(first, last, result);
}
template <typename T>
inline T *copy_pointers(const T *first, const T *last, T *result)
{
    return __copy_move<false, true, random_access_iterator_tag>::__copy_m(first, last, result);
}

template <typename From, typename To>
inline To copy(From first, From last, To result)
{
    return To(copy_pointers(__niter_base<From>::get(first), __niter_base<From>::get(last),
                            __niter_base<To>::get(result)));
}

template <typename From, typename To>
To copy_backward(From first, From last, To result);

template <typename Iterator, typename T>
inline void fill(Iterator first, Iterator last, const T &value)
{
    const T copied = value;
    for (; first != last; ++first)
        *first = copied;
}

template <typename Iterator, typename Alloc>
inline void _Destroy(Iterator first, Iterator last, Alloc &allocator)
{
    for (; first != last; ++first)
        allocator.destroy(&*first);
}

template <typename From, typename To, typename T>
inline To __uninitialized_copy_a(From first, From last, To result, GameAllocator<T> &allocator)
{
    To current = result;
    for (; first != last; ++first, ++current)
        allocator.construct(&*current, *first);
    return current;
}

template <typename From, typename To, typename Alloc>
inline To __uninitialized_move_a(From first, From last, To result, Alloc &allocator)
{
    return __uninitialized_copy_a(first, last, result, allocator);
}

template <typename Iterator, typename T, typename U>
inline void __uninitialized_fill_n_a(Iterator first, unsigned int count, const T &value, GameAllocator<U> &allocator)
{
    Iterator current = first;
    for (; count > 0; --count, ++current)
        allocator.construct(&*current, value);
}

template <typename T, typename Alloc>
struct _Vector_base {
    struct _Vector_impl : public Alloc {
        _Vector_impl() : Alloc(), _M_start(0), _M_finish(0), _M_end_of_storage(0) {}

        T *_M_start;
        T *_M_finish;
        T *_M_end_of_storage;
    };

    Alloc &_M_get_Tp_allocator() { return *static_cast<Alloc *>(&_M_impl); }
    ~_Vector_base() { _M_deallocate(_M_impl._M_start, _M_impl._M_end_of_storage - _M_impl._M_start); }
    T *_M_allocate(unsigned int count) { return count != 0 ? _M_impl.allocate(count) : 0; }
    void _M_deallocate(T *memory, unsigned int count)
    {
        if (memory)
            _M_impl.deallocate(memory, count);
    }

    _Vector_impl _M_impl;
};

template <typename T, typename Alloc>
class vector : protected _Vector_base<T, Alloc> {
    typedef _Vector_base<T, Alloc> _Base;
    using _Base::_M_allocate;
    using _Base::_M_deallocate;
    using _Base::_M_impl;
    using _Base::_M_get_Tp_allocator;

public:
    typedef unsigned int size_type;
    typedef T *pointer;
    typedef __gnu_cxx::__normal_iterator<T *, vector> iterator;
    typedef __gnu_cxx::__normal_iterator<const T *, vector> const_iterator;

    vector() {}
    ~vector() { std::_Destroy(_M_impl._M_start, _M_impl._M_finish, _M_get_Tp_allocator()); }

    vector &operator=(const vector &other)
    {
        if (&other != this) {
            const size_type length = other.size();
            if (length > capacity()) {
                pointer copied = _M_allocate_and_copy(length, other.begin(), other.end());
                std::_Destroy(_M_impl._M_start, _M_impl._M_finish, _M_get_Tp_allocator());
                _M_deallocate(_M_impl._M_start, _M_impl._M_end_of_storage - _M_impl._M_start);
                _M_impl._M_start = copied;
                _M_impl._M_end_of_storage = _M_impl._M_start + length;
            } else if (size() >= length) {
                std::_Destroy(std::copy(other.begin(), other.end(), begin()), end(), _M_get_Tp_allocator());
            } else {
                std::copy(other._M_impl._M_start, other._M_impl._M_start + size(), _M_impl._M_start);
                std::__uninitialized_copy_a(other._M_impl._M_start + size(), other._M_impl._M_finish,
                                            _M_impl._M_finish, _M_get_Tp_allocator());
            }
            _M_impl._M_finish = _M_impl._M_start + length;
        }
        return *this;
    }

    iterator begin() { return iterator(_M_impl._M_start); }
    const_iterator begin() const { return const_iterator(_M_impl._M_start); }
    iterator end() { return iterator(_M_impl._M_finish); }
    const_iterator end() const { return const_iterator(_M_impl._M_finish); }
    T &operator[](size_type index) { return *(_M_impl._M_start + index); }
    T &back() { return *(_M_impl._M_finish - 1); }
    size_type size() const { return size_type(_M_impl._M_finish - _M_impl._M_start); }
    size_type max_size() const { return size_type(-1) / sizeof(T); }
    size_type capacity() const { return size_type(_M_impl._M_end_of_storage - _M_impl._M_start); }

    void push_back(const T &value)
    {
        if (_M_impl._M_finish != _M_impl._M_end_of_storage) {
            _M_impl.construct(_M_impl._M_finish, value);
            ++_M_impl._M_finish;
        } else {
            _M_insert_aux(end(), value);
        }
    }
    void resize(size_type new_size, T value = T())
    {
        if (new_size < size())
            _M_erase_at_end(_M_impl._M_start + new_size);
        else
            insert(end(), new_size - size(), value);
    }
    void insert(iterator position, size_type count, const T &value) { _M_fill_insert(position, count, value); }

private:
    size_type _M_check_len(size_type count, const char *caller) const
    {
        if (max_size() - size() < count)
            __throw_length_error(caller);
        const size_type length = size() + std::max(size(), count);
        return length < size() || length > max_size() ? max_size() : length;
    }

    template <typename Iterator>
    pointer _M_allocate_and_copy(size_type count, Iterator first, Iterator last)
    {
        pointer result = _M_allocate(count);
        std::__uninitialized_copy_a(first, last, result, _M_get_Tp_allocator());
        return result;
    }

    void _M_erase_at_end(pointer position)
    {
        std::_Destroy(position, _M_impl._M_finish, _M_get_Tp_allocator());
        _M_impl._M_finish = position;
    }

    void _M_insert_aux(iterator position, const T &value)
    {
        if (_M_impl._M_finish != _M_impl._M_end_of_storage) {
            _M_impl.construct(_M_impl._M_finish, *(_M_impl._M_finish - 1));
            ++_M_impl._M_finish;
            T copied = value;
            std::copy_backward(position.base(), _M_impl._M_finish - 2, _M_impl._M_finish - 1);
            *position = copied;
        } else {
            const size_type length = _M_check_len(size_type(1), "vector::_M_insert_aux");
            const size_type elements_before = position - begin();
            pointer new_start(_M_allocate(length));
            pointer new_finish(new_start);
            _M_impl.construct(new_start + elements_before, value);
            new_finish = 0;
            new_finish = std::__uninitialized_move_a(_M_impl._M_start, position.base(), new_start,
                                                     _M_get_Tp_allocator());
            ++new_finish;
            new_finish = std::__uninitialized_move_a(position.base(), _M_impl._M_finish, new_finish,
                                                     _M_get_Tp_allocator());
            std::_Destroy(_M_impl._M_start, _M_impl._M_finish, _M_get_Tp_allocator());
            _M_deallocate(_M_impl._M_start, _M_impl._M_end_of_storage - _M_impl._M_start);
            _M_impl._M_start = new_start;
            _M_impl._M_finish = new_finish;
            _M_impl._M_end_of_storage = new_start + length;
        }
    }

    void _M_fill_insert(iterator position, size_type count, const T &value)
    {
        if (count != 0) {
            if (size_type(_M_impl._M_end_of_storage - _M_impl._M_finish) >= count) {
                T copied = value;
                const size_type elements_after = end() - position;
                pointer old_finish(_M_impl._M_finish);
                if (elements_after > count) {
                    std::__uninitialized_move_a(_M_impl._M_finish - count, _M_impl._M_finish, _M_impl._M_finish,
                                                _M_get_Tp_allocator());
                    _M_impl._M_finish += count;
                    std::copy_backward(position.base(), old_finish - count, old_finish);
                    std::fill(position.base(), position.base() + count, copied);
                } else {
                    std::__uninitialized_fill_n_a(_M_impl._M_finish, count - elements_after, copied,
                                                  _M_get_Tp_allocator());
                    _M_impl._M_finish += count - elements_after;
                    std::__uninitialized_move_a(position.base(), old_finish, _M_impl._M_finish,
                                                _M_get_Tp_allocator());
                    _M_impl._M_finish += elements_after;
                    std::fill(position.base(), old_finish, copied);
                }
            } else {
                const size_type length = _M_check_len(count, "vector::_M_fill_insert");
                const size_type elements_before = position - begin();
                pointer new_start(_M_allocate(length));
                pointer new_finish(new_start);
                std::__uninitialized_fill_n_a(new_start + elements_before, count, value, _M_get_Tp_allocator());
                new_finish = 0;
                new_finish = std::__uninitialized_move_a(_M_impl._M_start, position.base(), new_start,
                                                         _M_get_Tp_allocator());
                new_finish += count;
                new_finish = std::__uninitialized_move_a(position.base(), _M_impl._M_finish, new_finish,
                                                         _M_get_Tp_allocator());
                std::_Destroy(_M_impl._M_start, _M_impl._M_finish, _M_get_Tp_allocator());
                _M_deallocate(_M_impl._M_start, _M_impl._M_end_of_storage - _M_impl._M_start);
                _M_impl._M_start = new_start;
                _M_impl._M_finish = new_finish;
                _M_impl._M_end_of_storage = new_start + length;
            }
        }
    }
};

}


int exchangeAndAdd(volatile int *value, int amount); // Unnamed in retail.

// The parts of the reference-counted libstdc++ string that this file uses.
namespace std {

template <typename T>
struct char_traits;

template <typename Char, typename Traits, typename Alloc>
class basic_string {
    struct _Rep {
        static __SIZE_TYPE__ _S_empty_rep_storage[];

        void dispose()
        {
            if (this != reinterpret_cast<_Rep *>(&_S_empty_rep_storage)) {
                if (exchangeAndAdd(&references, -1) <= 0)
                    CustomFree(this, 0);
            }
        }

        __SIZE_TYPE__ length;
        __SIZE_TYPE__ capacity;
        int references;
    };

public:
    basic_string() : data(reinterpret_cast<Char *>(reinterpret_cast<_Rep *>(&_Rep::_S_empty_rep_storage) + 1)) {}
    basic_string(const Char *text, const Alloc &allocator = Alloc());
    ~basic_string() { (reinterpret_cast<_Rep *>(data) - 1)->dispose(); }
    basic_string &operator=(const Char *text);
    const Char *c_str() const { return data; }

private:
    Char *data;
};

}

typedef std::basic_string<char, std::char_traits<char>, GameAllocator<char> > GameString;

namespace glf {
struct Rtti;
}

namespace glitch {
namespace core {

template <typename T>
struct vector3d {
    vector3d() {}
    vector3d(T x, T y, T z) : X(x), Y(y), Z(z) {}
    vector3d(const vector3d &other) : X(other.X), Y(other.Y), Z(other.Z) {}
    vector3d operator-(const vector3d &other) const { return vector3d(X - other.X, Y - other.Y, Z - other.Z); }
    T getLengthSQ() const { return X * X + Y * Y + Z * Z; }
    T getLength() const { return sqrtf(getLengthSQ()); }
    T getDistanceFrom(const vector3d &other) const
    {
        return vector3d(X - other.X, Y - other.Y, Z - other.Z).getLength();
    }
    T getDistanceFromSQ(const vector3d &other) const
    {
        return vector3d(X - other.X, Y - other.Y, Z - other.Z).getLengthSQ();
    }

    T X, Y, Z;
};

class quaternion;

}

namespace scene {
class ISceneNode;
}

namespace video {
class IVideoDriver;
}

namespace collada {
class CColladaFactory;
}
}

class b2Body;
class Vehicle;
enum Event {};
enum Animation {};

namespace Structs {
struct GameObjectBasic;
struct GameObject;
struct Character;
}

class LevelObject;
class Character;

// The two bases own the virtual tables at +0 and +4; their retail names are not known.
class LevelObjectInterface {
public:
    virtual const glf::Rtti * GetRtti() const;
};

class LevelObjectListener {
public:
    virtual void notify(int, LevelObject *);
};

// Virtual functions follow the retail table. Return types follow the matched definitions; void stands where none is known.
class LevelObject : public LevelObjectInterface, public LevelObjectListener {
public:
    virtual glitch::scene::ISceneNode * grabSceneNode(int, void***, bool);
    virtual void dropSceneNode();
    virtual void setupSceneNode(int, glitch::scene::ISceneNode*, int, void**);
    virtual void enable();
    virtual void disable();
    virtual ~LevelObject();
    virtual void Release();
    virtual int getProperty(int) const;
    virtual void setProperty(int, int);
    virtual bool isTaggedForKill() const;
    virtual void notify(int, LevelObject*);
    virtual int getTargetingOffset() const;
    virtual void loadSceneNode(bool);
    virtual void WarmUp();
    virtual void OnSpawn();
    virtual void OnDespawn();
    virtual void setSpawnType(int);
    virtual int getSpawnType();
    virtual int getReputationReward() const;
    virtual int getHighlightOffset() const;
    virtual unsigned short GetMeshID() const;
    virtual unsigned short GetMatID() const;
    virtual unsigned short GetTriID() const;
    virtual int GetTriUID() const;
    virtual bool IsVisible() const;
    virtual glitch::core::vector3d<float> GetPosition() const;
    virtual const glitch::core::quaternion &GetRotation() const;
    virtual glitch::core::vector3d<float> GetRight() const;
    virtual glitch::core::vector3d<float> GetFront() const;
    virtual void SetPosition(glitch::core::vector3d<float> const&);
    virtual void SetRotation(glitch::core::vector3d<float> const&);
    virtual void SetRotation(glitch::core::quaternion const&);
    virtual void moveTo(LevelObject*);
    virtual b2Body * getBody() const;
    virtual int getMaxHealth() const;
    virtual int getHealth() const;
    virtual bool isDead() const;
    virtual bool isAlive() const;
    virtual float getSpeed() const;
    virtual glitch::core::vector3d<float> getLinearVelocity() const;
    virtual float getHeight() const;
    virtual float getLockScale() const;
    virtual float getLockOffset() const;
    virtual void notifyTargeted(bool, Character*);
    virtual glitch::scene::ISceneNode *getSkinMesh();
    virtual void getBoundingBox();
    virtual void Update(int);
    virtual void Stop();
    virtual void init();
    virtual void clean();
    virtual int applyDamage(int, int, LevelObject*, int);
    virtual void debug(glitch::video::IVideoDriver*);
    virtual bool playSFX(int);
    virtual void hide(bool);
    virtual void show(bool);
    virtual void notifyDespawned(LevelObject*);
    virtual void *getSunOcclusion();
    virtual float updateSunOcclusion();
    virtual void onSetLod(unsigned char);
    virtual bool hasLod() const;
    virtual bool canDelete() const;
    virtual void addToDebugger();
    virtual void removeFromDebugger();
    int getMapIcon() const;
    LevelObject *getNext() const { return next; }
    int getType() const { return info->type; }
    const int &GetMetatype() const { return metatype; }

    unsigned int flags; // +0x08
    int unknown_0c[2];
    LevelObject *next;  // +0x14
    unsigned char unknown_18[52];

private:
    // Partial layout.
    struct Info {
        int unknown_00[4];
        int type;
    };

    Info *info;         // +0x4c
    int metatype;       // +0x50
};

class Checkpoint : public LevelObject {
public:
    int getRadius() const { return radius; }

private:
    unsigned char unknown_54[52];
    int radius; // +0x88
};

// The physics identifier of a floor triangle; it is copied by its own constructor.
class TriangleUID {
public:
    TriangleUID(const TriangleUID &other) : value(other.value) {}

private:
    int value;
};

class Character : public LevelObject {
public:
    virtual void Load(Structs::GameObjectBasic const&, glitch::collada::CColladaFactory*);
    virtual void accelerate(float);
    virtual void brake(float) const;
    virtual void turn(bool, float);
    virtual void motionPitch(float);
    virtual bool hasFinishedEnteringVehicle() const;
    virtual void die(bool, bool);
    virtual void setWeapon(int);
    virtual LevelObject *getAttacker() const;
    virtual void updatePhysic(int);
    virtual void updateSceneNode(int);
    virtual void updateVisibility();
    virtual void render();
    virtual void updateState();
    virtual void setVehicle(Vehicle*);
    virtual Vehicle * getVehicle() const;
    virtual bool isCovered() const;
    virtual void pollForCover();
    virtual void takeCover(bool);
    virtual void leaveCover(bool);
    virtual void debug() const;
    virtual void leaveCombat();
    virtual void fall();
    virtual void land();
    virtual class Weapon *getWeapon() const;
    virtual void debug();
    virtual int damageArmor(int);
    virtual int damageAbsorbtion(int);
    virtual void notifyAttacked(LevelObject*);
    virtual void addHealth(int, bool);
    virtual class AIController *getAIController() const;
    virtual bool hasGun() const;
    virtual bool isInSnipingHUD() const;
    virtual void rushTarget();
    virtual void move(float, float);
    virtual bool isTargetable();
    virtual bool canDetect(LevelObject*);
    virtual float getThreatFactor(LevelObject*);
    virtual void openVehicleDoor(Vehicle*);
    virtual void closeVehicleDoor(Vehicle*);
    virtual void forceVehicleDoor(Vehicle*, int);
    virtual void startEnterVehicle(Vehicle*, int);
    virtual void endEnterVehicle(Vehicle*, int);
    virtual void startExitVehicle(Vehicle*);
    virtual void endExitVehicle();
    virtual void startEjectVehicle(Vehicle*);
    virtual void endEjectVehicle();
    virtual void startThrownOutVehicle(Vehicle*);
    virtual void endThrownOutVehicle();
    virtual void startThrowOutOfVehicle(Vehicle*, int);
    virtual void endThrowOutOfVehicle(Vehicle*, int);
    virtual void startPushOutOfVehicle(Vehicle*, int);
    virtual void endPushOutOfVehicle(Vehicle*, int);
    virtual void onVehicleDespawn();
    virtual void moveToVehicle(Vehicle*, bool);
    virtual void moveOutOfVehicle();
    virtual void triggerEnterVehicle(bool, Vehicle*, bool);
    virtual void triggerExitVehicle(bool, bool);
    virtual void initializeEnterVehicle(bool);
    virtual void finalizeEnterVehicle(bool);
    virtual void initializeExitVehicle(bool);
    virtual void finalizeExitVehicle(bool);
    virtual void restoreWeapon();
    virtual void removeWeapon();
    virtual void setBusted(bool);
    void setTurnTowardPoint(const glitch::core::vector3d<float> &position);
};

class NPC : public Character {
};

class Player : public Character {
public:
    enum eContext { ANY_CONTEXT = -1 };

    static Player *s_player;
};

class Vehicle : public LevelObject {
public:
    void immobilize();
    void mobilize();
};

class GameObjectManager {
public:
    static GameObjectManager sGom;

    LevelObject *GetFirst(int layer) const;
    LevelObject *CreateGameObjectFromMetatype(int metatype);
    void enable(LevelObject *object);
    LevelObject *disable(LevelObject *object, bool destroy);
    NPC *spawnNPC(int type, int model, glitch::core::vector3d<float> position, TriangleUID triangle);
};

class PhysicAttributes {
public:
    static glitch::core::vector3d<float> GetRandomDestination(unsigned short zone, TriangleUID &triangle,
                                                              const glitch::core::vector3d<float> &origin,
                                                              float minimum, float maximum, bool unknown);
};

class CHudManager {
public:
    static CHudManager *getInstance();
    static void displayOnMinimap(LevelObject *object, bool shown, bool unknown);
    void setMessage(int message, int duration);
    void setBigMessage(int message, int duration);
    void setBigMessage(const char *message, int duration);
    void setMissionObjective(int message, int duration);
    void activateScreen();
    void deactivateScreen();
    void show();
    void hide();
};

class GPSManager {
public:
    static GPSManager *getInstance();
    void setMissionDestination(const glitch::core::vector3d<float> &position);
    void unsetMissionDestination(const glitch::core::vector3d<float> &position);
    float getMissionPathLength();
};

namespace std {

// The parts of the libstdc++ list and vector that this file uses.
struct _List_node_base {
    _List_node_base *next;
    _List_node_base *previous;

    void hook(_List_node_base *position); // Unnamed in retail.
    void unhook();                        // Unnamed in retail.
};

template <typename T>
struct _List_node : _List_node_base {
    T value;
};

template <typename T, typename Alloc>
class list {
public:
    class iterator {
    public:
        explicit iterator(_List_node_base *node_) : node(node_) {}
        T &operator*() const { return static_cast<_List_node<T> *>(node)->value; }
        T *operator->() const { return &static_cast<_List_node<T> *>(node)->value; }
        iterator &operator++()
        {
            node = node->next;
            return *this;
        }
        bool operator!=(const iterator &other) const { return node != other.node; }

        _List_node_base *node;
    };

    iterator begin() { return iterator(root.next); }
    iterator end() { return iterator(&root); }
    void push_back(const T &value)
    {
        _List_node<T> *node = static_cast<_List_node<T> *>(CustomAlloc(sizeof(_List_node<T>)));
        new (&node->value) T(value);
        node->hook(&root);
    }
    iterator erase(iterator position)
    {
        iterator following(position.node->next);
        position.node->unhook();
        CustomFree(static_cast<_List_node<T> *>(position.node), 0);
        return following;
    }

private:
    _List_node_base root;
};


template <typename T>
inline void iter_swap(T *left, T *right)
{
    T value = *left;
    *left = *right;
    *right = value;
}

template <typename Iterator>
inline void random_shuffle(Iterator first, Iterator last)
{
    if (first != last) {
        for (Iterator i = first + 1; i != last; ++i)
            iter_swap(&*i, &*(first + (lrand48() % ((i - first) + 1))));
    }
}

}

class InGameTextLayout {
public:
    void setTimer(bool shown, int unknown_1, int unknown_2, int unknown_3);
};

struct TrackingSpot {
    TrackingSpot(LevelObject *object_, int icon_, int id_) : object(object_), icon(icon_), id(id_), unknown_0c(0) {}

    LevelObject *object;
    int icon;
    int id;
    int unknown_0c;
};

template <typename Iterator>
static inline Iterator findSpot(Iterator first, Iterator last, LevelObject *object)
{
    while (first != last && !(object == first->object))
        ++first;
    return first;
}

class MenuMgr {
    typedef std::list<TrackingSpot, GameAllocator<TrackingSpot> > TrackingSpotList;

public:
    static MenuMgr *getInstance()
    {
        static MenuMgr mgr;
        return &mgr;
    }

    MenuMgr();
    ~MenuMgr();
    InGameTextLayout *getInGameTextLayout() const { return in_game_text; }

    void AddTrackingSpot(LevelObject *object)
    {
        if (findSpot(tracking_spots.begin(), tracking_spots.end(), object) != tracking_spots.end())
            return;
        tracking_spots.push_back(TrackingSpot(object, object->getMapIcon(), next_spot));
        ++next_spot;
    }

    void RemoveTrackingSpot(LevelObject *object)
    {
        TrackingSpotList::iterator spot = tracking_spots.begin();
        const TrackingSpotList::iterator end = tracking_spots.end();
        while (spot != end) {
            TrackingSpotList::iterator following = spot;
            ++following;
            if (object == spot->object)
                tracking_spots.erase(spot);
            spot = following;
        }
    }

private:
    int unknown_00;
    InGameTextLayout *in_game_text;
    unsigned char unknown_08[228];
    int next_spot; // +0xec
    int unknown_f0[3];
    TrackingSpotList tracking_spots; // +0xfc
    unsigned char unknown_104[256]; // The real size is not known.
};

class StringManager {
public:
    const char *getString(int id) const;
};

class Application {
public:
    static Application *s_application;

    unsigned char unknown_00000[0x17ae8];
    StringManager *strings;
};

class Script {
public:
    enum eType { TYPE_0 };

    void run();
    void update(int elapsed);
};

class ScriptManager {
public:
    static ScriptManager *getInstance();
    Script *getScriptFromName(const char *name, Script::eType type) const;
    void freezeRunningScripts(const Script *except, Player::eContext context, int id);
    void unlockFrozenScripts();

    static int s_fadeTime;
    static int s_fadeIntensity;
};

class GS3DStuff {
public:
    static float s_dt;
};

class AchievementManager {
public:
    static AchievementManager *getInstance()
    {
        static AchievementManager s_achievementManager;
        return &s_achievementManager;
    }

    void recordTaxiSideMission(int level);
    void recordDeliverySideMission(int level);
    void recordAmbulanceSideMission(int level);

private:
    unsigned char unknown_00[256]; // The real size is not known.
};

typedef std::vector<Checkpoint *, GameAllocator<Checkpoint *> > CheckpointVector;

class SideMission;

class SideMissionManager {
public:
    static SideMission *s_taxiSideMission;
    static SideMission *s_deliverySideMission;
    static SideMission *s_ambulanceSideMission;
};

class SideMission {
public:
    enum eState { STATE_IDLE, STATE_BEGIN, STATE_PICK_UP, STATE_PICKED_UP, STATE_DROP_OFF, STATE_DROPPED_OFF, STATE_NEXT };
    enum eResult { RESULT_NONE, RESULT_COMPLETED, RESULT_TIME_OUT };

    virtual void begin(glitch::core::vector3d<float> position, int level, int &timer, float &reward);
    virtual bool pickUp(glitch::core::vector3d<float> position, int &timer, float &reward, int elapsed);
    virtual bool dropOff(glitch::core::vector3d<float> position, int elapsed);
    virtual void unknown_0c();
    virtual void reset();
    virtual int getMoneyReward();
    virtual int getGoalMessage();
    virtual int getStartMessage();
    virtual int getEndMessage();
    virtual int getObj1Message();
    virtual int getObj2Message();

    static LevelObject *addCheckpoint(int metatype, glitch::core::vector3d<float> origin, float minimum, float maximum,
                                      unsigned short zone, TriangleUID &triangle);
    static void removeCheckpoint(Checkpoint *&checkpoint);
    static void getCheckpoints(int metatype, CheckpointVector &checkpoints);
    static Checkpoint *pickRandomCheckpoint(CheckpointVector &checkpoints);
    static Checkpoint *enableCheckpoints(CheckpointVector &checkpoints, glitch::core::vector3d<float> position);
    static void disableCheckpoints(CheckpointVector &checkpoints);
    static bool isInCheckpointRange(glitch::core::vector3d<float> position, Checkpoint *checkpoint);
    static bool isInCheckpointsRange(glitch::core::vector3d<float> position, CheckpointVector &checkpoints);
    static void getRange(float &minimum, float &maximum, int level, int base_minimum, int base_maximum,
                         int final_minimum, int final_maximum);
    static int calculateTime(glitch::core::vector3d<float> from, glitch::core::vector3d<float> to,
                             int time_per_kilometre, int level);
    static float calculateMoney(glitch::core::vector3d<float> from, glitch::core::vector3d<float> to, int base_rate,
                                int multiplier);
    bool fadeOut(int duration);
    bool fadeIn(int duration);
    void addNPC(int type, int model, glitch::core::vector3d<float> position, TriangleUID triangle);
    void removeNPC();
    void notifyDespawned(LevelObject *object);
    void init();
    void start();
    void stop(bool failed);
    void update(int elapsed);
    bool inProgress();
    int getTimer();
    bool finished();
    int getReward();
    void updateTimer(int elapsed);

private:
    int state;               // +0x04
    int difficulty;
    int timer;               // +0x0c, milliseconds or -9999
    float reward;            // +0x10
    int result;              // +0x14
    NPC *npc;                // +0x18
    bool npc_follows_player; // +0x1c
    int unknown_20;
    GameString message;      // +0x24
};

#endif
