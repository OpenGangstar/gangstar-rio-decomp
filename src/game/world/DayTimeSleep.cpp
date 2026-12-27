// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
namespace glf {

class Console {
public:
    static void Println(const char *format, ...);
};

}

// Partial layout.
class DayTime {
public:
    static DayTime &Get()
    {
        static DayTime s_dayTime;
        return s_dayTime;
    }

    DayTime();
    virtual ~DayTime();
    void setTime(int hour, int minute);
    int getHour() const;
    float getTime() const;
    void Sleep();

private:
    static const int OneHour = 3600000;
    static const int OneDay = 86400000;

    static int hourOf(int time) { return time % OneDay / OneHour; }

    // Milliseconds.
    static int DawnStart;
    static int DawnDuration;
    static int DuskDuration;
    static int DayDuration;
    static int NightStart;
    static int NightDuration;

    unsigned char unknown_004[0x1a4];
};

// Jumps from the day to the matching time of the night, or from the night to that of the day.
void DayTime::Sleep()
{
    glf::Console::Println("Sleep...\n");
    const float time = Get().getTime();
    glf::Console::Println("\ttime: %f\n", Get().getTime());
    glf::Console::Println("\thour: %2i\n", Get().getHour());

    const int night = NightStart % OneDay / OneHour;
    const int day = DawnStart % OneDay / OneHour;
    const int night_hours = NightDuration / OneHour;
    const int day_hours = (DawnDuration + DayDuration + DuskDuration) / OneHour;
    glf::Console::Println("\tNight[%i..%i] (%i)\n", night, night + night_hours, night_hours);
    glf::Console::Println("\tDay[%i..%i] (%i)\n", day, day + day_hours, day_hours);

    const int hour = Get().getHour();
    if (time >= day && time < day + day_hours) {
        glf::Console::Println("\tstate: Day\n");
        const float ratio = (float)(hour - day) / day_hours;
        const int jump = (int)(night_hours * ratio);
        Get().setTime(night + jump, 10);
        glf::Console::Println("\tjump: %i (% f)\n", jump, ratio);
        glf::Console::Println("Jump from day %i to night %i\n", hour, Get().getHour());
    } else {
        glf::Console::Println("\tstate: Night\n");
        float ratio;
        if (hour >= night && hour < 24)
            ratio = (float)(24 - hour) / night_hours;
        else
            ratio = (float)(24 - night - day + hour) / night_hours;
        const int jump = (int)(day_hours * ratio);
        Get().setTime(day + jump, 10);
        glf::Console::Println("\tjump: %i (% f)\n", jump, ratio);
        glf::Console::Println("Jump from night %i to day %i\n", hour, Get().getHour());
    }
}
