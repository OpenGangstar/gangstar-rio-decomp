/* _ZNK7DayTime7getTimeEv
 * DayTime::getTime() const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 17632
 * Address: 0x005d25d8  Size: 0x3c
 * Instruction mode: ARM
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:DayTime; source candidate from embedded path
 * Source file candidate: DayTime.cpp
 * Section: .text
 * Alias symbol indices: 17632
 * Status: analysis listing
 */

005d25d8 <_ZNK7DayTime7getTimeEv>:
  5d25d8:	e3052c00 	movw	r2, #23552	; 0x5c00
  5d25dc:	e3a03000 	mov	r3, #0	; 0x0
  5d25e0:	e92d4010 	push	{r4, lr}
  5d25e4:	e3402526 	movt	r2, #1318	; 0x526
  5d25e8:	e1c001d0 	ldrd	r0, [r0, #16]
  5d25ec:	ebf6c20f 	bl	382e30 <__aeabi_ldivmod>
  5d25f0:	e1a00002 	mov	r0, r2
  5d25f4:	e1a01003 	mov	r1, r3
  5d25f8:	ebf6c099 	bl	382864 <__aeabi_l2f>
  5d25fc:	eddf7a03 	flds	s15, [pc, #12]
  5d2600:	ee070a10 	fmsr	s14, r0
  5d2604:	eec76a27 	fdivs	s13, s14, s15
  5d2608:	ee160a90 	fmrs	r0, s13
  5d260c:	e8bd8010 	pop	{r4, pc}
  5d2610:	4a5bba00 	.word	0x4a5bba00
