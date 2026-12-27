// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
// Adapted from gangstar-mv-decomp src/game/characters/CharacterAnimator.cpp.
// Class views are partial; unknown slots follow the retail vtables.
extern "C" void __assert2(const char *file, int line, const char *function, const char *expression);
void operator delete(void *memory);
void *CustomAlloc(unsigned int size, const char *file, int line, int flags);

inline void *operator new(unsigned int size, const char *file, int line, int flags)
{
    return CustomAlloc(size, file, line, flags);
}

namespace boost {
template <class T> class intrusive_ptr {
public:
    T *get() const { return px; }
    T *operator->() const
    {
        if (!(px != 0))
            __assert2("../../lib/glitch/include/boost/smart_ptr/intrusive_ptr.hpp", 166, __PRETTY_FUNCTION__, "px != 0");
        return px;
    }

private:
    T *px;
};
}

namespace glitch {
class IUserData {
public:
    virtual ~IUserData() {}
    virtual void grab() = 0;
    virtual void drop() = 0;
};

namespace core {
template <class T> class vector3d {
public:
    vector3d() : X(0), Y(0), Z(0) {}
    vector3d(T x, T y, T z) : X(x), Y(y), Z(z) {}
    vector3d(const vector3d &other) : X(other.X), Y(other.Y), Z(other.Z) {}
    vector3d &operator=(const vector3d &other)
    {
        X = other.X;
        Y = other.Y;
        Z = other.Z;
        return *this;
    }
    vector3d operator-(const vector3d &other) const { return vector3d(X - other.X, Y - other.Y, Z - other.Z); }
    vector3d operator*(T scale) const { return vector3d(X * scale, Y * scale, Z * scale); }

    T X, Y, Z;
};

class quaternion {
public:
    vector3d<float> operator*(const vector3d<float> &value) const;
};
}

namespace scene {
class ITimelineController {
public:
    virtual void unknown_00();
    virtual void unknown_04();
    virtual void unknown_08();
    virtual void unknown_0c();
    virtual void setTime(float time);
    virtual void unknown_14();
    virtual void unknown_18();
    virtual void unknown_1c();
    virtual void unknown_20();
    virtual void unknown_24();
    virtual void unknown_28();
    virtual void unknown_2c();
    virtual float getStart() const;
    virtual float getEnd() const;
    virtual float getLength() const;
    virtual float unknown_3c() const;

    float time;
};

class ISceneNode {
public:
    core::vector3d<float> getAbsolutePosition() const;
    void updateAbsolutePosition(bool recursive);

    virtual void unknown_00();
    virtual void unknown_04();
    virtual void unknown_08();
    virtual void unknown_0c();
    virtual void unknown_10();
    virtual void unknown_14();
    virtual void unknown_18();
    virtual void unknown_1c();
    virtual void unknown_20();
    virtual void unknown_24();
    virtual void unknown_28();
    virtual void unknown_2c();
    virtual void unknown_30();
    virtual void unknown_34();
    virtual void unknown_38();
    virtual void unknown_3c();
    virtual void unknown_40();
    virtual void unknown_44();
    virtual void unknown_48();
    virtual void unknown_4c();
    virtual void unknown_50();
    virtual void unknown_54();
    virtual void unknown_58();
    virtual void unknown_5c();
    virtual void unknown_60();
    virtual void unknown_64();
    virtual void unknown_68();
    virtual void unknown_6c();
    virtual void unknown_70();
    virtual void unknown_74();
    virtual void unknown_78();
    virtual void unknown_7c();
    virtual void unknown_80();
    virtual void unknown_84();
    virtual void unknown_88();
    virtual void unknown_8c();
    virtual void unknown_90();
    virtual void unknown_94();
    virtual void unknown_98();
    virtual void unknown_9c();
    virtual void unknown_a0();
    virtual const core::vector3d<float> &getPosition() const;
    virtual void setPosition(const core::vector3d<float> &position);
};

class ISceneNodeAnimator {
public:
    virtual void unknown_00();
    virtual void unknown_04();
    virtual void unknown_08();
    virtual void unknown_0c();
    virtual void animateNode(ISceneNode *node, float time);
    virtual void unknown_14();
    virtual void unknown_18();
    virtual void unknown_1c();
    virtual void unknown_20();
    virtual void unknown_24();
    virtual void unknown_28();
    virtual void unknown_2c();
    virtual void unknown_30();
    virtual void unknown_34();
    virtual void unknown_38();
    virtual void unknown_3c();
    virtual void unknown_40();
    virtual const boost::intrusive_ptr<ITimelineController> &getTimeline() const;
};
}
}

