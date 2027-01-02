// FLAGS: -O3 -fno-strict-aliasing -fsigned-char

// The part of the JNI interface tables used here; slot numbers follow the JNI specification.
class _jobject {};
class _jclass : public _jobject {};
class _jstring : public _jobject {};
struct _jmethodID;
struct _JNIEnv;
struct _JavaVM;
typedef _jobject *jobject;
typedef _jclass *jclass;
typedef _jstring *jstring;
typedef _jmethodID *jmethodID;
typedef unsigned char jboolean;
typedef _JNIEnv JNIEnv;
typedef _JavaVM JavaVM;

enum { JNI_EDETACHED = -2, JNI_VERSION_1_6 = 0x00010006 };

struct JNINativeInterface {
    void *unknown_000[21];
    jobject (*NewGlobalRef)(JNIEnv *, jobject);
    void *unknown_058;
    void (*DeleteLocalRef)(JNIEnv *, jobject);
    void *unknown_060[89];
    jmethodID (*GetStaticMethodID)(JNIEnv *, jclass, const char *, const char *);
    void *unknown_1c8[53];
    jstring (*NewStringUTF)(JNIEnv *, const char *);
    void *GetStringUTFLength;
    const char *(*GetStringUTFChars)(JNIEnv *, jstring, jboolean *);
    void (*ReleaseStringUTFChars)(JNIEnv *, jstring, const char *);
};

struct _JNIEnv {
    const JNINativeInterface *functions;

    jobject NewGlobalRef(jobject object) { return functions->NewGlobalRef(this, object); }
    void DeleteLocalRef(jobject object) { functions->DeleteLocalRef(this, object); }
    jmethodID GetStaticMethodID(jclass type, const char *name, const char *signature)
    {
        return functions->GetStaticMethodID(this, type, name, signature);
    }
    jstring NewStringUTF(const char *text) { return functions->NewStringUTF(this, text); }
    const char *GetStringUTFChars(jstring text, jboolean *isCopy)
    {
        return functions->GetStringUTFChars(this, text, isCopy);
    }
    void ReleaseStringUTFChars(jstring text, const char *characters)
    {
        functions->ReleaseStringUTFChars(this, text, characters);
    }
    jobject CallStaticObjectMethod(jclass type, jmethodID method, ...);
    jboolean CallStaticBooleanMethod(jclass type, jmethodID method, ...);
    void CallStaticVoidMethod(jclass type, jmethodID method, ...);
};

struct JNIInvokeInterface {
    void *unknown_00[4];
    int (*AttachCurrentThread)(JavaVM *, JNIEnv **, void *);
    int (*DetachCurrentThread)(JavaVM *);
    int (*GetEnv)(JavaVM *, void **, int);
};

struct _JavaVM {
    const JNIInvokeInterface *functions;

    int AttachCurrentThread(JNIEnv **env, void *arguments) { return functions->AttachCurrentThread(this, env, arguments); }
    int DetachCurrentThread() { return functions->DetachCurrentThread(this); }
    int GetEnv(void **env, int version) { return functions->GetEnv(this, env, version); }
};

namespace std {
template <class T> struct char_traits;
template <class T> class allocator {};
template <class T, class Traits, class Allocator> class basic_string {
public:
    basic_string(const T *text, const Allocator &allocator = Allocator());
    ~basic_string();

private:
    T *data;
};
typedef basic_string<char, char_traits<char>, allocator<char> > string;
}

extern JavaVM *AndroidOS_JavaVM;

// Values that the Java side shares between the applications of the publisher.
class DataSharing {
public:
    static void init(jclass gameClass);
    static void setSharedValue(const char *key, const char *value);
    static std::string getSharedValue(const char *key);
    static void deleteSharedValue(const char *key);
    static bool isSharedValue(const char *key);
    static jstring charToString(const char *text);

private:
    static jclass mClassGLGame;
    static jmethodID mSetSharedValue;
    static jmethodID mGetSharedValue;
    static jmethodID mDeleteSharedValue;
    static jmethodID mIsSharedValue;
};

