// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
#include "RandomEncounterManager.h"

// Inline, because retail exports the name of the local static.
// Stand-in for users elsewhere in the retail file: without used GCC does not emit this function.
inline __attribute__((used)) RandomEncounterManager *RandomEncounterManager::getInstance()
{
    static RandomEncounterManager s_randomEncounterManager;
    return &s_randomEncounterManager;
}

// Records without a script are overwritten by the next record.
void RandomEncounterManager::load(const char *filename)
{
    IFileStream *stream = FileSystemBase::s_fileSystemBase->open(filename);
    stream->read(&count, sizeof(count));
    encounters.resize(count - 1);
    int used = 0;
    for (int i = 0; i < count; ++i) {
        Data::RandomEncounter &record = encounters[used].data;
        IStreamBase *source = stream;
        ReadField(source, record.cars);
        ReadField(source, record.others);
        ReadField(source, record.people);
        ReadField(source, record.parentMarker);
        ReadField(source, record.spot);
        ReadField(source, record.script);
        if (record.parentMarker != -1 && GameObjectManager::sGom.getType(record.parentMarker) != 28)
            glf::Console::Println("ERROR: Script [%s] has no valid ParentMarker (x)\n",
                                  ScriptManager::getInstance()->getScriptNameFromID(record.script));
        if (record.script != -1)
            ++used;
    }
    FileSystemBase::s_fileSystemBase->close(stream);
    --count;
    gRandomEncountersTweaks = new ("e:\\HRP\\GangstarRio\\project_vs2008/../sources/Game/Scripts/RandomEncounterManager.cpp",
                                   282, 1) RandomEncountersTweaks();
}

void RandomEncounterManager::debug() const
{
    glf::Console::Println("List of ParentMarker:\n");
    for (const LevelObject *object = GameObjectManager::sGom.GetFirst(3); object; object = object->next) {
        if (object->getType() != 28)
            continue;
        if (spot == object)
            glf::Console::Println(">");
        glf::Console::Println("\t[metatype: %i] [name: %s]\n", object->metatype, object->name);
    }
    glf::Console::Println("List of RandomEncounter:\n");
    for (int i = 0; i < count; ++i) {
        if (encounter && encounter->data.script == encounters[i].data.script)
            glf::Console::Println(">");
        glf::Console::Println("\t[type: %i] [parentType: %i] [name: %s]\n", encounters[i].data.spot,
                              encounters[i].data.parentMarker,
                              ScriptManager::getInstance()->getScriptNameFromID(encounters[i].data.script));
    }
}
