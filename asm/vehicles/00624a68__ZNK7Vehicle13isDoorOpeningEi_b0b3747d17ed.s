/* _ZNK7Vehicle13isDoorOpeningEi
 * Vehicle::isDoorOpening(int) const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 35299
 * Address: 0x00624a68  Size: 0x48
 * Instruction mode: ARM
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Vehicle; source candidate from embedded path
 * Source file candidate: Vehicle.cpp
 * Section: .text
 * Alias symbol indices: 35299
 * Status: analysis listing
 */

00624a68 <_ZNK7Vehicle13isDoorOpeningEi>:
  624a68:	e5d037d8 	ldrb	r3, [r0, #2008]
  624a6c:	e3530000 	cmp	r3, #0	; 0x0
  624a70:	0a00000c 	beq	624aa8 <_ZNK7Vehicle13isDoorOpeningEi+0x40>
  624a74:	e3510000 	cmp	r1, #0	; 0x0
  624a78:	ba00000a 	blt	624aa8 <_ZNK7Vehicle13isDoorOpeningEi+0x40>
  624a7c:	e59037d4 	ldr	r3, [r0, #2004]
  624a80:	e1510003 	cmp	r1, r3
  624a84:	aa000007 	bge	624aa8 <_ZNK7Vehicle13isDoorOpeningEi+0x40>
  624a88:	e59037e8 	ldr	r3, [r0, #2024]
  624a8c:	e3a0202c 	mov	r2, #44	; 0x2c
  624a90:	e0213192 	mla	r1, r2, r1, r3
  624a94:	e5910008 	ldr	r0, [r1, #8]
  624a98:	e3500001 	cmp	r0, #1	; 0x1
  624a9c:	13a00000 	movne	r0, #0	; 0x0
  624aa0:	03a00001 	moveq	r0, #1	; 0x1
  624aa4:	e12fff1e 	bx	lr
  624aa8:	e3a00000 	mov	r0, #0	; 0x0
  624aac:	e12fff1e 	bx	lr
