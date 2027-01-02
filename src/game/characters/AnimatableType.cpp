// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
// Reused from gangstar-mv-decomp (src/game/core/CameraManager.cpp) and adapted to Rio,
// which has no mode 4.
namespace glitch {
namespace core {

template <typename T>
struct vector3d {
    vector3d(T x, T y, T z) : X(x), Y(y), Z(z) {}
    vector3d &operator=(const vector3d &other)
    {
        X = other.X;
        Y = other.Y;
        Z = other.Z;
        return *this;
    }

    T X, Y, Z;
};

}
}

template <typename T>
class AnimatableType {
public:
    void update(float elapsed);

private:
    enum { ONCE = 1, LOOP = 2, PING_PONG = 3 };

    T start;
    T end;
    T current;
    float progress;
    int interpolationMode;
    bool interpolate;
    float duration;
};

template <typename T>
void AnimatableType<T>::update(float elapsed)
{
    switch (interpolationMode) {
    case ONCE:
        if (duration > 0.0f)
            progress += elapsed / duration;
        if (progress > 1.0f || duration <= 0.0f)
            progress = 1.0f;
        break;
    case LOOP:
        if (duration > 0.0f)
            progress += elapsed / duration;
        if (progress > 1.0f || duration <= 0.0f)
            progress = 0.0f;
        break;
    case PING_PONG:
        if (interpolate) {
            if (duration > 0.0f)
                progress += elapsed / duration;
            if (progress > 1.0f || duration <= 0.0f) {
                interpolate = false;
                progress = 1.0f;
            }
        } else {
            if (duration > 0.0f)
                progress -= elapsed / duration;
            if (progress < 0.0f || duration <= 0.0f) {
                interpolate = true;
                progress = 0.0f;
            }
        }
        break;
    default:
        return;
    }
    current = T(start.X + (end.X - start.X) * progress, start.Y + (end.Y - start.Y) * progress,
                start.Z + (end.Z - start.Z) * progress);
}

// Retail has this instance as a separate function.
template void AnimatableType<glitch::core::vector3d<float> >::update(float elapsed);
