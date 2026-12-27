/* _ZN18AchievementManager9clearStatEi
 * AchievementManager::clearStat(int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 16190
 * Address: 0x0045ebdc  Size: 0x3c
 * Instruction mode: ARM
 * Gameplay area: meta
 * Component: unassigned
 * Attribution evidence: symbol scope:AchievementManager
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 16190
 * Status: analysis listing
 */

0045ebdc <_ZN18AchievementManager9clearStatEi>:
  45ebdc:	e59f3030 	ldr	r3, [pc, #48]	; 45ec14 <_ZN18AchievementManager9clearStatEi+0x38>
  45ebe0:	e92d4070 	push	{r4, r5, r6, lr}
  45ebe4:	e79f3003 	ldr	r3, [pc, r3]
  45ebe8:	e1a04001 	mov	r4, r1
  45ebec:	e1a05000 	mov	r5, r0
  45ebf0:	e5933000 	ldr	r3, [r3]
  45ebf4:	e3a01000 	mov	r1, #0	; 0x0
  45ebf8:	e0840184 	add	r0, r4, r4, lsl #3
  45ebfc:	e0830100 	add	r0, r3, r0, lsl #2
  45ec00:	ebfffb79 	bl	45d9ec <_ZN18AchievementManager4Stat8setValueEi>
  45ec04:	e1a00005 	mov	r0, r5
  45ec08:	e1a01004 	mov	r1, r4
  45ec0c:	e8bd4070 	pop	{r4, r5, r6, lr}
  45ec10:	ea000000 	b	45ec18 <_ZN18AchievementManager10updateStatEi>
  45ec14:	00a28dc4 	.word	0x00a28dc4
