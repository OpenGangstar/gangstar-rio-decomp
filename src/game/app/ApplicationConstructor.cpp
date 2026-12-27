// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
//
// Member names are inferred from use; unknown_ members are named after their offset.

namespace glf {

class App {
public:
    enum CreationFlag { CREATION_DEFAULT };

    App(CreationFlag flag);
    virtual ~App();

    static App *GetInstance();

private:
    unsigned char unknown_00004[96916];
};

}

extern bool XPERIAisSTU;
extern bool isSlideChange;
extern bool isKeyEnabled;

// The head of a circular list, as in the GNU library.
struct ListNode {
    ListNode() : next(this), previous(this) {}

    ListNode *next;
    ListNode *previous;
};

class Application : public glf::App {
public:
    Application();
    virtual ~Application();

    void cleanAllPressedGamePadBtns();
    void cleanAllReleasedGamePadBtns();

    static Application *s_application;

private:
    bool unknown_17a98;
    ListNode m_updatables;
    ListNode m_sceneDrawables;
    ListNode m_hudDrawables;
    ListNode m_eventReceivers;
    void *m_device;
    unsigned char unknown_17ac0[16];
    int unknown_17ad0;
    int unknown_17ad4;
    int unknown_17ad8;
    int unknown_17adc;
    int unknown_17ae0;
    int unknown_17ae4;
    int unknown_17ae8;
    int unknown_17aec;
    int unknown_17af0;
    int unknown_17af4;
    bool unknown_17af8;
    bool unknown_17af9;
    int unknown_17afc;
    unsigned char unknown_17b00[12];
    float unknown_17b0c;
    int unknown_17b10;
    bool m_drawAll;
    bool m_soundNeedsInit;
    bool unknown_17b16;
    int unknown_17b18;
    int m_deviceOrientation;
    bool unknown_17b20;
    void *unknown_17b24;
    void *m_secondScreen;
    int unknown_17b2c;
    int unknown_17b30;
    float unknown_17b34;
    float unknown_17b38;
    bool m_renderingOnSecondScreen;
    int m_secondScreenWidth;
    int m_secondScreenHeight;
    bool m_soundThreadRunning;
    bool m_landscapeReversed;
    int unknown_17b4c;
    int unknown_17b50;
    ListNode m_delayedTasks;
    bool m_gangster4ButtonEnabled;
    int m_powerAConnected;
};

Application::Application()
    : glf::App(CREATION_DEFAULT),
      unknown_17a98(false),
      m_device(0),
      unknown_17ad0(0),
      unknown_17ad4(0),
      unknown_17ad8(0),
      unknown_17ae0(0),
      unknown_17ae4(0),
      unknown_17ae8(0),
      unknown_17aec(0),
      unknown_17af0(0),
      unknown_17af4(0),
      unknown_17af8(false),
      unknown_17af9(false),
      unknown_17afc(0),
      unknown_17b0c(0.0f),
      unknown_17b10(0),
      m_drawAll(false),
      m_soundNeedsInit(true),
      unknown_17b16(false),
      unknown_17b18(0),
      m_deviceOrientation(0),
      unknown_17b20(false),
      unknown_17b24(0),
      m_secondScreen(0),
      unknown_17b2c(0),
      unknown_17b30(0),
      unknown_17b34(1.0f),
      unknown_17b38(1.0f),
      m_renderingOnSecondScreen(false),
      m_secondScreenWidth(0),
      m_secondScreenHeight(0),
      m_soundThreadRunning(false),
      m_landscapeReversed(false),
      unknown_17b50(0),
      m_gangster4ButtonEnabled(false),
      m_powerAConnected(0)
{
    s_application = this;
    glf::App::GetInstance();
    XPERIAisSTU = false;
    glf::App::GetInstance();
    isSlideChange = false;
    glf::App::GetInstance();
    isKeyEnabled = false;
    cleanAllPressedGamePadBtns();
    cleanAllReleasedGamePadBtns();
}
