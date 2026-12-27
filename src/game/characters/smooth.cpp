// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
extern "C" float fabsf(float value);

class GS3DStuff {
public:
    static float s_dt; // Milliseconds.
};

// Moves a value towards its target when they are further apart than one step.
void smooth(float &value, float target, float speed)
{
    float step = (unsigned int)GS3DStuff::s_dt * 0.001f;
    step *= speed;
    float difference = value - target;
    if (fabsf(difference) > step)
        value = target + (difference > 0.0f ? step : -step);
}
