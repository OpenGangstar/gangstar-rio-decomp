// FLAGS: -O3 -fstack-protector -fno-strict-aliasing -fsigned-char
// Loader of the kinds of objects.

#define GAME_LIBRARY_CONTAINERS
#define GAME_INLINE_STRING_RELEASE
#define GAME_VECTOR_COPY
#include "GameObjectManager.h"

namespace std {

struct random_access_iterator_tag;

template <bool IsMove, bool IsSimple, class Category>
struct __copy_move {
    template <class T>
    static T *__copy_m(const T *first, const T *last, T *result);
};

template <>
inline int *__copy_m(const int *first, const int *last, int *result)
{
    return __copy_move<false, true, random_access_iterator_tag>::__copy_m(first, last, result);
}

template <>
inline int *__copy_m(int *first, int *last, int *result)
{
    return __copy_move<false, true, random_access_iterator_tag>::__copy_m(first, last, result);
}

}

namespace Structs {
inline GameObjectBasic::GameObjectBasic() {}
inline GameObjectBasic::~GameObjectBasic() {}
}

void GameObjectManager::LoadMetatypes()
{
    ResStream buffer("./metatypes.gmap", 1);
    DataStream stream(buffer, DataStream::LittleEndian);
    metatypes.resize(stream.ReadInt());
    for (int i = 0; i < metatypes.size(); ++i) {
        MetatypeInfo &info = metatypes[i];
        info.size = stream.ReadInt();
        info.data = CustomAlloc(info.size, "../../project_vs2008/../sources_spec/Game/World/GameObjectManager.cpp", 609, 2);
        stream.Read(info.data, info.size);
        BufferStream dataBuffer(1, info.size, info.data);
        DataStream dataStream(dataBuffer, DataStream::LittleEndian);
        Structs::GameObjectBasic basic;
        basic.Read(dataStream);
        dataStream.Seek(0, 0);
        info.unknown_24 = basic.unknown_0c;
        info.type = dataStream.ReadInt();
        info.poolMinimumSize = basic.unknown_38;
        info.unknown_32 = basic.unknown_3c;
        info.isVehicle = basic.unknown_24;
        info.nameLength = dataStream.ReadInt();
        info.name = dataBuffer.GetPtr();
    }
}
