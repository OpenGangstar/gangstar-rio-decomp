// FLAGS: -O3 -fno-strict-aliasing -fstack-protector --param large-unit-insns=100 --param inline-unit-growth=8
#include "ScriptManager.h"

void ScriptManager::haveToSkipVarWait(bool skip)
{
    skipVarWait = skip;
}

bool ScriptManager::haveToSkipVarWait()
{
    return skipVarWait;
}

void ScriptManager::onEvent(const IEvent *event, const EventManager *)
{
    if (event->getType() == EvVirtualButton::TYPE) {
        const EvVirtualButton *buttonEvent = static_cast<const EvVirtualButton *>(event);
        if (buttonEvent->button == 37 && buttonEvent->action == 2) {
            skipCutscene();
            screenPressed = false;
        }
    }
}

bool ScriptManager::registerCommandCreator(int command, CommandCreator creator)
{
    if (command >= 0 && command < COMMAND_COUNT && commandCreators[command] == 0) {
        commandCreators[command] = creator;
        return true;
    }
    return false;
}

void ScriptManager::unload()
{
    clearProps();
    unloadScripts();
    s_me = 0;
    s_fadeIntensity = NO_FADE;
    s_fadeTime = NO_FADE;
    s_failure = 0;
    s_failureTime = 0;
    for (int i = 0; i < interruptConditionListCount; ++i)
        SafeDeleteArray(interruptConditions[i]);
    SafeDeleteArray(interruptConditions);
    SafeDeleteArray(interruptConditionCounts);
}

void ScriptManager::tearDown()
{
    unload();
    SafeDelete(carNameAnimation);
    for (int type = 0; type < TYPE_COUNT; ++type) {
        if (scripts[type]) {
            for (int i = 0; i < scriptCounts[type]; ++i)
                SafeDelete(scripts[type][i]);
            SafeDeleteArray(scripts[type]);
        }
    }
    EventManager::getInstance()->detach(EvVirtualButton::TYPE, this);
}

void ScriptManager::reinit()
{
    unknown_828 = true;
}

void ScriptManager::unloadScripts()
{
    for (int type = 0; type < TYPE_COUNT; ++type) {
        if (scripts[type]) {
            for (int i = 0; i < scriptCounts[type]; ++i)
                SafeDelete(scripts[type][i]);
            SafeDeleteArray(scripts[type]);
        }
        scriptCapacities[type] = 0;
        scriptCounts[type] = 0;
    }
    SafeDeleteArray(chapterStartupIDs);
}

void ScriptManager::loadDialogSounds()
{
    IStreamBase *stream = FileSystemBase::s_fileSystemBase->open("./dialogSounds.array");
    stream->read(reinterpret_cast<unsigned char *>(&dialogSoundCount), sizeof(int));
    FromLittleEndian(dialogSoundCount);
    if (dialogSoundCount) {
        dialogSoundIDs = new (SCRIPT_MANAGER_FILE, 907, 2) int[dialogSoundCount];
        for (int i = 0; i < dialogSoundCount; ++i) {
            stream->read(reinterpret_cast<unsigned char *>(&dialogSoundIDs[i]), sizeof(int));
            FromLittleEndian(dialogSoundIDs[i]);
        }
    }
    FileSystemBase::s_fileSystemBase->close(stream);
}

const Prop *ScriptManager::getProp(int index) const
{
    return &props[index];
}

int ScriptManager::getDialogSound(int dialog) const
{
    for (int i = 0; i < dialogSoundCount; ++i) {
        if (dialogSoundIDs[i] == dialog)
            return dialogSounds[i];
    }
    return -1;
}

void ScriptManager::unlockStoryScripts()
{
    if (unknown_5ac[53] == 0) {
        for (int i = 0; i < storyScriptCount; ++i)
            scripts[Script::STORY][storyScripts[i]]->run();
    } else {
        getScriptFromName("GAME_END", Script::STORY)->run();
    }
}

void ScriptManager::lockScript(Script *script)
{
    script->lock();
}

void ScriptManager::message(int id)
{
    StoryManager::getInstance()->getMission()->message(id);
}

void ScriptManager::unlockAlwaysUnlockedScripts()
{
    for (int i = 0; i < alwaysUnlockedScriptCount; ++i) {
        Script *script = scripts[Script::STORY][alwaysUnlockedScripts[i]];
        if (script->state != Script::RUNNING)
            script->run();
    }
    if (unknown_5ac[16] == 1)
        unknown_5ac[91] = 1;
}

