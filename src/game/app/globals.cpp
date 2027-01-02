// FLAGS: -O3 -fno-strict-aliasing -fsigned-char -fno-toplevel-reorder
// -fno-toplevel-reorder is fitted and stands for the order of the variables in retail's file: without it a thread-local
// variable gets another place than in retail.

// The free functions of the Android library that no class owns.

struct _jobject {};
struct _jclass : _jobject {};
struct _jstring : _jobject {};
typedef _jobject *jobject;
typedef _jclass *jclass;
typedef _jstring *jstring;
struct _jmethodID;
typedef _jmethodID *jmethodID;
typedef int jint;
typedef unsigned char jboolean;
typedef float jfloat;

struct _JNIEnv;
struct _JavaVM;

// Only the members used in this file are named. The numbers are table indices.
struct JNINativeInterface {
    void *unknown_0[6];
    jclass (*FindClass)(_JNIEnv *env, const char *name);
    void *unknown_7[7];
    jint (*ThrowNew)(_JNIEnv *env, jclass type, const char *message);
    void *unknown_15[2];
    void (*ExceptionClear)(_JNIEnv *env);
    void *unknown_18[3];
    jobject (*NewGlobalRef)(_JNIEnv *env, jobject object);
    void *unknown_22;
    void (*DeleteLocalRef)(_JNIEnv *env, jobject reference);
    void *unknown_24[9];
    jmethodID (*GetMethodID)(_JNIEnv *env, jclass type, const char *name, const char *signature);
    void *unknown_34[79];
    jmethodID (*GetStaticMethodID)(_JNIEnv *env, jclass type, const char *name, const char *signature);
    void *unknown_114[55];
    const char *(*GetStringUTFChars)(_JNIEnv *env, jstring string, jboolean *isCopy);
    void (*ReleaseStringUTFChars)(_JNIEnv *env, jstring string, const char *characters);
    void *unknown_171[48];
    jint (*GetJavaVM)(_JNIEnv *env, _JavaVM **vm);
    void *unknown_220[8];
    jboolean (*ExceptionCheck)(_JNIEnv *env);
};

struct _JNIEnv {
    const JNINativeInterface *functions;

    jclass FindClass(const char *name) { return functions->FindClass(this, name); }
    jint ThrowNew(jclass type, const char *message) { return functions->ThrowNew(this, type, message); }
    void ExceptionClear() { functions->ExceptionClear(this); }
    jobject NewGlobalRef(jobject object) { return functions->NewGlobalRef(this, object); }
    void DeleteLocalRef(jobject reference) { functions->DeleteLocalRef(this, reference); }
    jmethodID GetMethodID(jclass type, const char *name, const char *signature)
    {
        return functions->GetMethodID(this, type, name, signature);
    }
    jmethodID GetStaticMethodID(jclass type, const char *name, const char *signature)
    {
        return functions->GetStaticMethodID(this, type, name, signature);
    }
    jint GetJavaVM(_JavaVM **vm) { return functions->GetJavaVM(this, vm); }
    const char *GetStringUTFChars(jstring string, jboolean *isCopy)
    {
        return functions->GetStringUTFChars(this, string, isCopy);
    }
    void ReleaseStringUTFChars(jstring string, const char *characters)
    {
        functions->ReleaseStringUTFChars(this, string, characters);
    }
    jboolean ExceptionCheck() { return functions->ExceptionCheck(this); }
    void CallVoidMethod(jobject object, jmethodID method, ...);
};
typedef _JNIEnv JNIEnv;

struct _JavaVM;

struct JNIInvokeInterface {
    void *unknown_0[4];
    jint (*AttachCurrentThread)(_JavaVM *vm, JNIEnv **env, void *arguments);
    jint (*DetachCurrentThread)(_JavaVM *vm);
    jint (*GetEnv)(_JavaVM *vm, void **env, jint version);
};

struct _JavaVM {
    const JNIInvokeInterface *functions;

