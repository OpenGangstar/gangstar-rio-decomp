// FLAGS: -O3 -fno-strict-aliasing -fsigned-char --param large-unit-insns=100 --param inline-unit-growth=32
// Start of a cinematic.
// Stand-ins: the two inlining limits are fitted (an earlier draft gave the same code for every growth from 28 to 36).
// SCRIPT_MANAGER_LATE_HELPERS marks DayTime::Get() and char_traits::compare() as used; for Get() this stands for its other
// callers in retail's unit, cleanCinematic() and cleanCinematicNode(). GCC then expands these helpers only after it has
// estimated the branches, which decides the registers and the order of the blocks.
#define SCRIPT_MANAGER_SHARED_MENUS
#define SCRIPT_MANAGER_LATE_HELPERS
#include "ScriptManager.h"

extern "C" char *strstr(const char *text, const char *searched);
extern "C" int printf(const char *format, ...);

namespace glitch {
namespace video { class IVideoDriver; }
namespace collada {

class CColladaFactory;
class CResFile;

class CColladaDatabase {
public:
    CColladaDatabase(const char *filename, CColladaFactory *factory);
    ~CColladaDatabase();
    bool isValid() const { return file; } // name inferred
    boost::intrusive_ptr<scene::ISceneNode> constructScene(video::IVideoDriver *driver, unsigned int flags) const;

private:
    boost::intrusive_ptr<CResFile> file; // type and name inferred
    unsigned char unknown_04[16];
};

}
}

namespace std {

// Stand-ins for length() and eq() of char_traits<char>; the names are inferred and no copy of them in retail is known.
// "used" makes GCC expand them only after the branch estimates of find().
inline __attribute__((used)) unsigned int lengthOf(const char *text)
{
    return __builtin_strlen(text);
}

inline __attribute__((used)) bool equalChars(char first, char second)
{
    return first == second;
}

template<> inline unsigned int basic_string<char, char_traits<char>, GameAllocator<char> >::find(const char *searched, unsigned int position, unsigned int count) const
{
    const unsigned int length = size();
    const char *data = text;
    if (count == 0)
        return position <= length ? position : npos;
    if (count <= length) {
        for (; position <= length - count; ++position) {
            if (equalChars(data[position], searched[0]) && __builtin_memcmp(data + position + 1, searched + 1, count - 1) == 0)
                return position;
        }
    }
    return npos;
}

template<> inline unsigned int basic_string<char, char_traits<char>, GameAllocator<char> >::find(const char *searched, unsigned int position) const
{
    return find(searched, position, lengthOf(searched));
}

}

namespace std {

// The loop of libstdc++, which compares the node with the address of the list's own node, without a cast.
template<> inline void _List_base<LevelObject *, allocator<LevelObject *> >::release()
{
    Node *node = static_cast<Node *>(end_.next);
    while (node != &end_) {
        Node *released = node;
        node = static_cast<Node *>(node->next);
        allocator<LevelObject *>::deallocate(released);
    }
}

}

// Stand-in: an explicit instance, as if the unit had this member out of line as well; that gives the operand order of the comparison in clear().
template void std::list<LevelObject *>::clear();

// Retail's unit releases more than one type through intrusive_ptr_release.
template boost::intrusive_ptr<glitch::scene::ISceneNodeAnimator>::~intrusive_ptr();
template boost::intrusive_ptr<glitch::scene::ISceneNode>::~intrusive_ptr();

namespace boost {

// Boost assigns through a temporary. Dropping the old object directly reproduces the releases that
// retail expands in line: those of raw pointer assignments, but not those of other temporaries.
template<> inline intrusive_ptr<glitch::scene::ISceneNode> &
intrusive_ptr<glitch::scene::ISceneNode>::operator=(glitch::scene::ISceneNode *pointer)
{
    if (pointer)
        pointer->grab();
    glitch::scene::ISceneNode *old = px;
    px = pointer;
    if (old)
        old->drop();
    return *this;
}

}

class DeviceTimer { // name inferred
public:
    virtual ~DeviceTimer();
    virtual void slot_08();
    virtual void slot_0c();
    virtual void slot_10();
    virtual void slot_14();
    virtual void slot_18();
    virtual void slot_1c();
    virtual void slot_20();
    virtual void slot_24();
    virtual void slot_28();
    virtual void slot_2c();
    virtual void slot_30();
    virtual void slot_34();
    virtual void slot_38();
    virtual void slot_3c();
    virtual void slot_40();
    virtual void slot_44();
    virtual void slot_48();
    virtual void slot_4c();
    virtual void slot_50();
    virtual void slot_54();
    virtual void slot_58(float, int);
};

class Device { // only the member that playCinematic uses is known
public:
    unsigned char unknown_00[24];
    DeviceTimer *unknown_18;
};

class World {
public:
    static World sWorld;
    glitch::scene::ISceneNode *GetObjectRoot();
};

glitch::video::IVideoDriver *GetVideoDriver();
Device *GetDevice();
void FindMarkers(glitch::scene::ISceneNode *node, glitch::scene::ISceneNode *root,
                 std::vector<CineMeshMapping, GameAllocator<CineMeshMapping> > &meshes);

// The unit has these string members out of line as well; that gives the order of the cold blocks.
template char *std::basic_string<char, std::char_traits<char>, GameAllocator<char> >::_Rep::_M_grab(const GameAllocator<char> &);
template std::basic_string<char, std::char_traits<char>, GameAllocator<char> > &std::basic_string<char, std::char_traits<char>, GameAllocator<char> >::operator=(const std::basic_string<char, std::char_traits<char>, GameAllocator<char> > &);

