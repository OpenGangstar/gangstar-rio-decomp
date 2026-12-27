// FLAGS: -O3 -fno-strict-aliasing -fno-inline-small-functions
// NOT MATCHING AnimationManager::loadAnimationSets: same size, 2 of 303 words differ, first at +0x34c. In the loop that
// destroys the old elements after a reallocation, retail compares (first, last) and this code compares (last, first).
// Tried without effect: other forms of _Destroy, of the copying helpers and of _M_fill_insert, other forms of the loop
// and of the read, and other inlining flags.
#define GAME_VECTOR_FILL
#include "../../src/game/core/LibraryContainers.h"

class IStreamBase {
public:
    virtual void slot_00();
    virtual void slot_04();
    virtual void slot_08();
    virtual void slot_0c();
    virtual void slot_10();
    virtual unsigned long long read(unsigned char *buffer, unsigned long long size);
};

class FileSystemBase {
public:
    virtual void slot_00();
    virtual void slot_04();
    virtual void slot_08();
    virtual void slot_0c();
    virtual void slot_10();
    virtual void close(IStreamBase **stream);
    virtual void slot_18();
    virtual IStreamBase *open(const char *file);

    static FileSystemBase *s_fileSystemBase;
};

namespace Data {
class AnimationDescriptor {
public:
    AnimationDescriptor() {}
    virtual void finalize();
    virtual void read(IStreamBase *stream);

    int animation;
    int unknown_08;
    bool unknown_0c;
    int unknown_10;
    int unknown_14;
    int type; // 1 full, 3 sub, 4 blend2, 5 blend9
};

class AnimationSet {
public:
    AnimationSet() {}
    AnimationSet(const AnimationSet &);
    AnimationSet &operator=(const AnimationSet &);
    virtual void finalize();
    virtual void read(IStreamBase *stream);

    int animations[236];
};
}

extern std::vector<Data::AnimationSet> s_animationSet;
extern std::vector<Data::AnimationDescriptor> s_animationDescriptor;

class AnimationManager {
public:
    void loadAnimationSets(const char *file);
    void loadAnimations(const char *file);
};

void AnimationManager::loadAnimationSets(const char *file)
{
    IStreamBase *stream = FileSystemBase::s_fileSystemBase->open(file);
    int count = 0;
    stream->read(reinterpret_cast<unsigned char *>(&count), sizeof(count));
    s_animationSet.resize(count);
    for (int i = 0; i < count; ++i)
        s_animationSet[i].read(stream);
    FileSystemBase::s_fileSystemBase->close(&stream);
}
