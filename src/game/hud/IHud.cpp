class IHud {
public:
    virtual ~IHud() = 0;
    virtual bool isVisible() const;
    virtual bool isWalkingHud() const;
    virtual bool isDrivingHud() const;
    virtual bool isFlyingHud() const;

private:
    bool visible;
};

bool IHud::isVisible() const
{
    return visible;
}

bool IHud::isWalkingHud() const
{
    return false;
}

bool IHud::isDrivingHud() const
{
    return false;
}

bool IHud::isFlyingHud() const
{
    return false;
}
