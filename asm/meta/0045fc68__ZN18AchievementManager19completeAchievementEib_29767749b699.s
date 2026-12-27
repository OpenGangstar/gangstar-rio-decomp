/* _ZN18AchievementManager19completeAchievementEib
 * AchievementManager::completeAchievement(int, bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 13138
 * Address: 0x0045fc68  Size: 0x44
 * Instruction mode: ARM
 * Gameplay area: meta
 * Component: unassigned
 * Attribution evidence: symbol scope:AchievementManager
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 13138
 * Status: analysis listing
 */

0045fc68 <_ZN18AchievementManager19completeAchievementEib>:
  45fc68:	e59f3038 	ldr	r3, [pc, #56]	; 45fca8 <_ZN18AchievementManager19completeAchievementEib+0x40>
  45fc6c:	e92d4010 	push	{r4, lr}
  45fc70:	e79f3003 	ldr	r3, [pc, r3]
  45fc74:	e5933000 	ldr	r3, [r3]
  45fc78:	e3530000 	cmp	r3, #0	; 0x0
  45fc7c:	08bd8010 	popeq	{r4, pc}
  45fc80:	e0811101 	add	r1, r1, r1, lsl #2
  45fc84:	e0834181 	add	r4, r3, r1, lsl #3
  45fc88:	e1a01004 	mov	r1, r4
  45fc8c:	e5943024 	ldr	r3, [r4, #36]
  45fc90:	e3833002 	orr	r3, r3, #2	; 0x2
  45fc94:	e5843024 	str	r3, [r4, #36]
  45fc98:	ebffff9f 	bl	45fb1c <_ZN18AchievementManager23addCompletedAchievementEPNS_11AchievementEb>
  45fc9c:	e5940020 	ldr	r0, [r4, #32]
  45fca0:	e8bd4010 	pop	{r4, lr}
  45fca4:	eafff710 	b	45d8ec <_Z12uploadTrophyi>
  45fca8:	00a29448 	.word	0x00a29448
