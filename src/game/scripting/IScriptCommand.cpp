// FLAGS: -fno-strict-aliasing -fsigned-char -fstack-protector
extern "C" int sprintf(char *buffer, const char *format, ...);

namespace glf {
class Console {
public:
    enum Color { COLOR_14 = 14 };
    static void PushColor(Color color);
    static void PopColor();
    static void Println(const char *format, ...);
};
}

namespace glitch {
enum E_LOG_LEVEL { ELL_1 = 1 };
namespace os {
class Printer {
public:
    static void log(const char *message, E_LOG_LEVEL level);
};
}
}

class Script;

class ScriptManager {
public:
    static ScriptManager *getInstance();
    const char *getScriptName(const Script *script) const;
};

class IScriptCommand {
public:
    virtual void setup();
    virtual void skip();
    virtual void skipInGame();
    virtual bool update(int elapsed);
    virtual void exit();
    virtual void revert();
    virtual void suspend();
    virtual void resume();
    // The names of the three pure virtual functions are not known.
    virtual void unknown_20() = 0;
    virtual void unknown_24() = 0;
    virtual const char *describe() const = 0;
    virtual void print(int unknown, bool new_line) const;

private:
    const Script *script;
};

void IScriptCommand::setup()
{
}

void IScriptCommand::skip()
{
}

void IScriptCommand::skipInGame()
{
}

bool IScriptCommand::update(int)
{
    return true;
}

void IScriptCommand::exit()
{
}

void IScriptCommand::revert()
{
}

void IScriptCommand::suspend()
{
}

void IScriptCommand::resume()
{
}

void IScriptCommand::print(int, bool new_line) const
{
    glf::Console::PushColor(glf::Console::COLOR_14);
    const char *name = ScriptManager::getInstance()->getScriptName(script);
    glf::Console::Println("Script %s: %s%s", name, describe(), new_line ? "\n" : "");

    char message[1024];
    name = ScriptManager::getInstance()->getScriptName(script);
    sprintf(message, "Script %s: %s\n", name, describe());
    glitch::os::Printer::log(message, glitch::ELL_1);
    glf::Console::PopColor();
}
