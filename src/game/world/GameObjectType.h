#pragma once

// The type under which a class is registered with ILevelObject::Register. The values are those of the sType
// members in the retail library; the names follow the classes that hold them.
namespace GameObjectType {
enum Enum {
    GAME_OBJECT = 3,
    CAR = 4,
    MOTO = 5,
    BOAT = 6,
    HELICOPTER = 7,
    AIRPLANE = 8,
    WEAPON = 9,
    NPC = 10,
    CHECKPOINT = 11,
    SCENE_CAMERA = 12,
    PLAYER = 13,
    SPAWN_POINT = 14,
    SPAWN_ZONE = 15,
    TRANSFORMATION = 16,
    PROJECTILE = 20,
    SHOP = 21,
    TELEPORT = 22,
    PATH = 23,
    ITEM = 24,
    COVER_OBJECT = 25,
    ENV_ZONE = 27,
    PARENT_MARKER = 28, // also the type of JumpParentMarker
    RANDOM_ENCOUNTER_MARKER = 29,
    TRAIN_CAR = 30,
    ENGINE_CAR = 31,
    PASSENGER_CAR = 32,
    EXPLOSIVE_CAR = 33,
    CARGO_CAR = 34,
    VENDING_MACHINE = 35,
    GAS_TANK = 36,
    GHETTO_BLASTER = 37,
    PARROT = 38,
    JESUS = 39,
    JETPACK = 41,
    TOMB_DOOR = 42,
    COUNT = 43, // the type of Character, Vehicle and CinematicCamera; name inferred from the position
    FORCE_INT = 0x7fffffff
};
}
