// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
// Construction and destruction of ScriptManager.
// The command list is the retail one; the structure follows gangstar-mv-decomp.
#include "ScriptManager.h"

namespace ScriptCommands {

// Only the creation functions are needed here.
class ActorActivateScriptedBehaviorScript {
public:
    static IScriptCommand *create(Script *script);
};

class ActorAimTarget {
public:
    static IScriptCommand *create(Script *script);
};

class ActorAllowCatchup {
public:
    static IScriptCommand *create(Script *script);
};

class ActorApproachIntersection {
public:
    static IScriptCommand *create(Script *script);
};

class ActorArrestTarget {
public:
    static IScriptCommand *create(Script *script);
};

class ActorAttack {
public:
    static IScriptCommand *create(Script *script);
};

class ActorBumpManeuver {
public:
    static IScriptCommand *create(Script *script);
};

class ActorCanCombatMove {
public:
    static IScriptCommand *create(Script *script);
};

class ActorCanFight {
public:
    static IScriptCommand *create(Script *script);
};

class ActorCanGetOut {
public:
    static IScriptCommand *create(Script *script);
};

class ActorCanUseCoversInCombat {
public:
    static IScriptCommand *create(Script *script);
};

class ActorCanUseVehiclesInCombat {
public:
    static IScriptCommand *create(Script *script);
};

class ActorCombat {
public:
    static IScriptCommand *create(Script *script);
};

class ActorCopStop {
public:
    static IScriptCommand *create(Script *script);
};

class ActorCorrectCrash {
public:
    static IScriptCommand *create(Script *script);
};

class ActorCutoffManeuver {
public:
    static IScriptCommand *create(Script *script);
};

class ActorDie {
public:
    static IScriptCommand *create(Script *script);
};

class ActorDown {
public:
    static IScriptCommand *create(Script *script);
};

class ActorDrive {
public:
    static IScriptCommand *create(Script *script);
};

class ActorDriveBad {
public:
    static IScriptCommand *create(Script *script);
};

class ActorDriveRecklessly {
public:
    static IScriptCommand *create(Script *script);
};

class ActorDriveTo {
public:
    static IScriptCommand *create(Script *script);
};

class ActorDriveWell {
public:
    static IScriptCommand *create(Script *script);
};

class ActorEquipMeleeWeapon {
public:
    static IScriptCommand *create(Script *script);
};

class ActorEquipWeapon {
public:
    static IScriptCommand *create(Script *script);
};

class ActorExitClimb {
public:
    static IScriptCommand *create(Script *script);
};

class ActorFaceTarget {
public:
    static IScriptCommand *create(Script *script);
};

class ActorFlee {
public:
    static IScriptCommand *create(Script *script);
};

class ActorFollow {
public:
    static IScriptCommand *create(Script *script);
};

class ActorFollowPath {
public:
    static IScriptCommand *create(Script *script);
};

class ActorFollowTarget {
public:
    static IScriptCommand *create(Script *script);
};

class ActorGetIn {
public:
    static IScriptCommand *create(Script *script);
};

class ActorGetInCover {
public:
    static IScriptCommand *create(Script *script);
};

class ActorGetOut {
public:
    static IScriptCommand *create(Script *script);
};

class ActorGuard {
public:
    static IScriptCommand *create(Script *script);
};

class ActorInteractWithVehicle {
public:
    static IScriptCommand *create(Script *script);
};

class ActorLeaveCover {
public:
    static IScriptCommand *create(Script *script);
};

class ActorLowerWeapon {
public:
    static IScriptCommand *create(Script *script);
};

class ActorMeleeAttack {
public:
    static IScriptCommand *create(Script *script);
};

class ActorMeleeHit {
public:
    static IScriptCommand *create(Script *script);
};

class ActorMeleeKick {
public:
    static IScriptCommand *create(Script *script);
};

class ActorMeleeReset {
public:
    static IScriptCommand *create(Script *script);
};

class ActorMove {
public:
    static IScriptCommand *create(Script *script);
};

class ActorMoveCovered {
public:
    static IScriptCommand *create(Script *script);
};

class ActorOvertakeManeuver {
public:
    static IScriptCommand *create(Script *script);
};

class ActorPitManeuver {
public:
    static IScriptCommand *create(Script *script);
};

class ActorRaiseWeapon {
public:
    static IScriptCommand *create(Script *script);
};

class ActorRelinquishToken {
public:
    static IScriptCommand *create(Script *script);
};

class ActorReload {
public:
    static IScriptCommand *create(Script *script);
};

class ActorReloadWeapon {
public:
    static IScriptCommand *create(Script *script);
};

class ActorRequestToken {
public:
    static IScriptCommand *create(Script *script);
};

class ActorRun {
public:
    static IScriptCommand *create(Script *script);
};

class ActorRunTo {
public:
    static IScriptCommand *create(Script *script);
};

class ActorSail {
public:
    static IScriptCommand *create(Script *script);
};

class ActorSearchForWanted {
public:
    static IScriptCommand *create(Script *script);
};

class ActorSetAnim {
public:
    static IScriptCommand *create(Script *script);
};

class ActorSetAnim2 {
public:
    static IScriptCommand *create(Script *script);
};

class ActorSetBusted {
public:
    static IScriptCommand *create(Script *script);
};

class ActorSetDetectionRadius {
public:
    static IScriptCommand *create(Script *script);
};

class ActorSetFaction {
public:
    static IScriptCommand *create(Script *script);
};

class ActorSetGuard {
public:
    static IScriptCommand *create(Script *script);
};

class ActorSetHijackable {
public:
    static IScriptCommand *create(Script *script);
};

class ActorSetInTurret {
public:
    static IScriptCommand *create(Script *script);
};

class ActorSetMinimumRange {
public:
    static IScriptCommand *create(Script *script);
};

class ActorSetMood {
public:
    static IScriptCommand *create(Script *script);
};

class ActorSetMoveAnimation {
public:
    static IScriptCommand *create(Script *script);
};

class ActorSetPath {
public:
    static IScriptCommand *create(Script *script);
};

class ActorSetPathDestination {
public:
    static IScriptCommand *create(Script *script);
};

class ActorSetScriptedBehavior {
public:
    static IScriptCommand *create(Script *script);
};

class ActorSetThrowable {
public:
    static IScriptCommand *create(Script *script);
};

class ActorSetWeapon {
public:
    static IScriptCommand *create(Script *script);
};

class ActorShoot {
public:
    static IScriptCommand *create(Script *script);
};

class ActorShutdown {
public:
    static IScriptCommand *create(Script *script);
};

class ActorSneakFrom {
public:
    static IScriptCommand *create(Script *script);
};

class ActorSpyTarget {
public:
    static IScriptCommand *create(Script *script);
};

class ActorStartClimb {
public:
    static IScriptCommand *create(Script *script);
};

class ActorStartDriving {
public:
    static IScriptCommand *create(Script *script);
};

class ActorStartHurdle {
public:
    static IScriptCommand *create(Script *script);
};

class ActorStayWithin {
public:
    static IScriptCommand *create(Script *script);
};

class ActorSteerTowardDeepWater {
public:
    static IScriptCommand *create(Script *script);
};

class ActorStop {
public:
    static IScriptCommand *create(Script *script);
};

class ActorStopDriving {
public:
    static IScriptCommand *create(Script *script);
};

class ActorStopForObject {
public:
    static IScriptCommand *create(Script *script);
};

class ActorStopShooting {
public:
    static IScriptCommand *create(Script *script);
};

class ActorStunned {
public:
    static IScriptCommand *create(Script *script);
};

class ActorTakeCover {
public:
    static IScriptCommand *create(Script *script);
};

class ActorTurnToward {
public:
    static IScriptCommand *create(Script *script);
};

class ActorUnequipWeapon {
public:
    static IScriptCommand *create(Script *script);
};

class ActorUpdateHurdle {
public:
    static IScriptCommand *create(Script *script);
};

class ActorWaitAndSet {
public:
    static IScriptCommand *create(Script *script);
};

class ActorWaitCurrentAnimAndSet {
public:
    static IScriptCommand *create(Script *script);
};

class ActorWaitGetIn {
public:
    static IScriptCommand *create(Script *script);
};

class ActorWaitGetOut {
public:
    static IScriptCommand *create(Script *script);
};

class ActorWaitStop {
public:
    static IScriptCommand *create(Script *script);
};

class ActorWalk {
public:
    static IScriptCommand *create(Script *script);
};

class ActorWalkTo {
public:
    static IScriptCommand *create(Script *script);
};

class BehaviorDebug {
public:
    static IScriptCommand *create(Script *script);
};

class BehaviorMonitorAnimationForExit {
public:
    static IScriptCommand *create(Script *script);
};

class BehaviorUpdateTriggers {
public:
    static IScriptCommand *create(Script *script);
};

class Ber {
public:
    static IScriptCommand *create(Script *script);
};

class CamDefault {
public:
    static IScriptCommand *create(Script *script);
};

class CamSet {
public:
    static IScriptCommand *create(Script *script);
};

class CamToggleSniperScope {
public:
    static IScriptCommand *create(Script *script);
};

class CineEnd {
public:
    static IScriptCommand *create(Script *script);
};

class CineExplosion {
public:
    static IScriptCommand *create(Script *script);
};

class CineFadeIn {
public:
    static IScriptCommand *create(Script *script);
};

class CineFadeOut {
public:
    static IScriptCommand *create(Script *script);
};

class CinePlay {
public:
    static IScriptCommand *create(Script *script);
};

class CineStart {
public:
    static IScriptCommand *create(Script *script);
};

class CineStop {
public:
    static IScriptCommand *create(Script *script);
};

class ControlsSetLock {
public:
    static IScriptCommand *create(Script *script);
};

class Dialog {
public:
    static IScriptCommand *create(Script *script);
};

class FactionStatus {
public:
    static IScriptCommand *create(Script *script);
};

class GameSave {
public:
    static IScriptCommand *create(Script *script);
};

class GhettoBlasterLockTune {
public:
    static IScriptCommand *create(Script *script);
};

class GhettoBlasterUnlockTune {
public:
    static IScriptCommand *create(Script *script);
};

class HudHighlight {
public:
    static IScriptCommand *create(Script *script);
};

class IngameTextSet {
public:
    static IScriptCommand *create(Script *script);
};

class IngameTextSetVar {
public:
    static IScriptCommand *create(Script *script);
};

class ItemPlace {
public:
    static IScriptCommand *create(Script *script);
};

class ItemRemoveAll {
public:
    static IScriptCommand *create(Script *script);
};

class MissionChapterEndAchievement {
public:
    static IScriptCommand *create(Script *script);
};

class MissionObjective {
public:
    static IScriptCommand *create(Script *script);
};

class MissionReward {
public:
    static IScriptCommand *create(Script *script);
};

class MissionStart {
public:
    static IScriptCommand *create(Script *script);
};

class MissionStop {
public:
    static IScriptCommand *create(Script *script);
};

class MissionStoreID {
public:
    static IScriptCommand *create(Script *script);
};

class ObjectAlias {
public:
    static IScriptCommand *create(Script *script);
};

class ObjectApplyDamage {
public:
    static IScriptCommand *create(Script *script);
};

class ObjectAssign {
public:
    static IScriptCommand *create(Script *script);
};

class ObjectCatchUp {
public:
    static IScriptCommand *create(Script *script);
};

class ObjectDisable {
public:
    static IScriptCommand *create(Script *script);
};

class ObjectDisableCollisions {
public:
    static IScriptCommand *create(Script *script);
};

class ObjectEnable {
public:
    static IScriptCommand *create(Script *script);
};

class ObjectEnableCollisions {
public:
    static IScriptCommand *create(Script *script);
};

class ObjectFindClosestByName {
public:
    static IScriptCommand *create(Script *script);
};

class ObjectFindClosestCheckpoint {
public:
    static IScriptCommand *create(Script *script);
};

class ObjectFindRandom {
public:
    static IScriptCommand *create(Script *script);
};

class ObjectGiveHealth {
public:
    static IScriptCommand *create(Script *script);
};

class ObjectHighlight {
public:
    static IScriptCommand *create(Script *script);
};

class ObjectMoveTo {
public:
    static IScriptCommand *create(Script *script);
};

class ObjectPlayParticleFX {
public:
    static IScriptCommand *create(Script *script);
};

class ObjectPlayProjectileExplosionSound {
public:
    static IScriptCommand *create(Script *script);
};

class ObjectPlaySFX {
public:
    static IScriptCommand *create(Script *script);
};

class ObjectPlaySFXWithWeaponCondition {
public:
    static IScriptCommand *create(Script *script);
};

class ObjectPlayVFX {
public:
    static IScriptCommand *create(Script *script);
};

class ObjectRelease {
public:
    static IScriptCommand *create(Script *script);
};

class ObjectReleaseWhenDead {
public:
    static IScriptCommand *create(Script *script);
};

class ObjectRemoveAlias {
public:
    static IScriptCommand *create(Script *script);
};

class ObjectSetBehavior {
public:
    static IScriptCommand *create(Script *script);
};

class ObjectSetImmobilized {
public:
    static IScriptCommand *create(Script *script);
};

class ObjectSetIndestructible {
public:
    static IScriptCommand *create(Script *script);
};

class ObjectSetInteraction {
public:
    static IScriptCommand *create(Script *script);
};

class ObjectSetNearestWaterEdgeDestination {
public:
    static IScriptCommand *create(Script *script);
};

class ObjectSetPath {
public:
    static IScriptCommand *create(Script *script);
};

class ObjectSetProperty {
public:
    static IScriptCommand *create(Script *script);
};

class ObjectSetRandomDestination {
public:
    static IScriptCommand *create(Script *script);
};

class ObjectSetTargetable {
public:
    static IScriptCommand *create(Script *script);
};

class ObjectSetVisible {
public:
    static IScriptCommand *create(Script *script);
};

class ObjectSpawnFromList {
public:
    static IScriptCommand *create(Script *script);
};

class ObjectStop {
public:
    static IScriptCommand *create(Script *script);
};

class ObjectToEscape {
public:
    static IScriptCommand *create(Script *script);
};

class ObjectToProtect {
public:
    static IScriptCommand *create(Script *script);
};

class ObjectUse {
public:
    static IScriptCommand *create(Script *script);
};

class PlayerBuy {
public:
    static IScriptCommand *create(Script *script);
};

class PlayerEquip {
public:
    static IScriptCommand *create(Script *script);
};

class PlayerGiveCash {
public:
    static IScriptCommand *create(Script *script);
};

class PlayerLock {
public:
    static IScriptCommand *create(Script *script);
};

class PlayerRecordFakePosition {
public:
    static IScriptCommand *create(Script *script);
};

class PlayerRestorePosition {
public:
    static IScriptCommand *create(Script *script);
};

class PlayerSetInInputs {
public:
    static IScriptCommand *create(Script *script);
};

class PlayerSetLevel {
public:
    static IScriptCommand *create(Script *script);
};

class PlayerSetName {
public:
    static IScriptCommand *create(Script *script);
};

class PlayerSetUnlimitedAmmo {
public:
    static IScriptCommand *create(Script *script);
};

class PlayerStorePosition {
public:
    static IScriptCommand *create(Script *script);
};

class PlayerSwitch {
public:
    static IScriptCommand *create(Script *script);
};

class PlayerUnbuy {
public:
    static IScriptCommand *create(Script *script);
};

class PlayerUnequip {
public:
    static IScriptCommand *create(Script *script);
};

class PlayerUnlock {
public:
    static IScriptCommand *create(Script *script);
};

class PlayerWaitForTargetInSniperSight {
public:
    static IScriptCommand *create(Script *script);
};

class PropAttach {
public:
    static IScriptCommand *create(Script *script);
};

class PropShoot {
public:
    static IScriptCommand *create(Script *script);
};

class PropStopShoot {
public:
    static IScriptCommand *create(Script *script);
};

class PropThrow {
public:
    static IScriptCommand *create(Script *script);
};

class RaceAddRival {
public:
    static IScriptCommand *create(Script *script);
};

class RaceStart {
public:
    static IScriptCommand *create(Script *script);
};

class RaceWaitEnded {
public:
    static IScriptCommand *create(Script *script);
};

class ScriptAssign {
public:
    static IScriptCommand *create(Script *script);
};

class ScriptLock {
public:
    static IScriptCommand *create(Script *script);
};

class ScriptPlay {
public:
    static IScriptCommand *create(Script *script);
};

class ScriptPlayRandom {
public:
    static IScriptCommand *create(Script *script);
};

class ScriptRewindStop {
public:
    static IScriptCommand *create(Script *script);
};

class ScriptUnlock {
public:
    static IScriptCommand *create(Script *script);
};

class ScriptUnlockIfVar {
public:
    static IScriptCommand *create(Script *script);
};

class StoryDropWanted {
public:
    static IScriptCommand *create(Script *script);
};

class StoryEnableWantedForActors {
public:
    static IScriptCommand *create(Script *script);
};

class StoryFail {
public:
    static IScriptCommand *create(Script *script);
};

class StoryLockWantedLevel {
public:
    static IScriptCommand *create(Script *script);
};

class StoryRaiseWanted {
public:
    static IScriptCommand *create(Script *script);
};

class StoryRemAllFail {
public:
    static IScriptCommand *create(Script *script);
};

class StorySetWanted {
public:
    static IScriptCommand *create(Script *script);
};

class StorySetWantedLevelRange {
public:
    static IScriptCommand *create(Script *script);
};

class StoryTimer {
public:
    static IScriptCommand *create(Script *script);
};

class StoryWait {
public:
    static IScriptCommand *create(Script *script);
};

class StoryWaitBeaten {
public:
    static IScriptCommand *create(Script *script);
};

class StoryWaitCheckpoint {
public:
    static IScriptCommand *create(Script *script);
};

class StoryWaitCheckpointVehicle {
public:
    static IScriptCommand *create(Script *script);
};

class StoryWaitCondition {
public:
    static IScriptCommand *create(Script *script);
};

class StoryWaitDetected {
public:
    static IScriptCommand *create(Script *script);
};

class StoryWaitEscape {
public:
    static IScriptCommand *create(Script *script);
};

class StoryWaitKilled {
public:
    static IScriptCommand *create(Script *script);
};

class StoryWaitLevel {
public:
    static IScriptCommand *create(Script *script);
};

class StoryWaitObjectRelease {
public:
    static IScriptCommand *create(Script *script);
};

class StoryWaitPhoto {
public:
    static IScriptCommand *create(Script *script);
};

class StoryWaitScript {
public:
    static IScriptCommand *create(Script *script);
};

class StoryWaitStolen {
public:
    static IScriptCommand *create(Script *script);
};

class StoryWaitWantedLevel {
public:
    static IScriptCommand *create(Script *script);
};

class SystemActivateHud {
public:
    static IScriptCommand *create(Script *script);
};

class SystemActivateSpawn {
public:
    static IScriptCommand *create(Script *script);
};

class SystemActivateStreaming {
public:
    static IScriptCommand *create(Script *script);
};

class SystemCloseMenu {
public:
    static IScriptCommand *create(Script *script);
};

class SystemCloseShop {
public:
    static IScriptCommand *create(Script *script);
};

class SystemDebug {
public:
    static IScriptCommand *create(Script *script);
};

class SystemOpenMenu {
public:
    static IScriptCommand *create(Script *script);
};

class SystemOpenShop {
public:
    static IScriptCommand *create(Script *script);
};

class SystemPlayMusic {
public:
    static IScriptCommand *create(Script *script);
};

class SystemPlaySfx {
public:
    static IScriptCommand *create(Script *script);
};

class SystemPreventSpawnInFrontOfVehicle {
public:
    static IScriptCommand *create(Script *script);
};

class SystemPushMenu {
public:
    static IScriptCommand *create(Script *script);
};

class SystemRandom {
public:
    static IScriptCommand *create(Script *script);
};

class SystemRepeatRandom {
public:
    static IScriptCommand *create(Script *script);
};

class SystemSetLightZone {
public:
    static IScriptCommand *create(Script *script);
};

class SystemSkipCurrentMission {
public:
    static IScriptCommand *create(Script *script);
};

class SystemSpawnEnable {
public:
    static IScriptCommand *create(Script *script);
};

class SystemStopMusic {
public:
    static IScriptCommand *create(Script *script);
};

class SystemStopSfx {
public:
    static IScriptCommand *create(Script *script);
};

class SystemSwitchLocation {
public:
    static IScriptCommand *create(Script *script);
};

class SystemWaitForStreaming {
public:
    static IScriptCommand *create(Script *script);
};

class TimeSet {
public:
    static IScriptCommand *create(Script *script);
};

class TimeSleep {
public:
    static IScriptCommand *create(Script *script);
};

class TimeStop {
public:
    static IScriptCommand *create(Script *script);
};

class TimeWait {
public:
    static IScriptCommand *create(Script *script);
};

class TrainDisableAll {
public:
    static IScriptCommand *create(Script *script);
};

class TrainEnableAll {
public:
    static IScriptCommand *create(Script *script);
};

class TrainSetPosition {
public:
    static IScriptCommand *create(Script *script);
};

class TrainSetSpeed {
public:
    static IScriptCommand *create(Script *script);
};

class TutorialHide {
public:
    static IScriptCommand *create(Script *script);
};

class TutorialPop {
public:
    static IScriptCommand *create(Script *script);
};

class TutorialShow {
public:
    static IScriptCommand *create(Script *script);
};

class VarInc {
public:
    static IScriptCommand *create(Script *script);
};

class VarSet {
public:
    static IScriptCommand *create(Script *script);
};

class VarWait {
public:
    static IScriptCommand *create(Script *script);
};

class VehicleBounce {
public:
    static IScriptCommand *create(Script *script);
};

class VehicleChasePlayer {
public:
    static IScriptCommand *create(Script *script);
};

class VehicleDestroy {
public:
    static IScriptCommand *create(Script *script);
};

class VehicleEnableRadio {
public:
    static IScriptCommand *create(Script *script);
};

class VehicleLockDoors {
public:
    static IScriptCommand *create(Script *script);
};

class VehicleSetLock {
public:
    static IScriptCommand *create(Script *script);
};

class VehicleSetSpeed {
public:
    static IScriptCommand *create(Script *script);
};

class VehicleUnlockDoors {
public:
    static IScriptCommand *create(Script *script);
};

class WaitForPlayerLanding {
public:
    static IScriptCommand *create(Script *script);
};

}