void DataSharing::init(jclass gameClass)
{
    if (mClassGLGame)
        return;
    JNIEnv *env = 0;
    bool attached = false;
    // Fitted branch hint: without it DataSharing::init does not match.
    if (__builtin_expect(AndroidOS_JavaVM->GetEnv(reinterpret_cast<void **>(&env), JNI_VERSION_1_6) == JNI_EDETACHED, true)) {
        AndroidOS_JavaVM->AttachCurrentThread(&env, 0);
        attached = true;
    }
    mClassGLGame = static_cast<jclass>(env->NewGlobalRef(gameClass));
    mSetSharedValue = env->GetStaticMethodID(mClassGLGame, "setSharedValue", "(Ljava/lang/String;Ljava/lang/String;)V");
    mGetSharedValue = env->GetStaticMethodID(mClassGLGame, "getSharedValue", "(Ljava/lang/String;)Ljava/lang/String;");
    mDeleteSharedValue = env->GetStaticMethodID(mClassGLGame, "deleteSharedValue", "(Ljava/lang/String;)V");
    mIsSharedValue = env->GetStaticMethodID(mClassGLGame, "isSharedValue", "(Ljava/lang/String;)Z");
    if (attached)
        AndroidOS_JavaVM->DetachCurrentThread();
}

void DataSharing::setSharedValue(const char *key, const char *value)
{
    JNIEnv *env = 0;
    bool attached = false;
    // Fitted branch hint: without it DataSharing::setSharedValue does not match.
    if (__builtin_expect(AndroidOS_JavaVM->GetEnv(reinterpret_cast<void **>(&env), JNI_VERSION_1_6) == JNI_EDETACHED, true)) {
        AndroidOS_JavaVM->AttachCurrentThread(&env, 0);
        attached = true;
    }
    jstring javaKey = charToString(key);
    jstring javaValue = charToString(value);
    env->CallStaticVoidMethod(mClassGLGame, mSetSharedValue, javaKey, javaValue);
    env->DeleteLocalRef(javaKey);
    env->DeleteLocalRef(javaValue);
    if (attached)
        AndroidOS_JavaVM->DetachCurrentThread();
}

std::string DataSharing::getSharedValue(const char *key)
{
    JNIEnv *env = 0;
    bool attached = false;
    // Fitted branch hint: without it DataSharing::getSharedValue does not match.
    if (__builtin_expect(AndroidOS_JavaVM->GetEnv(reinterpret_cast<void **>(&env), JNI_VERSION_1_6) == JNI_EDETACHED, true)) {
        AndroidOS_JavaVM->AttachCurrentThread(&env, 0);
        attached = true;
    }
    jstring javaKey = charToString(key);
    jstring javaValue = static_cast<jstring>(env->CallStaticObjectMethod(mClassGLGame, mGetSharedValue, javaKey));
    env->DeleteLocalRef(javaKey);
    const char *text = env->GetStringUTFChars(javaValue, 0);
    std::string value(text);
    env->ReleaseStringUTFChars(javaValue, text);
    env->DeleteLocalRef(javaValue);
    if (attached)
        AndroidOS_JavaVM->DetachCurrentThread();
    return value;
}

void DataSharing::deleteSharedValue(const char *key)
{
    JNIEnv *env = 0;
    bool attached = false;
    if (AndroidOS_JavaVM->GetEnv(reinterpret_cast<void **>(&env), JNI_VERSION_1_6) == JNI_EDETACHED) {
        AndroidOS_JavaVM->AttachCurrentThread(&env, 0);
        attached = true;
    }
    jstring javaKey = charToString(key);
    env->CallStaticVoidMethod(mClassGLGame, mDeleteSharedValue, javaKey);
    env->DeleteLocalRef(javaKey);
    if (attached)
        AndroidOS_JavaVM->DetachCurrentThread();
}

bool DataSharing::isSharedValue(const char *key)
{
    JNIEnv *env = 0;
    bool attached = false;
    if (AndroidOS_JavaVM->GetEnv(reinterpret_cast<void **>(&env), JNI_VERSION_1_6) == JNI_EDETACHED) {
        AndroidOS_JavaVM->AttachCurrentThread(&env, 0);
        attached = true;
    }
    jstring javaKey = charToString(key);
    const jboolean answer = env->CallStaticBooleanMethod(mClassGLGame, mIsSharedValue, javaKey);
    env->DeleteLocalRef(javaKey);
    const bool result = answer != 0;
    if (attached)
        AndroidOS_JavaVM->DetachCurrentThread();
    return result;
}

jstring DataSharing::charToString(const char *text)
{
    JNIEnv *env = 0;
    bool attached = false;
    if (AndroidOS_JavaVM->GetEnv(reinterpret_cast<void **>(&env), JNI_VERSION_1_6) == JNI_EDETACHED) {
        AndroidOS_JavaVM->AttachCurrentThread(&env, 0);
        attached = true;
    }
    jstring result = env->NewStringUTF(text);
    if (attached)
        AndroidOS_JavaVM->DetachCurrentThread();
    return result;
}
