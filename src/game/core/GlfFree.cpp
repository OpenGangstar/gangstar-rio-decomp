void CustomFree(void *memory, int flags);

void GlfFree(void *memory)
{
    CustomFree(memory, 0);
}
