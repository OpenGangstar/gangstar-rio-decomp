// FLAGS: -O3 -fno-strict-aliasing -fsigned-char --param inline-unit-growth=0 --param large-unit-insns=505
// The inlining limit is fitted (500 to 510 give the same bytes); only the matching bytes support it. It stands for the
// size of retail's file, which used up GCC's limit for the growth of a file.
#include "LightZoneInfoLibrary.h"

namespace std {

template<> LightValues *_Vector_base<LightValues, allocator<LightValues> >::_M_allocate(size_t count);

// The growth of the vector of lights, written for this type alone. push_back() has already found the storage full, so GCC
// drops the first branch after its branch estimates. The library compares the two end pointers here. This file compares size
// and capacity instead, which is a stand-in: GCC then estimates the growth as likely enough to keep the vector's address
// and the new storage in registers, as retail does. It serves as a branch hint, and it is the only one in this function.
// With the pointer comparison the function has 776 or 784 bytes in this file. The merged file
// nonmatching/rendering/LightsManagerMergedDeserialize.cpp gives retail's bytes with the original library and the same
// text of addLight().
template<> inline void vector<LightValues>::_M_insert_aux(iterator position, const LightValues &value)
{
    if (size() != capacity()) {
        _M_impl.construct(_M_impl._M_finish, *(_M_impl._M_finish - 1));
        ++_M_impl._M_finish;
        LightValues copy = value;
        std::copy_backward(position.base(), _M_impl._M_finish - 2, _M_impl._M_finish - 1);
        *position = copy;
    } else {
        const size_t length = _M_check_len(size_t(1), "vector::_M_insert_aux");
        const size_t before = position - begin();
        LightValues *newStart(_M_allocate(length));
        LightValues *newFinish(newStart);
        _M_impl.construct(newStart + before, value);
        newFinish = 0;
        newFinish = std::__uninitialized_move_a(_M_impl._M_start, position.base(), newStart, _M_get_Tp_allocator());
        ++newFinish;
        newFinish = std::__uninitialized_move_a(position.base(), _M_impl._M_finish, newFinish, _M_get_Tp_allocator());
        std::_Destroy(_M_impl._M_start, _M_impl._M_finish, _M_get_Tp_allocator());
        _M_deallocate(_M_impl._M_start, _M_impl._M_end_of_storage - _M_impl._M_start);
        _M_impl._M_start = newStart;
        _M_impl._M_finish = newFinish;
        _M_impl._M_end_of_storage = newStart + length;
    }
}

}

// Stand-ins for the shared copies that retail keeps out of line, at 0x5152fc and 0x515288. Without them GCC would expand
// other calls in addLight().
extern template void std::vector<GameString>::push_back(const GameString &);
extern template std::vector<GameString>::~vector();

void LightZoneInfo::addLight(std::string name)
{
    GameString newName(name.c_str());
    if (newName.empty()) {
        glf::Console::Println("Light Name is empty, make sure to press \"enter\" on the name field before pressing the "
                              "create button\n");
        return;
    }
    for (int i = 0; static_cast<unsigned int>(i) < lightNames.size(); ++i) {
        if (lightNames[i] == newName) {
            glf::Console::Println("Light Name is a duplicate, Light not Created!\n");
            return;
        }
    }
    lightNames.push_back(newName);
    for (int i = 0; static_cast<unsigned int>(i) < times.size(); ++i)
        times[i].lights.push_back(LightValues());
}
