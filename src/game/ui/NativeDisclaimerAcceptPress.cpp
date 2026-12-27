extern "C" int __android_log_print(int priority, const char *tag, const char *format, ...);

namespace gameswf { struct FunctionCall; }
namespace glf { void AndroidSetDoneAcceptPP(); }

class StateMachine {
public:
    static bool s_isDisclaimerPopup;
};

enum { ANDROID_LOG_INFO = 4 };

void NativeDisclaimerAcceptPress(const gameswf::FunctionCall &)
{
    __android_log_print(ANDROID_LOG_INFO, "hhg", "hhg NativeAcceptPP");
    StateMachine::s_isDisclaimerPopup = false;
    glf::AndroidSetDoneAcceptPP();
}
