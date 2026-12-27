// FLAGS: -fno-strict-aliasing -fsigned-char
class LevelObject;

class Interaction {
public:
    Interaction();
    Interaction(LevelObject *object, int a, int b, int c, int d, float value);

private:
    LevelObject *object;
    int unknown_04;
    int unknown_08;
    int unknown_0c;
    int unknown_10;
    float unknown_14;
};

Interaction::Interaction()
    : object(0), unknown_04(-1), unknown_08(-1), unknown_0c(-1), unknown_10(-1), unknown_14(-1.0f)
{
}

Interaction::Interaction(LevelObject *object, int a, int b, int c, int d, float value)
    : object(object), unknown_04(a), unknown_08(b), unknown_0c(c), unknown_10(d), unknown_14(value)
{
}
