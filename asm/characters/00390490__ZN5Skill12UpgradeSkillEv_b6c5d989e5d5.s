/* _ZN5Skill12UpgradeSkillEv
 * Skill::UpgradeSkill()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 28907
 * Address: 0x00390490  Size: 0x44
 * Instruction mode: ARM
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Skill
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 28907
 * Status: analysis listing
 */

00390490 <_ZN5Skill12UpgradeSkillEv>:
  390490:	e92d4010 	push	{r4, lr}
  390494:	e5903004 	ldr	r3, [r0, #4]
  390498:	e1a04000 	mov	r4, r0
  39049c:	e353000e 	cmp	r3, #14	; 0xe
  3904a0:	c3a00000 	movgt	r0, #0	; 0x0
  3904a4:	c8bd8010 	popgt	{r4, pc}
  3904a8:	e2833001 	add	r3, r3, #1	; 0x1
  3904ac:	e5843004 	str	r3, [r4, #4]
  3904b0:	e5943000 	ldr	r3, [r4]
  3904b4:	e1a0e00f 	mov	lr, pc
  3904b8:	e593f000 	ldr	pc, [r3]
  3904bc:	e1a00004 	mov	r0, r4
  3904c0:	e5943000 	ldr	r3, [r4]
  3904c4:	e1a0e00f 	mov	lr, pc
  3904c8:	e593f004 	ldr	pc, [r3, #4]
  3904cc:	e3a00001 	mov	r0, #1	; 0x1
  3904d0:	e8bd8010 	pop	{r4, pc}
