extern "C" int puts(const char *text);

namespace gameswf {
struct FunctionCall;
}

namespace glf {
void AndroidLaunchG4Button();
}

void NativeGangstar4(const gameswf::FunctionCall &)
{
    puts("////////////////////////////////////\n NativeGangstar4\n//////////////////////////////////");
    glf::AndroidLaunchG4Button();
}
