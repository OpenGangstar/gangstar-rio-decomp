/* _ZNK8TrainCar8GetFrontEv
 * TrainCar::GetFront() const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 5121
 * Address: 0x004fae0c  Size: 0x48
 * Instruction mode: ARM
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:TrainCar
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 5121
 * Status: analysis listing
 */

004fae0c <_ZNK8TrainCar8GetFrontEv>:
  4fae0c:	e92d4070 	push	{r4, r5, r6, lr}
  4fae10:	e1a05001 	mov	r5, r1
  4fae14:	e1a04000 	mov	r4, r0
  4fae18:	ebfb4aa3 	bl	3cd8ac <_ZNK11LevelObject8GetFrontEv>
  4fae1c:	e5d53144 	ldrb	r3, [r5, #324]
  4fae20:	e3530000 	cmp	r3, #0	; 0x0
  4fae24:	0a000008 	beq	4fae4c <_ZNK8TrainCar8GetFrontEv+0x40>
  4fae28:	edd46a00 	flds	s13, [r4]
  4fae2c:	ed947a01 	flds	s14, [r4, #4]
  4fae30:	edd47a02 	flds	s15, [r4, #8]
  4fae34:	eef16a66 	fnegs	s13, s13
  4fae38:	eeb17a47 	fnegs	s14, s14
  4fae3c:	edc46a00 	fsts	s13, [r4]
  4fae40:	eef17a67 	fnegs	s15, s15
  4fae44:	ed847a01 	fsts	s14, [r4, #4]
  4fae48:	edc47a02 	fsts	s15, [r4, #8]
  4fae4c:	e1a00004 	mov	r0, r4
  4fae50:	e8bd8070 	pop	{r4, r5, r6, pc}
