// FLAGS: -fno-strict-aliasing
extern "C" void *memset(void *destination, int value, unsigned int size);

void *CustomAlloc(unsigned int size, const char *file, int line, int type);

class Node {
public:
    void setupUnmanaged(int count);

private:
    int unknown_00;
    int unknown_04;
    void **m_unmanaged; // name inferred from setupUnmanaged()
};

void Node::setupUnmanaged(int count)
{
    if (!m_unmanaged && count > 0) {
        m_unmanaged = (void **)CustomAlloc(
            count * sizeof(void *),
            "e:\\HRP\\GangstarRio\\project_vs2008/../sources_spec/Game/World/SceneNodeManager.cpp", 266, 2);
        memset(m_unmanaged, 0, count * sizeof(void *));
    }
}
