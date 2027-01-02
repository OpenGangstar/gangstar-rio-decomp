// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
#include "GameObject.h"

typedef glitch::core::vector3d<float> Vector3;

class b2World {
public:
    b2Body *CreateBody(const b2BodyDef *definition);
};

void DestroyBody(b2World *world, b2Body *&body, bool unknown);

class PhysicAttributes {
public:
    static b2World *s_world;
};

struct b2BodyDef {
    b2BodyDef()
    {
        userData = 0;
        position.Set(0.0f, 0.0f);
        angle = 0.0f;
        linearVelocity.Set(0.0f, 0.0f);
        angularVelocity = 0.0f;
        linearDamping = 0.0f;
        angularDamping = 0.0f;
        allowSleep = true;
        awake = true;
        fixedRotation = false;
        bullet = false;
        type = 0;
        active = true;
        inertiaScale = 1.0f;
        unknown_34 = 0.0f;
        unknown_38 = 0.0f;
    }

    int type;
    b2Vec2 position;
    float angle;
    b2Vec2 linearVelocity;
    float angularVelocity;
    float linearDamping;
    float angularDamping;
    bool allowSleep;
    bool awake;
    bool fixedRotation;
    bool bullet;
    bool active;
    void *userData;
    float inertiaScale;
    float unknown_34;
    float unknown_38;
};

class b2Shape {
public:
    b2Shape() {}
    virtual ~b2Shape() {}
    virtual b2Shape *Clone(void *allocator) const = 0;

    int type;
    float radius;
};

class b2PolygonShape : public b2Shape {
public:
    b2PolygonShape();
    virtual b2Shape *Clone(void *allocator) const;
    void Set(const b2Vec2 *vertices, int count, const float *heights); // The heights were added by the game.

private:
    b2Vec2 centroid;
    b2Vec2 vertices[6];
    b2Vec2 normals[6];
    int vertexCount;
};

class Player : public LevelObject {
public:
    void setClosestGameObject(GameObject *object);
    GameObject *getClosestGameObject() const { return closestGameObject; }

    static Player *s_player;

private:
    unsigned char unknown_6c[2860];
    GameObject *closestGameObject;
};

class StateMachine {
public:
    static bool s_isInMainMenu;
};

class CameraManager {
public:
    static CameraManager *getInstance();
    const Vector3 &getPosition() const;
};

class AchievementManager {
public:
    static AchievementManager *getInstance()
    {
        static AchievementManager s_achievementManager;
        return &s_achievementManager;
    }
    void recordDestroyedGameObject(const GameObject &object);
};

class ScriptManager {
public:
    static ScriptManager *getInstance();
    void taggedKilled();
};

class World {
public:
    glitch::scene::ISceneNode *GetObjectRoot();

    static World sWorld;
};

class CHudManager {
public:
    static void displayOnMinimap(LevelObject *object, bool visible, bool unknown);
};

struct _List_node_base {
    void unhook();

    _List_node_base *next;
    _List_node_base *previous;
};

class MenuMgr {
public:
    static MenuMgr *getInstance();
    void AddTrackingSpot(LevelObject *object);
    void RemoveTrackingSpot(LevelObject *object)
    {
        iterator first(trackingSpots.next);
        iterator last(&trackingSpots);
        while (first != last) {
            iterator next = first;
            ++next;
            if (*first == object)
                erase(first);
            first = next;
        }
    }

private:
    struct TrackingSpot : _List_node_base {
        LevelObject *object;
    };

    struct iterator {
        explicit iterator(_List_node_base *node) : node(node) {}
        LevelObject *&operator*() const { return static_cast<TrackingSpot *>(node)->object; }
        iterator &operator++()
        {
            node = node->next;
            return *this;
        }
        bool operator!=(const iterator &other) const { return node != other.node; }

        _List_node_base *node;
    };

    static void erase(iterator position)
    {
        position.node->unhook();
        CustomFree(position.node, 0);
    }

    unsigned char unknown_00[252];
    _List_node_base trackingSpots;
};

GameObject *GameObject::New(bool unknown)
{
    return new ("../../sources/Game/World/GameObjectManager.h", 227, 1) GameObject(unknown);
}

GameObject *GameObject::NewAndLoad(DataStream &stream, bool unknown)
{
    Structs::GameObject data;
    data.Read(stream);
    return NewAndLoad(data, unknown);
}

GameObject *GameObject::NewAndLoad(const Structs::GameObject &data, bool unknown)
{
    GameObject *object = New(unknown);
    object->Load(data, 0);
    object->WarmUp();
    return object;
}

GameObject::GameObject(bool unknown)
    : LevelObject(unknown), skinMesh(0), collisionNode(0), body(0), objectFlags(0), health(100), storedDamage(0),
      maximumHealth(100), destroyed(false), persistent(false), hasCollision(true), showCount(0), unknown_f8(-1),
      unknown_fc(false)
{
}

