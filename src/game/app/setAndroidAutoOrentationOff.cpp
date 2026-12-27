// FLAGS: -fno-strict-aliasing
struct _jobject {};
struct _jclass : _jobject {};
struct _jmethodID;
struct _JNIEnv;
struct _JavaVM;

// Only the entries used here are named; offsets follow the JNI specification.
struct JNINativeInterface {
    void *unused_000[6];
    _jclass *(*FindClass)(_JNIEnv *env, const char *name);
    void *unused_01c[18];
    _jobject *(*NewLocalRef)(_JNIEnv *env, _jobject *object);
    void *unused_068[87];
    _jmethodID *(*GetStaticMethodID)(_JNIEnv *env, _jclass *type, const char *name, const char *signature);
};

struct JNIInvokeInterface {
    void *unused_00[4];
    int (*AttachCurrentThread)(_JavaVM *vm, _JNIEnv **env, void *arguments);
};

struct _JNIEnv {
    _jclass *FindClass(const char *name) { return functions->FindClass(this, name); }
    _jmethodID *GetStaticMethodID(_jclass *type, const char *name, const char *signature)
    {
        return functions->GetStaticMethodID(this, type, name, signature);
    }
    _jobject *NewLocalRef(_jobject *object) { return functions->NewLocalRef(this, object); }
    void CallStaticVoidMethod(_jclass *type, _jmethodID *method, ...);

    const JNINativeInterface *functions;
};

struct _JavaVM {
    int AttachCurrentThread(_JNIEnv **env, void *arguments)
    {
        return functions->AttachCurrentThread(this, env, arguments);
    }

    const JNIInvokeInterface *functions;
};

extern _JavaVM *s_javaVm;

// The misspelling is part of the retail symbol.
void setAndroidAutoOrentationOff()
{
    _JNIEnv *env = 0;
    s_javaVm->AttachCurrentThread(&env, 0);
    _jclass *type = env->FindClass("com/gameloft/android/ANMP/GloftG4HM/GloftG4HM");
    type = (_jclass *)env->NewLocalRef(type);
    _jmethodID *method = env->GetStaticMethodID(type, "SetAutoOrientationOff", "()V");
    env->CallStaticVoidMethod(type, method);
}
