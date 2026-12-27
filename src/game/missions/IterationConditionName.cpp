// FLAGS: -fno-strict-aliasing
extern "C" int strcmp(const char *left, const char *right);

// Partial layout: only the name is known.
class LevelObject {
public:
    unsigned char unknown_00[48];
    const char *name;
};

class IterationConditionName {
public:
    virtual bool IsRespected(LevelObject &object, int index) const;

private:
    const char *name;
};

bool IterationConditionName::IsRespected(LevelObject &object, int) const
{
    if (!object.name)
        return false;
    return strcmp(name, object.name) == 0;
}
