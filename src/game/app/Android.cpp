// FLAGS: -O3 -fstack-protector -fno-strict-aliasing -fsigned-char
// The part of the JNI interface tables used here; slot numbers follow the JNI specification.
class _jobject;
class _jclass;
class _jstring;
struct _jmethodID;
struct _JNIEnv;

struct JNINativeInterface {
    void *reserved_000[6];
    _jclass *(*FindClass)(_JNIEnv *, const char *);
    void *unknown_01c[18];
    _jobject *(*NewLocalRef)(_JNIEnv *, _jobject *);
    void *unknown_068[87];
    _jmethodID *(*GetStaticMethodID)(_JNIEnv *, _jclass *, const char *, const char *);
    void *unknown_1c8[53];
    _jstring *(*NewStringUTF)(_JNIEnv *, const char *);
    void *GetStringUTFLength;
    const char *(*GetStringUTFChars)(_JNIEnv *, _jstring *, unsigned char *);
};

struct _JNIEnv {
    const JNINativeInterface *functions;

    _jclass *FindClass(const char *name) { return functions->FindClass(this, name); }
    _jobject *NewLocalRef(_jobject *object) { return functions->NewLocalRef(this, object); }
    _jmethodID *GetStaticMethodID(_jclass *type, const char *name, const char *signature)
    {
        return functions->GetStaticMethodID(this, type, name, signature);
    }
    _jstring *NewStringUTF(const char *text) { return functions->NewStringUTF(this, text); }
    const char *GetStringUTFChars(_jstring *text, unsigned char *isCopy)
    {
        return functions->GetStringUTFChars(this, text, isCopy);
    }
    unsigned char CallStaticBooleanMethod(_jclass *type, _jmethodID *method, ...);
    void CallStaticVoidMethod(_jclass *type, _jmethodID *method, ...);
};

struct _JavaVM;

struct JNIInvokeInterface {
    void *unknown_00[4];
    int (*AttachCurrentThread)(_JavaVM *, _JNIEnv **, void *);
};

struct _JavaVM {
    const JNIInvokeInterface *functions;

    int AttachCurrentThread(_JNIEnv **env, void *arguments)
    {
        return functions->AttachCurrentThread(this, env, arguments);
    }
};

extern _JavaVM *s_javaVm;

extern "C" int sprintf(char *text, const char *format, ...);

namespace glf {
namespace Console {
void Println(const char *format, ...);
}
}

#define GAME_PACKAGE "com/gameloft/android/ANMP/GloftG4HM"

namespace Android {

void notifyTrophy(int trophy)
{
    glf::Console::Println("notifyTrophy");
    _JNIEnv *env;
    s_javaVm->AttachCurrentThread(&env, 0);
    char className[64];
    sprintf(className, "%s/GL2JNILib", GAME_PACKAGE);
    _jclass *library = env->FindClass(className);
    library = (_jclass *)env->NewLocalRef((_jobject *)library);
    _jmethodID *method = env->GetStaticMethodID(library, "notifyTrophy", "(I)V");
    env->CallStaticVoidMethod(library, method, trophy);
}

void stopUserMusic()
{
    glf::Console::Println("stopUserMusic");
    _JNIEnv *env;
    s_javaVm->AttachCurrentThread(&env, 0);
    char className[64];
    sprintf(className, "%s/GL2JNILib", GAME_PACKAGE);
    _jclass *library = env->FindClass(className);
    glf::Console::Println("clsLocale=%x", library);
    if (library) {
        _jmethodID *method = env->GetStaticMethodID(library, "stopUserMusic", "()V");
        glf::Console::Println("getDefaultID=%x", method);
        if (method)
            env->CallStaticVoidMethod(library, method);
    }
}

void pauseUserMusic()
{
    glf::Console::Println("pauseUserMusic");
    _JNIEnv *env;
    s_javaVm->AttachCurrentThread(&env, 0);
    char className[64];
    sprintf(className, "%s/GL2JNILib", GAME_PACKAGE);
    _jclass *library = env->FindClass(className);
    glf::Console::Println("clsLocale=%x", library);
    if (library) {
        _jmethodID *method = env->GetStaticMethodID(library, "pauseUserMusic", "()V");
        glf::Console::Println("getDefaultID=%x", method);
        if (method)
            env->CallStaticVoidMethod(library, method);
    }
}

bool isUserMusicPlaying()
{
    bool playing = false;
    _JNIEnv *env;
    s_javaVm->AttachCurrentThread(&env, 0);
    char className[64];
    sprintf(className, "%s/GL2JNILib", GAME_PACKAGE);
    _jclass *library = env->FindClass(className);
    glf::Console::Println("clsLocale=%x", library);
    if (library) {
        _jmethodID *method = env->GetStaticMethodID(library, "isUserMusicPlaying", "()Z");
        glf::Console::Println("getDefaultID=%x", method);
        if (method) {
            glf::Console::Println("before");
            playing = env->CallStaticBooleanMethod(library, method);
            glf::Console::Println("after");
        }
    }
    glf::Console::Println("Android::isUserMusicPlaying?%s", playing ? "true" : "false");
    return playing;
}

void minimizeActivity()
{
    glf::Console::Println("jni_minimizeActivity");
    _JNIEnv *env;
    s_javaVm->AttachCurrentThread(&env, 0);
    _jclass *activity = env->FindClass("com/gameloft/android/ANMP/GloftG4HM/GloftG4HM");
    activity = (_jclass *)env->NewLocalRef((_jobject *)activity);
    _jmethodID *method = env->GetStaticMethodID(activity, "minimize", "()V");
    env->CallStaticVoidMethod(activity, method);
}

}
