extern "C" float fmodf(float value, float divisor);

float FSelect(float value, float positive, float negative);

// Wraps a playback time into the range [0, end - start).
float PlayPolicy_Loop(float start, float end, float time)
{
    float length = end - start;
    if (time >= 0.0f)
        return fmodf(time, length);
    float wrapped = fmodf(time + length, length);
    return wrapped + FSelect(wrapped, 0.0f, length);
}
