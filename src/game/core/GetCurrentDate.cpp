// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
extern "C" long time(long *result);

void GetCurrentDate(long &date)
{
    date = time(0);
}
