/* _ZN18AchievementManager21recordMaxOutAllSkillsEv
 * AchievementManager::recordMaxOutAllSkills()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 1552
 * Address: 0x004605b0  Size: 0x38
 * Instruction mode: ARM
 * Gameplay area: meta
 * Component: unassigned
 * Attribution evidence: symbol scope:AchievementManager
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 1552
 * Status: analysis listing
 */

004605b0 <_ZN18AchievementManager21recordMaxOutAllSkillsEv>:
  4605b0:	e59f302c 	ldr	r3, [pc, #44]	; 4605e4 <_ZN18AchievementManager21recordMaxOutAllSkillsEv+0x34>
  4605b4:	e3a01001 	mov	r1, #1	; 0x1
  4605b8:	e92d4010 	push	{r4, lr}
  4605bc:	e79f3003 	ldr	r3, [pc, r3]
  4605c0:	e1a04000 	mov	r4, r0
  4605c4:	e5930000 	ldr	r0, [r3]
  4605c8:	e2800e8b 	add	r0, r0, #2224	; 0x8b0
  4605cc:	e2800008 	add	r0, r0, #8	; 0x8
  4605d0:	ebfff505 	bl	45d9ec <_ZN18AchievementManager4Stat8setValueEi>
  4605d4:	e1a00004 	mov	r0, r4
  4605d8:	e3a0103e 	mov	r1, #62	; 0x3e
  4605dc:	e8bd4010 	pop	{r4, lr}
  4605e0:	eafff98c 	b	45ec18 <_ZN18AchievementManager10updateStatEi>
  4605e4:	00a273ec 	.word	0x00a273ec
