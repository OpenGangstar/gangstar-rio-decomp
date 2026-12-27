// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
// Partial layout; only the size is relied on.
class SaveGame {
public:
    SaveGame();
    ~SaveGame();
    void SampleAndSave(const char *filename);
    static const char *GetDefaultFilename();

private:
    int unknown_00[2];
};

void saveStateAfterItemBought()
{
    SaveGame save;
    save.SampleAndSave(SaveGame::GetDefaultFilename());
}