class IStreamBase;
class Character;
class CharacterAnimator;

namespace Data {
class AnimationSet {
public:
    virtual void finalize();
    virtual void read(IStreamBase *stream);

    int animations[236];
};
}

class AnimationManager {
public:
    struct Clip {
        typedef bool (*EndCallback)(Character *, Clip);

        Clip()
            : loop(false), started(false), finished(false), mode(0), animation(-1), animationId(-1), blendOut(125),
              speed(1.0f), descriptor(-1), onEnd(0), blend(0), unknown_24(false)
        {
        }

        bool loop;
        bool started;
        bool finished;
        int mode;
        int animation;
        int animationId;
        int blendOut;
        float speed;
        int descriptor;
        EndCallback onEnd;
        int blend;
        bool unknown_24;
    };

    struct Descriptor {
        unsigned char unknown_00[20];
        int soundMap;
    };

    AnimationManager();
    void init();
    static AnimationManager *getInstance();
    static AnimationManager *instance()
    {
        if (!s_animMgr) {
            s_animMgr = new ("../../sources/Game\\Gangstar\\AnimationManager.h", 192, 1) AnimationManager;
            s_animMgr->init();
        }
        return s_animMgr;
    }
    int getAnimation(const Data::AnimationSet &set, int animation) const;
    static Descriptor *getAnimationDescriptor(int animation);
    static bool isSubAnimation(int animation);
    static bool isFullAnimation(int animation);
    static bool isSynchronizable(int animation);
    static bool isSynchronizable(int animation, int other);
    static int getFilter(const Character &character, const Clip &main, const Clip &sub);

    static AnimationManager *s_animMgr;

private:
    unsigned char unknown_00[76];
};

class AnimatorTree {
public:
    glitch::scene::ISceneNodeAnimator *getAnimator(int index) const;
    bool updateAnimators(int elapsed);
    void synchronizeAnimators(int from, int to);
    float getAnimatorClipWeight(int index);
    int getAnimatorClipLength(int index);
    void setAnimatorClip(int index, int clip);
    void setAnimatorFrame(int index, float frame);
    void setAnimatorScale(int index, float scale);
    void setBlenderWeight(int index, int input, float weight);
    void setAnimators(int database, int filter, AnimationManager::Clip *main, AnimationManager::Clip *sub);

    glitch::scene::ISceneNodeAnimator *getRoot() const { return root->getAnimator(); }

private:
    class Node {
    public:
        virtual void unknown_00();
        virtual void unknown_04();
        virtual glitch::scene::ISceneNodeAnimator *getAnimator();
    };

    int unknown_00;
    Node *root;
};

struct b2Vec2 {
    b2Vec2() {}
    b2Vec2(float x, float y) : x(x), y(y) {}
    float getLengthSquared() const { return x * x + y * y; }

    float x, y;
};

class b2Body {
public:
    void SetLinearVelocity(const b2Vec2 &velocity);
    void setVelocity(float x, float y) { SetLinearVelocity(b2Vec2(x, y)); }
    void WakeUp(); // not named in retail
};

