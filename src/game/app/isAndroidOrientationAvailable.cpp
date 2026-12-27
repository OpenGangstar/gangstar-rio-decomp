// FLAGS: -O3 -fno-strict-aliasing -fsigned-char

// The JNI tables are declared only as far as the slots used here.
class _jclass;
class _jmethodID;
struct _JNIEnv;

struct JNINativeInterface {
    void *unknown_000[6];
    _jclass *(*FindClass)(_JNIEnv *env, const char *name);
    void *unknown_01c[18];
    _jclass *(*NewLocalRef)(_JNIEnv *env, _jclass *object);
    void *unknown_068[87];
    _jmethodID *(*GetStaticMethodID)(_JNIEnv *env, _jclass *type, const char *name, const char *signature);
};

struct _JNIEnv {
    const JNINativeInterface *functions;

    _jclass *FindClass(const char *name) { return functions->FindClass(this, name); }
    _jclass *NewLocalRef(_jclass *object) { return functions->NewLocalRef(this, object); }
    _jmethodID *GetStaticMethodID(_jclass *type, const char *name, const char *signature)
    {
        return functions->GetStaticMethodID(this, type, name, signature);
    }
    unsigned char CallStaticBooleanMethod(_jclass *type, _jmethodID *method, ...);
};

struct _JavaVM;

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

extern _JavaVM *s_javaVm;

bool isAndroidOrientationAvailable()
{
    _JNIEnv *env = 0;
    s_javaVm->AttachCurrentThread(&env, 0);
    _jclass *found = env->FindClass("com/gameloft/android/ANMP/GloftG4HM/GloftG4HM");
    _jclass *type = env->NewLocalRef(found);
    _jmethodID *method = env->GetStaticMethodID(type, "isAndroidOrientationAvailable", "()Z");
    return env->CallStaticBooleanMethod(type, method) != 0;
}
