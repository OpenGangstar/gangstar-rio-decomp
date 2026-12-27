/* _ZN6Skills23GetAvailableSkillPointsEv
 * Skills::GetAvailableSkillPoints()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 1328
 * Address: 0x004c9ee4  Size: 0x14
 * Instruction mode: ARM
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Skills
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 1328
 * Status: analysis listing
 */

004c9ee4 <_ZN6Skills23GetAvailableSkillPointsEv>:
  4c9ee4:	e92d4010 	push	{r4, lr}
  4c9ee8:	e1a04000 	mov	r4, r0
  4c9eec:	ebfffb30 	bl	4c8bb4 <_ZN6Skills6decodeEv>
  4c9ef0:	e1d402b0 	ldrh	r0, [r4, #32]
  4c9ef4:	e8bd8010 	pop	{r4, pc}
