// FLAGS: -fno-strict-aliasing -fsigned-char
class _jclass;
class _jobject;
class _jstring;
struct _jmethodID;
struct _JNIEnv;

struct JNINativeInterface {
    void *unknown_000[6];
    _jclass *(*FindClass)(_JNIEnv *, const char *);
    void *unknown_01c[106];
    _jmethodID *(*GetStaticMethodID)(_JNIEnv *, _jclass *, const char *, const char *);
    void *unknown_1c8[55];
    const char *(*GetStringUTFChars)(_JNIEnv *, _jstring *, unsigned char *);
};

struct _JNIEnv {
    const JNINativeInterface *functions;

    _jclass *FindClass(const char *name) { return functions->FindClass(this, name); }
    _jmethodID *GetStaticMethodID(_jclass *type, const char *name, const char *signature)
    {
        return functions->GetStaticMethodID(this, type, name, signature);
    }
    _jobject *CallStaticObjectMethod(_jclass *type, _jmethodID *method, ...);
    const char *GetStringUTFChars(_jstring *string, unsigned char *isCopy)
    {
        return functions->GetStringUTFChars(this, string, isCopy);
    }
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

const char *AndroidGetPhoneManufacturer()
{
    const char *manufacturer;
    _JNIEnv *environment;
    s_javaVm->AttachCurrentThread(&environment, 0);
    _jclass *type = environment->FindClass("com/gameloft/android/ANMP/GloftG4HM/GloftG4HM");
    if (type) {
        _jmethodID *method = environment->GetStaticMethodID(type, "getPhoneManufacturer", "()Ljava/lang/String;");
        _jstring *name = reinterpret_cast<_jstring *>(environment->CallStaticObjectMethod(type, method));
        manufacturer = environment->GetStringUTFChars(name, 0);
    }
    // Retail returns an undefined value when the class is missing.
    return manufacturer;
}
