// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
// Loads the scripts of one type from a file.
// The type of open() is fitted here; the original is not known. With an integer from open() and as the result, GCC keeps the opened stream
// and the result in one register (r3), as retail does. Everywhere else open() is declared to return the stream itself, and the
// callers use it as one.
#define SCRIPT_MANAGER_OPEN_RETURNS_INT
#include "ScriptManager.h"

int ScriptManager::loadScriptFile(const char *filename, Script::eType type)
{
    // Keeps the value of open(), which is 0, on the path without a file.
    int loaded = FileSystemBase::s_fileSystemBase->open(filename);
    IStreamBase *const opened = reinterpret_cast<IStreamBase *>(loaded);
    IStreamBase *stream = opened;
    if (opened) {
        opened->read(reinterpret_cast<unsigned char *>(&scriptCapacities[type]), sizeof(int));
        FromLittleEndian(scriptCapacities[type]);
        if (scriptCapacities[type] > 0) {
            Script **const list = new (SCRIPT_MANAGER_FILE, 759, 2) Script *[scriptCapacities[type]];
            reinterpret_cast<void **>(scripts)[type] = list; // Fitted type: keeps the offset of scripts as an addition of its own.
            memset(list, 0, scriptCapacities[type] * sizeof(Script *));
            bool valid = true;
            if (scriptCapacities[type] > 0) { // Fitted: redundant; GCC folds it after the branch estimates.
                // The branch hint on valid is fitted: it keeps the weight of the loop's first block, which decides two stack slots.
                for (int i = 0; i < scriptCapacities[type] && __builtin_expect(valid, true); ++i) {
                    int commandCount;
                    readValue(stream, commandCount);
                    Script *script = new (SCRIPT_MANAGER_FILE, 769, 1) Script(commandCount, type);
                    for (int j = 0; j < commandCount; ++j) {
                        // Each command starts with its type, which the command reads again itself.
                        unsigned long long position = stream->tell();
                        int command = -1;
                        readValue(stream, command);
                        stream->seek(position);
                        if (static_cast<unsigned int>(command) < COMMAND_COUNT && commandCreators[command]) {
                            IScriptCommand *created = commandCreators[command](script);
                            created->read(stream);
                            script->addCommand(created);
                        } else {
                            glf::Console::Println("Unknown command type %d or command creator not registered", command);
                            valid = false;
                            break;
                        }
                    }
                    addScript(script, type);
                }
            }
        }
        FileSystemBase::s_fileSystemBase->close(stream);
        loaded = scriptCapacities[type] == scriptCounts[type];
    }
    return loaded;
}
