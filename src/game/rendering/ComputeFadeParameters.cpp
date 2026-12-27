// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
//
// ComputeFadeParameters turns a fade range into depths after projection.
// The start goes through a helper that takes a reference; the end is written out. That gives retail's
// operand order of both products.

extern "C" void __assert2(const char *file, int line, const char *function, const char *expression);

namespace glitch {
namespace core {
template <class T> class CMatrix4 {
public:
    T operator[](int index) const { return M[index]; }

private:
    T M[16];
};
}

namespace scene {
// The slots follow the retail virtual table; most names are unknown.
class ICameraSceneNode {
public:
    virtual void unknown_000();
    virtual void unknown_004();
    virtual void unknown_008();
    virtual void unknown_00c();
    virtual void unknown_010();
    virtual void unknown_014();
    virtual void unknown_018();
    virtual void unknown_01c();
    virtual void unknown_020();
    virtual void unknown_024();
    virtual void unknown_028();
    virtual void unknown_02c();
    virtual void unknown_030();
    virtual void unknown_034();
    virtual void unknown_038();
    virtual void unknown_03c();
    virtual void unknown_040();
    virtual void unknown_044();
    virtual void unknown_048();
    virtual void unknown_04c();
    virtual void unknown_050();
    virtual void unknown_054();
    virtual void unknown_058();
    virtual void unknown_05c();
    virtual void unknown_060();
    virtual void unknown_064();
    virtual void unknown_068();
    virtual void unknown_06c();
    virtual void unknown_070();
    virtual void unknown_074();
    virtual void unknown_078();
    virtual void unknown_07c();
    virtual void unknown_080();
    virtual void unknown_084();
    virtual void unknown_088();
    virtual void unknown_08c();
    virtual void unknown_090();
    virtual void unknown_094();
    virtual void unknown_098();
    virtual void unknown_09c();
    virtual void unknown_0a0();
    virtual void unknown_0a4();
    virtual void unknown_0a8();
    virtual void unknown_0ac();
    virtual void unknown_0b0();
    virtual void unknown_0b4();
    virtual void unknown_0b8();
    virtual void unknown_0bc();
    virtual void unknown_0c0();
    virtual void unknown_0c4();
    virtual void unknown_0c8();
    virtual void unknown_0cc();
    virtual void unknown_0d0();
    virtual void unknown_0d4();
    virtual void unknown_0d8();
    virtual void unknown_0dc();
    virtual void unknown_0e0();
    virtual void unknown_0e4();
    virtual void unknown_0e8();
    virtual void unknown_0ec();
    virtual void unknown_0f0();
    virtual void unknown_0f4();
    virtual const core::CMatrix4<float> &getProjectionMatrix() const;
    virtual void unknown_0fc();
    virtual void unknown_100();
    virtual void unknown_104();
    virtual void unknown_108();
    virtual void unknown_10c();
    virtual void unknown_110();
    virtual float getNearValue() const;
    virtual float getFarValue() const;
};
}

void intrusive_ptr_release(const scene::ICameraSceneNode *node);
}

namespace boost {
template <class T> class intrusive_ptr {
public:
    intrusive_ptr() : px(0) {}
    ~intrusive_ptr()
    {
        if (px)
            intrusive_ptr_release(px);
    }
    T *get() const { return px; }
    T *operator->() const
    {
        px != 0 ? (void)0
                : __assert2("../../lib/glitch/include/boost/smart_ptr/intrusive_ptr.hpp", 166, __PRETTY_FUNCTION__, "px != 0");
        return px;
    }

private:
    T *px;
};
}

// Depth after projection where the fade ends and the inverse of its length.
struct FadeParameters {
    float end;
    float inverseLength;
};

static inline float projectDepth(const glitch::core::CMatrix4<float> &projection, const float &depth)
{
    return projection[14] + projection[10] * depth;
}

FadeParameters ComputeFadeParameters(const boost::intrusive_ptr<glitch::scene::ICameraSceneNode> &camera, float start,
                                     float end, bool fromNearPlane)
{
    float startDepth;
    if (fromNearPlane) {
        const float nearValue = camera->getNearValue();
        const float range = camera->getFarValue() - nearValue;
        startDepth = -(nearValue + start * range);
        end = -(nearValue + end * range);
    } else {
        const float farValue = -camera->getFarValue();
        startDepth = start * farValue;
        end = end * farValue;
    }

    const glitch::core::CMatrix4<float> &projection = camera->getProjectionMatrix();
    start = projectDepth(projection, startDepth);
    end = projection[14] + end * projection[10];
    float length = end - start;
    if (length < 0.01f)
        length = 0.01f;

    FadeParameters parameters;
    parameters.end = end;
    parameters.inverseLength = 1.0f / length;
    return parameters;
}
