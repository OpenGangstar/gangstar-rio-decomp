extern int gPatternLength;
extern const signed char *gPattern;

bool IsNeonVisible(int &frame)
{
    return gPattern[frame++ % gPatternLength] != 0;
}
