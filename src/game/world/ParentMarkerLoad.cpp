// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
//
// ParentMarker::Load, apart from ParentMarker.cpp because it needs the inline string assignment
// of the GNU library in full. Partial layouts; unknown_ members are named after their offset.

#define GAME_INLINE_STRING_ASSIGN
#define GAME_INLINE_STRING_GRAB
#define GAME_INLINE_STRING_RELEASE
#include "../core/LibraryContainers.h"

typedef std::basic_string<char, std::char_traits<char>, GameAllocator<char> > GameString;

// Retail calls the separate copy of this function here.
namespace std {
template <>
void vector<GameString>::resize(size_t count, GameString value);
}

namespace glitch {
namespace collada {
class CColladaFactory {
public:
    virtual void unknown_v000();
};
}
}

class CLightFactory : public glitch::collada::CColladaFactory {
public:
    CLightFactory(bool unknown);
    ~CLightFactory();

    __attribute__((always_inline)) static CLightFactory *getInstance()
    {
        static CLightFactory sLightFactory(false);
        return &sLightFactory;
    }

private:
    int unknown_04;
    bool unknown_08;
    bool unknown_09;
};

namespace Structs {

struct Marker {
    unsigned char unknown_00[100];
};

struct ParentMarker : Marker {
    std::vector<GameString> children;
};

}

class Transformation {
public:
    void Load(const Structs::Marker &data, glitch::collada::CColladaFactory *factory);

private:
    unsigned char unknown_00[136];
};

class ParentMarker : public Transformation {
public:
    void Load(const Structs::ParentMarker &data, glitch::collada::CColladaFactory *factory);

private:
    std::vector<GameString> m_childNames;
    void *m_children;
    int m_childCount;
};

// Retail keeps these library functions as functions of their own. That delays their inlining, which decides
// registers and the operand order of two comparisons.
template GameString &GameString::assign(const GameString &);
template char *GameString::_Rep::_M_grab(const GameAllocator<char> &, const GameAllocator<char> &);

// Remembers the names of the children; setupChildren looks them up once all objects exist.
void ParentMarker::Load(const Structs::ParentMarker &data, glitch::collada::CColladaFactory *)
{
    Transformation::Load(data, CLightFactory::getInstance());
    m_childCount = data.children.size();
    m_childNames.resize(data.children.size(), GameString());
    for (int i = 0; static_cast<unsigned int>(i) < m_childNames.size(); ++i)
        m_childNames[i] = data.children[i];
}
