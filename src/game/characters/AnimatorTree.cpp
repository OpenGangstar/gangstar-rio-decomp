// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
// The tree of animators and blenders of a character. The layout and the names of the members are inferred from their
// use; members named unknown have no known meaning.
extern "C" {
float fabsf(float value);
void __assert2(const char *file, int line, const char *function, const char *condition);
}
void operator delete(void *memory);

namespace boost {
template <class T> class intrusive_ptr {
public:
    T *get() const { return px; }
    T *operator->() const
    {
        px != 0 ? (void)0
                : __assert2("../../lib/glitch/include/boost/smart_ptr/intrusive_ptr.hpp", 166, __PRETTY_FUNCTION__,
                            "px != 0");
        return px;
    }

private:
    T *px;
};
}

namespace glitch {
namespace scene {
class ITimelineController {
public:
    virtual ~ITimelineController();
    virtual void slot2();
    virtual void slot3();
    virtual void jumpTo(float time);
    virtual void setClip(int clip);
    virtual void slot6();
    virtual void slot7();
    virtual void slot8();
    virtual void slot9();
    virtual void slot10();
    virtual void slot11();
    virtual float getCurrentClipStart() const;
    virtual void slot13();
    virtual float getCurrentClipLength() const;
    virtual int getCurrentClipIndex() const;
    virtual void slot16();
    virtual void setLoop(bool loop);
    virtual void slot18();
    virtual void setScale(float scale);
    virtual float getScale() const;

    float getTime() const { return time; }
    float getStart() const { return start; }
    float getEnd() const { return end; }

private:
    float time;               // +4
    unsigned char unknown8[8];
    float start;              // +16
    float end;                // +20
};

class ISceneNodeAnimator {
public:
    virtual void slot0();
    virtual void slot1();
    virtual void slot2();
    virtual void slot3();
    virtual void slot4();
    virtual void slot5();
    virtual void slot6();
    virtual void slot7();
    virtual void slot8();
    virtual void slot9();
    virtual void slot10();
    virtual void slot11();
    virtual void slot12();
    virtual void slot13();
    virtual void slot14();
    virtual void slot15();
    virtual void slot16();
    virtual const boost::intrusive_ptr<ITimelineController> &getTimelineCtrl() const;

    int getInterpolation() const { return interpolation; }
    void setInterpolation(int value) { interpolation = value; }

private:
    unsigned char unknown4[16];
    int interpolation;        // +20
};
}

namespace collada {
class CSceneNodeAnimatorBlenderBase {
public:
    void setWeight(int index, float weight);
    float getWeight(int index) const { return weights[index]; }

    // The body of setWeight, which retail expanded in some functions.
    void changeWeight(int index, float weight)
    {
        const float previous = weights[index];
        weights[index] = weight;
        if (previous == 0.0f && weight != 0.0f)
            ++activeCount;
        else if (previous != 0.0f && weight == 0.0f)
            --activeCount;
    }

private:
    float *weights;           // +0
    unsigned char unknown4[20];
    int activeCount;          // +24
};

class CSceneNodeAnimatorSnapShot : public glitch::scene::ISceneNodeAnimator {
public:
    void captureFrame();
};
}
}

class CustomSceneNodeAnimatorSet : public glitch::scene::ISceneNodeAnimator {
};

class CustomSceneNodeAnimatorBlender : public glitch::scene::ISceneNodeAnimator {
public:
    glitch::collada::CSceneNodeAnimatorBlenderBase &getWeights() { return weights; }

private:
    unsigned char unknown24[16];
    glitch::collada::CSceneNodeAnimatorBlenderBase weights;  // +40
};

class CustomSceneNodeAnimatorTrackBlender : public CustomSceneNodeAnimatorBlender {
public:
    void setFilter(int first, int second);
};

namespace glf {
class Console {
public:
    static void Println(const char *format, ...);
};
}

class AnimationManager {
public:
    struct Clip {
        bool loop;            // +0
        bool started;         // +1
        bool finished; // Name inferred.
        int unknown4;
        int clip;             // +8
        int animation;        // +12
        unsigned char unknown16[4];
        float scale;          // +20
        unsigned char unknown24[8];
        int blendDuration;    // +32
        bool unknown36;
    };

    static bool isFullAnimation(int animation);
};

