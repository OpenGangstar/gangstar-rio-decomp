// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
// The return to the start of a cinematic.
#include "ScriptManager.h"

void ScriptManager::rewindToCineStart()
{
    s_fadeTime = NO_FADE;
    s_fadeIntensity = NO_FADE;
    Player::eContext context = Player::s_player->context;
    for (int i = 0; i < scriptCounts[Script::STORY]; ++i) {
        const bool isCurrentCinematic = scripts[Script::STORY][i]->context == context && scripts[Script::STORY][i]->cinematic;
        if (isCurrentCinematic) {
            switch (scripts[Script::STORY][i]->state) {
            case Script::RUNNING:
                scripts[Script::STORY][i]->rewindTo(109);
                break;
            case Script::STATE_3:
                scripts[Script::STORY][i]->rewind(109, false);
                scripts[Script::STORY][i]->setState(Script::RUNNING, Player::AnyContext);
                break;
            default:
                break;
            }
        }
    }
}