void ScriptManager::taggedKilled()
{
    if (taggedCount > 0)
        --taggedCount;
}

void ScriptManager::skipCinematic()
{
    cinematicController->setCurrentTime(cinematicController->getEndTime());
}

void ScriptManager::pause()
{
    paused = true;
}

void ScriptManager::resume()
{
    paused = false;
}

void ScriptManager::resetStoryScripts(bool keepLocked, int runningScript)
{
    int count = scriptCounts[Script::STORY];
    for (int i = 0; i < count; ++i) {
        Script *script = getScript(i, Script::STORY);
        if (script) {
            script->rewind(-1, false);
            script->lock();
            if (i == runningScript)
                script->setState(Script::RUNNING, Player::AnyContext);
        }
    }
    if (!keepLocked)
        getInstance()->unlockStoryScripts();
}

bool ScriptManager::addScript(Script *script, Script::eType type)
{
    if (scriptCounts[type] < scriptCapacities[type]) {
        scripts[type][scriptCounts[type]++] = script;
        return true;
    }
    return false;
}

LevelObject *ScriptManager::findObject(const GameString &name)
{
    if (name.compare("Player") == 0)
        return reinterpret_cast<LevelObject *>(Player::s_player);
    if (name.compare("Me") == 0)
        return s_me;

    LevelObject *object = GameObjectManager::sGom.GetGameObjectByName(name.c_str(), false);
    if (!object) {
        if (name.compare(reinterpret_cast<LevelObject *>(Player::s_defaultPlayer)->name.c_str()) == 0)
            return reinterpret_cast<LevelObject *>(Player::s_defaultPlayer);
        if (name.compare(reinterpret_cast<LevelObject *>(Player::s_player)->name.c_str()) == 0)
            return reinterpret_cast<LevelObject *>(Player::s_player);
        glf::Console::Println("WARNING: Object '%s' does not exist!\n", name.c_str());
    }
    return object;
}

Script *ScriptManager::getScript(int index, Script::eType type) const
{
    if (index >= 0 && index < scriptCounts[type])
        return scripts[type][index];
    return 0;
}

Script *ScriptManager::getScriptFromName(const char *name, Script::eType type) const
{
    glf::AndroidSetClearFrames(15);
    for (int i = 0; i < scriptCounts[type]; ++i) {
        if (strcmp(getScriptName(scripts[type][i]), name) == 0) {
            checkname = name;
            return scripts[type][i];
        }
    }
    return 0;
}

void ScriptManager::draw()
{
    if (paused)
        return;

    if (isInCinematic() && MenuMgr::getInstance()->getCinematicLayout())
        MenuMgr::getInstance()->getCinematicLayout()->draw();
    if (s_fadeIntensity != NO_FADE) {
        if (s_fadeIntensity > 255) {
            s_fadeIntensity = 255;
        } else if (s_fadeIntensity < 0) {
            s_fadeIntensity = 0;
        }
        if (s_fadeIntensity > 0)
            drawFade();
    }
    if (carNameAnimation->animation != -1)
        carNameAnimation->Draw();
    if (StoryManager::getInstance())
        StoryManager::getInstance()->getMission()->draw();
}

void ScriptManager::skipBlockingCommands()
{
    ++blockingCommandSkips;
}

void ScriptManager::resumeBlockingCommands()
{
    if (blockingCommandSkips > 0) {
        if (blockingCommandSkips == 1)
            StoryManager::getInstance()->getMission()->update(0);
        --blockingCommandSkips;
    }
}

bool ScriptManager::areBlockingCommandsSkipped() const
{
    return blockingCommandSkips > 0;
}

bool ScriptManager::isInCinematic() const
{
    return state == STATE_1 || state == STATE_3 || state == STATE_2 || state == STATE_4 || state == STATE_6 || state == STATE_5;
}

void ScriptManager::showLoading()
{
    if (!StateMachine::s_isInMainMenu) {
        if (MenuMgr::getInstance()->getInGameTextLayout())
            MenuMgr::getInstance()->getInGameTextLayout()->setLoadingCinematic(0x4000);
        s_loadingDisplayed = true;
        g_isInLoading = true;
    }
}

void ScriptManager::hideLoading()
{
    if (!StateMachine::s_isInMainMenu) {
        glf::AndroidSetClearFrames(15);
        if (MenuMgr::getInstance()->getInGameTextLayout())
            MenuMgr::getInstance()->getInGameTextLayout()->setLoadingCinematic(-1);
        s_loadingDisplayed = false;
        g_isInLoading = false;
    }
}