extern bool gDebugAnimationTree;

// A node of the tree. AnimatorTreeNodeBlender.cpp and TypedAnimatorTreeNode.cpp of this project define its functions.
class AnimatorTreeNode {
public:
    virtual ~AnimatorTreeNode();
};

template <class T> class TypedAnimatorTreeNode : public AnimatorTreeNode {
public:
    T *get() const { return animator.get(); }

    boost::intrusive_ptr<T> animator;
};

class AnimatorTreeNodeSet : public TypedAnimatorTreeNode<CustomSceneNodeAnimatorSet> {
public:
    void setInterpolation(int interpolation) { animator->setInterpolation(interpolation); }
};

class AnimatorTreeNodeSnapShot : public TypedAnimatorTreeNode<glitch::collada::CSceneNodeAnimatorSnapShot> {
public:
    void setInterpolation(int interpolation) { animator->setInterpolation(interpolation); }
};

template <class First, class Second>
class AnimatorTreeNodeBlender : public TypedAnimatorTreeNode<CustomSceneNodeAnimatorBlender> {
public:
    void setInterpolation(int interpolation)
    {
        first.setInterpolation(interpolation);
        second.setInterpolation(interpolation);
        animator->setInterpolation(interpolation);
    }

    First first;
    Second second;
};

template <class First, class Second>
class AnimatorTreeNodeTrackBlender : public TypedAnimatorTreeNode<CustomSceneNodeAnimatorTrackBlender> {
public:
    void setInterpolation(int interpolation)
    {
        first.setInterpolation(interpolation);
        second.setInterpolation(interpolation);
        animator->setInterpolation(interpolation);
    }

    First first;
    Second second;
};

typedef AnimatorTreeNodeBlender<AnimatorTreeNodeSet, AnimatorTreeNodeSet> SetBlender;
typedef AnimatorTreeNodeTrackBlender<SetBlender, AnimatorTreeNodeBlender<SetBlender, AnimatorTreeNodeSet> >
    SetTrackBlender;
typedef AnimatorTreeNodeBlender<SetTrackBlender, AnimatorTreeNodeSnapShot> AnimatorTreeRoot;

class AnimatorTree {
public:
    enum { ANIMATOR_BASE, ANIMATOR_1, ANIMATOR_2, ANIMATOR_3, ANIMATOR_4 };
    enum { BLENDER_1 = 1, BLENDER_2, BLENDER_3, BLENDER_SNAPSHOT };

    AnimatorTree();
    virtual ~AnimatorTree();

    glitch::scene::ISceneNodeAnimator *getAnimator(int index) const;
    CustomSceneNodeAnimatorTrackBlender *getTrackBlender() const;
    CustomSceneNodeAnimatorBlender *getBlender(int index) const;
    glitch::collada::CSceneNodeAnimatorSnapShot *getSnapShot() const;
    int getAnimatorClip(int animator) const;
    void setAnimatorClip(int animator, int clip);
    float getAnimatorScale(int animator) const;
    void setAnimatorScale(int animator, float scale);
    void setBlenderWeight(int blender, int index, float weight);
    int getAnimatorClipLength(int animator);
    float getAnimatorClipWeight(int animator);
    void reset();
    void setAnimators(int filterFirst, int filterSecond, AnimationManager::Clip *main, AnimationManager::Clip *sub);
    bool updateAnimators(int elapsed);
    void enableInterpolation(bool enable);
    void synchronizeAnimators(int from, int to);
    void setAnimatorFrame(int animator, float position);
    void setBlend2Weights(int idle, int left, int right, int back, int front, float x, float y);
    void setBlend2_5Weights(int clip, float x, float y);
    void setBlend9Weights(int clip, float x, float y);

private:
    AnimatorTreeRoot *root;   // +4
    int blendTime;            // +8
    int blendDuration;        // +12
};

// Stand-ins for uses elsewhere in the retail file: without them AnimatorTree::enableInterpolation does not match.
template CustomSceneNodeAnimatorBlender *boost::intrusive_ptr<CustomSceneNodeAnimatorBlender>::operator->() const;
template CustomSceneNodeAnimatorTrackBlender *boost::intrusive_ptr<CustomSceneNodeAnimatorTrackBlender>::operator->() const;
AnimatorTree::AnimatorTree() : root(0) {}

