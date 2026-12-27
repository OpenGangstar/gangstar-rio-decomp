// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
#include "../../src/game/vehicles/Boat.h"
namespace vox { class VoxEngine { public: static VoxEngine &GetVoxEngine(); }; }
class PhysicInfo { public: bool IsCurrentMaterialID(int material); };
class PhysicAttributes { public: unsigned char unknown_00[148]; PhysicInfo *infos; };
class Player { public: static Player *s_player; };
class SoundManager {
public:
    explicit SoundManager(vox::VoxEngine &engine);
    static SoundManager *getInstance()
    {
        if (!s_soundManager)
            s_soundManager = new ("../../sources_spec/IO/Audio/SoundManager.h", 479, 1) SoundManager(vox::VoxEngine::GetVoxEngine());
        return s_soundManager;
    }
    vox::EmitterHandle playInterfaceSound(const char *name, bool loop, float fade);
    bool isSoundPlaying(vox::EmitterHandle &emitter);
    bool IsSoundPaused(vox::EmitterHandle &emitter);
    float getSfxVolume() const;
    void setVolume(vox::EmitterHandle &emitter, float volume);
    void setPitch(vox::EmitterHandle &emitter, float pitch);
    void stop(vox::EmitterHandle &emitter, float fade);
    static SoundManager *s_soundManager;
    unsigned char unknown_00[344];
};
static inline float clamp01(float v, float lo, float hi) { return v > hi ? hi : v < lo ? lo : v; }
#define LOW (0.7f + excess * 0.3f * 0.125f)
#define HIGH ((excess - 8.0f) * (1.1f - 1.0f) * 0.125f + 1.0f)
// Not matching: retail tests the volume against 1 first and keeps two copies of the isSoundPlaying call; 576 bytes,
// retail 596.
void Boat::_updateWaterSound()
{
    SoundManager *const sound = SoundManager::getInstance();
    const bool onWater = physics->infos->IsCurrentMaterialID(6);
    const float height = GetPosition().Z;
    if (speed > 2.0f && occupantCount > 0 && (void *)occupants[0] == (void *)Player::s_player && onWater && height < 0.0f) {
        const float excess = speed - 2.0f;
        float volume = clamp01(excess * 0.0625f, 0.0f, 1.0f);

        float pitch;
        if (volume == 1.0f) pitch = 1.1f; else if (volume < 0.5f) pitch = LOW; else pitch = HIGH;
        if (!sound->isSoundPlaying(waterSound) && !sound->IsSoundPaused(waterSound))
            waterSound = sound->playInterfaceSound("boat_water_loop", true, 0.0f);
        sound->setVolume(waterSound, sound->getSfxVolume() * volume);
        sound->setPitch(waterSound, pitch);
    } else {
        sound->stop(waterSound, 0.0f);
    }
}
