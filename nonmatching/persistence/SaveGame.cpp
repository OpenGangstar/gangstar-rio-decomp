// FLAGS: -O3 -fno-strict-aliasing -fsigned-char -fstack-protector
// Unfinished parts of src/game/persistence/SaveGame.cpp, which holds the declarations.
#include "../../src/game/persistence/SaveGame.cpp"

// SaveGame::GetDeviceId at 0x45ceb8: 620 bytes, retail 624. Retail keeps the address of
// the header block in a stack slot, GCC in a register. The names of the two unknown
// tags and the reason for skipping their blocks are open.
// Reads the device identifier from the default save file. Returns whether the
// file is valid.
bool SaveGame::GetDeviceId(BlockString &deviceId)
{
    FileStream file(GetDefaultFilename(), 129);
    if (!file.IsValid())
        return false;
    DataStream stream(file, DataStream::LittleEndian);
    SetDataStream(&stream);
    Block header;
    bool found = false;
    bool valid = true;
    while (valid && PeekBlock(header) && !found) {
        switch (header.id) {
        case EndTag:
            valid = false;
            break;
        case DeviceIdTag:
            valid = ReadBlock(deviceId);
            if (valid)
                found = true;
            else
                deviceId.value = "";
            break;
        case UnknownTag_46414f47:
            valid = ReadBlock(deviceId);
            if (valid)
                found = true;
            else
                deviceId.value = "";
            break;
        case UnknownTag_5045474f: {
            BlockString block;
            valid = ReadBlock(block);
            break;
        }
        default: {
            BlockInt block;
            valid = ReadBlock(block);
            break;
        }
        }
    }
    SetDataStream(0);
    file.Close();
    return found;
}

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

// SaveGame::DeleteFile at 0x45c5dc: 60 of 140 words differ. The code is the same, but
// retail puts the block that calls memcmp near the end of the function.
// Deletes a file. In place of the default save file it leaves one that holds
// only the device identifier.
void SaveGame::DeleteFile(const char *name)
{
    BlockString deviceId;
    const bool hasDeviceId = GetDeviceId(deviceId);
    std::string deleted(name);
    if (deleted == std::string(GetDefaultFilename())) {
        FileStream::Delete(name, 128);
        if (hasDeviceId) {
            FileStream file(name, 176);
            if (!file.IsValid())
                return;
            DataStream stream(file, DataStream::LittleEndian);
            SetDataStream(&stream);
            deviceId.id = DeviceIdTag;
            WriteBlock(deviceId);
            BlockInt end;
            end.id = EndTag;
            end.value = -1;
            WriteBlock(end);
            SetDataStream(0);
            file.Close();
        }
    } else {
        FileStream::Delete(name, 128);
    }
}

// SaveGame::ResetCollectibles at 0x45c484: 12 of 86 words differ. Retail loads each
// switch address into r3, GCC into r2.
void SaveGame::ResetCollectibles()
{
    setAll(s_ballCollectibleSwitch);
    setAll(s_carCollectibleSwitch);
    setAll(s_cashCollectibleSwitch);
    setAll(s_parrotCollectibleSwitch);
}
