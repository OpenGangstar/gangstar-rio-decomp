// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
// The engine sounds of the trains: each sound follows the nearest car that has none yet.

#include "../core/LibraryContainers.h"

namespace std {

// Unnamed in the retail symbol table; the names are those of libstdc++ (0xc3b420 and 0xc3b438).
struct _List_node_base {
    _List_node_base *_M_next;
    _List_node_base *_M_prev;

    void hook(_List_node_base *position) throw();
    void unhook() throw();
};

template <class T>
struct _List_node : _List_node_base {
    T _M_data;
};

template <class T>
struct _List_iterator {
    typedef _List_node<T> _Node;

    _List_iterator() : _M_node() {}
    explicit _List_iterator(_List_node_base *node) : _M_node(node) {}
    T &operator*() const { return static_cast<_Node *>(_M_node)->_M_data; }
    T *operator->() const { return &static_cast<_Node *>(_M_node)->_M_data; }
    _List_iterator &operator++()
    {
        _M_node = _M_node->_M_next;
        return *this;
    }
    bool operator==(const _List_iterator &other) const { return _M_node == other._M_node; }
    bool operator!=(const _List_iterator &other) const { return _M_node != other._M_node; }

    _List_node_base *_M_node;
};

template <class T, class Alloc = GameAllocator<T> >
class list {
    typedef _List_node<T> _Node;

    struct _List_impl : Alloc::template rebind<_List_node<T> >::other {
        _List_node_base _M_node;
    };

public:
    typedef _List_iterator<T> iterator;

    list()
    {
        this->_M_impl._M_node._M_next = &this->_M_impl._M_node;
        this->_M_impl._M_node._M_prev = &this->_M_impl._M_node;
    }
    ~list()
    {
        _Node *current = static_cast<_Node *>(this->_M_impl._M_node._M_next);
        while (current != &this->_M_impl._M_node) {
            _Node *const node = current;
            current = static_cast<_Node *>(current->_M_next);
            _M_impl.deallocate(node, 1);
        }
    }

    iterator begin() { return iterator(this->_M_impl._M_node._M_next); }
    iterator end() { return iterator(&this->_M_impl._M_node); }
    bool empty() const { return this->_M_impl._M_node._M_next == &this->_M_impl._M_node; }
    void push_back(const T &value) { _M_insert(end(), value); }
    void erase(iterator position)
    {
        position._M_node->unhook();
        _Node *const node = static_cast<_Node *>(position._M_node);
        _M_impl.deallocate(node, 1);
    }

private:
    _Node *_M_create_node(const T &value)
    {
        _Node *const node = _M_impl.allocate(1);
        typename Alloc::template rebind<T>::other(_M_impl).construct(&node->_M_data, value);
        return node;
    }
    void _M_insert(iterator position, const T &value)
    {
        _Node *const node = _M_create_node(value);
        node->hook(position._M_node);
    }

    _List_impl _M_impl;
};

}

inline void *operator new(size_t size, const char *file, int line, int category)
{
    return CustomAlloc(size, file, line, category);
}

namespace glitch {
namespace core {
template <class T>
class vector3d {
public:
    vector3d() : X(0), Y(0), Z(0) {}
    vector3d(T x, T y, T z) : X(x), Y(y), Z(z) {}
    vector3d(const vector3d &other) : X(other.X), Y(other.Y), Z(other.Z) {}
    vector3d operator-(const vector3d &other) const { return vector3d(X - other.X, Y - other.Y, Z - other.Z); }
    T getLengthSQ() const { return X * X + Y * Y + Z * Z; }

    T X;
    T Y;
    T Z;
};
}
}

typedef glitch::core::vector3d<float> vector3df;

class Path;

namespace glitch {
namespace scene {
class ISceneNode;
}
}

class Rtti;
typedef void (*SceneNodeCleanup)(int, glitch::scene::ISceneNode *, int, void **);

// The names and the parameters of the virtual functions are those of the retail virtual table; their return types are
// inferred.
class LevelObject {
public:
    virtual const Rtti *GetRtti() const;
    virtual glitch::scene::ISceneNode *grabSceneNode(int, void ***, bool);
    virtual void dropSceneNode();
    virtual SceneNodeCleanup setupSceneNode(int, glitch::scene::ISceneNode *, int, void **);
    virtual void enable();
    virtual void disable();
    virtual ~LevelObject();
    virtual void Release();
    virtual int getProperty(int) const;
    virtual void setProperty(int, int);
    virtual bool isTaggedForKill() const;
    virtual void notify(int, LevelObject *);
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
    virtual vector3df GetPosition() const;
};

