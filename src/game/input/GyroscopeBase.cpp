class IUpdatable {
public:
    virtual ~IUpdatable() {}
    virtual void update(double elapsed) = 0;
    virtual bool canUpdate() const;
};

class GyroscopeBase : public IUpdatable {
public:
    GyroscopeBase();
    virtual ~GyroscopeBase();
    void clearAll();
    virtual void update(double elapsed);
    bool isGyroscopeEnable();
    bool enableGyro();
    void disableGyro();
    void drawGyro();

private:
    float unknown_04;
    float unknown_08;
    float unknown_0c;
};

GyroscopeBase::GyroscopeBase()
{
    GyroscopeBase::clearAll();
}

GyroscopeBase::~GyroscopeBase()
{
    GyroscopeBase::disableGyro();
}

void GyroscopeBase::clearAll()
{
    unknown_04 = 0.0f;
    unknown_08 = 0.0f;
    unknown_0c = 0.0f;
}

void GyroscopeBase::update(double)
{
    GyroscopeBase::clearAll();
}

bool GyroscopeBase::isGyroscopeEnable()
{
    return false;
}

bool GyroscopeBase::enableGyro()
{
    return false;
}

void GyroscopeBase::disableGyro()
{
}

void GyroscopeBase::drawGyro()
{
}
