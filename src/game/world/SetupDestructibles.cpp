// Pool of the destructible objects that can be active at the same time.
const int MAX_ACTIVE_DESTRUCTIBLES = 10;

struct Destructible {
    unsigned char unknown_000[364];
};

extern Destructible gDestructibles[MAX_ACTIVE_DESTRUCTIBLES];
extern Destructible* gActiveDestructibles[MAX_ACTIVE_DESTRUCTIBLES];
extern int gNumActiveDestructibles;

void SetupDestructibles()
{
    if (gNumActiveDestructibles == -1) {
        for (int i = 0; i < MAX_ACTIVE_DESTRUCTIBLES; ++i)
            gActiveDestructibles[i] = &gDestructibles[i];
        gNumActiveDestructibles = 0;
    }
}
