// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
// Only the JNI entries used here are named; the tables follow the order that the
// JNI specification fixes.
typedef const char *(*UnknownFunction)();

struct _jobject;
struct _jclass;
struct _jstring;
struct _jmethodID;
struct _JNIEnv;

struct JNINativeInterface {
    UnknownFunction unknown_000[6];
    _jclass *(*FindClass)(_JNIEnv *env, const char *name);
    UnknownFunction unknown_01c[18];
    _jclass *(*NewLocalRef)(_JNIEnv *env, _jclass *object);
    UnknownFunction unknown_068[87];
    _jmethodID *(*GetStaticMethodID)(_JNIEnv *env, _jclass *type, const char *name, const char *signature);
    UnknownFunction unknown_1c8[55];
    const char *(*GetStringUTFChars)(_JNIEnv *env, _jstring *string, bool *isCopy);
};

struct _JNIEnv {
    _jclass *FindClass(const char *name) { return functions->FindClass(this, name); }
    _jclass *NewLocalRef(_jclass *object) { return functions->NewLocalRef(this, object); }
    _jmethodID *GetStaticMethodID(_jclass *type, const char *name, const char *signature)
    {
        return functions->GetStaticMethodID(this, type, name, signature);
    }
    const char *GetStringUTFChars(_jstring *string, bool *isCopy)
    {
        return functions->GetStringUTFChars(this, string, isCopy);
    }
    _jobject *CallStaticObjectMethod(_jclass *type, _jmethodID *method, ...);
    void CallStaticVoidMethod(_jclass *type, _jmethodID *method, ...);

    const JNINativeInterface *functions;
};

struct _JavaVM;

struct JNIInvokeInterface {
    UnknownFunction unknown_00[4];
    int (*AttachCurrentThread)(_JavaVM *vm, _JNIEnv **env, void *arguments);
};

struct _JavaVM {
    int AttachCurrentThread(_JNIEnv **env, void *arguments)
    {
        return functions->AttachCurrentThread(this, env, arguments);
    }

    const JNIInvokeInterface *functions;
};

extern _JavaVM *s_javaVm;

void setAndroidAutoOrentationOn()
{
    _JNIEnv *env = 0;
    s_javaVm->AttachCurrentThread(&env, 0);
    _jclass *type = env->FindClass("com/gameloft/android/ANMP/GloftG4HM/GloftG4HM");
    type = env->NewLocalRef(type);
    _jmethodID *method = env->GetStaticMethodID(type, "SetAutoOrientationOn", "()V");
    env->CallStaticVoidMethod(type, method);
}