    jint AttachCurrentThread(JNIEnv **env, void *arguments)
    {
        return functions->AttachCurrentThread(this, env, arguments);
    }
    jint DetachCurrentThread() { return functions->DetachCurrentThread(this); }
    jint GetEnv(void **env, jint version) { return functions->GetEnv(this, env, version); }
};
typedef _JavaVM JavaVM;

namespace __gnu_cxx {
int __exchange_and_add(volatile int *value, int amount) throw();
}

namespace std {

template <class T> struct char_traits;
template <class T> class allocator {};

template <class T, class Traits, class Allocator> class basic_string {
public:
    basic_string(const T *characters, const Allocator &allocator = Allocator());
    ~basic_string() { ((_Rep *)data - 1)->_M_dispose(Allocator()); }

private:
    struct _Rep {
        static unsigned int _S_empty_rep_storage[];
        static _Rep &_S_empty_rep() { return *(_Rep *)_S_empty_rep_storage; }

        void _M_destroy(const Allocator &allocator) throw();
        void _M_dispose(const Allocator &allocator)
        {
            if (__builtin_expect(this != &_S_empty_rep(), false) && __gnu_cxx::__exchange_and_add(&references, -1) <= 0)
                _M_destroy(allocator);
        }

        unsigned int length;
        unsigned int capacity;
        int references;
    };

    T *data;
};
typedef basic_string<char, char_traits<char>, allocator<char> > string;

}

typedef unsigned int pthread_key_t;

struct timeval {
    long tv_sec;
    long tv_usec;
};

extern "C" {
int __android_log_print(int priority, const char *tag, const char *format, ...);
int gettimeofday(timeval *time, void *zone);
int pthread_key_create(pthread_key_t *key, void (*destructor)(void *));
void *pthread_getspecific(pthread_key_t key);
int pthread_setspecific(pthread_key_t key, const void *value);
void exit(int status) __attribute__((noreturn));
void VoxSetJavaVM(JavaVM *vm);
void VoxSetAndroidAPILevel(int level);
void InAppBilling_setJavaVM(JavaVM *vm);
}

enum { ANDROID_LOG_INFO = 4, JNI_OK = 0, JNI_ERR = -1, JNI_VERSION_1_4 = 0x00010004 };
enum { KEYCODE_BACK = 4, KEYCODE_MENU = 82 };

namespace glf {

// Names chosen from how the right stick uses them.
enum InputEventType {
    INPUT_EVENT_TOUCH_PRESSED = 217,
    INPUT_EVENT_TOUCH_MOVED = 218,
    INPUT_EVENT_TOUCH_RELEASED = 219
};

struct Console {
    static void Println(const char *format, ...);
};

struct Keyboard {
    void RaiseButtonEvent(int button, bool pressed);
};

struct Gamepad {
    void RaiseTouchEvent(int unknown, InputEventType type, unsigned int touch, float x, float y, bool isEnabled);
};

struct InputManager {
    Keyboard *GetKeyboard(unsigned int index);
    Gamepad *GetGamepad(unsigned int index);
};

struct CreationSettings {
    char unknown_00[60];
    int numExtraContext;
};

struct App {
    static App *GetInstance();
    InputManager *GetInputMgr();
    const CreationSettings *GetCreationSettings() const;

    char unknown_00[16];
    float rightStickX;
    float rightStickY;
};

void AndroidAccelerometerEvent(float x, float y, float z);
void AndroidAddTouchEvent(int type, int x, int y, int touch);
void AndroidDestroy();
void AndroidGetViewSettings();
void AndroidInit();
void AndroidOrientationChanged(int orientation);
void AndroidResizeScreen(int width, int height);
void AndroidSetNumExtraContext(int count);
void AndroidSetPaths(const char *first, const char *second, const char *third);
void AndroidStateChanged(bool isActive);
void AndroidUpdate();
void onKeyDown_XPERIA(int key);
void onKeyUp_XPERIA(int key);
void setXperiaPlay(bool isXperiaPlay);
void slideChange_XPERIA(bool isOpen);
int tx(int x);
int ty(int x, int y);

}

int onKeyDown_POWER_A(int key);
int onKeyUp_POWER_A(int key);