void ScriptManager::drawFade() const
{
    int width;
    int height;
    Application *application = Application::GetInstance();
    glitch::video::C2DDriver *driver = application->device->driver2D;
    application->GetScreenDimensions(width, height);
    driver->draw2DRectangle(glitch::video::SColor((unsigned char)s_fadeIntensity, 0, 0, 0),
                            glitch::core::rect<int>(0, 0, width, height), 0);
}

bool ScriptManager::checkScreenPress()
{
    int width;
    int height;
    Application *application = Application::GetInstance();
    TouchScreenBase *touchScreen = TouchScreenBase::s_touchScreenBase;
    application->GetScreenDimensions(width, height);
    glitch::core::rect<float> area(0, 0, width, height);
    screenPressed = touchScreen->isPressedIn(area);
    touchScreen->clear();
    return screenPressed;
}

void ScriptManager::freezeRunningScripts(const Script *except, Player::eContext context, int reason)
{
    if (Player *player = Player::s_player) {
        if (context == Player::AnyContext)
            context = player->context;
    }

    for (int i = 0; i < scriptCounts[Script::STORY]; ++i) {
        Script *script = scripts[Script::STORY][i];
        if (script != except && script->state == Script::RUNNING && script->context == context)
            script->freeze(reason);
    }
}

void ScriptManager::unlockFrozenScripts()
{
    Player::eContext context = Player::s_player->context;
    for (int i = 0; i < scriptCounts[Script::STORY]; ++i) {
        Script *script = scripts[Script::STORY][i];
        if (script->state == Script::FROZEN && script->context == context)
            script->setState(Script::RUNNING, Player::AnyContext);
    }
}

void ScriptManager::suspendScripts()
{
    for (int i = 0; i < scriptCounts[Script::STORY]; ++i) {
        Script *script = scripts[Script::STORY][i];
        if (script->state == Script::RUNNING)
            script->suspend();
    }
}

void ScriptManager::resumeScripts()
{
    for (int i = 0; i < scriptCounts[Script::STORY]; ++i) {
        Script *script = scripts[Script::STORY][i];
        if (script->state == Script::SUSPENDED)
            script->resume();
    }
}

void ScriptManager::pauseRunningScripts(const Script *except)
{
    for (int i = 0; i < scriptCounts[Script::STORY]; ++i) {
        Script *script = scripts[Script::STORY][i];
        if (script != except && script->state == Script::RUNNING)
            script->setState(Script::PAUSED, Player::AnyContext);
    }
}

void ScriptManager::resumeRunningScripts()
{
    for (int i = 0; i < scriptCounts[Script::STORY]; ++i) {
        Script *script = scripts[Script::STORY][i];
        if (script->state == Script::PAUSED)
            script->setState(Script::RUNNING, Player::AnyContext);
    }
}

void ScriptManager::rewindRunningScripts(int command)
{
    StoryManager::getInstance()->getMission()->idle();
    s_fadeTime = NO_FADE;
    s_fadeIntensity = NO_FADE;
    if (lockedVehicle) {
        lockedVehicle->showHighlight(-1);
        CHudManager::displayOnMinimap(lockedVehicle, false, true);
        MenuMgr::getInstance()->removeMapObject(lockedVehicle);
        lockedVehicle = 0;
        resumeScripts();
    }
    if (wll.keepAfterMission) {
        wll.keepAfterMission = false;
        resumeScripts();
    }

    Player::eContext context = Player::s_player->context;
    for (int i = 0; i < scriptCounts[Script::STORY]; ++i) {
        if (scripts[Script::STORY][i]->context != context)
            continue;
        switch (scripts[Script::STORY][i]->state) {
        case Script::RUNNING:
            scripts[Script::STORY][i]->rewind(command, false);
            if (scripts[Script::STORY][i]->parent)
                scripts[Script::STORY][i]->setState(Script::IDLE, Player::AnyContext);
            else
                scripts[Script::STORY][i]->setState(Script::RUNNING, Player::AnyContext);
            break;
        case Script::FROZEN:
        case Script::STATE_3:
            scripts[Script::STORY][i]->rewind(command, false);
            scripts[Script::STORY][i]->setState(Script::RUNNING, Player::AnyContext);
            break;
        default:
            break;
        }
    }

    if (Player::s_player->isInAVehicle()) {
        if (GameObjectManager::isHelicopter(Player::s_player->getVehicle()))
            CameraManager::getInstance()->enterMode(CameraManager::MODE_HELICOPTER, Player::s_player->getVehicle(), 0, 0);
        else if (GameObjectManager::isJetpack(Player::s_player->getVehicle()->metatype))
            CameraManager::getInstance()->enterMode(CameraManager::MODE_JETPACK, Player::s_player->getVehicle(), 0, 0);
        else
            CameraManager::getInstance()->enterMode(CameraManager::MODE_VEHICLE, Player::s_player->getVehicle(), 0, 0);
    } else {
        CameraManager::getInstance()->enterMode(CameraManager::MODE_PLAYER, Player::s_player, 0, 0);
    }
}

