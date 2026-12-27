// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
extern "C" int puts(const char *text);

namespace gameswf {
struct FunctionCall;
}

namespace glf {
void AndroidOpenIGP(const char *language);
}

class StringManager {
public:
    const char *getCurrentPackString() const;
};

class Application {
public:
    static Application *s_application;

    unsigned char unknown_00000[97000];
    StringManager *stringManager;
};

void NativeCallMoreGames(const gameswf::FunctionCall &)
{
    puts("////////////////////////////////////\n NativeCallMoreGames\n/////////////////////////////////////");
    glf::AndroidOpenIGP(Application::s_application->stringManager->getCurrentPackString());
}
