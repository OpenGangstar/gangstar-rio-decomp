/* _ZNK7Vehicle13isDoorClosingEi
 * Vehicle::isDoorClosing(int) const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 19142
 * Address: 0x00624ab0  Size: 0x48
 * Instruction mode: ARM
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Vehicle; source candidate from embedded path
 * Source file candidate: Vehicle.cpp
 * Section: .text
 * Alias symbol indices: 19142
 * Status: analysis listing
 */

00624ab0 <_ZNK7Vehicle13isDoorClosingEi>:
  624ab0:	e5d037d8 	ldrb	r3, [r0, #2008]
  624ab4:	e3530000 	cmp	r3, #0	; 0x0
  624ab8:	0a00000c 	beq	624af0 <_ZNK7Vehicle13isDoorClosingEi+0x40>
  624abc:	e3510000 	cmp	r1, #0	; 0x0
  624ac0:	ba00000a 	blt	624af0 <_ZNK7Vehicle13isDoorClosingEi+0x40>
  624ac4:	e59037d4 	ldr	r3, [r0, #2004]
  624ac8:	e1510003 	cmp	r1, r3
  624acc:	aa000007 	bge	624af0 <_ZNK7Vehicle13isDoorClosingEi+0x40>
  624ad0:	e59037e8 	ldr	r3, [r0, #2024]
  624ad4:	e3a0202c 	mov	r2, #44	; 0x2c
  624ad8:	e0213192 	mla	r1, r2, r1, r3
  624adc:	e5910008 	ldr	r0, [r1, #8]
  624ae0:	e3500003 	cmp	r0, #3	; 0x3
  624ae4:	13a00000 	movne	r0, #0	; 0x0
  624ae8:	03a00001 	moveq	r0, #1	; 0x1
  624aec:	e12fff1e 	bx	lr
  624af0:	e3a00000 	mov	r0, #0	; 0x0
  624af4:	e12fff1e 	bx	lr
