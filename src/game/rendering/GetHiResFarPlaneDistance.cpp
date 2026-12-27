// FLAGS: -O3 -fno-strict-aliasing
extern float gHiResFarDistance;

float GetHiResFarPlaneDistance()
{
    return gHiResFarDistance;
}