void ScriptManager::reachRunningCommand(int)
{
    Script **running = new (SCRIPT_MANAGER_FILE, 2313, 2) Script *[scriptCounts[Script::STORY]];
    int runningCount = 0;
    for (int i = 0; i < scriptCounts[Script::STORY]; ++i) {
        switch (scripts[Script::STORY][i]->state) {
        case Script::RUNNING:
            running[runningCount++] = scripts[Script::STORY][i];
            break;
        default:
            break;
        }
    }
    for (int i = 0; i < runningCount; ++i)
        running[i]->nextCommand();
    if (running)
        delete[] running;
}

// The meaning of the command types below is not established.
int ScriptManager::getAvailableRepeatableMissionScripts(ScriptList &list, bool) const
{
    Mission *mission = StoryManager::getInstance()->getMission();
    for (int i = 0; i < scriptCounts[Script::STORY]; ++i) {
        if (scripts[Script::STORY][i]->state == Script::RUNNING) {
            IScriptCommand *command = scripts[Script::STORY][i]->peekCommand(0);
            int id = scripts[Script::STORY][i]->getMissionID();
            int chapter = mission->getMissionChapter(id);
            int currentMission = mission->getCurrentMission();
            if (chapter == 7
                && (id == currentMission
                    || (command && (command->getType() == 207 || command->getType() == 261
                                    || command->getType() == 190))))
                list.push_back(scripts[Script::STORY][i]);
        }
    }
    return list.size();
}

LevelObject *ScriptManager::getFirstAvailableCheckpoint() const
{
    for (int i = 0; i < scriptCounts[Script::STORY]; ++i) {
        Script *script = scripts[Script::STORY][i];
        if (script->state != Script::RUNNING)
            continue;
        // Retail tests the second type even when the command is null.
        IScriptCommand *command = script->peekCommand(0);
        if ((command && command->getType() == 207) || command->getType() == 209)
            return script->source;
    }
    return 0;
}

LevelObject *ScriptManager::getVehicleToSteal() const
{
    for (int i = 0; i < scriptCounts[Script::STORY]; ++i) {
        Script *script = scripts[Script::STORY][i];
        if (script->state == Script::RUNNING) {
            IScriptCommand *command = script->peekCommand(0);
            if (command && command->getType() == 217)
                return script->source;
        }
    }
    return 0;
}

int ScriptManager::getFailureCause()
{
    return s_failure;
}

int ScriptManager::setFailureCause(int cause)
{
    return s_failure |= cause;
}

void ScriptManager::clearFailureCause()
{
    s_failure = 0;
}

int ScriptManager::getFailureScriptID()
{
    return s_failureScriptID;
}

void ScriptManager::setFailureScriptID(int id)
{
    s_failureScriptID = id;
}

void ScriptManager::hideCarName()
{
    if (MenuMgr::getInstance()->getInGameTextLayout())
        MenuMgr::getInstance()->getInGameTextLayout()->setCarName(-1);
}

IScriptCommand *ScriptManager::getCurrentDialog() const
{
    return currentDialog;
}

void ScriptManager::setCurrentDialog(IScriptCommand *dialog)
{
    currentDialog = dialog;
}

bool ScriptManager::canSkipDialog() const
{
    return !cinematicNode.get() && dialogSkippable;
}

void ScriptManager::setCanSkipDialog(bool canSkip)
{
    dialogSkippable = canSkip;
}

const Script *ScriptManager::getSaveOnScriptEnd() const
{
    return saveOnScriptEnd;
}

void ScriptManager::setSaveOnScriptEnd(const Script *script)
{
    saveOnScriptEnd = script;
}

void ScriptManager::setLockedVehicle(Vehicle *vehicle)
{
    lockedVehicle = vehicle;
    vehicleReturned = false;
}

