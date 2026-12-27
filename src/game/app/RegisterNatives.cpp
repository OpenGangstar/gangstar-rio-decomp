// FLAGS: -O3 -fno-strict-aliasing -fsigned-char

namespace gameswf {
class FunctionCall;
void registerNativeFunction(const char *name, void (*function)(const FunctionCall &call));
}

struct NativeFunction {
    const char *name;
    void (*function)(const gameswf::FunctionCall &call);
};

extern NativeFunction gNativeFunctions[183];

// Makes the game's functions available to the Flash menus.
void RegisterNatives()
{
    for (int i = 0; i < 183; ++i)
        gameswf::registerNativeFunction(gNativeFunctions[i].name, gNativeFunctions[i].function);
}
