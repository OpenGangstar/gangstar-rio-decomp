// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
// The open functions of ScriptManager. The comment above each function gives the difference from retail.
#include "../../src/game/scripting/ScriptManager.h"

namespace Data {

class Record { // name inferred
public:
    virtual void finalize() = 0;
    virtual void read(IStreamBase *stream) = 0;
};

class Prop : public Record {
public:
    virtual void finalize();
    virtual void read(IStreamBase *stream);

    GameString name; // names inferred
    GameString file;
    GameString attachment;
};

}

namespace glitch {
namespace collada {

class CColladaFactory {
public:
    virtual ~CColladaFactory();
};

}

namespace video {

class IVideoDriver;

}
}

class CLightFactory : public glitch::collada::CColladaFactory {
public:
    static CLightFactory *getInstance()
    {
        static CLightFactory sLightFactory(false);
        return &sLightFactory;
    }

    CLightFactory(bool unknown);
    ~CLightFactory();
};

glitch::video::IVideoDriver *GetVideoDriver();
boost::intrusive_ptr<glitch::scene::ISceneNode> ConstructScene(const char *filename,
                                                               glitch::collada::CColladaFactory *factory);

// Not matching: equal size, 18 of 236 words differ. Retail holds this in r7 and the address of the command type in r8, ours
// the other way round, and two stack slots are exchanged with them. Ours copies the result with uxtb instead of mov.
// Writing out the first read, and the result as a conditional, gives the comparisons of the byte-swapping loops.
// The store through void ** is what gives the retail size: with the declared type the compiler folds the offset of
// scripts (1112) into the index, (type + 278) * 4, and 278 needs two instructions.
// Round 8, six attempts: 19 forms of the result, the allocation and the loop, int as the return type, 8-byte alignment of
// the class, 10 types for the store, 31 more forms of the loop variables, helpers and explicit instances, and 12 flags.
// Round 9, four attempts: 46 combinations of the result with reads that are written out, 14 forms of the allocation, the
// loop and an int result, 30 more forms of the result, and 48 with a redundant null test as in the sibling project.
// Tried: other forms of the loop and of the return, a reference or pointer to the array element, IsBigEndian() as a
// function of its own, an early return, unsigned bytes, a readAs() helper as in the sibling project, explicit instances of
// the readers, -O2 and single passes switched off.
// Also tried: a bool result, an early return for a missing file, four forms of the assignment to scripts[type],
// swap loops that count down, and explicit instances of FromLittleEndian() and readValue().
// About 65 single compiler flags do not give the retail size.
bool ScriptManager::loadScriptFile(const char *filename, Script::eType type)
{
    IStreamBase *stream = FileSystemBase::s_fileSystemBase->open(filename);
    int loaded = 0;
    if (stream) {
    stream->read(reinterpret_cast<unsigned char *>(&scriptCapacities[type]), sizeof(int));
    FromLittleEndian(scriptCapacities[type]);
    if (scriptCapacities[type] > 0) {
        Script **const list = new (SCRIPT_MANAGER_FILE, 759, 2) Script *[scriptCapacities[type]];
        reinterpret_cast<void **>(scripts)[type] = list;
        memset(list, 0, scriptCapacities[type] * sizeof(Script *));
        bool valid = true;
        for (int i = 0; i < scriptCapacities[type] && valid; ++i) {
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
    FileSystemBase::s_fileSystemBase->close(stream);
    loaded = scriptCapacities[type] == scriptCounts[type] ? 1 : 0;
    }
    return loaded;
}
