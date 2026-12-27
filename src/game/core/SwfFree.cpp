void CustomFree(void *memory, int flags);

void SwfFree(void *memory)
{
    CustomFree(memory, 0);
}
