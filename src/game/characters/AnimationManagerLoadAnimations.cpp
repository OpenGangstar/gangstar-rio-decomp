// FLAGS: -O3 -fno-strict-aliasing -fno-inline-small-functions
// -fno-inline-small-functions is fitted and stands for something in retail's source that is not known: without it
// AnimationManager::loadAnimations() has 804 bytes in place of 868.
// AnimationManager::loadAnimations: reads the descriptors of all animations from a file.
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
    ~AnimationSet() {}
    virtual void finalize();
    virtual void read(IStreamBase *stream);

    int animations[236];
};
}

namespace std {
template <class From, class To, class Alloc>
To __uninitialized_move_a(From first, From last, To result, Alloc &allocator)
{
    To current = result;
    for (; first != last; ++first, ++current)
        allocator.construct(&*current, *first);
    return current;
}

// Stand-in for an instance elsewhere in the retail code: without it GCC emits a copy here.
extern template Data::AnimationDescriptor *__uninitialized_move_a(Data::AnimationDescriptor *, Data::AnimationDescriptor *, Data::AnimationDescriptor *, GameAllocator<Data::AnimationDescriptor> &);

// The library of the game moves these elements; the vector of LibraryContainers.h calls the copying function.
template <>
inline Data::AnimationDescriptor *__uninitialized_copy_a(Data::AnimationDescriptor *first,
                                                         Data::AnimationDescriptor *last,
                                                         Data::AnimationDescriptor *result,
                                                         GameAllocator<Data::AnimationDescriptor> &allocator)
{
    return __uninitialized_move_a(first, last, result, allocator);
}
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
    stream->read(reinterpret_cast<unsigned char *>(&count), sizeof(count));
    s_animationDescriptor.resize(count);
    for (int i = 0; i < count; ++i)
        s_animationDescriptor[i].read(stream);
    FileSystemBase::s_fileSystemBase->close(&stream);
}
