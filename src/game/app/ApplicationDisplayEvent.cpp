// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
//
// Application::OnEventDisplay, apart from Application.cpp because AddEvent is expanded in it. Member
// names are inferred from use; unknown_ members are named after their offset.

#include "ApplicationTracking.h"

extern "C" int printf(const char *format, ...);

namespace glf {

template <class T>
struct Point {
    T x;
    T y;
};

struct CoreEvent {
    int type;
};

// The enumerator names follow the messages that the function prints.
struct DisplayEvent : public CoreEvent {
    enum State { CONNECTING, CONNECTED, DISCONNECTING, DISCONNECTED, STATE_4 };

    Point<unsigned short> resolutions[16];
    unsigned char selectedResolution;
    unsigned char display;
    unsigned char resolutionCount;
    unsigned char state;
};

class App {
public:
    virtual ~App();

private:
    unsigned char unknown_00004[96916];
};

}

extern bool gIsIPad3;
extern float gIPad3Scale;
extern double g_trackingAirplayStartTime;
extern unsigned int g_trakingRespectLevel;

// The copy of AddEvent that retail keeps at 0x41a524 for event 20977 with the value 20979. It has no
// name in retail, so this one is inferred.
void addAirplayEndEvent(glot::TrackingManager *manager, double seconds, unsigned int respectLevel);

class Application : public glf::App {
public:
    bool OnEventDisplay(const glf::DisplayEvent &event);
    bool IsResolutionSupported(const glf::Point<unsigned short> &resolution);
    static unsigned int getTime();

private:
    unsigned char unknown_17a98[126];
    bool m_secondScreenConnected;
    unsigned char unknown_17b17[21];
    int m_secondScreenWidth;
    int m_secondScreenHeight;
    unsigned char unknown_17b34[12];
    int unknown_17b40;
    int unknown_17b44;
};

// Chooses a resolution for a second screen, and reports how long the screen was in use.
bool Application::OnEventDisplay(const glf::DisplayEvent &event)
{
    switch (event.state) {
    case glf::DisplayEvent::CONNECTED:
        printf("CONNECTED\n");
        if (event.display == 1) {
            float scale = 1.0f;
            if (gIsIPad3)
                scale = gIPad3Scale;
            m_secondScreenWidth = event.resolutions[event.selectedResolution].x * scale;
            m_secondScreenHeight = event.resolutions[event.selectedResolution].y * scale;
            unknown_17b40 = m_secondScreenWidth * 0.025f;
            unknown_17b44 = m_secondScreenHeight * 0.025f;
            m_secondScreenConnected = true;
            g_trackingAirplayStartTime = getTime();
            glot::TrackingManager::GetInstance()->AddEvent(20977, glot::eventPriorityNormal, 20978, 0,
                g_trakingRespectLevel, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0);
        }
        break;
    case glf::DisplayEvent::DISCONNECTING:
        printf("DISCONNECTING\n");
        if (event.display == 1) {
            m_secondScreenWidth = 0;
            m_secondScreenHeight = 0;
            unknown_17b40 = 0;
            unknown_17b44 = 0;
            m_secondScreenConnected = false;
            addAirplayEndEvent(glot::TrackingManager::GetInstance(),
                (getTime() - g_trackingAirplayStartTime) / 1000.0, g_trakingRespectLevel);
        }
        return true;
    case glf::DisplayEvent::DISCONNECTED:
        printf("\n\n\n\n\n\nDISCONNECTED\n\n\n\n\n\n");
        if (event.display == 1)
            addAirplayEndEvent(glot::TrackingManager::GetInstance(),
                (getTime() - g_trackingAirplayStartTime) / 1000.0, g_trakingRespectLevel);
        break;
    case glf::DisplayEvent::CONNECTING:
        printf("CONNECTING\n");
        if (event.display == 1) {
            int best = -1;
            for (int i = 0; i < event.resolutionCount; ++i) {
                if (IsResolutionSupported(event.resolutions[i])) {
                    if (event.resolutions[i].y == 720) {
                        best = i;
                        break;
                    }
                    if (best == -1 || event.resolutions[i].x > event.resolutions[best].x)
                        best = i;
                }
            }
            if (best != -1) {
                const_cast<glf::DisplayEvent &>(event).selectedResolution = best;
                return true;
            }
        }
        break;
    case glf::DisplayEvent::STATE_4:
        break;
    default:
        return false;
    }
    return true;
}
