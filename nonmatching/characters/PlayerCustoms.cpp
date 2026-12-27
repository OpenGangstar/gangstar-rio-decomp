// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
//
// PlayerCustoms::SetBonus, apart from PlayerCustoms.cpp because it needs the reallocation of the
// library vector in full. Has the size of retail, 476 bytes: the registers of this and of the
// iterator (r4, r5) are exchanged, and so are the operands of one comparison.

#define GAME_VECTOR_GROWTH
#include "../../src/game/core/LibraryContainers.h"

typedef std::vector<int> BonusList;

// Retail calls the separate copy.
namespace std {
template <>
size_t BonusList::size() const;
}

class Player;

// Only the first members; names are inferred from their use.
class PlayerCustoms {
public:
    void SetBonus(const BonusList &bonus);

private:
    Player *m_player;
    BonusList m_bonus;
};

void PlayerCustoms::SetBonus(const BonusList &bonus)
{
    m_bonus.clear();
    for (BonusList::const_iterator it = bonus.begin(); it != bonus.end(); ++it)
        m_bonus.push_back(*it);
}
