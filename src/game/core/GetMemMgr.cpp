// Constructed on first use. Member meanings are unknown except where another
// verified function shows them.
struct MemBlock;

class MemMgr {
public:
    MemMgr()
        : block(0), used(-1), unknown_08(0), unknown_0c(0), unknown_1c(0), unknown_24(0),
          unknown_28(0), unknown_2c(0), unknown_30(0), unknown_34(0)
    {
        unknown_20 = 0;
    }
    ~MemMgr();

private:
    MemBlock *block;
    int used;
    int unknown_08;
    int unknown_0c;
    unsigned char unknown_10[12];
    int unknown_1c;
    int unknown_20;
    int unknown_24;
    int unknown_28;
    int unknown_2c;
    int unknown_30;
    int unknown_34;
};

MemMgr *GetMemMgr()
{
    static MemMgr sMemMgr;
    return &sMemMgr;
}
