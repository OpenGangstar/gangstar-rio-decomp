/* _ZN4Moto10GetBrakingEv
 * Moto::GetBraking()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 30709
 * Address: 0x004f17dc  Size: 0x38
 * Instruction mode: ARM
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Moto; source candidate from embedded path
 * Source file candidate: Moto.cpp
 * Section: .text
 * Alias symbol indices: 30709
 * Status: analysis listing
 */

004f17dc <_ZN4Moto10GetBrakingEv>:
  4f17dc:	e92d4010 	push	{r4, lr}
  4f17e0:	e1a04000 	mov	r4, r0
  4f17e4:	ebffffac 	bl	4f169c <_ZN4Moto19UseTweakerOverridesEv>
  4f17e8:	e3500000 	cmp	r0, #0	; 0x0
  4f17ec:	0dd47abb 	fldseq	s15, [r4, #748]
  4f17f0:	0a000004 	beq	4f1808 <_ZN4Moto10GetBrakingEv+0x2c>
  4f17f4:	eef77a02 	fconsts	s15, #114
  4f17f8:	e59f3010 	ldr	r3, [pc, #16]	; 4f1810 <_ZN4Moto10GetBrakingEv+0x34>
  4f17fc:	e79f3003 	ldr	r3, [pc, r3]
  4f1800:	ed937a00 	flds	s14, [r3]
  4f1804:	ee677a27 	fmuls	s15, s14, s15
  4f1808:	ee170a90 	fmrs	r0, s15
  4f180c:	e8bd8010 	pop	{r4, pc}
  4f1810:	00996dc4 	.word	0x00996dc4
