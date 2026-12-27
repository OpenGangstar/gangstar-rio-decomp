/* _ZN6Skills15MinusSkillPointEv
 * Skills::MinusSkillPoint()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 7325
 * Address: 0x004c9f6c  Size: 0x24
 * Instruction mode: ARM
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Skills
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 7325
 * Status: analysis listing
 */

004c9f6c <_ZN6Skills15MinusSkillPointEv>:
  4c9f6c:	e92d4010 	push	{r4, lr}
  4c9f70:	e1a04000 	mov	r4, r0
  4c9f74:	ebfffb0e 	bl	4c8bb4 <_ZN6Skills6decodeEv>
  4c9f78:	e1a00004 	mov	r0, r4
  4c9f7c:	e1d432b0 	ldrh	r3, [r4, #32]
  4c9f80:	e2433001 	sub	r3, r3, #1	; 0x1
  4c9f84:	e1c432b0 	strh	r3, [r4, #32]
  4c9f88:	e8bd4010 	pop	{r4, lr}
  4c9f8c:	eafffaeb 	b	4c8b40 <_ZN6Skills6encodeEv>
