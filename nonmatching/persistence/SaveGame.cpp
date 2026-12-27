// FLAGS: -O3 -fno-strict-aliasing -fsigned-char -fstack-protector
// Unfinished parts of src/game/persistence/SaveGame.cpp, which holds the declarations.
#include "../../src/game/persistence/SaveGame.cpp"

// SaveGame::DoDeviceIdVerification at 0x45ce3c: 3 of 31 words differ, the stack slots
// of the three empty allocator objects.
// With core/LibraryContainers.h it matches when eight or more other functions of the file copy a
// GameString: GCC then expands the copy constructor after the destructor. The callers that did this
// in the game are not known.
void SaveGame::DoDeviceIdVerification()
{
    BlockString deviceId;
    if (!GetDeviceId(deviceId))
        return;
    CheckDeviceId(deviceId.value);
}