// Moves a value between two bounds over a duration.
class Interpolator {
public:
    enum Mode { MODE_CLAMP = 1, MODE_LOOP = 2, MODE_PING_PONG = 3 };

    void start(float target, float length)
    {
        from = 0.0f;
        to = target;
        value = 0.0f;
        position = 0.0f;
        mode = MODE_CLAMP;
        forward = true;
        duration = length;
    }
    void update(float elapsed)
    {
        switch (mode) {
        case MODE_CLAMP:
            if (duration > 0.0f)
                position += elapsed / duration;
            if (position > 1.0f || duration <= 0.0f)
                position = 1.0f;
            break;
        case MODE_LOOP:
            if (duration > 0.0f)
                position += elapsed / duration;
            if (position > 1.0f || duration <= 0.0f)
                position = 0.0f;
            break;
        case MODE_PING_PONG:
            if (forward) {
                if (duration > 0.0f)
                    position += elapsed / duration;
                if (position > 1.0f || duration <= 0.0f) {
                    position = 1.0f;
                    forward = false;
                }
            } else {
                if (duration > 0.0f)
                    position -= elapsed / duration;
                if (position < 0.0f || duration <= 0.0f) {
                    position = 0.0f;
                    forward = true;
                }
            }
            break;
        default:
            return;
        }
        value = from + (to - from) * position;
    }

    float from;
    float to;
    float value;
    float position;
    int mode;
    bool forward;
    float duration;
};

class Character {
public:
    enum { FLAG_IN_VEHICLE = 256 };

    virtual void unknown_00();
    virtual void unknown_04();
    virtual void unknown_08();
    virtual void unknown_0c();
    virtual void unknown_10();
    virtual void unknown_14();
    virtual void unknown_18();
    virtual void unknown_1c();
    virtual void unknown_20();
    virtual void unknown_24();
    virtual void unknown_28();
    virtual void unknown_2c();
    virtual void unknown_30();
    virtual void unknown_34();
    virtual void unknown_38();
    virtual void unknown_3c();
    virtual void unknown_40();
    virtual void unknown_44();
    virtual void unknown_48();
    virtual void unknown_4c();
    virtual void unknown_50();
    virtual void unknown_54();
    virtual void unknown_58();
    virtual void unknown_5c();
    virtual void unknown_60();
    virtual void unknown_64();
    virtual void unknown_68();
    virtual void unknown_6c();
    virtual const glitch::core::quaternion &getRotation() const;
    virtual void unknown_74();
    virtual void unknown_78();
    virtual void setPosition(const glitch::core::vector3d<float> &position);
    virtual void unknown_80();
    virtual void unknown_84();
    virtual void unknown_88();
    virtual b2Body *getBody() const;
    virtual void unknown_90();
    virtual void unknown_94();
    virtual void unknown_98();
    virtual void unknown_9c();
    virtual void unknown_a0();
    virtual void unknown_a4();
    virtual void unknown_a8();
    virtual void unknown_ac();
    virtual void unknown_b0();
    virtual void unknown_b4();
    virtual void unknown_b8();
    virtual void unknown_bc();
    virtual void unknown_c0();
    virtual void unknown_c4();
    virtual void unknown_c8();
    virtual void unknown_cc();
    virtual void unknown_d0();
    virtual void unknown_d4();
    virtual void unknown_d8();
    virtual void unknown_dc();
    virtual void unknown_e0();
    virtual void unknown_e4();
    virtual void unknown_e8();
    virtual void unknown_ec();
    virtual void unknown_f0();
    virtual void unknown_f4();
    virtual void unknown_f8();
    virtual void unknown_fc();
    virtual void unknown_100();
    virtual void unknown_104();
    virtual void unknown_108();
    virtual void unknown_10c();
    virtual void unknown_110();
    virtual void unknown_114();
    virtual void unknown_118();
    virtual void unknown_11c();
    virtual void unknown_120();
    virtual void unknown_124();
    virtual void unknown_128();
    virtual void unknown_12c();
    virtual void unknown_130();
    virtual void unknown_134();
    virtual void unknown_138();
    virtual void unknown_13c();
    virtual void unknown_140();
    virtual bool unknown_144() const;