class TrainCar : public LevelObject {
public:
    unsigned char unknown_004[324];
    float soundVolume;
};

class EngineCar : public TrainCar {
public:
    bool isMoving();

    unsigned char unknown_14c[36];
    std::vector<TrainCar *> cars;
    bool unknown_17c;
};

class Player : public LevelObject {
public:
    static Player *s_player;
};

namespace vox {
class EmitterHandle {
public:
    EmitterHandle(const EmitterHandle &other);
    virtual ~EmitterHandle();

private:
    long long unknown_08[4];
};

class VoxEngine {
public:
    static VoxEngine &GetVoxEngine();
    void Play(EmitterHandle &emitter, bool loop, float unknown);
};
}

class SoundManager {
public:
    SoundManager(vox::VoxEngine &engine);
    static SoundManager *getInstance()
    {
        if (!s_soundManager) {
            vox::VoxEngine &engine = vox::VoxEngine::GetVoxEngine();
            s_soundManager = new ("../../sources_spec/IO/Audio/SoundManager.h", 479, 1) SoundManager(engine);
        }
        return s_soundManager;
    }
    static bool isSuspended();
    bool isSoundPlaying(vox::EmitterHandle &emitter);
    void setVolume(vox::EmitterHandle &emitter, float volume);
    void setSourcePos(vox::EmitterHandle &emitter, const vector3df &position);
    void stop(vox::EmitterHandle &emitter, float fadeOut);
    // The switch reproduces the block order of retail: an "if" moves the call of Play to the end of
    // the function.
    void play(vox::EmitterHandle emitter, const vector3df &position) // Name inferred.
    {
        switch (isSuspended()) {
        case false:
            break;
        default:
            return;
        }
        unknown_13c = true;
        vox::VoxEngine::GetVoxEngine().Play(emitter, true, 1.0f);
        setSourcePos(emitter, position);
        unknown_13c = false;
    }

    static SoundManager *s_soundManager;

private:
    unsigned char unknown_000[316];
    bool unknown_13c;
    int unknown_140[6];
};

// A car that could be heard. All names are inferred.
struct AudibleCar {
    AudibleCar(float priority, TrainCar *car) : priority(priority), car(car) {}
    bool operator<(const AudibleCar &other) const { return priority < other.priority; }

    float priority; // The lowest value comes first.
    TrainCar *car;
};

class TrainManager {
public:
    void updateTrainSounds();

private:
    // All member names are inferred.
    std::vector<Path *> paths;
    std::vector<EngineCar *> trains;
    std::vector<vox::EmitterHandle> sounds;
    bool unknown_24;
    int currentTrain; // -1 when there is no train.
};

void TrainManager::updateTrainSounds()
{
    const float maximumDistance = 100000000.0f; // Squared.
    const vector3df listener = Player::s_player->GetPosition();
    std::list<AudibleCar> audibleCars;
    for (std::vector<EngineCar *>::iterator it = trains.begin(); it != trains.end(); ++it) {
        EngineCar *const train = *it;
        // The early continue reproduces the order in which retail loads the two ends of trains.
        if (!train->unknown_17c || !train->isMoving())
            continue;
        const float distance = (train->GetPosition() - listener).getLengthSQ();
        if (distance < maximumDistance)
            audibleCars.push_back(AudibleCar((2.0f - train->soundVolume) * distance, train));
        for (std::vector<TrainCar *>::iterator carIt = train->cars.begin(); carIt != train->cars.end(); ++carIt) {
            TrainCar *const car = *carIt;
            const float distance = (car->GetPosition() - listener).getLengthSQ();
            if (distance < maximumDistance)
                audibleCars.push_back(AudibleCar((2.0f - train->soundVolume) * distance, car));
        }
    }
    SoundManager *const soundManager = SoundManager::getInstance();
    for (std::vector<vox::EmitterHandle>::iterator it = sounds.begin(); it != sounds.end(); ++it) {
        vox::EmitterHandle &sound = *it;
        if (audibleCars.empty()) {
            soundManager->stop(sound, 1.0f);
        } else {
            std::list<AudibleCar>::iterator nearest = audibleCars.begin();
            for (std::list<AudibleCar>::iterator carIt = audibleCars.begin(); carIt != audibleCars.end(); ++carIt)
                if (*carIt < *nearest)
                    nearest = carIt;
            const vector3df position = nearest->car->GetPosition();
            soundManager->setVolume(sound, nearest->car->soundVolume);
            if (!soundManager->isSoundPlaying(sound))
                soundManager->play(sound, position);
            else
                soundManager->setSourcePos(sound, position);
            audibleCars.erase(nearest);
        }
    }
}
