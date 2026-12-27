/* _ZNK7Vehicle12isDoorLockedEi
 * Vehicle::isDoorLocked(int) const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 34956
 * Address: 0x0062d3a8  Size: 0x30
 * Instruction mode: ARM
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Vehicle; source candidate from embedded path
 * Source file candidate: Vehicle.cpp
 * Section: .text
 * Alias symbol indices: 34956
 * Status: analysis listing
 */

0062d3a8 <_ZNK7Vehicle12isDoorLockedEi>:
  62d3a8:	e3510000 	cmp	r1, #0	; 0x0
  62d3ac:	ba000007 	blt	62d3d0 <_ZNK7Vehicle12isDoorLockedEi+0x28>
  62d3b0:	e59037d4 	ldr	r3, [r0, #2004]
  62d3b4:	e1510003 	cmp	r1, r3
  62d3b8:	aa000004 	bge	62d3d0 <_ZNK7Vehicle12isDoorLockedEi+0x28>
  62d3bc:	e59037e8 	ldr	r3, [r0, #2024]
  62d3c0:	e3a0202c 	mov	r2, #44	; 0x2c
  62d3c4:	e0213192 	mla	r1, r2, r1, r3
  62d3c8:	e5d10028 	ldrb	r0, [r1, #40]
  62d3cc:	e12fff1e 	bx	lr
  62d3d0:	e3a00000 	mov	r0, #0	; 0x0
  62d3d4:	e12fff1e 	bx	lr