AnimatorTree::~AnimatorTree() { delete root; }

glitch::scene::ISceneNodeAnimator *AnimatorTree::getAnimator(int index) const
{
    switch (index) {
    case ANIMATOR_BASE:
        return root->first.first.first.get();
    case ANIMATOR_1:
        return root->first.second.second.get();
    case ANIMATOR_2:
        return root->first.second.first.first.get();
    case ANIMATOR_3:
        return root->first.second.first.second.get();
    case ANIMATOR_4:
        return root->first.first.second.get();
    }
    return 0;
}

CustomSceneNodeAnimatorTrackBlender *AnimatorTree::getTrackBlender() const { return root->first.get(); }

CustomSceneNodeAnimatorBlender *AnimatorTree::getBlender(int index) const
{
    switch (index) {
    case BLENDER_1:
        return root->first.second.get();
    case BLENDER_2:
        return root->first.second.first.get();
    case BLENDER_3:
        return root->first.first.get();
    case BLENDER_SNAPSHOT:
        return root->get();
    }
    return 0;
}

glitch::collada::CSceneNodeAnimatorSnapShot *AnimatorTree::getSnapShot() const { return root->second.get(); }

int AnimatorTree::getAnimatorClip(int animator) const { return getAnimator(animator)->getTimelineCtrl()->getCurrentClipIndex(); }

void AnimatorTree::setAnimatorClip(int animator, int clip) { getAnimator(animator)->getTimelineCtrl()->setClip(clip); }

float AnimatorTree::getAnimatorScale(int animator) const
{
    return getAnimator(animator)->getTimelineCtrl()->getScale();
}

void AnimatorTree::setAnimatorScale(int animator, float scale)
{
    getAnimator(animator)->getTimelineCtrl()->setScale(scale);
}

int AnimatorTree::getAnimatorClipLength(int animator)
{
    return static_cast<int>(getAnimator(animator)->getTimelineCtrl()->getCurrentClipLength());
}

float AnimatorTree::getAnimatorClipWeight(int animator)
{
    switch (animator) {
    case ANIMATOR_BASE:
        return getBlender(BLENDER_3)->getWeights().getWeight(0);
    case ANIMATOR_1:
        return getBlender(BLENDER_1)->getWeights().getWeight(1);
    case ANIMATOR_2:
        return getBlender(BLENDER_2)->getWeights().getWeight(0);
    case ANIMATOR_3:
        return getBlender(BLENDER_2)->getWeights().getWeight(1);
    case ANIMATOR_4:
        return getBlender(BLENDER_3)->getWeights().getWeight(1);
    }
    return 0.0f;
}

void AnimatorTree::reset()
{
    blendTime = 0;
    blendDuration = 0;
}

void AnimatorTree::enableInterpolation(bool enable)
{
    const int interpolation = enable ? 0 : 1;
    if (root->get()->getInterpolation() != interpolation)
        root->setInterpolation(interpolation);
}

void AnimatorTree::synchronizeAnimators(int from, int to)
{
    const float time = getAnimator(from)->getTimelineCtrl()->getTime();
    const int offset = static_cast<int>(time - getAnimator(from)->getTimelineCtrl()->getCurrentClipStart());
    const int start = static_cast<int>(getAnimator(to)->getTimelineCtrl()->getCurrentClipStart());
    getAnimator(to)->getTimelineCtrl()->jumpTo(start + offset);
}

void AnimatorTree::setAnimatorFrame(int animator, float position)
{
    const int offset = static_cast<int>(static_cast<int>(getAnimator(animator)->getTimelineCtrl()->getCurrentClipLength()) * position);
    const int start = static_cast<int>(getAnimator(animator)->getTimelineCtrl()->getStart());
    const float end = getAnimator(animator)->getTimelineCtrl()->getEnd(); // not used
    const float clipStart = getAnimator(animator)->getTimelineCtrl()->getCurrentClipStart(); // not used
    getAnimator(animator)->getTimelineCtrl()->jumpTo(offset + start);
}

