// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
class MenuFlash;

void SetNotNull(MenuFlash *&target, MenuFlash *value)
{
    if (value)
        target = value;
}
