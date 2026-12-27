// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
extern float gZBufferOffsetFactor;

float GetZBufferOffsetFactor()
{
    return gZBufferOffsetFactor;
}
