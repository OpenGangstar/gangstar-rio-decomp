// FLAGS: -fno-strict-aliasing
namespace glf { class InputManager; }

class IUpdatable {
public:
    virtual ~IUpdatable() {}
    virtual void update(double time) = 0;
    virtual bool canUpdate() const;
};

class GyroscopeBase : public IUpdatable {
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
    virtual ~GyroscopeBaseGlf() {}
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
