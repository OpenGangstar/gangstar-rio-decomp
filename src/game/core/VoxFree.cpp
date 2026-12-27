void CustomFree(void *memory, int hint);

void VoxFree(void *memory)
{
    CustomFree(memory, 0);
}