// Vehicle is only used through its LevelObject base here.
int ScriptManager::getVehicleReturnStringID(Vehicle *vehicle) const
{
    int metatype = reinterpret_cast<LevelObject *>(vehicle)->metatype;
    int category = GameObjectManager::sGom.getMetatype(metatype).category;
    if (category == 6)
        return 12521;
    if (category != 5) {
        if (metatype != 5)
            return category == 7 ? 12522 : 12520;
    }
    return 12523;
}

void ScriptManager::lockWantedLevel(int level, int duration, bool keepAfterMission)
{
    wll.level = level;
    wll.previousLevel = WantedLevelManager::getInstance()->level;
    wll.duration = duration;
    wll.keepAfterMission = keepAfterMission;
    wll.active = true;
    wll.expired = false;
}

void ScriptManager::handleMissionFail(int flags)
{
    if (isChapterStartup(currentScript)) {
        Player::switchPlayer(Player::s_defaultPlayer);
        if (flags & FAILURE_DEAD)
            Player::s_player->Respawn(388, true);
        return;
    }

    Script *script;
    if (flags & FAILURE_DEAD) {
        Player::s_player->Respawn(388, true);
        script = getInstance()->getScriptFromName("PlayerSwitchDead", Script::STORY);
    } else if (flags & FAILURE_BUSTED) {
        Player::s_player->Respawn(387, true);
        script = getInstance()->getScriptFromName("PlayerSwitchBusted", Script::STORY);
    } else {
        script = getInstance()->getScriptFromName("PlayerSwitchMissionFailed", Script::STORY);
    }
    script->run();
    script->update(0);
    getInstance()->freezeRunningScripts(script, Player::AnyContext, -1);
}

void ScriptManager::loadChapterStartupScriptIDs()
{
    ResStream buffer("./ScriptChapterStartup.array", 1);
    DataStream stream(buffer, DataStream::LittleEndian);
    chapterStartupCount = stream.ReadInt();
    chapterStartupIDs = new (SCRIPT_MANAGER_FILE, 2599, 2) int[chapterStartupCount];
    for (int i = 0; i < chapterStartupCount; ++i)
        chapterStartupIDs[i] = stream.ReadInt();
    stream.Close();
    buffer.Close();
}

bool ScriptManager::isChapterStartup(const Script *script) const
{
    int index;
    for (index = 0; index < scriptCounts[Script::STORY]; ++index) {
        if (scripts[Script::STORY][index] == script)
            break;
    }
    for (int i = 0; i < chapterStartupCount; ++i) {
        if (chapterStartupIDs[i] == index)
            return true;
    }
    return false;
}

Script *ScriptManager::getScriptFromSaveID(int id, int version) const
{
    if (version == 2)
        return getScriptFromHash(id);
    return getScriptFromName(oldScriptNames[id], Script::STORY);
}

int ScriptManager::computeScriptHash(Script *script) const
{
    const char *name = getScriptName(script);
    return adler32(0, reinterpret_cast<const unsigned char *>(name), strlen(name));
}

Script *ScriptManager::getScriptFromHash(int hash) const
{
    int count = scriptCounts[Script::STORY];
    for (int i = 0; i < count; ++i) {
        if (computeScriptHash(scripts[Script::STORY][i]) == hash)
            return scripts[Script::STORY][i];
    }
    return 0;
}

void ScriptManager::loadInterruptConditions()
{
    ResStream buffer("./InterruptConditions.pyarray", 1);
    DataStream stream(buffer, DataStream::LittleEndian);
    interruptConditionListCount = stream.ReadInt();
    interruptConditions = new (SCRIPT_MANAGER_FILE, 2669, 2) int *[interruptConditionListCount];
    interruptConditionCounts = new (SCRIPT_MANAGER_FILE, 2670, 2) int[interruptConditionListCount];
    for (int i = 0; i < interruptConditionListCount; ++i) {
        interruptConditionCounts[i] = stream.ReadInt();
        interruptConditions[i] = new (SCRIPT_MANAGER_FILE, 2674, 2) int[interruptConditionCounts[i]];
        for (int j = 0; j < interruptConditionCounts[i]; ++j)
            interruptConditions[i][j] = stream.ReadInt();
    }
    stream.Close();
    buffer.Close();
}

const int *ScriptManager::getInterruptConditionList(int index, int &count) const
{
    count = interruptConditionCounts[index];
    return interruptConditions[index];
}

void ScriptManager::enableCinematicCombat(bool enable) const
{
    for (LevelObject *object = GameObjectManager::sGom.GetFirst(0); object; object = object->next) {
        if (object->type->flags & LevelObject::FLAG_CHARACTER)
            object->cinematicCombat = enable;
    }
}

