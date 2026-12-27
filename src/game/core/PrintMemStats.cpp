// FLAGS: -fno-strict-aliasing -fsigned-char
class MemMgr;

MemMgr *GetMemMgr();

// The statistics output is compiled out; only the manager lookup remains.
void PrintMemStats()
{
    GetMemMgr();
}