    bool isInVehicle() const { return vehicle && hasFlags(FLAG_IN_VEHICLE); }
    int getAnimationDataBaseID();
    void updateSubAnimation();
    static void onAnimationTransitionEnd(Character *character);
    bool hasFlags(unsigned long long mask) const { return (flags & mask) == mask; }

    unsigned char unknownData_04[32];
    glitch::scene::ISceneNode *sceneNode;
    unsigned char unknownData_28[4];
    void *unknownData_2c;
    unsigned char unknownData_30[1024];
    glitch::scene::ISceneNode *rootNode;
    unsigned char unknown_434[524];
    Interpolator heightCurve;
    bool hasHeightCurve;
    float unknown_660;
    float height;
    unsigned char unknown_668[2];
    bool isPushed;
    unsigned char unknown_66b[85];
    b2Vec2 push;
    unsigned char unknown_6c8[444];
    void *vehicle;
    unsigned char unknown_888[48];
    unsigned long long flags;
    unsigned char unknown_8c0[192];
    bool isAnimated;
};

class ScriptManager {
public:
    static ScriptManager *getInstance();
    bool isInCinematic() const;
};

class CharacterSFXManager {
public:
    static CharacterSFXManager *getInstance();
    void triggerAnimationMapScript(Character *character, int soundMap, int from, int to, bool looped) const;
};

class GS3DStuff {
public:
    static float s_dt;
};

// Plays the main and the sub animation of a character and moves it along.
class CharacterAnimator {
public:
    // Lets the motion node find its way back to the animator.
    class AnimationInfo : public glitch::IUserData {
    public:
        AnimationInfo() : motionNode(0), unknown_0c(0) {}
        virtual ~AnimationInfo() {}
        virtual void grab() {}
        virtual void drop() {}

        glitch::scene::ISceneNode *motionNode;
        int unknown_08;
        int unknown_0c;
        unsigned char unknown_10[12];
    };

    CharacterAnimator();
    ~CharacterAnimator();

    bool isCurrentAnimation(int animation, bool main) const;
    bool isCurrentMainAnimation(int animation) const;
    bool isCurrentSubAnimation(int animation) const;
    bool isAnimationEnded(bool main) const;
    int getCurrentMainAnimationLength() const;
    int getCurrentSubAnimationLength() const;
    bool setAnimationClip(const AnimationManager::Clip &clip, int blend);
    bool setMainAnimation(const AnimationManager::Clip &clip, int blend);
    bool setSubAnimation(const AnimationManager::Clip &clip, int blend);
    bool synchronize(int &offset, AnimationManager::Clip from, AnimationManager::Clip to);
    void animate(glitch::scene::ISceneNode *node, float time);
    void resetMotion(glitch::scene::ISceneNode *node, int lockedAxes);
    void updateMotion(bool extract, bool store, int lockedAxes);
    bool updateAnimation(int elapsed);
    void updateCharacterPosition(int elapsed);
    int getDescriptorID(int animation) const;
    void setMainAnimationScale(float first, float second);
    void setMainAnimationWeights(float first, float second);
    void setMainAnimationFrame(float first, float second);
    void setMainAnimationClips(int first, int second);

private:
    enum { ANIMATOR_COUNT = 5 };

