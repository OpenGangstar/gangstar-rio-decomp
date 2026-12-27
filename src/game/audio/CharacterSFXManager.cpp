// FLAGS: -O3 -fno-strict-aliasing -fsigned-char -fstack-protector
// getSoundSet and randomExclude are adapted from the Miami Vindication reconstruction of the same class.
#include "CharacterSFXManager.h"

CharacterSFXManager *CharacterSFXManager::getInstance()
{
    if (!s_instance)
        s_instance = new ("../../sources/IO/Audio/CharacterSFXManager.h", 49, 1) CharacterSFXManager;
    return s_instance;
}

void CharacterSFXManager::deleteInstance()
{
    delete s_instance;
    s_instance = 0;
}

CharacterSFXManager::CharacterSFXManager()
{
    ResStream soundFile("./CharacterSoundFX.gmap", 1);
    DataStream sounds(soundFile, DataStream::LittleEndian);
    soundSetCount = sounds.ReadInt();
    soundSets = new (SFX_MANAGER_FILE, 33, 2) Structs::CharacterSoundFX *[soundSetCount];
    for (int i = 0; i < soundSetCount; ++i) {
        Structs::CharacterSoundFX *const soundSet = new (SFX_MANAGER_FILE, 41, 1) Structs::CharacterSoundFX;
        soundSet->Read(sounds);
        soundSets[i] = soundSet;
    }
    sounds.ReadInt();
    CommonSoundNames *const names = new (SFX_MANAGER_FILE, 151, 1) CommonSoundNames;
    sounds.ReadString(names->first);
    sounds.ReadString(names->second);
    commonNames = names;
    sounds.Stream::Close();
    soundFile.BufferStream::Close();

    ResStream timelineFile("./timelines.gmap", 1);
    DataStream input(timelineFile, DataStream::LittleEndian);
    timelineCount = input.ReadInt();
    timelines = new (SFX_MANAGER_FILE, 165, 2) Timeline *[timelineCount];
    for (int i = 0; i < timelineCount; ++i) {
        Timeline *const timeline = new (SFX_MANAGER_FILE, 168, 1) Timeline;
        timeline->times.resize(input.ReadInt());
        for (int j = 0; j < timeline->times.inlineSize(); ++j)
            timeline->times[j] = input.ReadInt();
        timeline->scripts.resize(input.ReadInt());
        for (int j = 0; j < timeline->scripts.inlineSize(); ++j)
            timeline->scripts[j] = input.ReadInt();
        timelines[i] = timeline;
        // Frames to milliseconds.
        for (int j = 0; j < timelines[i]->times.inlineSize(); ++j)
            timelines[i]->times[j] = static_cast<int>(timelines[i]->times[j] * MILLISECONDS_PER_FRAME);
    }
    input.Stream::Close();
    timelineFile.BufferStream::Close();
}

CharacterSFXManager::~CharacterSFXManager()
{
    for (int i = 0; i < soundSetCount; ++i)
        delete soundSets[i];
    delete[] soundSets;
    soundSets = 0;
    delete commonNames;
}

int CharacterSFXManager::randomExclude(int &index, int count) const
{
    if (count > 1) {
        if (index < 0) {
            index = lrand48() % count;
        } else {
            int last = count - 1;
            if (index == last)
                index = lrand48() % index;
            else if (index <= 0)
                index = lrand48() % last + 1;
            else if (lrand48() & 1)
                index = lrand48() % index;
            else {
                long random = lrand48();
                int current = index;
                index = current + 1 + random % (last - current);
            }
        }
    } else if (count == 1) {
        index = 0;
    }
    return index;
}

int CharacterSFXManager::getSoundSet(const char *name) const
{
    for (int i = 0; i < soundSetCount; ++i)
        if (soundSets[i]->name == name)
            return i;
    return -1;
}

// Starts the first script whose time was passed since the previous call.
void CharacterSFXManager::triggerAnimationMapScript(Character *character, int animation, int previousTime, int time,
                                                    bool isReversed) const
{
    if (isReversed) {
        for (int i = timelines[animation]->times.size() - 1; i >= 0; --i) {
            if (timelines[animation]->times[i] >= previousTime || timelines[animation]->times[i] < time) {
                Script *const script = ScriptManager::getInstance()->getScript(timelines[animation]->scripts[i],
                                                                               Script::TYPE_2);
                script->character = character;
                script->updateAI();
                return;
            }
        }
    } else {
        for (int i = 0; i < timelines[animation]->times.inlineSize(); ++i) {
            const int start = timelines[animation]->times[i];
            if ((start > previousTime || (timelines[animation]->times[i] == 0 && previousTime == 0)) && start <= time) {
                Script *const script = ScriptManager::getInstance()->getScript(timelines[animation]->scripts[i],
                                                                               Script::TYPE_2);
                script->character = character;
                script->updateAI();
                return;
            }
        }
    }
}
