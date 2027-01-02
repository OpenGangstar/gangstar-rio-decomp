// Virtual functions carry the names and parameters of retail's vtables. Return types are not part of those names: they
// are inferred, and void may also stand for an unknown one.

class LevelObject;
class Rtti;
class Vector3;
class b2Body;
namespace glitch {
namespace core {
class quaternion;
template <class T> class vector3d;
}
namespace scene {
class ISceneNode;
}
}

// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
class Character {
public:
    virtual const Rtti *GetRtti() const;
    virtual glitch::scene::ISceneNode *grabSceneNode(int id, void ***parameters, bool unknown);
    virtual void dropSceneNode();
    virtual void setupSceneNode(int id, glitch::scene::ISceneNode *node, int unknown, void **parameters);
    virtual void enable();
    virtual void disable();
    virtual ~Character();
    virtual void Release();
    virtual int getProperty(int property) const;
    virtual void setProperty(int property, int value);
    virtual bool isTaggedForKill() const;
    virtual void notify(int event, LevelObject *source);
    virtual int getTargetingOffset() const;
    virtual void loadSceneNode(bool unknown);
    virtual void WarmUp();
    virtual void OnSpawn();
    virtual void OnDespawn();
    virtual void setSpawnType(int type);
    virtual int getSpawnType();
    virtual int getReputationReward() const;
    virtual int getHighlightOffset() const;
    virtual unsigned short GetMeshID() const;
    virtual unsigned short GetMatID() const;
    virtual unsigned short GetTriID() const;
    virtual int GetTriUID() const;
    virtual bool IsVisible() const;
    virtual Vector3 GetPosition() const;
    virtual const glitch::core::quaternion &GetRotation() const;
    virtual glitch::core::vector3d<float> GetRight() const;
    virtual glitch::core::vector3d<float> GetFront() const;
    virtual void SetPosition(const glitch::core::vector3d<float> &);
    virtual void SetRotation(const glitch::core::vector3d<float> &direction);
    virtual void SetRotation(const glitch::core::quaternion &rotation);
    virtual void moveTo(LevelObject *other);
    virtual b2Body *getBody() const;
    virtual int getMaxHealth() const; // +0x90
    void setHealth(int health);
};

class Player : public Character {
public:
    static Player *s_player;
};

// Debug command: restores the player's health.
void fullLife(bool)
{
    Player *player = Player::s_player;
    player->setHealth(player->getMaxHealth());
}
