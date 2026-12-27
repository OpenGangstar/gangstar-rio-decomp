/* _ZN6Skills13AddSkillPointEi
 * Skills::AddSkillPoint(int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 32836
 * Address: 0x004c9f44  Size: 0x28
 * Instruction mode: ARM
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Skills
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 32836
 * Status: analysis listing
 */

004c9f44 <_ZN6Skills13AddSkillPointEi>:
  4c9f44:	e92d4070 	push	{r4, r5, r6, lr}
  4c9f48:	e1a04000 	mov	r4, r0
  4c9f4c:	e1a05001 	mov	r5, r1
  4c9f50:	ebfffb17 	bl	4c8bb4 <_ZN6Skills6decodeEv>
  4c9f54:	e1d432b0 	ldrh	r3, [r4, #32]
  4c9f58:	e1a00004 	mov	r0, r4
  4c9f5c:	e0851003 	add	r1, r5, r3
  4c9f60:	e1c412b0 	strh	r1, [r4, #32]
  4c9f64:	e8bd4070 	pop	{r4, r5, r6, lr}
  4c9f68:	eafffaf4 	b	4c8b40 <_ZN6Skills6encodeEv>
