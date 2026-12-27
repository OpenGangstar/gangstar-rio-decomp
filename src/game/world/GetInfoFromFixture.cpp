// FLAGS: -O3 -fno-strict-aliasing -fsigned-char

class LevelObject;

// Partial layouts.
struct Box2DUserInfo {
    LevelObject *object;
};

struct b2Body {
    unsigned char unknown_00[0xa4];
    Box2DUserInfo *userData;
};

struct b2Fixture {
    unsigned char unknown_00[0x20];
    b2Body *body;
};

// Finds the game object that a fixture belongs to.
void GetInfoFromFixture(const b2Fixture *fixture, Box2DUserInfo *&info, LevelObject *&object)
{
    info = fixture->body->userData;
    object = info ? info->object : 0;
}