struct AndroidOS {
    static void Init();
    static const char *GetSDFolder();
    static const char *GetSaveFolder();
    static const char *GetUserAgent();
};

struct Application {
    void suspendGame();
    void resumeGame();
    void setPowerAConnected(int isConnected);
    void setGangster4ButtonEnabled(int isEnabled);

    static Application *s_application;
};

struct SoundManager {
    static SoundManager *getInstance();
    void pauseAllSounds();
    void resumeAllSounds();
};

extern bool firstLauchGame;
extern bool m_PowerA_RDpad_Pressed;
extern bool m_PowerA_RDpad_Release;
extern "C" JavaVM *AndroidOS_JavaVM;
extern JNIEnv *s_jniEnv;
extern JavaVM *s_javaVm;

static __thread JNIEnv *s_threadEnv = 0;
static JavaVM *s_vm;
static jclass s_libraryClass;
static jmethodID s_getResourceMethod;
static jmethodID s_setupPathsMethod;
static jmethodID s_createViewMethod;
static jmethodID s_setViewSettingsMethod;
static jmethodID s_setCurrentContextMethod;
static jmethodID s_enableAccelerometerMethod;
static jmethodID s_openBrowserMethod;
static jmethodID s_setDisableKeyMethod;
static jmethodID s_inGameBrowserSetBaseUrlMethod;
static jmethodID s_inGameBrowserOpenUrlMethod;
static jmethodID s_checkDoneAcceptPPMethod;
static jmethodID s_setDoneAcceptPPMethod;
static jmethodID s_rateAppMethod;
static jmethodID s_getGangster4ButtonSwitchMethod;
static jmethodID s_launchFacebookMethod;
static jmethodID s_launchTwitterMethod;
static jmethodID s_noBackWarningMethod;
static jmethodID s_setPSKeyEnableMethod;
static jmethodID s_launchGLLiveMethod;
static jmethodID s_nativeGetLangIngameMethod;
static jmethodID s_notifyTrophyMethod;
static jmethodID s_openIGPMethod;
static jmethodID s_setClearFramesMethod;
static jmethodID s_setNoSwapFramesMethod;
static jmethodID s_launchG4ButtonMethod;
static jmethodID s_launchCustomerCareMethod;
static jmethodID s_launchWelcomeScrMethod;
static jmethodID s_sendGameTrackingMethod;
static jmethodID s_getMemoryInfoMethod;
static jmethodID s_isWifiAliveMethod;

extern int isCheckLicence;
extern int *lockPointer3;
extern int *lockPointer4;

// Returns the stored index of a language name.
int &languageIndex(const std::string &name);

