// FLAGS: -O3 -fno-strict-aliasing -fsigned-char

class AdpcmState {
public:
    AdpcmState();
    ~AdpcmState();

private:
    short m_predictor;
    unsigned char m_stepIndex;
};

AdpcmState::AdpcmState()
    : m_predictor(-1), m_stepIndex(0)
{
}

AdpcmState::~AdpcmState()
{
}
