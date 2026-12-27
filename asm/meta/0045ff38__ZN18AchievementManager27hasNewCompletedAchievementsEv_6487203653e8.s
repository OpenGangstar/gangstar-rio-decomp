/* _ZN18AchievementManager27hasNewCompletedAchievementsEv
 * AchievementManager::hasNewCompletedAchievements()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 13251
 * Address: 0x0045ff38  Size: 0x48
 * Instruction mode: ARM
 * Gameplay area: meta
 * Component: unassigned
 * Attribution evidence: symbol scope:AchievementManager
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 13251
 * Status: analysis listing
 */

0045ff38 <_ZN18AchievementManager27hasNewCompletedAchievementsEv>:
  45ff38:	e59f3038 	ldr	r3, [pc, #56]	; 45ff78 <_ZN18AchievementManager27hasNewCompletedAchievementsEv+0x40>
  45ff3c:	e59f2038 	ldr	r2, [pc, #56]	; 45ff7c <_ZN18AchievementManager27hasNewCompletedAchievementsEv+0x44>
  45ff40:	e08f3003 	add	r3, pc, r3
  45ff44:	e7932002 	ldr	r2, [r3, r2]
  45ff48:	e5923000 	ldr	r3, [r2]
  45ff4c:	e1530002 	cmp	r3, r2
  45ff50:	03a00000 	moveq	r0, #0	; 0x0
  45ff54:	012fff1e 	bxeq	lr
  45ff58:	e3a00000 	mov	r0, #0	; 0x0
  45ff5c:	e5933000 	ldr	r3, [r3]
  45ff60:	e2800001 	add	r0, r0, #1	; 0x1
  45ff64:	e1530002 	cmp	r3, r2
  45ff68:	1afffffb 	bne	45ff5c <_ZN18AchievementManager27hasNewCompletedAchievementsEv+0x24>
  45ff6c:	e2500000 	subs	r0, r0, #0	; 0x0
  45ff70:	13a00001 	movne	r0, #1	; 0x1
  45ff74:	e12fff1e 	bx	lr
  45ff78:	00a25564 	.word	0x00a25564
  45ff7c:	00003bbc 	.word	0x00003bbc
