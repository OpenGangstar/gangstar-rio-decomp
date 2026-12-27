// Interface shared by all mission conditions. Only header inlines exist, so
// every file that defines a condition emits these functions.
class IMissionCondition {
public:
    virtual ~IMissionCondition() {}
    virtual bool evaluate(int elapsed) = 0;
    virtual void draw() = 0;
    virtual int cause() const { return -1; }
};

// The smallest condition in this file: it makes the compiler emit the
// interface's vtable and inline functions.
class MissionConditionBase : public IMissionCondition {
public:
    MissionConditionBase();
};

MissionConditionBase::MissionConditionBase()
{
}