    bool usesMotion;
    Data::AnimationSet animationSet;
    int unknown_3b8;
    Character *character;
    AnimationInfo info;
    void *animations;
    AnimatorTree *tree;
    int unknown_3e4;
    AnimationManager::Clip clip0;
    AnimationManager::Clip mainClip;
    AnimationManager::Clip subClip;
    AnimationManager::Clip clip3;
    AnimationManager::Clip clip4;
    int motionTime;
    bool needsMotionReset;
    bool unknown_4b5;
    bool changed;
    bool inTransition;
    float timeScale;
    float motionScale;
    int unknown_4c0;
    glitch::core::vector3d<float> motion;
    glitch::core::vector3d<float> lastPosition;
    float skippedTime;
    int skippedElapsed;
    bool keepsVelocity;
};

CharacterAnimator::CharacterAnimator()
    : usesMotion(true), animations(0), tree(0), unknown_3e4(-1), motionTime(0), unknown_4b5(false), changed(false),
      inTransition(false), timeScale(1.0f), motionScale(1.0f), unknown_4c0(125), skippedTime(0.0f), skippedElapsed(0)
{
    subClip.animation = -2;
}

CharacterAnimator::~CharacterAnimator()
{
}

bool CharacterAnimator::isCurrentAnimation(int animation, bool main) const
{
    if (main)
        return isCurrentMainAnimation(animation);
    return isCurrentSubAnimation(animation);
}

bool CharacterAnimator::isCurrentMainAnimation(int animation) const
{
    if (animation >= 0)
        return mainClip.animationId == AnimationManager::instance()->getAnimation(animationSet, animation);
    return mainClip.animation == animation;
}

bool CharacterAnimator::isCurrentSubAnimation(int animation) const
{
    if (subClip.animation == -2)
        return false;
    return subClip.animationId == AnimationManager::instance()->getAnimation(animationSet, animation);
}

bool CharacterAnimator::isAnimationEnded(bool main) const
{
    return main ? mainClip.finished : subClip.finished;
}

int CharacterAnimator::getCurrentMainAnimationLength() const
{
    if (!tree)
        return 0;
    return tree->getAnimatorClipLength(0);
}

int CharacterAnimator::getCurrentSubAnimationLength() const
{
    if (!tree)
        return 0;
    return tree->getAnimatorClipLength(1);
}

bool CharacterAnimator::setAnimationClip(const AnimationManager::Clip &clip, int blend)
{
    if (AnimationManager::isSubAnimation(clip.animationId))
        clip4.animation = -1;
    else
        clip3.animation = -1;
    bool isSet = false;
    if (animations && clip.animation != -1) {
        if (timeScale > 0.0f)
            blend = (int)(blend / timeScale);
        if (AnimationManager::isSubAnimation(clip.animationId))
            return setSubAnimation(clip, blend);
        isSet = setMainAnimation(clip, blend);
        if (isSet)
            character->updateSubAnimation();
    }
    return isSet;
}

bool CharacterAnimator::setMainAnimation(const AnimationManager::Clip &clip, int blend)
{
    if (clip.animation == mainClip.animation) {
        mainClip.speed = clip.speed;
        tree->setAnimatorScale(0, clip.speed);
        return false;
    }
    int offset;
    bool isSynchronized = synchronize(offset, mainClip, clip);
    mainClip = clip;
    mainClip.blend = blend;
    if ((AnimationManager::isFullAnimation(mainClip.animationId) &&
         (subClip.finished || (subClip.descriptor != 144 && subClip.descriptor != 169 && subClip.descriptor != 150))) ||
        subClip.animation == -2) {
        tree->setAnimators(character->getAnimationDataBaseID(), 0, &mainClip, 0);
        subClip.started = false;
        subClip.finished = true;
        subClip.animation = -2;
    } else {
        int filter = AnimationManager::getFilter(*character, mainClip, subClip);
        tree->setAnimators(character->getAnimationDataBaseID(), filter, &mainClip, &subClip);
    }
    if (isSynchronized) {
        int start = (int)tree->getAnimator(0)->getTimeline()->getStart();
        tree->getAnimator(0)->getTimeline()->setTime(start + offset);
    }
    return true;
}

