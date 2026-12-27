/* _ZN17AccelerometerBaseC2Ev
 * AccelerometerBase::AccelerometerBase()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 20930
 * Address: 0x0052e5b0  Size: 0x5c
 * Instruction mode: ARM
 * Gameplay area: input
 * Component: unassigned
 * Attribution evidence: symbol scope:AccelerometerBase
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 20930
 * Status: analysis listing
 */

0052e5b0 <_ZN17AccelerometerBaseC2Ev>:
  52e5b0:	e59f304c 	ldr	r3, [pc, #76]	; 52e604 <_ZN17AccelerometerBaseC2Ev+0x54>
  52e5b4:	eddf7a11 	flds	s15, [pc, #68]
  52e5b8:	e59f2048 	ldr	r2, [pc, #72]	; 52e608 <_ZN17AccelerometerBaseC2Ev+0x58>
  52e5bc:	e08f3003 	add	r3, pc, r3
  52e5c0:	e92d4010 	push	{r4, lr}
  52e5c4:	edc07a0d 	fsts	s15, [r0, #52]
  52e5c8:	e7932002 	ldr	r2, [r3, r2]
  52e5cc:	edc07a03 	fsts	s15, [r0, #12]
  52e5d0:	e1a04000 	mov	r4, r0
  52e5d4:	edc07a02 	fsts	s15, [r0, #8]
  52e5d8:	edc07a01 	fsts	s15, [r0, #4]
  52e5dc:	edc07a11 	fsts	s15, [r0, #68]
  52e5e0:	edc07a0f 	fsts	s15, [r0, #60]
  52e5e4:	e2822008 	add	r2, r2, #8	; 0x8
  52e5e8:	e5802000 	str	r2, [r0]
  52e5ec:	eb000027 	bl	52e690 <_ZN17AccelerometerBase11_calcAnglesEv>
  52e5f0:	e1a00004 	mov	r0, r4
  52e5f4:	eb000081 	bl	52e800 <_ZN17AccelerometerBase5clearEv>
  52e5f8:	e1a00004 	mov	r0, r4
  52e5fc:	e8bd8010 	pop	{r4, pc}
  52e600:	00000000 	.word	0x00000000
  52e604:	00956ee8 	.word	0x00956ee8
  52e608:	000046a0 	.word	0x000046a0
