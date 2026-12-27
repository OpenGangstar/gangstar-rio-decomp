// FLAGS: -O3 -fno-strict-aliasing -fsigned-char -fstack-protector
extern "C" int sprintf(char *text, const char *format, ...);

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
    const char *GetStringUTFChars(_jstring *text, unsigned char *isCopy)
    {
        return functions->GetStringUTFChars(this, text, isCopy);
    }
    _jobject *CallStaticObjectMethod(_jclass *type, _jmethodID *method, ...);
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

namespace glf {
class Console {
public:
    static void Println(const char *format, ...);
};
}

// Calls the Java method of the same name.
void setDisableKey()
{
    glf::Console::Println("jni_setDisableKey");
    _JNIEnv *env;
    s_javaVm->AttachCurrentThread(&env, 0);
    char name[64];
    sprintf(name, "%s/GL2JNILib", "com/gameloft/android/ANMP/GloftG4HM");
    _jclass *type = env->FindClass(name);
    type = (_jclass *)env->NewLocalRef((_jobject *)type);
    _jmethodID *method = env->GetStaticMethodID(type, "setDisableKey", "()V");
    env->CallStaticVoidMethod(type, method);
}
