// FLAGS: -O3 -fno-strict-aliasing -fsigned-char
//
// Vehicle::isSeatAccessible says whether a seat is free and the seat of its door is free too.
// hasSeat is an inferred helper. It is marked as used so that GCC expands it after it has estimated the branches: a seat
// count test without an estimate of its own puts the block for a seat without a door last, as in retail. The extra copy
// that this leaves in the object is not a function of the game.

#include "Vehicle.h"

__attribute__((used)) static inline bool hasSeat(const Vehicle *vehicle, int seat)
{
    return seat >= 0 && seat < vehicle->seatCount;
}

bool Vehicle::isSeatAccessible(int seat) const
{
    if (!hasSeat(this, seat))
        return false;
    const int doorSeat = getDoorSeat(seats[seat].door);
    Character *occupant = seats[seat].occupant;
    Character *other = seats[doorSeat].occupant;
    bool accessible = !occupant;
    if (accessible)
        accessible = !other;
    return accessible;
}
