// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
// The NDK jni.h is not part of the toolchain, so the few JNI entries that are
// used are declared here at their documented table positions.
class _jobject {};
class _jclass : public _jobject {};
typedef _jobject *jobject;
typedef _jclass *jclass;
struct _jmethodID;
typedef _jmethodID *jmethodID;

struct _JNIEnv;

struct JNINativeInterface {
    void *unknown_000[6];
    jclass (*FindClass)(_JNIEnv *, const char *);
    void *unknown_01c[18];
    jobject (*NewLocalRef)(_JNIEnv *, jobject);
    void *unknown_068[87];
    jmethodID (*GetStaticMethodID)(_JNIEnv *, jclass, const char *, const char *);
};

struct _JNIEnv {
    const JNINativeInterface *functions;

    jclass FindClass(const char *name) { return functions->FindClass(this, name); }
    jobject NewLocalRef(jobject object) { return functions->NewLocalRef(this, object); }
    jmethodID GetStaticMethodID(jclass type, const char *name, const char *signature)
    {
        return functions->GetStaticMethodID(this, type, name, signature);
    }
    unsigned char CallStaticBooleanMethod(jclass type, jmethodID method, ...);
};

struct _JavaVM;

struct JNIInvokeInterface {
    void *unknown_00[4];
    int (*AttachCurrentThread)(_JavaVM *, _JNIEnv **, void *);
};

struct _JavaVM {
    const JNIInvokeInterface *functions;

    int AttachCurrentThread(_JNIEnv **environment, void *arguments)
    {
        return functions->AttachCurrentThread(this, environment, arguments);
    }
};

extern _JavaVM *s_javaVm;

bool isAndroidFirstLaunched()
{
    _JNIEnv *env = 0;
    s_javaVm->AttachCurrentThread(&env, 0);
    jclass activity = env->FindClass("com/gameloft/android/ANMP/GloftG4HM/GloftG4HM");
    activity = static_cast<jclass>(env->NewLocalRef(activity));
    jmethodID method = env->GetStaticMethodID(activity, "IsFirstLaunched", "()Z");
    return env->CallStaticBooleanMethod(activity, method);
}
