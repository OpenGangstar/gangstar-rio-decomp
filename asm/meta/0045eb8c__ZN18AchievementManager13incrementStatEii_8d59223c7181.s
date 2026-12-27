/* _ZN18AchievementManager13incrementStatEii
 * AchievementManager::incrementStat(int, int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 28351
 * Address: 0x0045eb8c  Size: 0x50
 * Instruction mode: ARM
 * Gameplay area: meta
 * Component: unassigned
 * Attribution evidence: symbol scope:AchievementManager
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 28351
 * Status: analysis listing
 */

0045eb8c <_ZN18AchievementManager13incrementStatEii>:
  45eb8c:	e59f3044 	ldr	r3, [pc, #68]	; 45ebd8 <_ZN18AchievementManager13incrementStatEii+0x4c>
  45eb90:	e92d41f0 	push	{r4, r5, r6, r7, r8, lr}
  45eb94:	e79f7003 	ldr	r7, [pc, r3]
  45eb98:	e0816181 	add	r6, r1, r1, lsl #3
  45eb9c:	e1a05000 	mov	r5, r0
  45eba0:	e5970000 	ldr	r0, [r7]
  45eba4:	e1a04001 	mov	r4, r1
  45eba8:	e1a06106 	lsl	r6, r6, #2
  45ebac:	e1a08002 	mov	r8, r2
  45ebb0:	e0800006 	add	r0, r0, r6
  45ebb4:	ebfffb87 	bl	45d9d8 <_ZN18AchievementManager4Stat8getValueEv>
  45ebb8:	e5973000 	ldr	r3, [r7]
  45ebbc:	e0801008 	add	r1, r0, r8
  45ebc0:	e0830006 	add	r0, r3, r6
  45ebc4:	ebfffb88 	bl	45d9ec <_ZN18AchievementManager4Stat8setValueEi>
  45ebc8:	e1a00005 	mov	r0, r5
  45ebcc:	e1a01004 	mov	r1, r4
  45ebd0:	e8bd41f0 	pop	{r4, r5, r6, r7, r8, lr}
  45ebd4:	ea00000f 	b	45ec18 <_ZN18AchievementManager10updateStatEi>
  45ebd8:	00a28e14 	.word	0x00a28e14
