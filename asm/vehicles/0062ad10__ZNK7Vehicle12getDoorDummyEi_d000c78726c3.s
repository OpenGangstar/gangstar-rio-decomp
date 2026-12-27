/* _ZNK7Vehicle12getDoorDummyEi
 * Vehicle::getDoorDummy(int) const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 11794
 * Address: 0x0062ad10  Size: 0x30
 * Instruction mode: ARM
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Vehicle; source candidate from embedded path
 * Source file candidate: Vehicle.cpp
 * Section: .text
 * Alias symbol indices: 11794
 * Status: analysis listing
 */

0062ad10 <_ZNK7Vehicle12getDoorDummyEi>:
  62ad10:	e3510000 	cmp	r1, #0	; 0x0
  62ad14:	aa000001 	bge	62ad20 <_ZNK7Vehicle12getDoorDummyEi+0x10>
  62ad18:	e3a00000 	mov	r0, #0	; 0x0
  62ad1c:	e12fff1e 	bx	lr
  62ad20:	e59037d4 	ldr	r3, [r0, #2004]
  62ad24:	e1510003 	cmp	r1, r3
  62ad28:	aafffffa 	bge	62ad18 <_ZNK7Vehicle12getDoorDummyEi+0x8>
  62ad2c:	e59037e8 	ldr	r3, [r0, #2024]
  62ad30:	e3a0202c 	mov	r2, #44	; 0x2c
  62ad34:	e0213192 	mla	r1, r2, r1, r3
  62ad38:	e591001c 	ldr	r0, [r1, #28]
  62ad3c:	e12fff1e 	bx	lr