void ScriptManager::playCinematic(const char *filename, const char *objectName, const GameString &sound)
{
    using namespace glitch;

    cleanCinematicNode();
    SpawnMgr::Get()->Pause(true);
    unknown_5a8 = false;
    cinematicEnded = false;
    cinematicTime = 0.0f;
    cinematicSound = sound;
    if (cinematicSound.size() != 0) {
        cinematicHasSound = true;
        cinematicSoundPlaying = false;
    }

    Player *player = Player::s_player;
    if (player->vehicle)
        player->parkVehicle(player->vehicle->getPosition(), false);
    hiddenObjects.clear();
    GameObjectManager::sGom.testGameObjects(0, isLevelObjectInGame, hideLevelObjectForCinematic);
    hideLevelObjectForCinematic(player);
    player->flags |= Player::FLAG_IN_CINEMATIC;

    GameString path(filename);
    if (path.find(".bdae") == GameString::npos)
        path.append(".bdae");
    collada::CColladaDatabase database(path.c_str(), 0);
    if (!database.isValid()) {
        printf("cinematic %s doesnt exist!!\n", path.c_str());
        return;
    }
    cinematicNode = database.constructScene(GetVideoDriver(), 3);

    {
        scene::ISceneNode::SceneNodeList lights;
        cinematicNode->getSceneNodesFromType(scene::ESNT_LIGHT, lights);
        for (scene::ISceneNode::SceneNodeList::iterator it = lights.begin(); it != lights.end(); ++it) {
            scene::ISceneNode *light = (*it).get();
            if (strstr(light->getName(), "cine_"))
                DayTime::Get()->AddCineLight(reinterpret_cast<scene::CLightSceneNode *>(light));
            light->setVisible(false);
        }
    }

    FindMarkers(cinematicNode.get(), cinematicNode.get(), gCineMeshes);
    scene::ISceneNode *dummy = cinematicNode->getSceneNodeFromUID("scene_master_dummy-node").get();
    if (!dummy)
        dummy = cinematicNode->getSceneNodeFromUID("master_cutscene_dummy-node").get();
    if (dummy) {
        for (int i = 0; (unsigned int)i < gCineMeshes.size(); ++i) {
            CineMeshMapping &mesh = gCineMeshes[i];
            if (mesh.source.get()) {
                mesh.parent->addChild(mesh.source);
                mesh.source->setVisible(true);
                RecursivelyCopyTransformations(mesh.source.get(), cinematicNode.get(), mesh.target, mesh.unknown_04, true);
            }
        }
        gCinePos = dummy->getPosition();
    }

    if (!cinematicRoot) {
        cinematicRoot = new (SCRIPT_MANAGER_FILE, 3152, 1) scene::CEmptySceneNode(0);
        World::sWorld.GetObjectRoot()->addChild(cinematicRoot);
    }
    cinematicObject = GameObjectManager::sGom.GetGameObjectByName(objectName, false);
    scene::ISceneNode *marker = gCineScenePositionMarker = cinematicNode->getSceneNodeFromUID("marker_scene_position-node").get();
    if (marker) {
        cinematicRoot->setPosition(marker->getPosition());
        cinematicRoot->setRotation(marker->getRotation());
        gCinePos = marker->getPosition();
        cinematicRoot->addChild(cinematicNode);
        World::sWorld.GetObjectRoot()->addChild(marker);
        cinematicNode->updateAbsolutePosition(false);
    } else {
        cinematicNode->setPosition(cinematicObject->getPosition());
        cinematicNode->setRotation(cinematicObject->getRotation());
        cinematicNode->updateAbsolutePosition(false);
        World::sWorld.GetObjectRoot()->addChild(cinematicNode);
    }

    GameString scripts(filename);
    scripts.append(".cinematicScripts.gmap");
    loadCinematicScript(scripts.c_str());

    scene::ISceneNodeAnimator *animator = (*cinematicNode->getAnimators().begin()).get();
    animator->getTimelineController()->setLoop(false);
    cinematicController = animator->getTimelineController().get();
    cinematicController->setEndCallback(endCinematicCallback, this);

    scene::ISceneNode *camera = cinematicNode->getSceneNodeFromType(scene::ESNT_CAMERA).get();
    if (!camera)
        camera = cinematicNode->getSceneNodeFromType(scene::ESNT_COLLADA_CAMERA).get();
    if (camera) {
        CameraManager::getInstance()->setCinematicCameraNode(reinterpret_cast<scene::ICameraSceneNode *>(camera));
        CameraManager::getInstance()->enterMode(CameraManager::MODE_CINEMATIC, 0, 0, 0);
        GetDevice()->unknown_18->slot_58(1.0f, 0);
    }
    Vehicle *vehicle = player->getVehicle();
    if (vehicle)
        vehicle->slot_11c();
    RandomEncounterManager::getInstance()->Stop(true);
    setCanSkipDialog(false);
    cinematicScriptIndex = 0;
    unknown_5a8 = true;
    if (!StateMachine::s_isInMainMenu)
        setState(STATE_1);
    WaitForStreaming(true);
    cinematicController->setSpeed(0);
    waitForStreaming = true;
    core::vector3d<float> position = camera->getAbsolutePosition(); // unused in retail too
    if (MenuMgr::getInstance()->getInGameTextLayout())
        MenuMgr::getInstance()->getInGameTextLayout()->clearAllText();
    cinematicController->setCurrentTime(cinematicController->getStartTime());
}
