// FLAGS: -fno-strict-aliasing
extern "C" void *memcpy(void *destination, const void *source, unsigned int size);

namespace glitch {
namespace core {
template <class T> struct vector3d {
    vector3d(T x, T y, T z) : X(x), Y(y), Z(z) {}
    vector3d operator+(const vector3d &other) const
    {
        return vector3d(X + other.X, Y + other.Y, Z + other.Z);
    }

    T X, Y, Z;
};

template <class T> class CMatrix4 {
public:
    CMatrix4() : definitelyIdentityMatrix(false) { makeIdentity(); }
    CMatrix4 &operator=(const CMatrix4 &other)
    {
        memcpy(this, &other, 65); // sixteen elements and the flag
        return *this;
    }
    CMatrix4 &makeIdentity();
    CMatrix4 &setRotationRadians(const vector3d<T> &rotation);
    void rotateVect(vector3d<T> &value) const
    {
        const vector3d<T> tmp = value;
        value.X = tmp.X * M[0] + tmp.Y * M[4] + tmp.Z * M[8];
        value.Y = tmp.X * M[1] + tmp.Y * M[5] + tmp.Z * M[9];
        value.Z = tmp.X * M[2] + tmp.Y * M[6] + tmp.Z * M[10];
    }
    void setTranslation(const vector3d<T> &value)
    {
        M[12] = value.X;
        M[13] = value.Y;
        M[14] = value.Z;
        definitelyIdentityMatrix = false;
    }

private:
    T M[16];
    bool definitelyIdentityMatrix;
};
}
namespace video {
class IVideoDriver;
}
}

glitch::video::IVideoDriver *GetVideoDriver();

typedef glitch::core::vector3d<float> Vector3;
typedef glitch::core::CMatrix4<float> Matrix4;

// Sprite data holds its 16-bit fields without alignment.
struct __attribute__((packed)) SpriteFrame {
    unsigned char unknown_00[20];
    short firstModule;
};

struct __attribute__((packed)) SpriteFrameModule {
    unsigned short module;
};

struct __attribute__((packed)) SpriteModule {
    unsigned char unknown_00[6];
    short width;
    short height;
};

class ASprite {
public:
    const SpriteFrame *GetFrame(int frame) const;
    const SpriteFrameModule *GetFModule(int index) const;
    const SpriteModule *GetModule(int module) const;
    void PaintFrame(int frame, int x, int y, int flags) const;

    static Matrix4 s_global_transform;
};

class TargetMarker {
public:
    TargetMarker();
    ~TargetMarker();
    // Stand-in for users elsewhere in the retail file: without used GCC does not emit this function.
    __attribute__((used)) static TargetMarker *getInstance()
    {
        static TargetMarker map;
        return &map;
    }
    void init(ASprite *sprite, int frame, int unused);
    void draw() const;

private:
    ASprite *sprite;
    int frame;
    float unknown_08;
    float unknown_0c;
    bool enabled;
    int x;
    int y;
};

TargetMarker::TargetMarker()
    : sprite(0), unknown_08(0.0f), unknown_0c(0.0f), enabled(true), x(0), y(0)
{
}

TargetMarker::~TargetMarker()
{
}

void TargetMarker::init(ASprite *newSprite, int newFrame, int)
{
    sprite = newSprite;
    frame = newFrame;
}

// Draws the marker turned by unknown_08 around its position.
void TargetMarker::draw() const
{
    if (!enabled)
        return;

    GetVideoDriver();
    const SpriteFrame *spriteFrame = sprite->GetFrame(frame);
    const SpriteFrameModule *frameModule = sprite->GetFModule(spriteFrame->firstModule);
    const SpriteModule *module = sprite->GetModule(frameModule->module);
    int centerX = x;
    int centerY = y;
    Matrix4 transform;
    transform.setRotationRadians(Vector3(0.0f, 0.0f, unknown_08));
    Vector3 translation(-centerX, -centerY, 0.0f);
    transform.rotateVect(translation);
    transform.setTranslation(translation + Vector3(centerX, centerY, 0.0f));
    ASprite::s_global_transform = transform;
    sprite->PaintFrame(frame, x - (module->width >> 1), y - (module->height >> 1), 0);
    ASprite::s_global_transform = Matrix4();
}
