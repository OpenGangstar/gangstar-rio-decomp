// FLAGS: -fno-strict-aliasing -fstack-protector
extern "C" int sprintf(char *buffer, const char *format, ...);

class _jclass;
struct _jmethodID;
struct _JNIEnv;
struct _JavaVM;

// Partial JNI tables: only the slots used below are named.
struct JNINativeInterface {
    void *unknown_000[6];
    _jclass *(*FindClass)(_JNIEnv *env, const char *name);
    void *unknown_01c[18];
    _jclass *(*NewLocalRef)(_JNIEnv *env, _jclass *reference);
    void *unknown_068[87];
    _jmethodID *(*GetStaticMethodID)(_JNIEnv *env, _jclass *type, const char *name, const char *signature);
};

struct _JNIEnv {
    const JNINativeInterface *functions;

    _jclass *FindClass(const char *name) { return functions->FindClass(this, name); }
    _jclass *NewLocalRef(_jclass *reference) { return functions->NewLocalRef(this, reference); }
    _jmethodID *GetStaticMethodID(_jclass *type, const char *name, const char *signature)
    {
        return functions->GetStaticMethodID(this, type, name, signature);
    }
    unsigned char CallStaticBooleanMethod(_jclass *type, _jmethodID *method, ...);
};

struct JNIInvokeInterface {
    void *unknown_00[4];
    int (*AttachCurrentThread)(_JavaVM *vm, _JNIEnv **env, void *arguments);
};

struct _JavaVM {
    const JNIInvokeInterface *functions;

    int AttachCurrentThread(_JNIEnv **env, void *arguments)
    {
        return functions->AttachCurrentThread(this, env, arguments);
    }
};

namespace glf {
class Console {
public:
    static void Println(const char *format, ...);
};

class App {
public:
    static App *GetInstance();
};
}

extern _JavaVM *s_javaVm;
extern bool XPERIAisSTU;
extern bool isSlideChange;
extern bool isKeyEnabled;

void Devices_Detect()
{
    _JNIEnv *env;
    s_javaVm->AttachCurrentThread(&env, 0);
    glf::Console::Println("env=%d", env);
    if (!env)
        return;

    char className[64];
    sprintf(className, "%s/GL2JNILib", "com/gameloft/android/ANMP/GloftG4HM");
    _jclass *library = env->FindClass(className);
    library = env->NewLocalRef(library);
    _jmethodID *method = env->GetStaticMethodID(library, "isZEUSDevice", "()Z");
    unsigned char isZeus = env->CallStaticBooleanMethod(library, method);
    method = env->GetStaticMethodID(library, "isSlideEnabled", "()Z");
    unsigned char slideEnabled = env->CallStaticBooleanMethod(library, method);

    if (isZeus == true) {
        glf::App::GetInstance();
        XPERIAisSTU = true;
        glf::Console::Println("setXPERIAisSTU(true);");
    } else {
        glf::App::GetInstance();
        XPERIAisSTU = false;
        glf::Console::Println("setXPERIAisSTU(false);");
    }

    if (slideEnabled == true) {
        glf::App::GetInstance();
        isSlideChange = true;
        glf::App::GetInstance();
        isKeyEnabled = true;
    } else {
        glf::App::GetInstance();
        isSlideChange = true;
        glf::App::GetInstance();
        isKeyEnabled = false;
    }
}
