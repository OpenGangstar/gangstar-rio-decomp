// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
// Parrot::Load, apart from the rest of the class because it needs the whole vector type, which
// GameObject.h only declares. GCC clones vector::size for the only vector of this type, so retail
// calls a copy of size() that takes no argument.

// Declared first so that _M_insert_aux finds it.
namespace std {

// Pointers are moved as one block, as in the library. The first branch of _M_insert_aux is never
// taken here, but its form decides how GCC numbers the variables of the second one.
template <class T>
inline T **copy_backward(T **first, T **last, T **result)
{
    const int count = last - first;
    __builtin_memmove(result - count, first, sizeof(T *) * count);
    return result - count;
}

}

#define GAME_VECTOR_GROWTH
#include "../core/LibraryContainers.h"
#include "../core/LibraryBitVector.h"

class Parrot;

class SaveGame {
public:
    static std::vector<bool, GameAllocator<bool> > s_parrotCollectibleSwitch;
};

namespace glitch {
namespace collada {
class CColladaFactory;
}
}

namespace Structs {
struct GameObject {
    unsigned char unknown_00[32];
    int unknown_20; // Radius of a parrot.
};
}

class GameObject {
public:
    virtual void Load(const Structs::GameObject &data, glitch::collada::CColladaFactory *factory);

    static int s_numParrotCollectible;
    static std::vector<Parrot *, GameAllocator<Parrot *> > s_parrotCollectibles;

protected:
    unsigned char unknown_04[244];
    int collectibleIndex; // The name is a guess, as is collected.
    bool collected;
    int unknown_100[2];
};

class Parrot : public GameObject {
public:
    virtual void Load(const Structs::GameObject &data, glitch::collada::CColladaFactory *factory);

private:
    int radius;
};

void Parrot::Load(const Structs::GameObject &data, glitch::collada::CColladaFactory *factory)
{
    GameObject::Load(data, factory);
    radius = data.unknown_20;
    collectibleIndex = s_numParrotCollectible;
    if (static_cast<unsigned int>(collectibleIndex) < SaveGame::s_parrotCollectibleSwitch.size()
        && SaveGame::s_parrotCollectibleSwitch[collectibleIndex])
        collected = true;
    ++s_numParrotCollectible;
    s_parrotCollectibles.push_back(this);
}
