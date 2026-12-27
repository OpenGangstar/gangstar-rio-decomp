// FLAGS: -fno-strict-aliasing -fsigned-char
// Partial layout; the meaning of the two counters is not established.
struct MemMgr {
    int unknown_00[3];
    int unknown_0c;
    int unknown_10[3];
    int unknown_1c;
};

struct MemStat {
    int unknown_00;
    int unknown_04;
};

MemMgr *GetMemMgr();

void GetMemStat(MemStat &stat)
{
    MemMgr *manager = GetMemMgr();
    stat.unknown_04 = manager->unknown_1c;
    stat.unknown_00 = manager->unknown_0c;
}
