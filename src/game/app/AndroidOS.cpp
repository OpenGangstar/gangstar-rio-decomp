// FLAGS: -O3 -fno-strict-aliasing -fsigned-char -fstack-protector
#include <stddef.h>

extern "C" {
void *memset(void *memory, int value, size_t size);
char *strcpy(char *destination, const char *source);
char *strcat(char *destination, const char *source);
void exit(int status) __attribute__((noreturn));
}

// The part of the JNI interface table used here; slot numbers follow the JNI specification.
class _jobject;
class _jclass;
class _jstring;
struct _jfieldID;
struct _jmethodID;
struct _JNIEnv;

struct JNINativeInterface {
    void *reserved_000[6];
    _jclass *(*FindClass)(_JNIEnv *, const char *);
    void *unknown_01c[14];
    _jobject *(*NewGlobalRef)(_JNIEnv *, _jobject *);
    void *unknown_058[91];
    _jmethodID *(*GetStaticMethodID)(_JNIEnv *, _jclass *, const char *, const char *);
    void *unknown_1c8[30];
    _jfieldID *(*GetStaticFieldID)(_JNIEnv *, _jclass *, const char *, const char *);
    _jobject *(*GetStaticObjectField)(_JNIEnv *, _jclass *, _jfieldID *);
    void *unknown_248[21];
    _jstring *(*NewStringUTF)(_JNIEnv *, const char *);
    void *GetStringUTFLength;
    const char *(*GetStringUTFChars)(_JNIEnv *, _jstring *, unsigned char *);
};

struct _JNIEnv {
    const JNINativeInterface *functions;

    _jclass *FindClass(const char *name) { return functions->FindClass(this, name); }
    _jobject *NewGlobalRef(_jobject *object) { return functions->NewGlobalRef(this, object); }
    _jmethodID *GetStaticMethodID(_jclass *type, const char *name, const char *signature)
    {
        return functions->GetStaticMethodID(this, type, name, signature);
    }
    _jfieldID *GetStaticFieldID(_jclass *type, const char *name, const char *signature)
    {
        return functions->GetStaticFieldID(this, type, name, signature);
    }
    _jobject *GetStaticObjectField(_jclass *type, _jfieldID *field)
    {
        return functions->GetStaticObjectField(this, type, field);
    }
    _jstring *NewStringUTF(const char *text) { return functions->NewStringUTF(this, text); }
    const char *GetStringUTFChars(_jstring *text, unsigned char *isCopy)
    {
        return functions->GetStringUTFChars(this, text, isCopy);
    }
    _jobject *CallStaticObjectMethod(_jclass *type, _jmethodID *method, ...);
};

extern "C" _JNIEnv *AndroidOS_GetEnv();

#define PACKAGE_NAME "com.gameloft.android.ANMP.GloftG4HM"

// Access to the Java helper classes of the Android port.
class AndroidOS {
public:
    static void Init();
    static const char *GetSDFolder();
    static const char *GetSaveFolder();
    static const char *GetUserAgent();
    static _jstring *charToString(const char *text);
    static void replaceChars(char *text, char from, char to);

    static _jclass *cSUtils;
    static _jclass *cDevice;
    static _jclass *cInstaller;
    static _jmethodID *mSUtils_GetPrefs;
    static _jmethodID *mSUtils_GetPackage;
    static _jmethodID *mSUtils_GetSaveFolder;
    static _jmethodID *mSUtils_GetContext;
    static _jmethodID *cDevice_GetUserAgent;
    // GCC aligns arrays that it defines itself; the attribute tells it so for these declarations.
    static char mSDPath[256] __attribute__((aligned(4)));
    static char mSavePath[256] __attribute__((aligned(4)));
};

void AndroidOS::Init()
{
    if (cSUtils)
        return;

    _JNIEnv *env = AndroidOS_GetEnv();
    memset(mSDPath, 0, sizeof(mSDPath));
    memset(mSavePath, 0, sizeof(mSavePath));

    char name[256];
    memset(name, 0, sizeof(name));
    strcpy(name, PACKAGE_NAME);
    strcat(name, "/GLUtils/SUtils");
    replaceChars(name, '.', '/');
    cSUtils = env->FindClass(name);
    if (!cSUtils)
        exit(0);
    cSUtils = (_jclass *)env->NewGlobalRef((_jobject *)cSUtils);
    mSUtils_GetPrefs = env->GetStaticMethodID(cSUtils, "getPreferenceString",
                                              "(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;");
    mSUtils_GetPackage = env->GetStaticMethodID(cSUtils, "getPackage", "()Ljava/lang/String;");
    mSUtils_GetSaveFolder = env->GetStaticMethodID(cSUtils, "getSaveFolder", "()Ljava/lang/String;");
    mSUtils_GetContext = env->GetStaticMethodID(cSUtils, "getContext", "()Landroid/content/Context;");

    memset(name, 0, sizeof(name));
    strcpy(name, PACKAGE_NAME);
    strcat(name, "/GLUtils/Device");
    replaceChars(name, '.', '/');
    cDevice = env->FindClass(name);
    if (!cDevice)
        exit(0);
    cDevice = (_jclass *)env->NewGlobalRef((_jobject *)cDevice);
    cDevice_GetUserAgent = env->GetStaticMethodID(cDevice, "getUserAgent", "()Ljava/lang/String;");

    name[0] = 0;
    strcpy(name, PACKAGE_NAME);
    strcat(name, "/installer/GameInstaller");
    replaceChars(name, '.', '/');
    cInstaller = env->FindClass(name);
    if (!cInstaller)
        exit(0);
    cInstaller = (_jclass *)env->NewGlobalRef((_jobject *)cInstaller);
}

const char *AndroidOS::GetSDFolder()
{
    if (mSDPath[0] == 0) {
        _JNIEnv *env = AndroidOS_GetEnv();
        _jfieldID *field = env->GetStaticFieldID(cInstaller, "mPreferencesName", "Ljava/lang/String;");
        _jobject *preferences = env->GetStaticObjectField(cInstaller, field);
        _jstring *key = charToString("SDFolder");
        _jstring *result = (_jstring *)env->CallStaticObjectMethod(cSUtils, mSUtils_GetPrefs, key, preferences);
        const char *path = env->GetStringUTFChars(result, 0);
        if (path[0])
            strcpy(mSDPath, path);
        else
            strcpy(mSDPath, "/sdcard/gameloft/games/GloftG4HM");
    }
    return mSDPath;
}

const char *AndroidOS::GetSaveFolder()
{
    if (mSavePath[0] == 0) {
        _JNIEnv *env = AndroidOS_GetEnv();
        _jstring *result = (_jstring *)env->CallStaticObjectMethod(cSUtils, mSUtils_GetSaveFolder);
        const char *path = env->GetStringUTFChars(result, 0);
        if (path[0])
            strcpy(mSavePath, path);
        else
            strcpy(mSavePath, "/data/data/" PACKAGE_NAME);
    }
    return mSavePath;
}

const char *AndroidOS::GetUserAgent()
{
    _JNIEnv *env = AndroidOS_GetEnv();
    _jstring *result = (_jstring *)env->CallStaticObjectMethod(cDevice, cDevice_GetUserAgent);
    return env->GetStringUTFChars(result, 0);
}

_jstring *AndroidOS::charToString(const char *text)
{
    return AndroidOS_GetEnv()->NewStringUTF(text);
}

void AndroidOS::replaceChars(char *text, char from, char to)
{
    for (; *text; ++text) {
        if (*text == from)
            *text = to;
    }
}