bool CharacterAnimator::setSubAnimation(const AnimationManager::Clip &clip, int blend)
{
    if (clip.animation != subClip.animation) {
        mainClip.blend = mainClip.blendOut > 0 ? blend : 0;
        if (clip.animation == -2) {
            if (mainClip.animation != -1) {
                tree->setAnimators(character->getAnimationDataBaseID(), 1, &mainClip, 0);
                subClip.animation = -2;
                return true;
            }
        } else if (mainClip.animation == -1) {
            mainClip = clip;
            if (AnimationManager::isSubAnimation(clip.animationId))
                subClip = clip;
            int filter = AnimationManager::getFilter(*character, mainClip, subClip);
            tree->setAnimators(character->getAnimationDataBaseID(), filter, &mainClip, 0);
            return true;
        }
        subClip = clip;
        int filter = AnimationManager::getFilter(*character, mainClip, subClip);
        tree->setAnimators(character->getAnimationDataBaseID(), filter, &mainClip, &subClip);
        return true;
    }
    subClip.speed = clip.speed;
    tree->setAnimatorScale(1, clip.speed);
    return false;
}

// Keeps the phase when the animation changes between 212 and 215.
bool CharacterAnimator::synchronize(int &offset, AnimationManager::Clip from, AnimationManager::Clip to)
{
    if ((from.descriptor == 212 && to.descriptor == 215) || (from.descriptor == 215 && to.descriptor == 212)) {
        offset = (int)(tree->getAnimator(0)->getTimeline()->time - tree->getAnimator(0)->getTimeline()->getStart());
        return true;
    }
    return false;
}

void CharacterAnimator::animate(glitch::scene::ISceneNode *node, float time)
{
    tree->getRoot()->animateNode(node, time);
}

void CharacterAnimator::resetMotion(glitch::scene::ISceneNode *node, int lockedAxes)
{
    animate(node, 0.0f);
    updateMotion(false, true, lockedAxes);
}

// Takes the motion since the stored position from the motion node, stores its
// position, then zeroes the locked axes of the node.
// Instantiated here so that GCC does not inline the operators early.
template class glitch::core::vector3d<float>;

void CharacterAnimator::updateMotion(bool extract, bool store, int lockedAxes)
{
    extract = usesMotion ? extract : false;
    glitch::core::vector3d<float> newPosition = info.motionNode->getPosition();
    glitch::core::vector3d<float> position = newPosition;
    if (extract)
        motion = position - lastPosition;
    switch (lockedAxes) {
    case 0:
        motion.X = 0.0f;
        motion.Y = 0.0f;
        motion.Z = 0.0f;
        break;
    case 1:
        newPosition.X = 0.0f;
        motion.Y = 0.0f;
        motion.Z = 0.0f;
        break;
    case 2:
        newPosition.Y = 0.0f;
        motion.X = 0.0f;
        motion.Z = 0.0f;
        break;
    case 3:
        newPosition.Z = 0.0f;
        motion.X = 0.0f;
        motion.Y = 0.0f;
        break;
    case 4:
        newPosition.X = 0.0f;
        newPosition.Y = 0.0f;
        motion.Z = 0.0f;
        break;
    case 5:
        newPosition.X = 0.0f;
        newPosition.Z = 0.0f;
        motion.Y = 0.0f;
        break;
    case 6:
        newPosition.Y = 0.0f;
        newPosition.Z = 0.0f;
        motion.X = 0.0f;
        break;
    case 7:
        newPosition.X = 0.0f;
        newPosition.Y = 0.0f;
        newPosition.Z = 0.0f;
        break;
    }
    if (character->hasHeightCurve) {
        if (character->heightCurve.position == 0.0f)
            character->heightCurve.start(character->heightCurve.to, tree->getAnimator(0)->getTimeline().get()->getLength());
        float elapsed = timeScale * (unsigned int)GS3DStuff::s_dt;
        float oldValue = character->heightCurve.value;
        character->heightCurve.update(elapsed);
        const float change = character->heightCurve.value - oldValue;
        character->height = character->height + motion.Z + change;
        info.motionNode->setPosition(
            glitch::core::vector3d<float>(position.X, position.Y, character->unknown_660 + character->height));
    } else {
        info.motionNode->setPosition(newPosition);
    }
    if (store)
        lastPosition = position;
}