void AnimatorTree::setBlend2Weights(int idle, int left, int right, int back, int front, float x, float y)
{
    float weightX = fabsf(x);
    float weightY = fabsf(y);
    const float sum = weightX + weightY;
    if (sum > 0.0f) {
        if (weightX > 0.0f) {
            if (weightY > 0.0f) {
                weightX /= sum;
                weightY /= sum;
            } else {
                weightY = 1.0f - weightX;
            }
        } else {
            weightX = 1.0f - weightY;
        }
    } else {
        weightX = 1.0f;
        weightY = 0.0f;
    }
    if (x > 0.0f)
        setAnimatorClip(ANIMATOR_BASE, right);
    else if (x < 0.0f)
        setAnimatorClip(ANIMATOR_BASE, left);
    else
        setAnimatorClip(ANIMATOR_BASE, idle);
    if (y > 0.0f)
        setAnimatorClip(ANIMATOR_4, front);
    else if (y < 0.0f)
        setAnimatorClip(ANIMATOR_4, back);
    else
        setAnimatorClip(ANIMATOR_4, idle);
    setBlenderWeight(BLENDER_3, 0, weightX);
    setBlenderWeight(BLENDER_3, 1, weightY);
}

static inline float clampWeight(float value)
{
    if (value > 1.0f)
        return 1.0f;
    if (value < 0.0f)
        return 0.0f;
    return value;
}

void AnimatorTree::setBlend2_5Weights(int clip, float x, float y)
{
    setAnimatorClip(ANIMATOR_BASE, clip);
    if (y > 0.0f)
        setAnimatorClip(ANIMATOR_4, clip + 1);
    else if (y < 0.0f)
        setAnimatorClip(ANIMATOR_4, clip + 2);
    const float weight = clampWeight(fabsf(x) / 160.0f);
    setBlenderWeight(BLENDER_3, 0, 1.0f - weight);
    setBlenderWeight(BLENDER_3, 1, weight);
}

// Blends the clips of the two directions around (x, y).
void AnimatorTree::setBlend9Weights(int clip, float x, float y)
{
    const float signX = x < 0.0f ? -1.0f : 1.0f;
    const float signY = y < 0.0f ? -1.0f : 1.0f;
    const float side = signX * y - signY * x;
    const int backward = clip - 1;
    const int forward = clip + 7;
    float firstX, firstY, secondX, secondY;
    if (x >= 0.0f) {
        const int sideways = clip + 4;
        if (y >= 0.0f) {
            const int diagonal = clip + 6;
            if (side >= 0.0f) {
                setAnimatorClip(ANIMATOR_2, diagonal);
                setAnimatorClip(ANIMATOR_3, forward);
                firstX = 1.0f;
                firstY = 1.0f;
                secondX = 0.0f;
                secondY = 1.0f;
            } else {
                setAnimatorClip(ANIMATOR_2, sideways);
                setAnimatorClip(ANIMATOR_3, diagonal);
                firstX = 1.0f;
                firstY = 0.0f;
                secondX = 1.0f;
                secondY = 1.0f;
            }
        } else {
            const int diagonal = clip + 5;
            if (side >= 0.0f) {
                setAnimatorClip(ANIMATOR_2, sideways);
                setAnimatorClip(ANIMATOR_3, diagonal);
                firstX = 1.0f;
                firstY = 0.0f;
                secondX = 1.0f;
                secondY = -1.0f;
            } else {
                setAnimatorClip(ANIMATOR_2, diagonal);
                setAnimatorClip(ANIMATOR_3, backward);
                firstX = 1.0f;
                firstY = -1.0f;
                secondX = 0.0f;
                secondY = -1.0f;
            }
        }
    } else {
        const int sideways = clip + 1;
        if (y >= 0.0f) {
            const int diagonal = clip + 3;
            if (side >= 0.0f) {
                setAnimatorClip(ANIMATOR_2, sideways);
                setAnimatorClip(ANIMATOR_3, diagonal);
                firstX = -1.0f;
                firstY = 0.0f;
                secondX = -1.0f;
                secondY = 1.0f;
            } else {
                setAnimatorClip(ANIMATOR_2, diagonal);
                setAnimatorClip(ANIMATOR_3, forward);
                firstX = -1.0f;
                firstY = 1.0f;
                secondX = 0.0f;
                secondY = 1.0f;
            }
        } else {
            const int diagonal = clip + 2;
            if (side >= 0.0f) {
                setAnimatorClip(ANIMATOR_2, diagonal);
                setAnimatorClip(ANIMATOR_3, backward);
                firstX = -1.0f;
                firstY = -1.0f;
                secondX = 0.0f;
                secondY = -1.0f;
            } else {
                setAnimatorClip(ANIMATOR_2, sideways);
                setAnimatorClip(ANIMATOR_3, diagonal);
                firstX = -1.0f;
                firstY = 0.0f;
                secondX = -1.0f;
                secondY = -1.0f;
            }
        }
    }
    const float determinant = firstX * secondY - firstY * secondX;
    const float second = (x * -firstY + firstX * y) / determinant;
    const float first = (secondY * x - secondX * y) / determinant;
    const float sum = first + second;
    setBlenderWeight(BLENDER_1, 0, fabsf(sum));
    setBlenderWeight(BLENDER_1, 1, fabsf(1.0f - sum));
    const float weight = clampWeight(first);
    setBlenderWeight(BLENDER_2, 0, weight);
    setBlenderWeight(BLENDER_2, 1, 1.0f - weight);
}

