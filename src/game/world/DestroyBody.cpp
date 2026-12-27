// FLAGS: -O3 -fno-strict-aliasing -fsigned-char

struct Box2DUserInfo {
    ~Box2DUserInfo() { object = -1; }

    int object;
};

// Partial layout.
struct b2Body {
    unsigned char unknown_00[0xa4];
    Box2DUserInfo *userData;
};

class b2World {
public:
    void DestroyBody(b2Body *body);
};

// Destroys a body and, if asked, the information that the game attached to it.
void DestroyBody(b2World *world, b2Body *&body, bool deleteUserInfo)
{
    if (!body)
        return;
    Box2DUserInfo *info = body->userData;
    world->DestroyBody(body);
    body = 0;
    if (deleteUserInfo)
        delete info;
}
