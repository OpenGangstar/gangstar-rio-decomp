/* _ZN18AchievementManager27recordDestroyedDestructibleERK16DestructibleInfo
 * AchievementManager::recordDestroyedDestructible(DestructibleInfo const&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 3323
 * Address: 0x0046029c  Size: 0x40
 * Instruction mode: ARM
 * Gameplay area: meta
 * Component: unassigned
 * Attribution evidence: symbol scope:AchievementManager
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 3323
 * Status: analysis listing
 */

0046029c <_ZN18AchievementManager27recordDestroyedDestructibleERK16DestructibleInfo>:
  46029c:	e92d4010 	push	{r4, lr}
  4602a0:	e3a01012 	mov	r1, #18	; 0x12
  4602a4:	e3a02001 	mov	r2, #1	; 0x1
  4602a8:	ebfffa37 	bl	45eb8c <_ZN18AchievementManager13incrementStatEii>
  4602ac:	e59f3020 	ldr	r3, [pc, #32]	; 4602d4 <_ZN18AchievementManager27recordDestroyedDestructibleERK16DestructibleInfo+0x38>
  4602b0:	e79f3003 	ldr	r3, [pc, r3]
  4602b4:	e5930000 	ldr	r0, [r3]
  4602b8:	e2800fa2 	add	r0, r0, #648	; 0x288
  4602bc:	ebfff5c5 	bl	45d9d8 <_ZN18AchievementManager4Stat8getValueEv>
  4602c0:	e1a01000 	mov	r1, r0
  4602c4:	e59f000c 	ldr	r0, [pc, #12]	; 4602d8 <_ZN18AchievementManager27recordDestroyedDestructibleERK16DestructibleInfo+0x3c>
  4602c8:	e08f0000 	add	r0, pc, r0
  4602cc:	e8bd4010 	pop	{r4, lr}
  4602d0:	ea12930c 	b	904f08 <_ZN3glf7Console7PrintlnEPKcz>
  4602d4:	00a276f8 	.word	0x00a276f8
  4602d8:	008d7770 	.word	0x008d7770
