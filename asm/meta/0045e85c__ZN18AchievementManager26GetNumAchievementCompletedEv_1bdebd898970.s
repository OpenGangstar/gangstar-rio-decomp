/* _ZN18AchievementManager26GetNumAchievementCompletedEv
 * AchievementManager::GetNumAchievementCompleted()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 32368
 * Address: 0x0045e85c  Size: 0x60
 * Instruction mode: ARM
 * Gameplay area: meta
 * Component: unassigned
 * Attribution evidence: symbol scope:AchievementManager
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 32368
 * Status: analysis listing
 */

0045e85c <_ZN18AchievementManager26GetNumAchievementCompletedEv>:
  45e85c:	e59f3050 	ldr	r3, [pc, #80]	; 45e8b4 <_ZN18AchievementManager26GetNumAchievementCompletedEv+0x58>
  45e860:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
  45e864:	e79f3003 	ldr	r3, [pc, r3]
  45e868:	e5934000 	ldr	r4, [r3]
  45e86c:	e3540000 	cmp	r4, #0	; 0x0
  45e870:	d3a00000 	movle	r0, #0	; 0x0
  45e874:	da00000c 	ble	45e8ac <_ZN18AchievementManager26GetNumAchievementCompletedEv+0x50>
  45e878:	e59f2038 	ldr	r2, [pc, #56]	; 45e8b8 <_ZN18AchievementManager26GetNumAchievementCompletedEv+0x5c>
  45e87c:	e3a03000 	mov	r3, #0	; 0x0
  45e880:	e1a00003 	mov	r0, r3
  45e884:	e79f2002 	ldr	r2, [pc, r2]
  45e888:	e5922000 	ldr	r2, [r2]
  45e88c:	e592c024 	ldr	ip, [r2, #36]
  45e890:	e2833001 	add	r3, r3, #1	; 0x1
  45e894:	e2801001 	add	r1, r0, #1	; 0x1
  45e898:	e2822028 	add	r2, r2, #40	; 0x28
  45e89c:	e31c0002 	tst	ip, #2	; 0x2
  45e8a0:	11a00001 	movne	r0, r1
  45e8a4:	e1530004 	cmp	r3, r4
  45e8a8:	1afffff7 	bne	45e88c <_ZN18AchievementManager26GetNumAchievementCompletedEv+0x30>
  45e8ac:	e8bd0010 	pop	{r4}
  45e8b0:	e12fff1e 	bx	lr
  45e8b4:	00a290f8 	.word	0x00a290f8
  45e8b8:	00a2a834 	.word	0x00a2a834
