// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
namespace vox {
class EmitterHandle;

// The names are inferred from the counter below.
enum EmitterExternState { EXTERN_STATE_STARTED = 1, EXTERN_STATE_STOPPED = 4 };
}

// The number of engine sounds of other cars that are playing.
static int playingEngines;

void npcEngineCallback(vox::EmitterHandle &, void *, vox::EmitterExternState state)
{
    switch (state) {
    case vox::EXTERN_STATE_STARTED:
        ++playingEngines;
        break;
    case vox::EXTERN_STATE_STOPPED:
        --playingEngines;
        break;
    }
}
