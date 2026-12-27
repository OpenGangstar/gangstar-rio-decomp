void CustomFree(void *memory, int hint);

void GlitchFree(void *memory)
{
    CustomFree(memory, 0);
}
