// FLAGS: -O3 -fno-strict-aliasing -fsigned-char --param large-unit-insns=100 --param inline-unit-growth=45
// Releases the scene of a cinematic.
// The growth limit is fitted: it stands for the point where the budget of retail's larger unit ran out, which keeps
// the last release of cinematicNode a call while the others are expanded.
#include "ScriptManager.h"

// Retail's unit releases more than one type through intrusive_ptr_release.
template boost::intrusive_ptr<glitch::scene::ISceneNodeAnimator>::~intrusive_ptr();

namespace boost {

// Boost assigns through a temporary. Dropping the old object directly reproduces the releases that
// retail expands in line: those of raw pointer assignments, but not those of other temporaries.
template<> inline intrusive_ptr<glitch::scene::ISceneNode> &
intrusive_ptr<glitch::scene::ISceneNode>::operator=(glitch::scene::ISceneNode *pointer)
{
    if (pointer)
        intrusive_ptr_add_ref(pointer);
    glitch::scene::ISceneNode *old = px;
    px = pointer;
    if (old)
        old->drop();
    return *this;
}

}

namespace __gnu_cxx {

template<class Pointer, class Container>
inline int operator-(const __normal_iterator<Pointer, Container> &first, const __normal_iterator<Pointer, Container> &second)
{
    return first.base() - second.base();
}

}

namespace std {

template<class T> inline const T &max(const T &first, const T &second)
{
    return first < second ? second : first;
}
template<class T> inline T *copyRange(T *first, T *last, T *destination)
{
    for (; first != last; ++first, ++destination)
        ::new (static_cast<void *>(destination)) T(*first);
    return destination;
}
template<class T> inline T *copyBackward(T *first, T *last, T *destination)
{
    while (first != last)
        *--destination = *--last;
    return destination;
}
template<class T> inline void fillRange(T *first, T *last, const T &value)
{
    for (; first != last; ++first)
        *first = value;
}
template<class T> inline void constructCopies(T *first, unsigned int count, const T &value)
{
    for (; count > 0; --count, ++first)
        ::new (static_cast<void *>(first)) T(value);
}

template<class T, class Allocator>
void vector<T, Allocator>::_M_fill_insert(iterator position, unsigned int count, const T &value)
{
    if (count != 0) {
        if (static_cast<unsigned int>(this->endOfStorage - this->finish) >= count) {
            T copy = value;
            const unsigned int after = end() - position;
            T *oldFinish = this->finish;
            if (after > count) {
                copyRange(this->finish - count, this->finish, this->finish);
                this->finish += count;
                copyBackward(position.base(), oldFinish - count, oldFinish);
                fillRange(position.base(), position.base() + count, copy);
            } else {
                constructCopies(this->finish, count - after, copy);
                this->finish += count - after;
                copyRange(position.base(), oldFinish, this->finish);
                this->finish += after;
                fillRange(position.base(), oldFinish, copy);
            }
        } else {
            const unsigned int maximum = 0xffffffffu / sizeof(T);
            if (maximum - size() < count)
                __throw_length_error("vector::_M_fill_insert");
            unsigned int length = size() + max(size(), count);
            if (length < size() || length > maximum)
                length = maximum;
            const unsigned int before = position - begin();
            T *newStart = static_cast<T *>(Allocator::allocate(length * sizeof(T)));
            T *newFinish = newStart;
            constructCopies(newStart + before, count, value);
            newFinish = copyRange(this->start, position.base(), newStart);
            newFinish += count;
            newFinish = copyRange(position.base(), this->finish, newFinish);
            destroyRange(this->start, this->finish);
            this->deallocate(this->start);
            this->start = newStart;
            this->finish = newFinish;
            this->endOfStorage = newStart + length;
        }
    }
}

}

// Stand-in for uses elsewhere in the retail file: without it ScriptManager::cleanCinematicNode does not match.
template int __gnu_cxx::operator-(const __gnu_cxx::__normal_iterator<CineMeshMapping *, std::vector<CineMeshMapping, GameAllocator<CineMeshMapping> > > &, const __gnu_cxx::__normal_iterator<CineMeshMapping *, std::vector<CineMeshMapping, GameAllocator<CineMeshMapping> > > &);

// Not emitted: retail's unit has a second caller of DayTime::Get(), so Get() is expanded only after branch
// prediction, which puts its guard before the cold releases. The body is that of ScriptManagerCinematic.cpp.
extern inline __attribute__((gnu_inline, used)) void ScriptManager::cleanCinematic()
{
    if (!cinematicNode.get())
        return;
    SpawnMgr::Get()->Pause(false);
    float end = cinematicController->getEndTime();
    if (end < cinematicTime)
        glf::Console::Println("WARNING: CINEMATIC HAS %f FRAMES BUT SHOULD CONTAIN AT LEAST %f FRAMES\n",
                              end / (1000.0f / 30.0f), cinematicTime / (1000.0f / 30.0f));
    updateCinematic();
    for (int i = 0; (unsigned int)i < cinematicScripts.size(); ++i) {
        Script *script = getScript(cinematicScripts[i], Script::STORY);
        script->cinematic = false;
        script->lock();
    }
    swapNodesWithObjects();
    setCanSkipDialog(true);
    resumeBlockingCommands();
    cinematicEnded = false;
    if (!StoryManager::getInstance()->isInMission())
        RandomEncounterManager::getInstance()->Start();
    Player::s_player->flags &= ~Player::FLAG_IN_CINEMATIC;
    if (!StateMachine::s_isInMainMenu) {
        setState(STATE_3);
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
        CameraManager::getInstance()->setCinematicCameraNode(0);
        Player::s_player->slot_e0(false);
        CHudManager::getInstance()->show();
    }
    cleanCinematicNode();
    if (StateMachine::s_isInMainMenu)
        unknown_5a8 = false;
    DayTime::Get()->ClearCinematicLightZone();
}

void ScriptManager::cleanCinematicNode()
{
    DayTime::Get()->RemoveCineLights();
    for (int i = 0; (unsigned int)i < gCineMeshes.size(); ++i) {
        CineMeshMapping &mesh = gCineMeshes[i];
        if (mesh.source) {
            mesh.source->remove();
            mesh.source = 0;
        }
        if (mesh.unknown_10) {
            mesh.unknown_10->unknown_34->slot_0c(mesh.unknown_10);
            mesh.unknown_10->unknown_24->slot_54(mesh.unknown_18);
            mesh.unknown_14->slot_08(mesh.unknown_10, 0);
        }
    }
    gCineMeshes.resize(0);
    if (cinematicNode) {
        if (gCineScenePositionMarker)
            gCineScenePositionMarker->remove();
        cinematicNode->remove();
        cinematicRoot = 0;
        cinematicController = 0;
        cinematicNode = boost::intrusive_ptr<glitch::scene::ISceneNode>();
    }
    cinematicSound = "";
}
