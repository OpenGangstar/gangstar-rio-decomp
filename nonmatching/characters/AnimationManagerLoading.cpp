// FLAGS: -O3 -fno-strict-aliasing -fno-early-inlining
// NOT MATCHING AnimationManager::loadAnimations: size 872, retail 868. Retail calls vector::size() out of line (the
// unnamed function at 0x5e71ac) and does not run the destructor of the default value. With size() made pure and
// noinline and -fno-inline-small-functions instead of -fno-early-inlining, only that destructor and the registers differ.
#define GAME_VECTOR_FILL
#define GAME_VECTOR_SIZE_CALLED
#include "../../src/game/core/LibraryContainers.h"

class IStreamBase {
public:
    virtual void slot_00();
    virtual void slot_04();
    virtual void slot_08();
    virtual void slot_0c();
    virtual void slot_10();
    virtual int read(void *buffer, unsigned int size, unsigned int unknown);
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
    ~AnimationDescriptor() {}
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
    ~AnimationSet() {}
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

void AnimationManager::loadAnimations(const char *file)
{
    IStreamBase *stream = FileSystemBase::s_fileSystemBase->open(file);
    int count;
    stream->read(&count, sizeof(count), 0);
    s_animationDescriptor.resize(count);
    for (int i = 0; i < count; ++i)
        s_animationDescriptor[i].read(stream);
    FileSystemBase::s_fileSystemBase->close(&stream);
}
