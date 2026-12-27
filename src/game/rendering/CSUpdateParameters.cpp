// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
// Field meanings are unknown.
class CSUpdateParameters {
public:
    CSUpdateParameters();
    ~CSUpdateParameters();

private:
    int unknown_00;
    bool unknown_04;
    int unknown_08[2];
    float unknown_10;
    int unknown_14[2];
    float unknown_1c;
};

CSUpdateParameters::CSUpdateParameters()
    : unknown_00(0), unknown_04(false), unknown_10(1.0f), unknown_1c(0.0f)
{
}

CSUpdateParameters::~CSUpdateParameters()
{
}
