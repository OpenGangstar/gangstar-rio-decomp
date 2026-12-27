/* _ZN18AchievementManager20recordMaxOutOneSkillEv
 * AchievementManager::recordMaxOutOneSkill()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 33051
 * Address: 0x00460578  Size: 0x38
 * Instruction mode: ARM
 * Gameplay area: meta
 * Component: unassigned
 * Attribution evidence: symbol scope:AchievementManager
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 33051
 * Status: analysis listing
 */

00460578 <_ZN18AchievementManager20recordMaxOutOneSkillEv>:
  460578:	e59f302c 	ldr	r3, [pc, #44]	; 4605ac <_ZN18AchievementManager20recordMaxOutOneSkillEv+0x34>
  46057c:	e3a01001 	mov	r1, #1	; 0x1
  460580:	e92d4010 	push	{r4, lr}
  460584:	e79f3003 	ldr	r3, [pc, r3]
  460588:	e1a04000 	mov	r4, r0
  46058c:	e5930000 	ldr	r0, [r3]
  460590:	e2800e89 	add	r0, r0, #2192	; 0x890
  460594:	e2800004 	add	r0, r0, #4	; 0x4
  460598:	ebfff513 	bl	45d9ec <_ZN18AchievementManager4Stat8setValueEi>
  46059c:	e1a00004 	mov	r0, r4
  4605a0:	e3a0103d 	mov	r1, #61	; 0x3d
  4605a4:	e8bd4010 	pop	{r4, lr}
  4605a8:	eafff99a 	b	45ec18 <_ZN18AchievementManager10updateStatEi>
  4605ac:	00a27424 	.word	0x00a27424
