// FLAGS: -O3 -fno-strict-aliasing -fsigned-char --param large-unit-insns=100 --param inline-unit-growth=32
// Start of a cinematic.
// Not matching: 4128 bytes as in retail, 35 words differ, with the same calls and the same stack frame.
// What differs (retail addresses):
//   559e28-559e5c, 55a6ec-55a738  search for ".bdae"   the registers of the size and of the text are exchanged (r8, sl),
//                                                      and the branch after memcmp is bne instead of beq
//   end of the cold blocks                             one release of a string stands before that of the sound name
//                                                      instead of last; all these blocks have the frequency 0
// SCRIPT_MANAGER_LATE_HELPERS marks DayTime::Get() and char_traits::compare() as used. For Get() this stands for its other
// callers in retail's unit, cleanCinematic() and cleanCinematicNode(). GCC then expands Get() after branch prediction,
// which lowers the frequency of the guard in the light loop. That gave the size, the registers and the spill slots of
// that loop. The reason for compare() is not known.
// The two inlining limits are fitted: every growth from 28 to 36 gives the same code. The instances of _M_grab() and operator=
// are needed for the calls of retail.
// Round 9, six attempts: 15 forms of the call and the light loop; the matching neighbours from ScriptManager.cpp,
// ScriptManagerLoading.cpp and ScriptManagerDress.cpp in front (no effect); "used" on Get() (35 words); explicit instances
// and the original libstdc++ string, which leaves the same registers and the same cold block; 24 forms of the calls and of
// the test of the database; 42 forms of find(). In the dump of the register allocator, the end of the search
// loop is coloured just before the text and so takes r8. In retail the text must come first.
// An && instead of the nested test in find() gives beq, but exchanges the operands of the loop compare.
// Round 10, four attempts: "extern template class basic_string" with forms of find() and compare() (3960 to 4120 bytes);
// the same with growth limits from 34 to 64 (3960 to 4424); find() marked as used in 48 settings (4128 to 4300, at best
// 565 words); 39 sets of explicit instances of the string members (35 or 36 words, or other sizes). In the loop's region
// the end of the search weighs 8390 and the text nothing, so the end is coloured first and takes r8.
// Round 8 and before: 91 forms of find(), 12 of the call, 45 sets of explicit instances.
// Round 13, in a merged file of the unit with the original libstdc++ headers and -finline-limit=300 -fno-unit-at-a-time
// (no fitted limit): 4144 bytes. The registers of the search for ".bdae" are then right, but player stays in fp instead of
// sp+16, and one release of a string still lies too early. Three attempts, 47 forms of the body and explicit instances.
// Round 16, six attempts for the search: with "used" on char_traits::length() and a plain compare() this file has the block
// frequencies and nearly the code of the merged file (4144 bytes), so the late expansion of length() in find() is what
// gives the registers of the search there; the player then stays in fp and the function is 16 bytes too long. find()
// expanded late, alone or together with these, is no better. Three attempts for the cold blocks: if (isValid()) with the
// error message in the else branch gives retail's order of the three releases, but merges the two ends (4072 bytes).
// Round 17, three attempts: an allocator with constructors or a destructor of its own, which _M_dispose() receives as in the
// library, moves the release of the sound name behind the two others (4132 bytes); retail has it before them. This with
// 10 forms of the error path and 10 sets of explicit instances with three limits does not give retail's order.
// Round 26 (w13), five attempts for the search (29, 37, 31, 27 and 22 forms) and one for the cold blocks (24 forms), none
// adopted. Same code: the text held as void *, the order of the locals, continue, a while loop, and the length read through
// the header. A late length() and a late compare() together with && in find() give retail's register for the text (r8),
// but 4,144 bytes, because player then takes fp, which retail gives to a value of the light loop. What matters there is the
// branch for an empty searched text. If that form reads Player::s_player again for hideLevelObjectForCinematic() or for
// the flags, and DayTime::Get() is not late, it has 4,128 bytes, the player on the stack and the release of a string last
// as in retail, but 259 words differ: retail does not read the player again, and the light loop needs the late Get().
// Open: what makes player weigh less than that value of the light loop.
// Round 27 (w13), three attempts (34, 41 and 40 forms), none adopted, all on the form with the late length() and compare().
// In its dump of the allocator, player has the priority 392. A local for player per block: 4,128 bytes and 227 words at best,
// with a block of its own for hideLevelObjectForCinematic() and the flags, but this reads Player::s_player a second time,
// which retail does not. Same code: copies of the local, the uses of player in helpers, late or not, and eight forms of the
// test of player->vehicle. Keeping the end of the lights in a local moves player to the stack, but retail reads the end
// again in every pass (4,148 bytes). Null tests in front of AddCineLight() and helpers for the light loop leave player in fp.
#define SCRIPT_MANAGER_SHARED_MENUS
#define SCRIPT_MANAGER_LATE_HELPERS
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
