/* _ZN18AchievementManager23popCompletedAchievementEv
 * AchievementManager::popCompletedAchievement()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 19344
 * Address: 0x0045ff80  Size: 0x40
 * Instruction mode: ARM
 * Gameplay area: meta
 * Component: unassigned
 * Attribution evidence: symbol scope:AchievementManager
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 19344
 * Status: analysis listing
 */

0045ff80 <_ZN18AchievementManager23popCompletedAchievementEv>:
  45ff80:	e59f3034 	ldr	r3, [pc, #52]	; 45ffbc <_ZN18AchievementManager23popCompletedAchievementEv+0x3c>
  45ff84:	e92d4070 	push	{r4, r5, r6, lr}
  45ff88:	e79f3003 	ldr	r3, [pc, r3]
  45ff8c:	e5935000 	ldr	r5, [r3]
  45ff90:	e1550003 	cmp	r5, r3
  45ff94:	03a04000 	moveq	r4, #0	; 0x0
  45ff98:	0a000005 	beq	45ffb4 <_ZN18AchievementManager23popCompletedAchievementEv+0x34>
  45ff9c:	e1a00005 	mov	r0, r5
  45ffa0:	e5954008 	ldr	r4, [r5, #8]
  45ffa4:	eb1f6d23 	bl	c3b438 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x32fc>
  45ffa8:	e1a00005 	mov	r0, r5
  45ffac:	e3a01000 	mov	r1, #0	; 0x0
  45ffb0:	ebfcb0f2 	bl	38c380 <_Z10CustomFreePvi>
  45ffb4:	e1a00004 	mov	r0, r4
  45ffb8:	e8bd8070 	pop	{r4, r5, r6, pc}
  45ffbc:	00a290d8 	.word	0x00a290d8
