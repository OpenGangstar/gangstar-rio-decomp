// FLAGS: -O3 -fno-strict-aliasing -fsigned-char -fstack-protector
// Player::resetBloodlustTimer, apart from Player.cpp because of its sound helpers.
//
// The "used" on the constructor of the handle and on SoundManager::expandedInstance is fitted: it
// delays their expansion until the branches have been estimated, which fixes the block order.
// Only the matching bytes support it.
#include "Player.h"

namespace vox {
class VoxEngine {
public:
    static VoxEngine &GetVoxEngine();
};

enum EmitterExternState {
    EMITTER_STATE_FIRST
};

// Name inferred; retail's code for an empty EmitterHandle requires a polymorphic base.
class HandleBase {
public:
    HandleBase() : id(-1), unknown_10(0), unknown_14(0), unknown_18(0), unknown_1c(0), unknown_20(0) {}
    virtual ~HandleBase() {}

private:
    long long id; // Name inferred.
    int unknown_10;
    int unknown_14;
    int unknown_18;
    int unknown_1c;
    int unknown_20;
};

class EmitterHandle : public HandleBase {
public:
    __attribute__((used)) EmitterHandle() {}
    virtual ~EmitterHandle();
};
}

class UnderlayLayout {
public:
    void enterBloodlust(int percent, bool unknown);
};

class MenuMgr {
public:
    static MenuMgr *getInstance();

    unsigned char unknown_00[12];
    UnderlayLayout *underlay;
};

class SoundManager {
public:
    SoundManager(vox::VoxEngine &engine);
    // Body of getInstance, which the retail build expanded in some callers only.
    __attribute__((used)) static SoundManager *expandedInstance()
    {
        if (!s_soundManager) {
            vox::VoxEngine &engine = vox::VoxEngine::GetVoxEngine();
            s_soundManager = new ("../../sources_spec/IO/Audio/SoundManager.h", 479, 1) SoundManager(engine);
        }
        return s_soundManager;
    }
    static bool isSuspended();
    vox::EmitterHandle playEx(const char *name, const Vector3 *position, bool unknown1, float unknown2, float unknown3,
                              bool unknown4, float unknown5,
                              void (*callback)(vox::EmitterHandle &, void *, vox::EmitterExternState));

    static SoundManager *s_soundManager;

    unsigned char unknown_000[316];
    bool playingMenuSound; // Name inferred.
    unsigned char unknown_13d[27];
};

// Marks the manager while an interface sound starts. Name and purpose inferred.
class SoundScope {
public:
    explicit SoundScope(SoundManager *manager) : manager(manager) { manager->playingMenuSound = true; }
    ~SoundScope() { manager->playingMenuSound = false; }

private:
    SoundManager *manager;
};

static inline vox::EmitterHandle playInterfaceSound(SoundManager *manager, const char *name)
{
    if (SoundManager::isSuspended())
        return vox::EmitterHandle();
    SoundScope scope(manager);
    return manager->playEx(name, 0, false, 1.0f, 0.0f, true, 1.0f, 0);
}

void Player::resetBloodlustTimer()
{
    if (bloodlustTimer < 1000) {
        bloodlustEnding = false;
        if (MenuMgr::getInstance()->underlay)
            MenuMgr::getInstance()->underlay->enterBloodlust(bloodlustTimer / 10, false);
    }
    bloodlustTimer = 5000;
    playInterfaceSound(SoundManager::expandedInstance(), "sfx_potion_of_ancestors_rage");
}
