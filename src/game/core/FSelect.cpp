// FLAGS: -fno-strict-aliasing -fsigned-char
// Returns a when the condition is not negative, otherwise b.
float FSelect(float condition, float a, float b)
{
    return condition >= 0.0f ? a : b;
}
