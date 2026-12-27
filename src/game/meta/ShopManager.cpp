void CustomFree(void *memory, int hint);

class ShopManager {
public:
    ShopManager();
    ~ShopManager();

private:
    // Probably a vector followed by two counters or indices.
    void *items;
    void *itemsEnd;
    void *itemsCapacity;
    int unknown_0c;
    int unknown_10;
};

ShopManager::ShopManager()
    : items(0), itemsEnd(0), itemsCapacity(0), unknown_0c(0), unknown_10(0)
{
}

ShopManager::~ShopManager()
{
    if (items)
        CustomFree(items, 0);
}