// The null check folds away, but it is still a branch when GCC predicts the
// caller, which keeps the block with the call inline.
template <class T> struct Handle {
    explicit Handle(T *object) : object(object) {}
    T *operator->() const { return object ? object : 0; }
    T *object;
};

// Advances the animators, moves the character by the extracted motion and
// reports the clips that ended. Returns true once a main clip that does not
// loop has ended.
bool CharacterAnimator::updateAnimation(int elapsed)
{
    if (!character->isAnimated) {
        skippedTime += elapsed * timeScale;
        skippedElapsed += elapsed;
        return false;
    }
    if (!animations)
        return true;
    changed = tree->updateAnimators(elapsed);
    if (changed) {
        if (!inTransition)
            inTransition = true;
        needsMotionReset = true;
    } else if (inTransition) {
        inTransition = false;
        Character::onAnimationTransitionEnd(character);
    }
    if (info.motionNode && needsMotionReset) {
        int lockedAxes;
        if (Handle<Character>(character)->unknown_144())
            lockedAxes = 4;
        else if (mainClip.mode == 8)
            lockedAxes = 4;
        else if (mainClip.mode == 9)
            lockedAxes = 4;
        else
            lockedAxes = 2;
        if (character->sceneNode) {
            resetMotion(character->sceneNode, lockedAxes);
            needsMotionReset = false;
        }
    }
    motionTime = (int)(skippedTime + elapsed * timeScale);
    if (!tree->getAnimator(0))
        return false;

    glitch::scene::ITimelineController *timelines[ANIMATOR_COUNT];
    int previous[ANIMATOR_COUNT];
    int start[ANIMATOR_COUNT];
    int end[ANIMATOR_COUNT];
    int current[ANIMATOR_COUNT];
    bool looped[ANIMATOR_COUNT];
    bool ended[ANIMATOR_COUNT];
    for (int i = 0; i < ANIMATOR_COUNT; ++i) {
        timelines[i] = tree->getAnimator(i)->getTimeline().get();
        previous[i] = (int)timelines[i]->time;
        timelines[i]->unknown_3c();
        start[i] = (int)timelines[i]->getStart();
        end[i] = (int)timelines[i]->getEnd();
        timelines[i]->getLength();
    }
    if (character->sceneNode)
        animate(character->sceneNode, motionTime);

    int active = 0;
    if (AnimationManager::isSynchronizable(mainClip.descriptor)) {
        if (tree->getAnimatorClipWeight(0) > 0.0f) {
            active = 0;
            tree->synchronizeAnimators(0, 4);
        } else {
            active = 4;
        }
    }
    if (AnimationManager::isSynchronizable(mainClip.descriptor, subClip.descriptor))
        tree->synchronizeAnimators(active, 1);
    for (int i = 0; i < ANIMATOR_COUNT; ++i) {
        current[i] = (int)timelines[i]->time;
        looped[i] = current[i] < previous[i];
        ended[i] = current[i] >= end[i] - 1;
    }
    mainClip.finished = !changed && (looped[active] || ended[active]);
    bool mainLooped = looped[active];
    if (subClip.started)
        subClip.finished = changed ? false : looped[1] || ended[1];

    if (!ScriptManager::getInstance()->isInCinematic()) {
        AnimationManager::Descriptor *descriptor =
            AnimationManager::getInstance()->getAnimationDescriptor(mainClip.animationId);
        if (descriptor->soundMap != -1) {
            const int from = previous[active] - start[active];
            const int to = current[active] - start[active];
            CharacterSFXManager::getInstance()->triggerAnimationMapScript(character, descriptor->soundMap, from, to,
                                                                          mainLooped);
        }
        if (subClip.animationId >= 0) {
            descriptor = AnimationManager::getInstance()->getAnimationDescriptor(subClip.animationId);
            if (descriptor->soundMap != -1) {
                const int from = previous[1] - start[1];
                const int to = current[1] - start[1];
                CharacterSFXManager::getInstance()->triggerAnimationMapScript(character, descriptor->soundMap, from, to,
                                                                              looped[1]);
            }
        }
    }

    bool vertical = mainClip.mode == 9;
    if ((mainClip.mode == 9 || mainClip.mode == 7) && info.motionNode) {
        if (vertical)
            updateMotion(!mainLooped, true, 4);
        else
            updateMotion(!mainLooped, true, character->unknown_144() ? 4 : 2);
    }
    if (character->hasHeightCurve) {
        bool extract = mainClip.mode == 6;
        if ((mainClip.mode == 6 || mainClip.mode == 8) && info.motionNode)
            updateMotion(extract, extract, 7);
    }
    if (!mainLooped && mainClip.mode != 8)
        updateCharacterPosition(skippedElapsed + elapsed);
    skippedTime = 0.0f;
    skippedElapsed = 0;

    if (subClip.started && subClip.finished && subClip.onEnd)
        subClip.started = subClip.onEnd(character, subClip);
    if (mainClip.finished) {
        if (mainClip.mode == 8) {
            updateCharacterPosition(elapsed);
            updateMotion(false, false, 4);
        }
        if (mainClip.onEnd)
            mainClip.finished = !mainClip.onEnd(character, mainClip);
    }
    return !mainClip.loop && mainClip.finished;
}

