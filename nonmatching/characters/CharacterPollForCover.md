# Character::pollForCover, open

The draft is in `Character.cpp`: 2 of 344 words differ, first at +0x264. Retail forms the address of the cover segment
(`add r3, sp, #64`) before the colour (`mov ip, #255`) for `drawSegment()`. Round 20 (w02), four attempts:

- The address comes first only if it is a pointer of its own in front of the colour. Expand then splits it into `&callback`
  and `+ 52`, and gcse1 shares `&callback` with the constructor call: 36 words.
- Tried: 13 places of the segment in the callback, 6 pointer sums, 7 forms with a second base class, 11 late templates.
  Every other form keeps the 2 words or changes the size.

Round 33 (w03), 5 attempts, no gain:

- Behind each of the 69 `src/game/characters/Character*.cpp` files (one did not compile): 57 give the same 2 words, the others another size.
- Helpers for the colour, the segment and the call, by value and by reference, early and late (25 forms): 2 words, 5 words or
  another size. Nine forms of `SColor` in a scratch copy of the header and nine of the arguments: the same or worse.
- The order of the four colour members (24 forms): the address comes first as soon as the colour needs one step less, as in
  `movw`, `movt`, `bfc`. Then the colour is not built as in retail (`mov`, `bfc`, `bfc`, `orr`). All forms with retail's
  four steps and the store have the colour first. So retail has the same chain, but creates the address earlier.
