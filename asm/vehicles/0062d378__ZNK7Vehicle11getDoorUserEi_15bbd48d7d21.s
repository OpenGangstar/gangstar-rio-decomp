/* _ZNK7Vehicle11getDoorUserEi
 * Vehicle::getDoorUser(int) const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 13991
 * Address: 0x0062d378  Size: 0x30
 * Instruction mode: ARM
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Vehicle; source candidate from embedded path
 * Source file candidate: Vehicle.cpp
 * Section: .text
 * Alias symbol indices: 13991
 * Status: analysis listing
 */

0062d378 <_ZNK7Vehicle11getDoorUserEi>:
  62d378:	e3510000 	cmp	r1, #0	; 0x0
  62d37c:	aa000001 	bge	62d388 <_ZNK7Vehicle11getDoorUserEi+0x10>
  62d380:	e3a00000 	mov	r0, #0	; 0x0
  62d384:	e12fff1e 	bx	lr
  62d388:	e59037d4 	ldr	r3, [r0, #2004]
  62d38c:	e1510003 	cmp	r1, r3
  62d390:	aafffffa 	bge	62d380 <_ZNK7Vehicle11getDoorUserEi+0x8>
  62d394:	e59037e8 	ldr	r3, [r0, #2024]
  62d398:	e3a0202c 	mov	r2, #44	; 0x2c
  62d39c:	e0213192 	mla	r1, r2, r1, r3
  62d3a0:	e5910024 	ldr	r0, [r1, #36]
  62d3a4:	e12fff1e 	bx	lr
