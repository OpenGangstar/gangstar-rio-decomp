/* _ZN17AccelerometerBaseC1Ev
 * AccelerometerBase::AccelerometerBase()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 14264
 * Address: 0x0052e60c  Size: 0x5c
 * Instruction mode: ARM
 * Gameplay area: input
 * Component: unassigned
 * Attribution evidence: symbol scope:AccelerometerBase
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 14264
 * Status: analysis listing
 */

0052e60c <_ZN17AccelerometerBaseC1Ev>:
  52e60c:	e59f304c 	ldr	r3, [pc, #76]	; 52e660 <_ZN17AccelerometerBaseC1Ev+0x54>
  52e610:	eddf7a11 	flds	s15, [pc, #68]
  52e614:	e59f2048 	ldr	r2, [pc, #72]	; 52e664 <_ZN17AccelerometerBaseC1Ev+0x58>
  52e618:	e08f3003 	add	r3, pc, r3
  52e61c:	e92d4010 	push	{r4, lr}
  52e620:	edc07a0d 	fsts	s15, [r0, #52]
  52e624:	e7932002 	ldr	r2, [r3, r2]
  52e628:	edc07a03 	fsts	s15, [r0, #12]
  52e62c:	e1a04000 	mov	r4, r0
  52e630:	edc07a02 	fsts	s15, [r0, #8]
  52e634:	edc07a01 	fsts	s15, [r0, #4]
  52e638:	edc07a11 	fsts	s15, [r0, #68]
  52e63c:	edc07a0f 	fsts	s15, [r0, #60]
  52e640:	e2822008 	add	r2, r2, #8	; 0x8
  52e644:	e5802000 	str	r2, [r0]
  52e648:	eb000010 	bl	52e690 <_ZN17AccelerometerBase11_calcAnglesEv>
  52e64c:	e1a00004 	mov	r0, r4
  52e650:	eb00006a 	bl	52e800 <_ZN17AccelerometerBase5clearEv>
  52e654:	e1a00004 	mov	r0, r4
  52e658:	e8bd8010 	pop	{r4, pc}
  52e65c:	00000000 	.word	0x00000000
  52e660:	00956e8c 	.word	0x00956e8c
  52e664:	000046a0 	.word	0x000046a0
