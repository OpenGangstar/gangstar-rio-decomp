/* _ZN18AchievementManager24pushCompletedAchievementEPKNS_11AchievementE
 * AchievementManager::pushCompletedAchievement(AchievementManager::Achievement const*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 11852
 * Address: 0x0045ffc0  Size: 0x34
 * Instruction mode: ARM
 * Gameplay area: meta
 * Component: unassigned
 * Attribution evidence: symbol scope:AchievementManager
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 11852
 * Status: analysis listing
 */

0045ffc0 <_ZN18AchievementManager24pushCompletedAchievementEPKNS_11AchievementE>:
  45ffc0:	e59f3028 	ldr	r3, [pc, #40]	; 45fff0 <_ZN18AchievementManager24pushCompletedAchievementEPKNS_11AchievementE+0x30>
  45ffc4:	e3a0000c 	mov	r0, #12	; 0xc
  45ffc8:	e92d4070 	push	{r4, r5, r6, lr}
  45ffcc:	e79f3003 	ldr	r3, [pc, r3]
  45ffd0:	e1a05001 	mov	r5, r1
  45ffd4:	e5934000 	ldr	r4, [r3]
  45ffd8:	ebfcb0e2 	bl	38c368 <_Z11CustomAllocj>
  45ffdc:	e1a01004 	mov	r1, r4
  45ffe0:	e3700008 	cmn	r0, #8	; 0x8
  45ffe4:	15805008 	strne	r5, [r0, #8]
  45ffe8:	e8bd4070 	pop	{r4, r5, r6, lr}
  45ffec:	ea1f6d0b 	b	c3b420 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x32e4>
  45fff0:	00a29094 	.word	0x00a29094
