namespace vox {
class EmitterHandle;
enum EmitterExternState {
    EMITTER_STATE_ENDED = 4 // Name inferred from this callback's use.
};
}

class SoundManager {
public:
    static SoundManager *getInstance();
    void endCutscene();

    static int s_soundsPlaying;
};

void soundEndCallback(vox::EmitterHandle &, void *, vox::EmitterExternState state)
{
    if (state == vox::EMITTER_STATE_ENDED && SoundManager::s_soundsPlaying > 0)
        SoundManager::getInstance()->endCutscene();
}