void GameObject::Release()
{
    manager->removeFromGrid(this);
    if (Player::s_player && Player::s_player->getClosestGameObject() == this)
        Player::s_player->setClosestGameObject(0);
    DestroyBody(PhysicAttributes::s_world, body, true);
    LevelObject::Release();
}

inline float getDistanceSquared(const Vector3 &a, const Vector3 &b)
{
    float x = a.X - b.X;
    float y = a.Y - b.Y;
    float z = a.Z - b.Z;
    return x * x + y * y + z * z;
}

void GameObject::Update(int elapsed)
{
    LevelObject::Update(elapsed);
    if (body) {
        float z = GetPosition().Z * 0.01f;
        float axis[3] = { 0.0f, 0.0f, 1.0f };
        body->SetTransformZ(z, axis);
    }
    if (StateMachine::s_isInMainMenu)
        return;

    Vector3 camera = CameraManager::getInstance()->getPosition();
    float distance = getDistanceSquared(GetPosition(), camera);
    {
        Vector3 position = GetPosition(); // Not used further.
    }
    if (flags & FLAG_VISIBLE) {
        if (distance > 25000000.0f)
            hide();
    } else if (distance <= 25000000.0f) {
        show();
    }
}

glitch::scene::ISceneNode *GameObject::getSkinMesh()
{
    return skinMesh;
}

int GameObject::applyDamage(int damage, int type, LevelObject *source, int)
{
    if (damage < 0) {
        damage = -damage;
        storedDamage += damage;
    } else if (type == 14) {
        damage = storedDamage;
        storedDamage = 0;
    }
    if (!(flags & 0x8000)) {
        int remaining = health - damage;
        health = remaining < 0 ? 0 : remaining;
    }
    OnEvent(EVENT_UNKNOWN_2, source);
    attacker = source;
    if (isDead() && !destroyed) {
        destroyed = true;
        OnEvent(EVENT_DESTROYED, source);
        if (source == Player::s_player)
            AchievementManager::getInstance()->recordDestroyedGameObject(*this);
    }
    return 1;
}

bool GameObject::isDead() const
{
    return health == 0;
}

bool GameObject::use(Character *user)
{
    OnEvent(EVENT_USED, user);
    return true;
}

void GameObject::OnEvent(Event event, void *)
{
    if (event != EVENT_DESTROYED)
        return;
    if (animation) {
        animation->setLoop(false);
        animation->setClip("explosion");
    }
    if (objectFlags & OBJECT_TAGGED_FOR_KILL) {
        tagForKill(false, true);
        ScriptManager::getInstance()->taggedKilled();
    }
}

glitch::scene::ISceneNode *GameObject::grabSceneNode(int id, void ***parameters, bool unknown)
{
    return LevelObject::grabSceneNode(id, parameters, unknown);
}

void GameObject::dropSceneNode()
{
    LevelObject::dropSceneNode();
}

SceneNodeCleanup GameObject::setupSceneNode(int id, glitch::scene::ISceneNode *node, int unknown, void **parameters)
{
    return LevelObject::setupSceneNode(id, node, unknown, parameters);
}

void GameObject::enable()
{
    bool wasEnabled = isEnabled();
    LevelObject::enable();
    if (!wasEnabled) {
        init();
        if (hasCollision && body && !body->IsActive())
            body->SetActive(true);
    }
    repair(false);
}

void GameObject::disable()
{
    if (!isEnabled())
        return;
    if (objectFlags & OBJECT_TAGGED_FOR_KILL) {
        tagForKill(false, true);
        ScriptManager::getInstance()->taggedKilled();
    }
    Stop();
    repair(false);
    LevelObject::disable();
    clean();
    if (hasCollision && body && body->IsActive())
        body->SetActive(false);
}

struct BodyUserData {
    BodyUserData(LevelObject *object, float bottom, float top)
        : object(object), bottom(bottom), top(top), unknown_0c(0), unknown_10(0)
    {
    }

    LevelObject *object;
    float bottom;
    float top;
    int unknown_0c;
    int unknown_10;
};

struct b2FixtureDef {
    b2FixtureDef()
    {
        shape = 0;
        userData = 0;
        friction = 0.2f;
        restitution = 0.0f;
        density = 0.0f;
        categoryBits = 1;
        maskBits = 0xffff;
        groupIndex = 0;
        isSensor = false;
    }
    virtual ~b2FixtureDef() {}

    const b2Shape *shape;
    void *userData;
    float friction;
    float restitution;
    float density;
    bool isSensor;
    unsigned short categoryBits;
    unsigned short maskBits;
    short groupIndex;
};

inline b2PolygonShape::b2PolygonShape()
{
    type = 1;
    radius = 0.01f;
    vertexCount = 0;
    centroid.Set(0.0f, 0.0f);
}

