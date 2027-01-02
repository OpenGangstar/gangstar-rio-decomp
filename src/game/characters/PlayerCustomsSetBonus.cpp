// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
//
// PlayerCustoms::SetBonus, apart from PlayerCustoms.cpp because it needs the reallocation of the
// library vector in full.

#define GAME_VECTOR_GROWTH
#include "../core/LibraryContainers.h"

typedef std::vector<int> BonusList;

// Retail calls the separate copy.
namespace std {
template <>
size_t BonusList::size() const;

// The library moves plain data as one block. _M_insert_aux never takes this branch here, but its form decides how
// GCC numbers the variables of the other one.
template <>
inline int *copy_backward(int *first, int *last, int *result)
{
    const int count = last - first;
    __builtin_memmove(result - count, first, sizeof(int) * count);
    return result - count;
}
}

// Only the first members; names are inferred from their use.
class PlayerCustoms {
public:
    void SetBonus(const BonusList &bonus);

private:
    int unknown_00;
    BonusList m_bonus;
};

void PlayerCustoms::SetBonus(const BonusList &bonus)
{
    m_bonus.clear();
    for (BonusList::const_iterator it = bonus.begin(); it != bonus.end(); ++it)
        m_bonus.push_back(*it);
}
