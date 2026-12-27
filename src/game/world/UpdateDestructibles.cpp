// FLAGS: -fno-strict-aliasing

class DestructibleInfo {
public:
    void update(unsigned int elapsed);
};

extern unsigned int gNumActiveDestructibles;
extern DestructibleInfo *gActiveDestructibles[10];

void SetupDestructibles();

void UpdateDestructibles(int elapsed)
{
    SetupDestructibles();
    for (unsigned int i = 0; i < gNumActiveDestructibles; i++)
        gActiveDestructibles[i]->update(elapsed);
}
