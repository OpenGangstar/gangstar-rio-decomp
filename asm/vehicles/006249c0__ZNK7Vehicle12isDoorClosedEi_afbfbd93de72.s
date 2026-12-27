/* _ZNK7Vehicle12isDoorClosedEi
 * Vehicle::isDoorClosed(int) const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 34158
 * Address: 0x006249c0  Size: 0x4c
 * Instruction mode: ARM
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Vehicle; source candidate from embedded path
 * Source file candidate: Vehicle.cpp
 * Section: .text
 * Alias symbol indices: 34158
 * Status: analysis listing
 */

006249c0 <_ZNK7Vehicle12isDoorClosedEi>:
  6249c0:	e5d037d8 	ldrb	r3, [r0, #2008]
  6249c4:	e3530000 	cmp	r3, #0	; 0x0
  6249c8:	0a00000d 	beq	624a04 <_ZNK7Vehicle12isDoorClosedEi+0x44>
  6249cc:	e3510000 	cmp	r1, #0	; 0x0
  6249d0:	ba00000b 	blt	624a04 <_ZNK7Vehicle12isDoorClosedEi+0x44>
  6249d4:	e59037d4 	ldr	r3, [r0, #2004]
  6249d8:	e1510003 	cmp	r1, r3
  6249dc:	aa000008 	bge	624a04 <_ZNK7Vehicle12isDoorClosedEi+0x44>
  6249e0:	e59037e8 	ldr	r3, [r0, #2024]
  6249e4:	e3a0202c 	mov	r2, #44	; 0x2c
  6249e8:	e0213192 	mla	r1, r2, r1, r3
  6249ec:	e5910008 	ldr	r0, [r1, #8]
  6249f0:	e3500000 	cmp	r0, #0	; 0x0
  6249f4:	13500003 	cmpne	r0, #3	; 0x3
  6249f8:	13a00000 	movne	r0, #0	; 0x0
  6249fc:	03a00001 	moveq	r0, #1	; 0x1
  624a00:	e12fff1e 	bx	lr
  624a04:	e3a00000 	mov	r0, #0	; 0x0
  624a08:	e12fff1e 	bx	lr
