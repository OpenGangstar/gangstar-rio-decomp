// FLAGS: -fno-strict-aliasing -fsigned-char
struct MemMgr {
    unsigned char unknown_00[20];
    int unknown_14;
    int unknown_18;
};

MemMgr *GetMemMgr();

void UpdateMemValues()
{
    MemMgr *manager = GetMemMgr();
    manager->unknown_14 = 0;
    manager->unknown_18 = 0;
}
