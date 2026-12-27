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

// Not matching: 4 of 56 words differ. r6 and r7 are exchanged between the context and the script offset.
// Tried: switch in both orders, continue, nested conditions, a local script or script list, other places for the
// context, chained assignments of the fades, a getter for the script or the context, -O2,
// an unsigned index, a named player or state, a while loop, and 40 single compiler flags.
// Cause: the register allocator takes the more frequent value first, the context (10000) before the offset (9250); retail
// has them the other way round. 64 more forms of the index, the context and the conditions do not change it.
void ScriptManager::rewindToCineStart()
{
    s_fadeTime = NO_FADE;
    s_fadeIntensity = NO_FADE;
    Player::eContext context = Player::s_player->context;
    for (int i = 0; i < scriptCounts[Script::STORY]; ++i) {
        if (scripts[Script::STORY][i]->context == context && scripts[Script::STORY][i]->cinematic) {
            if (scripts[Script::STORY][i]->state == Script::RUNNING) {
                scripts[Script::STORY][i]->rewindTo(109);
            } else if (scripts[Script::STORY][i]->state == Script::STATE_3) {
                scripts[Script::STORY][i]->rewind(109, false);
                scripts[Script::STORY][i]->setState(Script::RUNNING, Player::AnyContext);
            }
        }
    }
}

// Not matching: 948 bytes against 944. Retail exchanges the operands of the comparison in the second and third
// byte-swapping loop, holds this in r7 instead of r8, and adds the script type to this before the offset of scripts.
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
    readValue(stream, scriptCapacities[type]);
    if (scriptCapacities[type] > 0) {
        Script **const list = new (SCRIPT_MANAGER_FILE, 759, 2) Script *[scriptCapacities[type]];
        scripts[type] = list;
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
    loaded = scriptCapacities[type] == scriptCounts[type];
    }
    return loaded;
}
