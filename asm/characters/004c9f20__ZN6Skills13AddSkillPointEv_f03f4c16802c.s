/* _ZN6Skills13AddSkillPointEv
 * Skills::AddSkillPoint()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 28491
 * Address: 0x004c9f20  Size: 0x24
 * Instruction mode: ARM
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Skills
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 28491
 * Status: analysis listing
 */

004c9f20 <_ZN6Skills13AddSkillPointEv>:
  4c9f20:	e92d4010 	push	{r4, lr}
  4c9f24:	e1a04000 	mov	r4, r0
  4c9f28:	ebfffb21 	bl	4c8bb4 <_ZN6Skills6decodeEv>
  4c9f2c:	e1a00004 	mov	r0, r4
  4c9f30:	e1d432b0 	ldrh	r3, [r4, #32]
  4c9f34:	e2833001 	add	r3, r3, #1	; 0x1
  4c9f38:	e1c432b0 	strh	r3, [r4, #32]
  4c9f3c:	e8bd4010 	pop	{r4, lr}
  4c9f40:	eafffafe 	b	4c8b40 <_ZN6Skills6encodeEv>
