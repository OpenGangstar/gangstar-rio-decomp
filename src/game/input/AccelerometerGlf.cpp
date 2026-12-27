// FLAGS: -fno-strict-aliasing
namespace glf { class InputManager; }

class AccelerometerBase {
public:
    AccelerometerBase();
    virtual ~AccelerometerBase();
    virtual void update(double time);
    virtual bool canUpdate() const;
    virtual void moved(float x, float y, float z);

private:
    unsigned char unknown_04[72];
};

class AccelerometerGlf : public AccelerometerBase {
public:
    AccelerometerGlf(glf::InputManager &input);
    virtual ~AccelerometerGlf();
    virtual void update(double time);
    virtual void moved(float x, float y, float z);

private:
    glf::InputManager &input;
};

AccelerometerGlf::AccelerometerGlf(glf::InputManager &input) : input(input)
{
}

AccelerometerGlf::~AccelerometerGlf()
{
}

void AccelerometerGlf::update(double time)
{
    AccelerometerBase::update(time);
}

void AccelerometerGlf::moved(float x, float y, float z)
{
    AccelerometerBase::moved(-x, -y, -z);
}