void ScriptManager::WaitForStreaming(bool wait)
{
    waitForStreaming = wait;
    GS3DStuff::streamingInit();
}

void ScriptManager::endCinematicCallback(glitch::scene::ITimelineController *, void *userData)
{
    ScriptManager *manager = static_cast<ScriptManager *>(userData);
    manager->cinematicEnded = true;
    if (manager->cinematicHasSound && manager->cinematicSoundPlaying)
        SoundManager::getInstance()->stop(manager->cinematicSound.c_str(), 1.0f);
}

bool ScriptManager::isLevelObjectInGame(LevelObject *object)
{
    if ((object->type->flags & LevelObject::FLAG_CHARACTER) && object->isActor()
        && object->isEnabled()) {
        if (!object->isSpawned())
            return true;
    }
    return (object->type->flags >> 21) & 1;
}

void ScriptManager::hideLevelObjectForCinematic(LevelObject *object)
{
    object->setHidden(true);
    getInstance()->hiddenObjects.push_back(object);
}

void ScriptManager::delayedUpdateCinematic()
{
    if (cinematicUpdatePending) {
        if (cinematicNode.get())
            cinematicNode.get()->updateAbsolutePosition(true);
        for (int i = 0; i < gCineMeshes.size(); ++i) {
            CineMeshMapping &mesh = gCineMeshes[i];
            if (mesh.source.get())
                RecursivelyCopyTransformations(mesh.source.get(), cinematicNode.get(), mesh.target, mesh.unknown_04, false);
            if (mesh.target && mesh.isMainCharacter)
                Player::s_player->Dress(mesh.source.get());
        }
        if (cinematicNode.get())
            cinematicNode.get()->updateAbsolutePosition(true);
        cinematicUpdatePending = false;
    }
}

const char *ScriptManager::getScriptNameFromID(int id) const
{
    return scriptNames[id].c_str();
}

float ScriptManager::getCinematicCurrentTime() const
{
    return cinematicTime;
}

float ScriptManager::getCinematicDuration() const
{
    return cinematicController->getDuration();
}

const char *ScriptManager::getScriptName(const Script *script) const
{
    for (int i = 0; i < scriptCounts[Script::STORY]; ++i) {
        if (scripts[Script::STORY][i] == script)
            return scriptNames[i].c_str();
    }
    return "";
}

int ScriptManager::getScriptNameNum() const
{
    return scriptNames.size();
}

void ScriptManager::setVariableString(int index, const char *text)
{
    variableStringIndex = index;
    variableString = text;
}

void ScriptManager::resetVariableString()
{
    unknown_824 = -1;
    variableStringIndex = -1;
    variableString = 0;
    if (MenuMgr::getInstance()->getInGameTextLayout())
        MenuMgr::getInstance()->getInGameTextLayout()->setRacePosition("");
}

void ScriptManager::disable()
{
}

bool ScriptManager::isInBdaeCinematic() const
{
    return cinematicNode.get() != 0;
}

void ScriptManager::fadeIn(int duration)
{
    s_fadeTime = duration;
    s_fadeDuration = duration;
    s_fadeIntensity = 255;
    s_fadeMode = FADE_IN;
}

void ScriptManager::fadeOut(int duration)
{
    s_fadeTime = duration;
    s_fadeDuration = duration;
    s_fadeIntensity = 0;
    s_fadeMode = FADE_OUT;
}

bool ScriptManager::isFading() const
{
    return s_fadeMode != FADE_NONE;
}

void ScriptManager::updateFading(int elapsed)
{
    s_fadeTime -= elapsed;
    if (s_fadeTime > 0) {
        if (s_fadeMode == FADE_IN)
            s_fadeIntensity = s_fadeTime * 255 / s_fadeDuration;
        else if (s_fadeMode == FADE_OUT)
            s_fadeIntensity = 255 - s_fadeTime * 255 / s_fadeDuration;
    } else {
        if (s_fadeMode == FADE_OUT)
            s_fadeIntensity = 255;
        else if (s_fadeMode == FADE_IN)
            s_fadeIntensity = 0;
        s_fadeMode = FADE_NONE;
    }
}

void ScriptManager::printScriptsState(Script::eState, int, bool)
{
}

bool ScriptManager::debugOn = true;
int ScriptManager::s_fadeIntensity = -999;
int ScriptManager::s_fadeTime = -999;
int ScriptManager::s_failureScriptID = -1;
bool ScriptManager::s_useSnipingTransition = true;