void AnimatorTree::setAnimators(int filterFirst, int filterSecond, AnimationManager::Clip *main,
                                AnimationManager::Clip *sub)
{
    if (!main->started) {
        getAnimator(ANIMATOR_BASE)->getTimelineCtrl()->setClip(main->clip);
        getAnimator(ANIMATOR_BASE)->getTimelineCtrl()->setLoop(main->loop);
        getAnimator(ANIMATOR_BASE)->getTimelineCtrl()->setScale(main->scale);
        getBlender(BLENDER_3)->getWeights().setWeight(0, 1.0f);
        getBlender(BLENDER_3)->getWeights().setWeight(1, 0.0f);
        main->started = true;
        main->unknown36 = true;
    }
    if (sub && sub->clip >= 0 && !sub->started) {
        getTrackBlender()->getWeights().setWeight(0, 1.0f);
        getTrackBlender()->getWeights().setWeight(1, 0.0f);
        getTrackBlender()->setFilter(filterFirst, filterSecond);
        getAnimator(ANIMATOR_1)->getTimelineCtrl()->setClip(sub->clip);
        getAnimator(ANIMATOR_1)->getTimelineCtrl()->setLoop(sub->loop);
        getAnimator(ANIMATOR_1)->getTimelineCtrl()->setScale(sub->scale);
        getBlender(BLENDER_1)->getWeights().setWeight(0, 0.0f);
        getBlender(BLENDER_1)->getWeights().setWeight(1, 1.0f);
        sub->unknown36 = true;
        sub->started = true;
    } else if (AnimationManager::isFullAnimation(main->animation) && (!sub || !sub->started || sub->finished)) {
        getTrackBlender()->getWeights().setWeight(0, 0.0f);
        getTrackBlender()->getWeights().setWeight(1, 1.0f);
    }
    getBlender(BLENDER_SNAPSHOT)->getWeights().changeWeight(0, 1.0f);
    getBlender(BLENDER_SNAPSHOT)->getWeights().changeWeight(1, 0.0f);
    if (main->blendDuration > 0) {
        getSnapShot()->captureFrame();
        blendTime = main->blendDuration;
        blendDuration = blendTime;
    }
    if (gDebugAnimationTree) {
        glf::Console::Println("SET ANIMATION TREE:\n");
        glf::Console::Println("  [TRANSITION]\n");
        glf::Console::Println("  % f [ROOT]\n", getBlender(BLENDER_SNAPSHOT)->getWeights().getWeight(0));
        glf::Console::Println("    % f [MAIN]\n", getTrackBlender()->getWeights().getWeight(0));
        glf::Console::Println("      % f (MAIN_0 %i %i)\n", getBlender(BLENDER_3)->getWeights().getWeight(0),
                              getAnimator(ANIMATOR_BASE)->getTimelineCtrl()->getCurrentClipIndex(),
                              getAnimator(ANIMATOR_BASE)->getTimelineCtrl()->getTime()
                                  - getAnimator(ANIMATOR_BASE)->getTimelineCtrl()->getCurrentClipStart());
        glf::Console::Println("      % f (MAIN_1 %i %i)\n", getBlender(BLENDER_3)->getWeights().getWeight(1),
                              getAnimator(ANIMATOR_4)->getTimelineCtrl()->getCurrentClipIndex(),
                              getAnimator(ANIMATOR_4)->getTimelineCtrl()->getTime()
                                  - getAnimator(ANIMATOR_4)->getTimelineCtrl()->getCurrentClipStart());
        glf::Console::Println("    % f [SUB]\n", getTrackBlender()->getWeights().getWeight(1));
        glf::Console::Println("      % f [SUB_AIM]\n", getBlender(BLENDER_1)->getWeights().getWeight(0));
        glf::Console::Println("        % f (SUB_1 %i)\n", getBlender(BLENDER_2)->getWeights().getWeight(0),
                              getAnimator(ANIMATOR_2)->getTimelineCtrl()->getCurrentClipIndex());
        glf::Console::Println("        % f (SUB_2 %i)\n", getBlender(BLENDER_2)->getWeights().getWeight(1),
                              getAnimator(ANIMATOR_3)->getTimelineCtrl()->getCurrentClipIndex());
        glf::Console::Println("      % f (SUB_0 %i)\n", getBlender(BLENDER_1)->getWeights().getWeight(1),
                              getAnimator(ANIMATOR_1)->getTimelineCtrl()->getCurrentClipIndex());
        glf::Console::Println("  % f <SNAPSHOT>\n", getBlender(BLENDER_SNAPSHOT)->getWeights().getWeight(1));
    }
}

