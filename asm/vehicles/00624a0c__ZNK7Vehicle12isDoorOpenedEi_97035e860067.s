/* _ZNK7Vehicle12isDoorOpenedEi
 * Vehicle::isDoorOpened(int) const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 26998
 * Address: 0x00624a0c  Size: 0x48
 * Instruction mode: ARM
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Vehicle; source candidate from embedded path
 * Source file candidate: Vehicle.cpp
 * Section: .text
 * Alias symbol indices: 26998
 * Status: analysis listing
 */

00624a0c <_ZNK7Vehicle12isDoorOpenedEi>:
  624a0c:	e5d037d8 	ldrb	r3, [r0, #2008]
  624a10:	e3530000 	cmp	r3, #0	; 0x0
  624a14:	0a00000c 	beq	624a4c <_ZNK7Vehicle12isDoorOpenedEi+0x40>
  624a18:	e3510000 	cmp	r1, #0	; 0x0
  624a1c:	ba00000a 	blt	624a4c <_ZNK7Vehicle12isDoorOpenedEi+0x40>
  624a20:	e59037d4 	ldr	r3, [r0, #2004]
  624a24:	e1510003 	cmp	r1, r3
  624a28:	aa000007 	bge	624a4c <_ZNK7Vehicle12isDoorOpenedEi+0x40>
  624a2c:	e59037e8 	ldr	r3, [r0, #2024]
  624a30:	e3a0202c 	mov	r2, #44	; 0x2c
  624a34:	e0213192 	mla	r1, r2, r1, r3
  624a38:	e5910008 	ldr	r0, [r1, #8]
  624a3c:	e3500002 	cmp	r0, #2	; 0x2
  624a40:	13a00000 	movne	r0, #0	; 0x0
  624a44:	03a00001 	moveq	r0, #1	; 0x1
  624a48:	e12fff1e 	bx	lr
  624a4c:	e3a00000 	mov	r0, #0	; 0x0
  624a50:	e12fff1e 	bx	lr