extern "C" {

// Caches the Java methods and language numbers the library needs, then starts it.
void Java_com_gameloft_android_ANMP_GloftG4HM_GL2JNILib_init(JNIEnv *env, jclass type)
{
    s_threadEnv = env;
    env->GetJavaVM(&s_vm);
    s_libraryClass = (jclass)env->NewGlobalRef(type);
    if (isCheckLicence == 0)
        *lockPointer4 = 1;
    s_getResourceMethod = env->GetStaticMethodID(s_libraryClass, "getResource", "(Ljava/lang/String;)[B");
    s_setupPathsMethod = env->GetStaticMethodID(s_libraryClass, "setupPaths", "()V");
    s_createViewMethod = env->GetStaticMethodID(s_libraryClass, "createView", "()V");
    s_setViewSettingsMethod = env->GetStaticMethodID(s_libraryClass, "setViewSettings", "(IIIII)V");
    s_setCurrentContextMethod = env->GetStaticMethodID(s_libraryClass, "setCurrentContext", "(I)Z");
    s_enableAccelerometerMethod = env->GetStaticMethodID(s_libraryClass, "enableAccelerometer", "(ZF)V");
    s_openBrowserMethod = env->GetStaticMethodID(s_libraryClass, "openBrowser", "(Ljava/lang/String;)V");
    s_setDisableKeyMethod = env->GetStaticMethodID(s_libraryClass, "SetDisableKey", "(Z)V");
    s_inGameBrowserSetBaseUrlMethod = env->GetStaticMethodID(s_libraryClass, "InGameBrowser_SetBaseUrl", "(Ljava/lang/String;)V");
    s_inGameBrowserOpenUrlMethod = env->GetStaticMethodID(s_libraryClass, "InGameBrowser_OpenUrl", "(Ljava/lang/String;)V");
    s_checkDoneAcceptPPMethod = env->GetStaticMethodID(s_libraryClass, "CheckDoneAcceptPP", "()Z");
    s_setDoneAcceptPPMethod = env->GetStaticMethodID(s_libraryClass, "SetDoneAcceptPP", "()V");
    s_rateAppMethod = env->GetStaticMethodID(s_libraryClass, "RateApp", "()V");
    s_getGangster4ButtonSwitchMethod = env->GetStaticMethodID(s_libraryClass, "GetGangster4ButtonSwitch", "()V");
    s_launchFacebookMethod = env->GetStaticMethodID(s_libraryClass, "LaunchFacebook", "()V");
    s_launchTwitterMethod = env->GetStaticMethodID(s_libraryClass, "LaunchTwitter", "()V");
    s_noBackWarningMethod = env->GetStaticMethodID(s_libraryClass, "NoBackWarning", "()V");
    s_setPSKeyEnableMethod = env->GetStaticMethodID(s_libraryClass, "setPSKeyEnable", "(Z)V");
    s_launchGLLiveMethod = env->GetStaticMethodID(s_libraryClass, "launchGLLive", "(Z)V");
    s_nativeGetLangIngameMethod = env->GetStaticMethodID(s_libraryClass, "nativeGetLangIngame", "(I)V");
    s_notifyTrophyMethod = env->GetStaticMethodID(s_libraryClass, "notifyTrophy", "(I)V");
    s_openIGPMethod = env->GetStaticMethodID(s_libraryClass, "openIGP", "(I)V");
    s_setClearFramesMethod = env->GetStaticMethodID(s_libraryClass, "setClearFrames", "(I)V");
    s_setNoSwapFramesMethod = env->GetStaticMethodID(s_libraryClass, "setNoSwapFrames", "(I)V");
    s_launchG4ButtonMethod = env->GetStaticMethodID(s_libraryClass, "launchG4Button", "()V");
    s_launchCustomerCareMethod = env->GetStaticMethodID(s_libraryClass, "launchCustomerCare", "()V");
    s_launchWelcomeScrMethod = env->GetStaticMethodID(s_libraryClass, "launchWelcomeScr", "(I)V");
    s_sendGameTrackingMethod = env->GetStaticMethodID(s_libraryClass, "sendGameTracking", "()V");
    s_getMemoryInfoMethod = env->GetStaticMethodID(s_libraryClass, "GetMemoryInfo", "()F");
    s_isWifiAliveMethod = env->GetStaticMethodID(s_libraryClass, "isWifiAlive", "()I");
    languageIndex("english") = 0;
    languageIndex("french") = 1;
    languageIndex("german") = 2;
    languageIndex("italian") = 3;
    languageIndex("spanish") = 4;
    languageIndex("japanese") = 5;
    languageIndex("korean") = 6;
    languageIndex("chinese") = 7;
    languageIndex("portuguese") = 8;
    languageIndex("russian") = 9;
    if (isCheckLicence == 0)
        ++*lockPointer3;
    glf::AndroidInit();
    if (isCheckLicence == 0)
        ++*lockPointer3;
    isCheckLicence = 1;
}

void Java_com_gameloft_android_ANMP_GloftG4HM_GL2JNILib_initGL(JNIEnv *env, jclass)
{
    s_threadEnv = env;
}

void Java_com_gameloft_android_ANMP_GloftG4HM_GL2JNILib_stateChanged(JNIEnv *, jclass, jboolean isActive)
{
    glf::AndroidStateChanged(isActive != 0);
}

void Java_com_gameloft_android_ANMP_GloftG4HM_GL2JNILib_setPaths(JNIEnv *env, jclass, jstring first, jstring second, jstring third)
{
    const char *firstPath = env->GetStringUTFChars(first, 0);
    const char *secondPath = env->GetStringUTFChars(second, 0);
    const char *thirdPath = env->GetStringUTFChars(third, 0);
    glf::AndroidSetPaths(firstPath, secondPath, thirdPath);
    env->ReleaseStringUTFChars(third, thirdPath);
    env->ReleaseStringUTFChars(second, secondPath);
    env->ReleaseStringUTFChars(first, firstPath);
}

void Java_com_gameloft_android_ANMP_GloftG4HM_GL2JNILib_getViewSettings(JNIEnv *, jclass)
{
    glf::AndroidGetViewSettings();
}

void Java_com_gameloft_android_ANMP_GloftG4HM_GL2JNILib_resize(JNIEnv *, jclass, jint width, jint height)
{
    glf::AndroidResizeScreen(width, height);
}

void Java_com_gameloft_android_ANMP_GloftG4HM_GL2JNILib_destroy(JNIEnv *, jclass)
{
    glf::AndroidDestroy();
}

jboolean Java_com_gameloft_android_ANMP_GloftG4HM_GL2JNILib_nativeOnKeyDown(JNIEnv *, jclass, jint key)
{
    __android_log_print(ANDROID_LOG_INFO, "KEYCODE", "KEYCODE DOWN  = %d)", key);
    glf::onKeyDown_XPERIA(key);
    return true;
}

jboolean Java_com_gameloft_android_ANMP_GloftG4HM_GL2JNILib_nativeIsSlideChanged(JNIEnv *, jclass, jboolean isOpen)
{
    glf::slideChange_XPERIA(isOpen != 0);
    return true;
}

jboolean Java_com_gameloft_android_ANMP_GloftG4HM_GL2JNILib_nativeSetXperiaPlay(JNIEnv *, jclass, jboolean isXperiaPlay)
{
    glf::setXperiaPlay(isXperiaPlay != 0);
    return true;
}

jboolean Java_com_gameloft_android_ANMP_GloftG4HM_GL2JNILib_nativeOnKeyUp(JNIEnv *, jclass, jint key)
{
    __android_log_print(ANDROID_LOG_INFO, "KEYCODE", "KEYCODE UP = %d)", key);
    glf::onKeyUp_XPERIA(key);
    return true;
}

jboolean Java_com_gameloft_android_ANMP_GloftG4HM_GL2JNILib_processTouchpadAsPointer(JNIEnv *env, jclass, jobject, jobject viewRoot, jboolean isEnabled)
{
    jclass type = env->FindClass("android/view/ViewRoot");
    if (env->ExceptionCheck()) {
        env->ExceptionClear();
        return false;
    }
    if (type == 0)
        return false;
    jmethodID method = env->GetMethodID(type, "setProcessPositionEvents", "(Z)V");
    if (method == 0) {
        if (env->ExceptionCheck())
            env->ExceptionClear();
        return false;
    }
    env->CallVoidMethod(viewRoot, method, isEnabled);
    if (env->ExceptionCheck()) {
        env->ExceptionClear();
        return false;
    }
    return true;
}

void Java_com_gameloft_android_ANMP_GloftG4HM_GL2JNILib_step(JNIEnv *, jclass)
{
    glf::AndroidUpdate();
}

void Java_com_gameloft_android_ANMP_GloftG4HM_GL2JNILib_touchEvent(JNIEnv *, jclass, jint type, jint x, jint y, jint touch)
{
    if (type > 2) {
        if (x > 605) {
            int touchX = glf::tx(x);
            int touchY = glf::ty(x, y);
            glf::AndroidAddTouchEvent(type + 3, touchX, touchY, touch);
        } else if (x <= 360) {
            int touchX = glf::tx(x);
            int touchY = glf::ty(x, y);
            glf::AndroidAddTouchEvent(type, touchX, touchY, touch);
        }
    } else {
        glf::AndroidAddTouchEvent(type, x, y, touch);
    }
}

// Reports the back and menu keys as keyboard buttons unless a POWER A controller took the key.
void Java_com_gameloft_android_ANMP_GloftG4HM_GL2JNILib_keyEvent(JNIEnv *, jclass, jint key, jint isPressed)
{
    int isHandled;
    if (!isPressed)
        isHandled = onKeyUp_POWER_A(key);
    else
        isHandled = onKeyDown_POWER_A(key);
    if (isHandled)
        return;
    int button;
    switch (key) {
    case KEYCODE_BACK:
        button = 54;
        break;
    case KEYCODE_MENU:
        button = 80;
        break;
    default:
        button = -1;
        break;
    }
    glf::App::GetInstance()->GetInputMgr()->GetKeyboard(0)->RaiseButtonEvent(button, isPressed != 0);
}

void Java_com_gameloft_android_ANMP_GloftG4HM_GL2JNILib_orientationChanged(JNIEnv *, jclass, jint orientation)
{
    glf::AndroidOrientationChanged(orientation);
}

jint Java_com_gameloft_android_ANMP_GloftG4HM_GL2JNILib_getNumExtraContext(JNIEnv *, jclass)
{
    return glf::App::GetInstance()->GetCreationSettings()->numExtraContext;
}

void Java_com_gameloft_android_ANMP_GloftG4HM_GL2JNILib_setNumExtraContext(JNIEnv *, jclass, jint count)
{
    glf::AndroidSetNumExtraContext(count);
}

void Java_com_gameloft_android_ANMP_GloftG4HM_GL2JNILib_accelerometerEvent(JNIEnv *, jclass, jfloat x, jfloat y, jfloat z)
{
    glf::AndroidAccelerometerEvent(x, y, z);
}

JNIEnv *AndroidOS_GetEnv();

void AndroidOS_JNIOnload(JavaVM *vm)
{
    AndroidOS_JavaVM = vm;
    if (!AndroidOS_GetEnv())
        exit(0);
    AndroidOS::Init();
    InAppBilling_setJavaVM(vm);
}

void AndroidReleaseThreadEnv(void *)
{
    if (AndroidOS_JavaVM)
        AndroidOS_JavaVM->DetachCurrentThread();
}

static pthread_key_t s_envKey;

// Returns the environment of the current thread and attaches the thread on its first call.
JNIEnv *AndroidOS_GetEnv()
{
    JNIEnv *env = 0;
    if (s_envKey != 0)
        env = (JNIEnv *)pthread_getspecific(s_envKey);
    else
        pthread_key_create(&s_envKey, AndroidReleaseThreadEnv);
    if (env == 0) {
        if (AndroidOS_JavaVM->AttachCurrentThread(&env, 0) != JNI_OK || env == 0)
            return 0;
        pthread_setspecific(s_envKey, env);
    }
    return env;
}

// Milliseconds since the epoch.
long long AndroidOS_GetTime()
{
    timeval now;
    gettimeofday(&now, 0);
    return (long long)now.tv_sec * 1000 + now.tv_usec / 1000;
}

const char *AndroidOS_GetSDFolder()
{
    return AndroidOS::GetSDFolder();
}

const char *AndroidOS_GetSaveFolder()
{
    return AndroidOS::GetSaveFolder();
}

const char *AndroidOS_GetUserAgent()
{
    return AndroidOS::GetUserAgent();
}

void JNU_ThrowByName(JNIEnv *env, const char *name, const char *message)
{
    jclass type = env->FindClass(name);
    if (type)
        env->ThrowNew(type, message);
    env->DeleteLocalRef(type);
}

jint JNI_OnLoad(JavaVM *vm, void *)
{
    glf::Console::Println("GS3: JNI_OnLoad called.");
    glf::Console::Println("GS3: vm = %x", vm);
    JNIEnv *env;
    if (vm->GetEnv((void **)&env, JNI_VERSION_1_4) != JNI_OK) {
        glf::Console::Println("GS3: Failed to get the environment using GetEnv().");
        return JNI_ERR;
    }
    VoxSetJavaVM(vm);
    VoxSetAndroidAPILevel(9);
    s_jniEnv = env;
    s_javaVm = vm;
    InAppBilling_setJavaVM(vm);
    return JNI_VERSION_1_4;
}

void Java_com_gameloft_android_ANMP_GloftG4HM_GL2JNILib_suspendGame(JNIEnv *, jclass)
{
    glf::Console::Println("Android::SuspendGame");
    Application::s_application->suspendGame();
}

void Java_com_gameloft_android_ANMP_GloftG4HM_GL2JNILib_resumeGame(JNIEnv *, jclass)
{
    glf::Console::Println("Android::ResumeGame");
    Application::s_application->resumeGame();
}

void Java_com_gameloft_android_ANMP_GloftG4HM_GL2JNILib_suspendVox(JNIEnv *, jclass)
{
    glf::Console::Println("Android::suspendVox");
    SoundManager::getInstance()->pauseAllSounds();
}

void Java_com_gameloft_android_ANMP_GloftG4HM_GL2JNILib_resumeVox(JNIEnv *, jclass)
{
    glf::Console::Println("Android::resumeVox");
    SoundManager::getInstance()->resumeAllSounds();
}

void Java_com_gameloft_android_ANMP_GloftG4HM_GL2JNILib_setFirsTime(JNIEnv *, jclass, jint isFirstTime)
{
    glf::Console::Println("GL2JNILib_setFirstime");
    firstLauchGame = isFirstTime == 1;
}

void Java_com_gameloft_android_ANMP_GloftG4HM_GL2JNILib_nativeSetPowerALeftJoystick(JNIEnv *, jclass, jfloat, jfloat)
{
}

// Turns the right stick of a POWER A controller into press, move and release events.
void Java_com_gameloft_android_ANMP_GloftG4HM_GL2JNILib_nativeSetPowerARightJoystick(JNIEnv *, jclass, jfloat x, jfloat y)
{
    glf::App::GetInstance()->rightStickX = x;
    glf::App::GetInstance()->rightStickY = y;
    if (glf::App::GetInstance()->rightStickX != 0 || glf::App::GetInstance()->rightStickY != 0) {
        if (!m_PowerA_RDpad_Pressed) {
            m_PowerA_RDpad_Pressed = true;
            glf::Gamepad *gamepad = glf::App::GetInstance()->GetInputMgr()->GetGamepad(0);
            float touchX = glf::App::GetInstance()->rightStickX;
            float touchY = glf::App::GetInstance()->rightStickY;
            gamepad->RaiseTouchEvent(0, glf::INPUT_EVENT_TOUCH_PRESSED, 0, touchX, touchY, true);
            m_PowerA_RDpad_Release = false;
        }
        glf::Gamepad *gamepad = glf::App::GetInstance()->GetInputMgr()->GetGamepad(0);
        float touchX = glf::App::GetInstance()->rightStickX;
        float touchY = glf::App::GetInstance()->rightStickY;
        gamepad->RaiseTouchEvent(0, glf::INPUT_EVENT_TOUCH_MOVED, 0, touchX, touchY, true);
    }
    if (glf::App::GetInstance()->rightStickX == 0 && glf::App::GetInstance()->rightStickY == 0) {
        if (!m_PowerA_RDpad_Release) {
            m_PowerA_RDpad_Release = true;
            glf::Gamepad *gamepad = glf::App::GetInstance()->GetInputMgr()->GetGamepad(0);
            float touchX = glf::App::GetInstance()->rightStickX;
            float touchY = glf::App::GetInstance()->rightStickY;
            gamepad->RaiseTouchEvent(0, glf::INPUT_EVENT_TOUCH_RELEASED, 0, touchX, touchY, true);
            m_PowerA_RDpad_Pressed = false;
        }
    }
}

void Java_com_gameloft_android_ANMP_GloftG4HM_GL2JNILib_nativeSetPowerAConnected(JNIEnv *, jclass, jint isConnected)
{
    if (Application::s_application)
        Application::s_application->setPowerAConnected(isConnected);
}

void Java_com_gameloft_android_ANMP_GloftG4HM_GL2JNILib_nativeSetGangster4ButtonSwitch(JNIEnv *, jclass, jint isEnabled)
{
    if (Application::s_application)
        Application::s_application->setGangster4ButtonEnabled(isEnabled);
}

}
