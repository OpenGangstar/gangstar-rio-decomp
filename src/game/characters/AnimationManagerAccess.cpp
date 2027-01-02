// FLAGS: -O3 -fno-strict-aliasing -fno-reorder-blocks
// -fno-reorder-blocks is fitted and stands for something in retail's source that is not known: without it
// AnimationManager::getAnimation() has 52 bytes in place of 40.

// Reading and writing one entry of an animation set. The rest of the class is in AnimationManager.cpp and does not
// match with -fno-reorder-blocks; without that option GCC copies the shared end of these two functions, which retail
// does not do. The byte offset is what retail computes: it scales the index only when the index is in range.

namespace Data {
class AnimationSet {
public:
    virtual void finalize();

    int animations[236];
};
}

class AnimationManager {
public:
    int getAnimation(const Data::AnimationSet &set, int animation) const;
    void setAnimation(Data::AnimationSet &set, int animation, int value) const;

private:
    unsigned char unknown_00[72];
    int animationCount;
};

// An animation that is out of range reads the first entry.
int AnimationManager::getAnimation(const Data::AnimationSet &set, int animation) const
{
    unsigned int offset = 0;
    if (animation >= 0 && animation < animationCount)
        offset = animation * sizeof(int);
    return *reinterpret_cast<const int *>(reinterpret_cast<const char *>(set.animations) + offset);
}

void AnimationManager::setAnimation(Data::AnimationSet &set, int animation, int value) const
{
    unsigned int offset = 0;
    if (animation >= 0 && animation < animationCount)
        offset = animation * sizeof(int);
    *reinterpret_cast<int *>(reinterpret_cast<char *>(set.animations) + offset) = value;
}
