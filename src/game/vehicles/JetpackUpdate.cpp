// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
#include "Jetpack.h"

// Retail keeps a copy of this member out of line. clean() is here because the order of the cold blocks in Update()
// depends on a second caller of SoundManager::createInstance() in the file.
template glitch::scene::ISceneNode *boost::intrusive_ptr<glitch::scene::ISceneNode>::operator->() const;

void Jetpack::clean()
{
    Vehicle::clean();
    SoundManager *sounds = SoundManager::createInstance();
    for (std::vector<vox::EmitterHandle>::iterator it = emitters.begin(); it != emitters.end(); ++it)
        sounds->resetEmitterHandle(*it);
}

void Jetpack::Update(int milliseconds)
{
    if (static_cast<float>(unknown_5dc) <= 0.0f) {
        moveStrength = glitch::core::clamp(moveStrength, 0.0f, 0.2f);
        boostAmount = 0.0f;
    }
    const float time = milliseconds;
    Vehicle::Update(milliseconds);
    updateLean(time);
    updateReactorLights(time);
    SoundManager *sounds = SoundManager::createInstance();
    if (unknown_874 != -1) {
        unknown_874 -= milliseconds;
        if (unknown_874 < 0) {
            unknown_874 = -1;
            emitters[2] = sounds->playAt("env_jetpack_boost", GetPosition(), 0, 1, 0.0f);
            setTargetVolume(1, g_jetpackFireVolumeBoost2);
        }
    }
    if (boostAmount > 0.0f)
        unknown_878 -= milliseconds;
    if (unknown_87c != -1) {
        unknown_87c -= milliseconds;
        if (unknown_87c < 0) {
            unknown_4f4 = true;
            unknown_87c = -1;
            exploded = true;
            unknown_56d = true;
            return;
        }
    }
    UpdateSoundsAndParticles(time);
    if (moveStrength > 0.0f || boostAmount > 0.0f) {
        Player *player = Player::s_player;
        const vector3df down = -player->sceneNode->getAbsoluteTransformation().getUp();
        const vector3df position = player->GetPosition();
        if (boostAmount > 0.0f)
            AOEDamage(reinterpret_cast<LevelObject *>(player), position, down, g_jetpackBoostRange,
                      g_jetpackBoostAngle, g_jetpackBoostDamage);
        else
            AOEDamage(reinterpret_cast<LevelObject *>(player), position, down, g_jetpackFireRange,
                      g_jetpackFireAngle, g_jetpackFireDamage);
    }
    if (s_delayedJetpackTutorial && !ScriptManager::getInstance()->isInCinematic()) {
        s_delayedJetpackTutorial = false;
        s_jetpackTutorial = true;
        if (MenuMgr::getInstance()->inGameText)
            MenuMgr::getInstance()->inGameText->showTutorial(12883, 12884, 0);
        CHudManager::getInstance()->blink(13);
        CHudManager::getInstance()->blink(0);
    }
}
