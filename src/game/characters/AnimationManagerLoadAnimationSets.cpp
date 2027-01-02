// FLAGS: -O3 -fno-strict-aliasing -fsigned-char -fno-inline-small-functions
// AnimationManager::loadAnimationSets: reads all animation sets from a file.
// -fno-inline-small-functions is fitted: only the matching bytes support it. It reproduces that retail calls
// vector<AnimationSet>::size() in the length check of resize() and expands the other helpers. Without the flag, 48
// variants with "used" or explicit instances on size(), _M_check_len, resize, the destructor and _M_fill_insert failed.
// The count is unsigned, as resize() takes it: with a signed count GCC converts it first, which renumbers its
// temporaries and swaps the comparison of the loop that destroys the old elements.
#define GAME_VECTOR_FILL
#include "../core/LibraryContainers.h"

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
    virtual void closeFile(IStreamBase *&stream);
    virtual void slot_18();
    virtual IStreamBase *openResource(const char *file);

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
};

void AnimationManager::loadAnimationSets(const char *file)
{
    IStreamBase *stream = FileSystemBase::s_fileSystemBase->openResource(file);
    unsigned int count = 0;
    stream->read(reinterpret_cast<unsigned char *>(&count), sizeof(count));
    s_animationSet.resize(count);
    for (int i = 0; i < static_cast<int>(count); ++i)
        s_animationSet[i].read(stream);
    FileSystemBase::s_fileSystemBase->closeFile(stream);
}
