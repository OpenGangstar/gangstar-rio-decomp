// FLAGS: -fno-strict-aliasing -fsigned-char
namespace glf {
class Mutex {
public:
    void Lock();
    void Unlock();
};
}

struct DestructibleInfo;

extern glf::Mutex gDestructibleMutex;
extern unsigned int gNumActiveDestructibles;
extern DestructibleInfo *gActiveDestructibles[];

void SetupDestructibles();

// Moves the released entry behind the active ones.
void ReleaseDestructible(DestructibleInfo *info)
{
    SetupDestructibles();
    gDestructibleMutex.Lock();
    for (unsigned int i = 0; i < gNumActiveDestructibles; ++i) {
        if (gActiveDestructibles[i] == info) {
            --gNumActiveDestructibles;
            gActiveDestructibles[i] = gActiveDestructibles[gNumActiveDestructibles];
            gActiveDestructibles[gNumActiveDestructibles] = info;
            break;
        }
    }
    gDestructibleMutex.Unlock();
}
