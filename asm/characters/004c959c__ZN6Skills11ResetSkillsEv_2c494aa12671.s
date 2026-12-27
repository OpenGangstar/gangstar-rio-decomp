/* _ZN6Skills11ResetSkillsEv
 * Skills::ResetSkills()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 13169
 * Address: 0x004c959c  Size: 0x34
 * Instruction mode: ARM
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Skills
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 13169
 * Status: analysis listing
 */

004c959c <_ZN6Skills11ResetSkillsEv>:
  4c959c:	e92d4070 	push	{r4, r5, r6, lr}
  4c95a0:	e1a05000 	mov	r5, r0
  4c95a4:	e3a03000 	mov	r3, #0	; 0x0
  4c95a8:	e1c032b0 	strh	r3, [r0, #32]
  4c95ac:	ebfffd63 	bl	4c8b40 <_ZN6Skills6encodeEv>
  4c95b0:	e5954000 	ldr	r4, [r5]
  4c95b4:	ea000001 	b	4c95c0 <_ZN6Skills11ResetSkillsEv+0x24>
  4c95b8:	e4940004 	ldr	r0, [r4], #4
  4c95bc:	ebfffd47 	bl	4c8ae0 <_ZN5Skill5ResetEv>
  4c95c0:	e5953004 	ldr	r3, [r5, #4]
  4c95c4:	e1530004 	cmp	r3, r4
  4c95c8:	1afffffa 	bne	4c95b8 <_ZN6Skills11ResetSkillsEv+0x1c>
  4c95cc:	e8bd8070 	pop	{r4, r5, r6, pc}