bool AnimatorTree::updateAnimators(int elapsed)
{
    bool changed = false;
    if (root && blendTime > 0) {
        blendTime -= elapsed;
        if (blendTime > 0) {
            const float remaining = static_cast<float>(blendTime) / blendDuration;
            getBlender(BLENDER_SNAPSHOT)->getWeights().changeWeight(0, 1.0f - remaining);
            getBlender(BLENDER_SNAPSHOT)->getWeights().changeWeight(1, remaining);
        } else {
            blendDuration = 0;
            blendTime = 0;
            getBlender(BLENDER_SNAPSHOT)->getWeights().setWeight(0, 1.0f);
            getBlender(BLENDER_SNAPSHOT)->getWeights().setWeight(1, 0.0f);
        }
        changed = true;
    }
    if (gDebugAnimationTree) {
        glf::Console::Println("UPDATE ANIMATION TREE:\n");
        glf::Console::Println("  [TRANSITION %s]\n", changed ? "true" : "false");
        glf::Console::Println("  % f [ROOT]\n", getBlender(BLENDER_SNAPSHOT)->getWeights().getWeight(0));
        glf::Console::Println("    % f [MAIN]\n", getTrackBlender()->getWeights().getWeight(0));
        glf::Console::Println("      % f (MAIN_0 %i)\n", getBlender(BLENDER_3)->getWeights().getWeight(0),
                              getAnimator(ANIMATOR_BASE)->getTimelineCtrl()->getCurrentClipIndex());
        glf::Console::Println("      % f (MAIN_1 %i)\n", getBlender(BLENDER_3)->getWeights().getWeight(1),
                              getAnimator(ANIMATOR_4)->getTimelineCtrl()->getCurrentClipIndex());
        glf::Console::Println("    % f [SUB]\n", getTrackBlender()->getWeights().getWeight(1));
        glf::Console::Println("      % f [SUB_AIM]\n", getBlender(BLENDER_1)->getWeights().getWeight(0));
        glf::Console::Println("        % f (SUB_1 %i)\n", getBlender(BLENDER_2)->getWeights().getWeight(0),
                              getAnimator(ANIMATOR_2)->getTimelineCtrl()->getCurrentClipIndex());
        glf::Console::Println("        % f (SUB_2 %i)\n", getBlender(BLENDER_2)->getWeights().getWeight(1),
                              getAnimator(ANIMATOR_3)->getTimelineCtrl()->getCurrentClipIndex());
        glf::Console::Println("      % f (SUB_0 %i)\n", getBlender(BLENDER_1)->getWeights().getWeight(1),
                              getAnimator(ANIMATOR_1)->getTimelineCtrl()->getCurrentClipIndex());
        glf::Console::Println("  % f <SNAPSHOT>\n", getBlender(BLENDER_SNAPSHOT)->getWeights().getWeight(1));
    }
    return changed;
}
