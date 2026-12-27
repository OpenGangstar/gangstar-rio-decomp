namespace glf {
class Mutex {
public:
    void Lock();
    void Unlock();
};
}

const unsigned int MAX_ACTIVE_DESTRUCTIBLES = 10;

struct Destructible;

extern glf::Mutex gDestructibleMutex;
extern Destructible* gActiveDestructibles[MAX_ACTIVE_DESTRUCTIBLES];
extern unsigned int gNumActiveDestructibles;

void SetupDestructibles();

Destructible* AcquireDestructible()
{
    SetupDestructibles();
    gDestructibleMutex.Lock();
    Destructible* destructible = 0;
    if (gNumActiveDestructibles < MAX_ACTIVE_DESTRUCTIBLES)
        destructible = gActiveDestructibles[gNumActiveDestructibles++];
    gDestructibleMutex.Unlock();
    return destructible;
}
