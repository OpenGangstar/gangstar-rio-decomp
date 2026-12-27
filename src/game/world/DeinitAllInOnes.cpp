class AllInOneDefinition {
public:
    void Deinit();

private:
    unsigned char unknown_00[64];
};

extern AllInOneDefinition gAllInOneDefinitions[16];
extern bool gTempFirstTime;

void DeinitAllInOnes()
{
    for (int i = 0; i < 16; ++i)
        gAllInOneDefinitions[i].Deinit();
    gTempFirstTime = true;
}
