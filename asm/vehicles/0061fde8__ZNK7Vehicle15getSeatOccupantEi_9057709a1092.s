/* _ZNK7Vehicle15getSeatOccupantEi
 * Vehicle::getSeatOccupant(int) const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 10101
 * Address: 0x0061fde8  Size: 0x2c
 * Instruction mode: ARM
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Vehicle; source candidate from embedded path
 * Source file candidate: Vehicle.cpp
 * Section: .text
 * Alias symbol indices: 10101
 * Status: analysis listing
 */

0061fde8 <_ZNK7Vehicle15getSeatOccupantEi>:
  61fde8:	e3510000 	cmp	r1, #0	; 0x0
  61fdec:	aa000001 	bge	61fdf8 <_ZNK7Vehicle15getSeatOccupantEi+0x10>
  61fdf0:	e3a00000 	mov	r0, #0	; 0x0
  61fdf4:	e12fff1e 	bx	lr
  61fdf8:	e59037d0 	ldr	r3, [r0, #2000]
  61fdfc:	e1510003 	cmp	r1, r3
  61fe00:	aafffffa 	bge	61fdf0 <_ZNK7Vehicle15getSeatOccupantEi+0x8>
  61fe04:	e59037dc 	ldr	r3, [r0, #2012]
  61fe08:	e0811101 	add	r1, r1, r1, lsl #2
  61fe0c:	e7930101 	ldr	r0, [r3, r1, lsl #2]
  61fe10:	e12fff1e 	bx	lr
