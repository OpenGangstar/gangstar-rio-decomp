// FLAGS: -fno-strict-aliasing
namespace glf { class InputManager; }

class GyroscopeBase {
public:
    GyroscopeBase();
    virtual ~GyroscopeBase();
    virtual void update(double time);
    void clearAll();

private:
    unsigned char unknown_04[12];
};

class GyroscopeBaseGlf : public GyroscopeBase {
public:
    GyroscopeBaseGlf(glf::InputManager &input);
    __attribute__((used)) virtual ~GyroscopeBaseGlf() {}
    virtual void update(double time);

private:
    glf::InputManager &input;
};

GyroscopeBaseGlf::GyroscopeBaseGlf(glf::InputManager &input) : input(input)
{
    clearAll();
}

void GyroscopeBaseGlf::update(double time)
{
    GyroscopeBase::update(time);
}
