// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
extern bool g_useProfilerScope;
extern bool g_useVoxProfiler;

bool UseVoxProfiler()
{
    return g_useProfilerScope && g_useVoxProfiler;
}