void CharacterAnimator::updateCharacterPosition(int elapsed)
{
    if (mainClip.mode == 8) {
        const glitch::core::vector3d<float> &position = character->rootNode->getAbsolutePosition();
        character->setPosition(position);
    } else if (mainClip.mode != 6) {
        const glitch::core::vector3d<float> &direction = character->getRotation() * motion;
        motion.X = motionScale * direction.X;
        motion.Y = motionScale * direction.Y;
        motion.Z = motionScale * direction.Z;
        if (!character->isInVehicle())
            character->sceneNode->updateAbsolutePosition(false);
        if (character->getBody()) {
            if (!character->isPushed || character->push.getLengthSquared() != 0.0f) {
                if (character->unknownData_2c) {
                    if (!keepsVelocity) {
                        float seconds = elapsed / 1000.0f;
                        float x = motion.X / seconds / 100.0f + character->push.x;
                        float y = motion.Y / seconds / 100.0f + character->push.y;
                        character->getBody()->setVelocity(x, y);
                    }
                    keepsVelocity = false;
                }
                character->getBody()->WakeUp();
            }
        }
    } else {
        character->getBody()->SetLinearVelocity(b2Vec2(0.0f, 0.0f));
    }
}

int CharacterAnimator::getDescriptorID(int animation) const
{
    return AnimationManager::instance()->getAnimation(animationSet, animation);
}

void CharacterAnimator::setMainAnimationScale(float first, float second)
{
    tree->setAnimatorScale(0, first);
    tree->setAnimatorScale(4, second);
}

void CharacterAnimator::setMainAnimationWeights(float first, float second)
{
    tree->setBlenderWeight(3, 0, first);
    tree->setBlenderWeight(3, 1, second);
}

void CharacterAnimator::setMainAnimationFrame(float first, float second)
{
    tree->setAnimatorFrame(0, first);
    tree->setAnimatorFrame(4, second);
}

void CharacterAnimator::setMainAnimationClips(int first, int second)
{
    tree->setAnimatorClip(0, first);
    if (second != -1)
        tree->setAnimatorClip(4, second);
}
