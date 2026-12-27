// FLAGS: -O3 -fno-strict-aliasing -fsigned-char

bool util_number_is_power_2(unsigned int value)
{
    if (value == 0)
        return false;
    return (value | (value - 1)) == (value ^ (value - 1));
}
