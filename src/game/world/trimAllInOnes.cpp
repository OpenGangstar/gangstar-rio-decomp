// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
#include "../core/LibraryContainers.h"

extern "C" void __assert2(const char *file, int line, const char *function, const char *expression);

namespace glf {
class Mutex {
public:
    bool TryLock();
    void Unlock();
};
}

namespace glitch {

class IUserData {
public:
    virtual ~IUserData() {}
    virtual void grab() = 0;
    virtual void drop() = 0;
};

namespace scene {

// Partial layout.
class ISceneNode {
public:
    void setUserData(IUserData *data)
    {
        if (data)
            data->grab();
        IUserData *const old = userData;
        userData = data;
        if (old)
            old->drop();
    }

private:
    unsigned char unknown_00[252];
    IUserData *userData;
};

}
}

namespace boost {

template <typename T>
class intrusive_ptr {
public:
    T *operator->() const
    {
        px != 0 ? (void)0
                : __assert2("../../lib/glitch/include/boost/smart_ptr/intrusive_ptr.hpp", 166, __PRETTY_FUNCTION__, "px != 0");
        return px;
    }

private:
    T *px;
};

}

// Partial layout, as in AllInOneInfo.cpp.
class AllInOneInfo {
public:
    virtual ~AllInOneInfo();

    bool inUse;
    glitch::scene::ISceneNode *parentNode;
    boost::intrusive_ptr<glitch::scene::ISceneNode> node;
};

// Partial layout.
class AllInOneDefinition {
public:
    void Deinit();

    unsigned char unknown_00[12];
    int limit;  // Name inferred: how many scenes are kept.
    glf::Mutex *mutex;
    unsigned char unknown_14[32];
    std::vector<AllInOneInfo *, GameAllocator<AllInOneInfo *> > infos;
};

struct PhonePerf {
    unsigned char unknown_00[132];
    int unknown_84;
    int unknown_88;
};

extern PhonePerf *gPhonePerf;
extern AllInOneDefinition gAllInOneDefinitions[16];

// Frees the unused character scenes above the limits of the device.
void trimAllInOnes()
{
    gAllInOneDefinitions[0].limit = gPhonePerf->unknown_88;
    gAllInOneDefinitions[1].limit = gPhonePerf->unknown_84;
    for (int i = 0; i < 16; ++i) {
        glf::Mutex *const mutex = gAllInOneDefinitions[i].mutex;
        if (!mutex->TryLock())
            continue;
        std::vector<AllInOneInfo *, GameAllocator<AllInOneInfo *> > &infos = gAllInOneDefinitions[i].infos;
        int excess = infos.size() - gAllInOneDefinitions[i].limit;
        for (unsigned int j = 0; excess > 0 && j < infos.size(); ++j) {
            AllInOneInfo *const info = gAllInOneDefinitions[i].infos[j];
            if (!info->inUse) {
                info->node->setUserData(0);
                delete info;
                gAllInOneDefinitions[i].infos[j] = gAllInOneDefinitions[i].infos.back();
                --j;
                infos.resize(infos.size() - 1);
                --excess;
            }
        }
        if (gAllInOneDefinitions[i].infos.size() == 0)
            gAllInOneDefinitions[i].Deinit();
        mutex->Unlock();
    }
}

// Explicit instances, as retail has both functions out of line; they decide the order of the cold blocks above.
template glitch::scene::ISceneNode *boost::intrusive_ptr<glitch::scene::ISceneNode>::operator->() const;
template void std::vector<AllInOneInfo *, GameAllocator<AllInOneInfo *> >::resize(size_t, AllInOneInfo *);
