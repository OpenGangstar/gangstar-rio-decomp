struct timeval {
    long tv_sec;
    long tv_usec;
};

extern "C" int gettimeofday(timeval *time, void *zone);

double _GetTime()
{
    timeval now;
    gettimeofday(&now, 0);
    return now.tv_sec + now.tv_usec * 0.000001;
}
