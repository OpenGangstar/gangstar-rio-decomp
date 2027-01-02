# Character::pollForCover, open

The draft is in `Character.cpp`: 2 of 344 words differ, first at +0x264. Retail forms the address of the cover segment
(`add r3, sp, #64`) before the colour (`mov ip, #255`) for `drawSegment()`. Round 20 (w02), four attempts:

- The address comes first only if it is a pointer of its own in front of the colour. Expand then splits it into `&callback`
  and `+ 52`, and gcse1 shares `&callback` with the constructor call: 36 words.
- Tried: 13 places of the segment in the callback, 6 pointer sums, 7 forms with a second base class, 11 late templates.
  Every other form keeps the 2 words or changes the size.