void GameObject::OnSpawn()
{
    if (hasNodePool() && !sceneNode) {
        grabSceneNode(0, 0, true);
        initSunOcclusion();
    }
    LevelObject::OnSpawn();
    init();
}

void GameObject::OnDespawn()
{
    LevelObject::OnDespawn();
    repair(false);
    clean();
    if (hasNodePool())
        dropSceneNode();
}

void GameObject::init()
{
    if (!sceneNode)
        LevelObject::grabSceneNode(0, 0, true);
    if (sceneNode) {
        skinMesh = sceneNode->getSceneNodeFromType(glitch::scene::ESNT_UNKNOWN_DAES).get();
        collisionNode = sceneNode->getSceneNodeFromUID("collision-mesh").get();
        if (collisionNode) {
            collisionNode->setVisible(false);
            collisionMesh.setMesh(static_cast<glitch::scene::IMeshSceneNode *>(collisionNode)->getMesh());
        }
    }
    if (!body)
        CreateBody();
    if (!hasCollision && body && body->IsActive())
        body->SetActive(false);
    objectFlags = 0;
    storedDamage = 0;
    maximumHealth = initialHealth;
}

void GameObject::clean()
{
    removeFromDebugger();
    DestroyBody(PhysicAttributes::s_world, body, true);
    objectFlags = 0;
}

void GameObject::SetPosition(const Vector3 &position)
{
    LevelObject::SetPosition(position);
    if (sceneNode)
        collisionMesh.transform(sceneNode->getAbsoluteTransformation());
    if (body) {
        float axis[3] = { 0.0f, 0.0f, 1.0f };
        body->SetTransformZ(position.Z / 100.0f, axis);
        b2Vec2 bodyPosition(position.X / 100.0f, position.Y / 100.0f);
        body->SetTransform(bodyPosition, body->GetAngle());
    }
}

void GameObject::SetRotation(const glitch::core::quaternion &rotation)
{
    LevelObject::SetRotation(rotation);
    Vector3 angles;
    rotation.toEulerDegree(angles);
    if (body)
        body->SetTransform(body->GetPosition(), rotation.Z * 0.0174532925f);
}

void GameObject::show()
{
    if (showCount == 0) {
        LevelObject::show(false);
        if (name.empty())
            repair(false);
        grabSceneNode(0, 0, true);
        if (sceneNode)
            World::sWorld.GetObjectRoot()->addChild(sceneNode);
        flags |= FLAG_VISIBLE;
        objectList->Remove(this);
        manager->Add(this, 0);
        if (hasCollision && body && !body->IsActive())
            body->SetActive(true);
    }
    ++showCount;
}

void GameObject::hide()
{
    if (showCount > 0) {
        --showCount;
        if (showCount == 0) {
            LevelObject::hide(false);
            dropSceneNode();
            if (sceneNode)
                sceneNode->remove();
            flags &= ~FLAG_VISIBLE;
            objectList->Remove(this);
            manager->Add(this, 1);
            if (hasCollision && body && body->IsActive())
                body->SetActive(false);
        }
    }
}

void GameObject::repair(bool force)
{
    if (persistent && !force)
        return;
    destroyed = false;
    health = maximumHealth;
    if (animation) {
        animation->setSpeed(1.0f);
        animation->setClip("idle");
    }
    objectFlags = 0;
}

void GameObject::setDestroyedState(bool value)
{
    if (value) {
        health = 0;
        destroyed = true;
        if (animation) {
            animation->setLoop(false);
            animation->setClip("destroyed");
        }
    } else {
        destroyed = false;
        health = maximumHealth;
        if (animation) {
            animation->setSpeed(1.0f);
            animation->setClip("idle");
        }
    }
}

void GameObject::tagForKill(bool tag, bool unknown)
{
    if (tag) {
        objectFlags |= OBJECT_TAGGED_FOR_KILL;
        flags |= 4;
        if (unknown) {
            showHighlight(0);
            CHudManager::displayOnMinimap(this, true, true);
            MenuMgr::getInstance()->AddTrackingSpot(this);
        }
    } else {
        objectFlags &= ~OBJECT_TAGGED_FOR_KILL;
        CHudManager::displayOnMinimap(this, false, true);
        MenuMgr::getInstance()->RemoveTrackingSpot(this);
        showHighlight(-1);
    }
}

void GameObject::addHealth(int amount, bool raiseMaximum)
{
    health += amount;
    if (health > maximumHealth) {
        if (raiseMaximum)
            maximumHealth = health;
        else
            health = maximumHealth;
    }
}

int GameObject::getHighlightOffset() const
{
    return highlightOffset;
}

void GameObject::notifyDespawned(LevelObject *object)
{
    if (attacker == object)
        attacker = 0;
}

GameObjectType::Enum GameObject::sType = GameObjectType::GAME_OBJECT;