ScriptManager::ScriptManager()
    : savedObjective(-1), unknown_08(0), state(NO_CINEMATIC), blockingCommandSkips(0), paused(false),
      cutsceneSkipped(false), unknown_22(true), unknown_28(0), unknown_2c(0), storyScriptCount(0), storyScripts(0),
      unknown_48c(0), dialogSounds(0), dialogSoundCount(0), dialogSoundIDs(0), currentDialog(0),
      dialogSkippable(true), saveOnScriptEnd(0), props(0), chapterStartupCount(8), chapterStartupIDs(0),
      waitForStreaming(false), cinematicSound(""), cinematicHasSound(false), cinematicSoundPlaying(false),
      cinematicEnded(false), unknown_577(false), interruptConditionListCount(0), interruptConditions(0),
      interruptConditionCounts(0), skipVarWait(false), unknown_5a8(false), variableString(0),
      variableStringIndex(-1), unknown_824(-1), unknown_828(false)
{
    memset(scripts, 0, sizeof(scripts));
    memset(scriptCapacities, 0, sizeof(scriptCapacities));
    memset(scriptCounts, 0, sizeof(scriptCounts));
    memset(commandCreators, 0, sizeof(commandCreators));
    memset(unknown_5ac, 0, sizeof(unknown_5ac));

    registerCommandCreator(1, ScriptCommands::ActorAllowCatchup::create);
    registerCommandCreator(8, ScriptCommands::ActorApproachIntersection::create);
    registerCommandCreator(0, ScriptCommands::ActorAttack::create);
    registerCommandCreator(9, ScriptCommands::ActorCorrectCrash::create);
    registerCommandCreator(2, ScriptCommands::ActorDie::create);
    registerCommandCreator(3, ScriptCommands::ActorDriveBad::create);
    registerCommandCreator(4, ScriptCommands::ActorDriveTo::create);
    registerCommandCreator(5, ScriptCommands::ActorDriveRecklessly::create);
    registerCommandCreator(6, ScriptCommands::ActorDriveWell::create);
    registerCommandCreator(7, ScriptCommands::ActorFlee::create);
    registerCommandCreator(16, ScriptCommands::ActorFollow::create);
    registerCommandCreator(17, ScriptCommands::ActorFollowPath::create);
    registerCommandCreator(18, ScriptCommands::ActorFollowTarget::create);
    registerCommandCreator(19, ScriptCommands::ActorMove::create);
    registerCommandCreator(11, ScriptCommands::ActorOvertakeManeuver::create);
    registerCommandCreator(12, ScriptCommands::ActorPitManeuver::create);
    registerCommandCreator(13, ScriptCommands::ActorCutoffManeuver::create);
    registerCommandCreator(14, ScriptCommands::ActorBumpManeuver::create);
    registerCommandCreator(15, ScriptCommands::ActorCopStop::create);
    registerCommandCreator(20, ScriptCommands::ActorStartHurdle::create);
    registerCommandCreator(21, ScriptCommands::ActorUpdateHurdle::create);
    registerCommandCreator(22, ScriptCommands::ActorStartClimb::create);
    registerCommandCreator(23, ScriptCommands::ActorExitClimb::create);
    registerCommandCreator(24, ScriptCommands::ActorDrive::create);
    registerCommandCreator(25, ScriptCommands::ActorStartDriving::create);
    registerCommandCreator(26, ScriptCommands::ActorStopDriving::create);
    registerCommandCreator(27, ScriptCommands::ActorSetHijackable::create);
    registerCommandCreator(28, ScriptCommands::ActorSetThrowable::create);
    registerCommandCreator(29, ScriptCommands::ActorGetIn::create);
    registerCommandCreator(30, ScriptCommands::ActorGetOut::create);
    registerCommandCreator(31, ScriptCommands::ActorRunTo::create);
    registerCommandCreator(32, ScriptCommands::ActorSail::create);
    registerCommandCreator(33, ScriptCommands::ActorSetAnim::create);
    registerCommandCreator(34, ScriptCommands::ActorSetAnim2::create);
    registerCommandCreator(35, ScriptCommands::ActorSetMood::create);
    registerCommandCreator(36, ScriptCommands::ActorSetWeapon::create);
    registerCommandCreator(37, ScriptCommands::ActorShutdown::create);
    registerCommandCreator(38, ScriptCommands::ActorSpyTarget::create);
    registerCommandCreator(39, ScriptCommands::ActorStayWithin::create);
    registerCommandCreator(40, ScriptCommands::ActorSteerTowardDeepWater::create);
    registerCommandCreator(10, ScriptCommands::ActorStopForObject::create);
    registerCommandCreator(46, ScriptCommands::ActorArrestTarget::create);
    registerCommandCreator(47, ScriptCommands::ActorSetBusted::create);
    registerCommandCreator(42, ScriptCommands::ActorInteractWithVehicle::create);
    registerCommandCreator(43, ScriptCommands::ActorWaitAndSet::create);
    registerCommandCreator(44, ScriptCommands::ActorWaitCurrentAnimAndSet::create);
    registerCommandCreator(45, ScriptCommands::ActorWalkTo::create);
    registerCommandCreator(48, ScriptCommands::ActorDown::create);
    registerCommandCreator(49, ScriptCommands::ActorStunned::create);
    registerCommandCreator(50, ScriptCommands::ActorRaiseWeapon::create);
    registerCommandCreator(51, ScriptCommands::ActorLowerWeapon::create);
    registerCommandCreator(66, ScriptCommands::ActorMeleeReset::create);
    registerCommandCreator(67, ScriptCommands::ActorMeleeHit::create);
    registerCommandCreator(68, ScriptCommands::ActorMeleeKick::create);
    registerCommandCreator(69, ScriptCommands::ActorMeleeAttack::create);
    registerCommandCreator(52, ScriptCommands::ActorShoot::create);
    registerCommandCreator(53, ScriptCommands::ActorStopShooting::create);
    registerCommandCreator(54, ScriptCommands::ActorReload::create);
    registerCommandCreator(55, ScriptCommands::ActorReloadWeapon::create);
    registerCommandCreator(56, ScriptCommands::ActorEquipWeapon::create);
    registerCommandCreator(57, ScriptCommands::ActorEquipMeleeWeapon::create);
    registerCommandCreator(58, ScriptCommands::ActorUnequipWeapon::create);
    registerCommandCreator(59, ScriptCommands::ActorCombat::create);
    registerCommandCreator(60, ScriptCommands::ActorRun::create);
    registerCommandCreator(61, ScriptCommands::ActorWalk::create);
    registerCommandCreator(62, ScriptCommands::ActorStop::create);
    registerCommandCreator(63, ScriptCommands::ActorMoveCovered::create);
    registerCommandCreator(64, ScriptCommands::ActorFaceTarget::create);
    registerCommandCreator(65, ScriptCommands::ActorAimTarget::create);
    registerCommandCreator(70, ScriptCommands::ActorSearchForWanted::create);
    registerCommandCreator(71, ScriptCommands::ActorGuard::create);
    registerCommandCreator(72, ScriptCommands::ActorWaitGetIn::create);
    registerCommandCreator(73, ScriptCommands::ActorWaitGetOut::create);
    registerCommandCreator(74, ScriptCommands::ActorWaitStop::create);
    registerCommandCreator(75, ScriptCommands::ActorTakeCover::create);
    registerCommandCreator(76, ScriptCommands::ActorLeaveCover::create);
    registerCommandCreator(77, ScriptCommands::ActorSneakFrom::create);
    registerCommandCreator(78, ScriptCommands::ActorCanFight::create);
    registerCommandCreator(79, ScriptCommands::ActorCanCombatMove::create);
    registerCommandCreator(80, ScriptCommands::ActorCanUseVehiclesInCombat::create);
    registerCommandCreator(81, ScriptCommands::ActorCanUseCoversInCombat::create);
    registerCommandCreator(82, ScriptCommands::ActorCanGetOut::create);
    registerCommandCreator(83, ScriptCommands::ActorSetScriptedBehavior::create);
    registerCommandCreator(84, ScriptCommands::ActorActivateScriptedBehaviorScript::create);
    registerCommandCreator(85, ScriptCommands::ActorSetPath::create);
    registerCommandCreator(86, ScriptCommands::ActorSetPathDestination::create);
    registerCommandCreator(87, ScriptCommands::ActorSetGuard::create);
    registerCommandCreator(88, ScriptCommands::ActorSetDetectionRadius::create);
    registerCommandCreator(89, ScriptCommands::ActorTurnToward::create);
    registerCommandCreator(90, ScriptCommands::ActorSetInTurret::create);
    registerCommandCreator(91, ScriptCommands::ActorRequestToken::create);
    registerCommandCreator(92, ScriptCommands::ActorRelinquishToken::create);
    registerCommandCreator(93, ScriptCommands::ActorSetFaction::create);
    registerCommandCreator(94, ScriptCommands::ActorSetMoveAnimation::create);
    registerCommandCreator(95, ScriptCommands::ActorGetInCover::create);
    registerCommandCreator(96, ScriptCommands::ActorSetMinimumRange::create);
    registerCommandCreator(98, ScriptCommands::VehicleDestroy::create);
    registerCommandCreator(97, ScriptCommands::VehicleEnableRadio::create);
    registerCommandCreator(99, ScriptCommands::VehicleSetSpeed::create);
    registerCommandCreator(100, ScriptCommands::VehicleChasePlayer::create);
    registerCommandCreator(101, ScriptCommands::VehicleSetLock::create);
    registerCommandCreator(102, ScriptCommands::VehicleBounce::create);
    registerCommandCreator(103, ScriptCommands::VehicleLockDoors::create);
    registerCommandCreator(104, ScriptCommands::VehicleUnlockDoors::create);
    registerCommandCreator(105, ScriptCommands::CamDefault::create);
    registerCommandCreator(106, ScriptCommands::CamSet::create);
    registerCommandCreator(107, ScriptCommands::CamToggleSniperScope::create);
    registerCommandCreator(108, ScriptCommands::ControlsSetLock::create);
    registerCommandCreator(109, ScriptCommands::CineStart::create);
    registerCommandCreator(110, ScriptCommands::CineStop::create);
    registerCommandCreator(111, ScriptCommands::CinePlay::create);
    registerCommandCreator(112, ScriptCommands::CineEnd::create);
    registerCommandCreator(113, ScriptCommands::CineFadeIn::create);
    registerCommandCreator(114, ScriptCommands::CineFadeOut::create);
    registerCommandCreator(115, ScriptCommands::CineExplosion::create);
    registerCommandCreator(116, ScriptCommands::Dialog::create);
    registerCommandCreator(117, ScriptCommands::GameSave::create);
    registerCommandCreator(250, ScriptCommands::GhettoBlasterLockTune::create);
    registerCommandCreator(251, ScriptCommands::GhettoBlasterUnlockTune::create);
    registerCommandCreator(118, ScriptCommands::HudHighlight::create);
    registerCommandCreator(119, ScriptCommands::IngameTextSet::create);
    registerCommandCreator(120, ScriptCommands::IngameTextSetVar::create);
    registerCommandCreator(121, ScriptCommands::ItemPlace::create);
    registerCommandCreator(122, ScriptCommands::ItemRemoveAll::create);
    registerCommandCreator(123, ScriptCommands::FactionStatus::create);
    registerCommandCreator(124, ScriptCommands::MissionStart::create);
    registerCommandCreator(125, ScriptCommands::MissionStop::create);
    registerCommandCreator(126, ScriptCommands::MissionReward::create);
    registerCommandCreator(127, ScriptCommands::MissionObjective::create);
    registerCommandCreator(128, ScriptCommands::MissionChapterEndAchievement::create);
    registerCommandCreator(129, ScriptCommands::MissionStoreID::create);
    registerCommandCreator(130, ScriptCommands::ObjectAlias::create);
    registerCommandCreator(131, ScriptCommands::ObjectCatchUp::create);
    registerCommandCreator(132, ScriptCommands::ObjectDisable::create);
    registerCommandCreator(133, ScriptCommands::ObjectEnable::create);
    registerCommandCreator(134, ScriptCommands::ObjectSetTargetable::create);
    registerCommandCreator(135, ScriptCommands::ObjectSetIndestructible::create);
    registerCommandCreator(136, ScriptCommands::ObjectFindClosestByName::create);
    registerCommandCreator(137, ScriptCommands::ObjectFindClosestCheckpoint::create);
    registerCommandCreator(138, ScriptCommands::ObjectRemoveAlias::create);
    registerCommandCreator(139, ScriptCommands::ObjectFindRandom::create);
    registerCommandCreator(140, ScriptCommands::ObjectMoveTo::create);
    registerCommandCreator(141, ScriptCommands::ObjectRelease::create);
    registerCommandCreator(142, ScriptCommands::ObjectReleaseWhenDead::create);
    registerCommandCreator(143, ScriptCommands::ObjectSetBehavior::create);
    registerCommandCreator(144, ScriptCommands::ObjectSetInteraction::create);
    registerCommandCreator(145, ScriptCommands::ObjectSetProperty::create);
    registerCommandCreator(148, ScriptCommands::ObjectSetRandomDestination::create);
    registerCommandCreator(149, ScriptCommands::ObjectSetNearestWaterEdgeDestination::create);
    registerCommandCreator(146, ScriptCommands::ObjectSpawnFromList::create);
    registerCommandCreator(147, ScriptCommands::ObjectStop::create);
    registerCommandCreator(150, ScriptCommands::ObjectToEscape::create);
    registerCommandCreator(152, ScriptCommands::ObjectToProtect::create);
    registerCommandCreator(153, ScriptCommands::ObjectEnableCollisions::create);
    registerCommandCreator(154, ScriptCommands::ObjectDisableCollisions::create);
    registerCommandCreator(155, ScriptCommands::ObjectApplyDamage::create);
    registerCommandCreator(156, ScriptCommands::ObjectUse::create);
    registerCommandCreator(157, ScriptCommands::ObjectGiveHealth::create);
    registerCommandCreator(158, ScriptCommands::ObjectHighlight::create);
    registerCommandCreator(159, ScriptCommands::ObjectSetPath::create);
    registerCommandCreator(160, ScriptCommands::ObjectPlaySFX::create);
    registerCommandCreator(161, ScriptCommands::ObjectPlaySFXWithWeaponCondition::create);
    registerCommandCreator(162, ScriptCommands::ObjectPlayVFX::create);
    registerCommandCreator(163, ScriptCommands::ObjectPlayParticleFX::create);
    registerCommandCreator(164, ScriptCommands::ObjectPlayProjectileExplosionSound::create);
    registerCommandCreator(165, ScriptCommands::ObjectSetVisible::create);
    registerCommandCreator(166, ScriptCommands::ObjectAssign::create);
    registerCommandCreator(167, ScriptCommands::ObjectSetImmobilized::create);
    registerCommandCreator(168, ScriptCommands::PlayerGiveCash::create);
    registerCommandCreator(169, ScriptCommands::PlayerSetName::create);
    registerCommandCreator(170, ScriptCommands::PlayerSwitch::create);
    registerCommandCreator(171, ScriptCommands::PlayerWaitForTargetInSniperSight::create);
    registerCommandCreator(172, ScriptCommands::PlayerStorePosition::create);
    registerCommandCreator(173, ScriptCommands::PlayerRestorePosition::create);
    registerCommandCreator(174, ScriptCommands::PlayerSetLevel::create);
    registerCommandCreator(175, ScriptCommands::PlayerEquip::create);
    registerCommandCreator(176, ScriptCommands::PlayerUnequip::create);
    registerCommandCreator(179, ScriptCommands::PlayerBuy::create);
    registerCommandCreator(180, ScriptCommands::PlayerUnbuy::create);
    registerCommandCreator(177, ScriptCommands::PlayerUnlock::create);
    registerCommandCreator(178, ScriptCommands::PlayerLock::create);
    registerCommandCreator(182, ScriptCommands::PlayerRecordFakePosition::create);
    registerCommandCreator(183, ScriptCommands::PlayerSetInInputs::create);
    registerCommandCreator(184, ScriptCommands::PlayerSetUnlimitedAmmo::create);
    registerCommandCreator(186, ScriptCommands::PropShoot::create);
    registerCommandCreator(187, ScriptCommands::PropThrow::create);
    registerCommandCreator(188, ScriptCommands::PropStopShoot::create);
    registerCommandCreator(185, ScriptCommands::PropAttach::create);
    registerCommandCreator(244, ScriptCommands::RaceAddRival::create);
    registerCommandCreator(243, ScriptCommands::RaceStart::create);
    registerCommandCreator(245, ScriptCommands::RaceWaitEnded::create);
    registerCommandCreator(189, ScriptCommands::ScriptAssign::create);
    registerCommandCreator(190, ScriptCommands::ScriptLock::create);
    registerCommandCreator(191, ScriptCommands::ScriptPlay::create);
    registerCommandCreator(192, ScriptCommands::ScriptPlayRandom::create);
    registerCommandCreator(193, ScriptCommands::ScriptRewindStop::create);
    registerCommandCreator(194, ScriptCommands::ScriptUnlock::create);
    registerCommandCreator(195, ScriptCommands::ScriptUnlockIfVar::create);
    registerCommandCreator(198, ScriptCommands::StoryEnableWantedForActors::create);
    registerCommandCreator(199, ScriptCommands::StorySetWanted::create);
    registerCommandCreator(200, ScriptCommands::StoryRaiseWanted::create);
    registerCommandCreator(201, ScriptCommands::StoryDropWanted::create);
    registerCommandCreator(218, ScriptCommands::StoryWaitWantedLevel::create);
    registerCommandCreator(219, ScriptCommands::StoryLockWantedLevel::create);
    registerCommandCreator(220, ScriptCommands::StorySetWantedLevelRange::create);
    registerCommandCreator(202, ScriptCommands::StoryRemAllFail::create);
    registerCommandCreator(203, ScriptCommands::StoryTimer::create);
    registerCommandCreator(204, ScriptCommands::StoryWaitEscape::create);
    registerCommandCreator(205, ScriptCommands::StoryWait::create);
    registerCommandCreator(206, ScriptCommands::StoryWaitBeaten::create);
    registerCommandCreator(207, ScriptCommands::StoryWaitCheckpoint::create);
    registerCommandCreator(208, ScriptCommands::StoryWaitDetected::create);
    registerCommandCreator(209, ScriptCommands::StoryWaitCheckpointVehicle::create);
    registerCommandCreator(210, ScriptCommands::StoryWaitCondition::create);
    registerCommandCreator(211, ScriptCommands::StoryWaitKilled::create);
    registerCommandCreator(212, ScriptCommands::StoryWaitLevel::create);
    registerCommandCreator(213, ScriptCommands::StoryWaitObjectRelease::create);
    registerCommandCreator(214, ScriptCommands::WaitForPlayerLanding::create);
    registerCommandCreator(215, ScriptCommands::StoryWaitPhoto::create);
    registerCommandCreator(216, ScriptCommands::StoryWaitScript::create);
    registerCommandCreator(217, ScriptCommands::StoryWaitStolen::create);
    registerCommandCreator(221, ScriptCommands::StoryFail::create);
    registerCommandCreator(222, ScriptCommands::SystemPlayMusic::create);
    registerCommandCreator(233, ScriptCommands::SystemStopMusic::create);
    registerCommandCreator(223, ScriptCommands::SystemPlaySfx::create);
    registerCommandCreator(224, ScriptCommands::SystemPushMenu::create);
    registerCommandCreator(225, ScriptCommands::SystemOpenShop::create);
    registerCommandCreator(226, ScriptCommands::SystemCloseShop::create);
    registerCommandCreator(234, ScriptCommands::SystemStopSfx::create);
    registerCommandCreator(229, ScriptCommands::SystemRandom::create);
    registerCommandCreator(230, ScriptCommands::SystemRepeatRandom::create);
    registerCommandCreator(231, ScriptCommands::SystemSpawnEnable::create);
    registerCommandCreator(232, ScriptCommands::SystemPreventSpawnInFrontOfVehicle::create);
    registerCommandCreator(235, ScriptCommands::SystemSwitchLocation::create);
    registerCommandCreator(236, ScriptCommands::SystemWaitForStreaming::create);
    registerCommandCreator(238, ScriptCommands::SystemDebug::create);
    registerCommandCreator(239, ScriptCommands::SystemSkipCurrentMission::create);
    registerCommandCreator(240, ScriptCommands::SystemActivateStreaming::create);
    registerCommandCreator(237, ScriptCommands::SystemActivateSpawn::create);
    registerCommandCreator(227, ScriptCommands::SystemOpenMenu::create);
    registerCommandCreator(228, ScriptCommands::SystemCloseMenu::create);
    registerCommandCreator(241, ScriptCommands::SystemSetLightZone::create);
    registerCommandCreator(242, ScriptCommands::SystemActivateHud::create);
    registerCommandCreator(246, ScriptCommands::TimeSet::create);
    registerCommandCreator(247, ScriptCommands::TimeStop::create);
    registerCommandCreator(248, ScriptCommands::TimeSleep::create);
    registerCommandCreator(249, ScriptCommands::TimeWait::create);
    registerCommandCreator(252, ScriptCommands::TrainDisableAll::create);
    registerCommandCreator(253, ScriptCommands::TrainEnableAll::create);
    registerCommandCreator(254, ScriptCommands::TrainSetSpeed::create);
    registerCommandCreator(255, ScriptCommands::TrainSetPosition::create);
    registerCommandCreator(256, ScriptCommands::TutorialHide::create);
    registerCommandCreator(257, ScriptCommands::TutorialPop::create);
    registerCommandCreator(258, ScriptCommands::TutorialShow::create);
    registerCommandCreator(259, ScriptCommands::VarInc::create);
    registerCommandCreator(260, ScriptCommands::VarSet::create);
    registerCommandCreator(261, ScriptCommands::VarWait::create);
    registerCommandCreator(262, ScriptCommands::BehaviorDebug::create);
    registerCommandCreator(263, ScriptCommands::BehaviorMonitorAnimationForExit::create);
    registerCommandCreator(264, ScriptCommands::BehaviorUpdateTriggers::create);
    registerCommandCreator(265, ScriptCommands::Ber::create);
}

ScriptManager::~ScriptManager()
{
}
