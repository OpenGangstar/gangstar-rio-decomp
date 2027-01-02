void CustomFree(void *memory, int hint);

class Shop;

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
    Shop *currentShop; // Name inferred.
};

ShopManager::ShopManager()
    : items(0), itemsEnd(0), itemsCapacity(0), unknown_0c(0), currentShop(0)
{
}

ShopManager::~ShopManager()
{
    if (items)
        CustomFree(items, 0);
}
