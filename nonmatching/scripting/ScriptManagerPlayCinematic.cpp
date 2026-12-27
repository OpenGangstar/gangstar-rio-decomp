// FLAGS: -O3 -fno-strict-aliasing -fsigned-char --param large-unit-insns=100 --param inline-unit-growth=24
// Start of a cinematic.
// Not matching: 4124 bytes against 4128, with the same calls and the same stack frame. What is left:
// - the string search for ".bdae" holds size and data in the opposite registers and closes its loop with an
//   extra branch, which also moves the spills around the DayTime guard and two stack slots;
// - the cold blocks (the message for a missing file, the marker without a scene, the assertions) have another order.
// The two inlining limits and the explicit destructors leave the same releases as calls as in retail.
// Tried: 22 forms of the search (also with eq() and compare() helpers and with a signed result; an early continue
// gives the registers of retail but 4144 bytes), 24 sets of explicit instances of the library members, other forms of the list loop, of the null tests of the scene and the database,
// and goto, break and else instead of the early return.
#define SCRIPT_MANAGER_SHARED_MENUS
#include "../../src/game/scripting/ScriptManager.h"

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

// The unit has this member out of line as well; that gives the operand order of the comparison in clear().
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
        intrusive_ptr_add_ref(pointer);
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
            if (mesh.source) {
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
