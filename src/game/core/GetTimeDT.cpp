// Elapsed time between two stamps, never negative.
double GetTimeDT(double start, double end)
{
    double elapsed = end - start;
    if (elapsed >= 0.0)
        return elapsed;
    return 0.0;
}
