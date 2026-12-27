// FLAGS: -O3 -fno-strict-aliasing -fsigned-char --param inline-unit-growth=0 --param large-unit-insns=900
//
// Adds the settings of a zone for another hour.
//
// Retail calls the resize of the lights and the assignment of TimedValues, so the header only declares both here.
//
// The copy constructor of TimedValues is expanded only in the second copy loop, because the original file had
// reached GCC's limit for the growth of a file. The two --param flags reproduce that limit.

#define LIGHT_ZONE_CALLS_RESIZE
#define LIGHT_ZONE_TIMED_VALUES_ASSIGN
#include "LightZoneInfoLibrary.h"

namespace std {

template<class T> inline void _Construct(T *place, const T &value) { ::new (static_cast<void *>(place)) T(value); }

struct __uninitialized_copy {
    template<class Input, class Output> static Output uninitialized_copy(Input first, Input last, Output result)
    {
        Output current = result;
        for (; first != last; ++first, ++current)
            std::_Construct(&*current, *first);
        return current;
    }
};

template<class Input, class Output> inline Output uninitialized_copy(Input first, Input last, Output result)
{
    return std::__uninitialized_copy::uninitialized_copy(first, last, result);
}

template<class Input, class Output, class Allocator>
inline Output __uninitialized_move_a(Input first, Input last, Output result, Allocator &)
{
    return std::uninitialized_copy(first, last, result);
}

}

namespace std {

template<class T> inline void fill(T *first, T *last, const T &value)
{
    for (; first != last; ++first)
        *first = value;
}

template<class T, class Allocator>
inline void __uninitialized_fill_n_a(T *first, size_t count, const T &value, Allocator &)
{
    for (; count > 0; --count, ++first)
        std::_Construct(&*first, value);
}

template<class T, class Allocator>
void vector<T, Allocator>::_M_fill_insert(iterator position, size_t count, const T &value)
{
    if (count != 0) {
        if (size_t(this->_M_impl._M_end_of_storage - this->_M_impl._M_finish) >= count) {
            T copy = value;
            const size_t after = end() - position;
            T *oldFinish(this->_M_impl._M_finish);
            if (after > count) {
                std::__uninitialized_move_a(this->_M_impl._M_finish - count, this->_M_impl._M_finish,
                                            this->_M_impl._M_finish, this->_M_get_Tp_allocator());
                this->_M_impl._M_finish += count;
                std::copy_backward(position.base(), oldFinish - count, oldFinish);
                std::fill(position.base(), position.base() + count, copy);
            } else {
                std::__uninitialized_fill_n_a(this->_M_impl._M_finish, count - after, copy, this->_M_get_Tp_allocator());
                this->_M_impl._M_finish += count - after;
                std::__uninitialized_move_a(position.base(), oldFinish, this->_M_impl._M_finish, this->_M_get_Tp_allocator());
                this->_M_impl._M_finish += after;
                std::fill(position.base(), oldFinish, copy);
            }
        } else {
            const size_t length = _M_check_len(count, "vector::_M_fill_insert");
            const size_t before = position - begin();
            T *newStart(this->_M_allocate(length));
            T *newFinish(newStart);
            std::__uninitialized_fill_n_a(newStart + before, count, value, this->_M_get_Tp_allocator());
            newFinish = 0;
            newFinish = std::__uninitialized_move_a(this->_M_impl._M_start, position.base(), newStart, this->_M_get_Tp_allocator());
            newFinish += count;
            newFinish = std::__uninitialized_move_a(position.base(), this->_M_impl._M_finish, newFinish, this->_M_get_Tp_allocator());
            std::_Destroy(this->_M_impl._M_start, this->_M_impl._M_finish, this->_M_get_Tp_allocator());
            this->_M_deallocate(this->_M_impl._M_start, this->_M_impl._M_end_of_storage - this->_M_impl._M_start);
            this->_M_impl._M_start = newStart;
            this->_M_impl._M_finish = newFinish;
            this->_M_impl._M_end_of_storage = newStart + length;
        }
    }
}

}

class DayTime {
public:
    static const int OneDay; // milliseconds
};

int LightZoneInfo::addTime(int hour)
{
    const unsigned int count = times.size();
    for (int i = 0; i < count; ++i) {
        if (times[i].hour == hour) {
            glf::Console::Println("Light timing already for hour %d!\n", hour);
            return i;
        }
    }
    times.push_back(TimedValues());
    times[count].hour = hour;
    times[count].time = hour * DayTime::OneDay;
    times[count].lights.resize(lightNames.size());
    if (times.size() > 1)
        glitch::core::heapsort(&times[0], times.size());
    int index = count;
    for (int i = 0; i < times.size(); ++i) {
        if (times[i].hour == hour) {
            index = i;
            break;
        }
    }
    if (times.size() > 1) {
        if (index == 0)
            times[index].copyParams(times[index + 1]);
        else
            times[index].copyParams(times[index - 1]);
    }
    return index;
}

// The original file also inserts times elsewhere. With this instance GCC inlines insert() late, as in retail.
template void std::vector<TimedValues>::insert(std::vector<TimedValues>::iterator, size_t, const TimedValues &);
