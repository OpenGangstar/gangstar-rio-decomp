/* _ZN18AchievementManager10setMaxStatEii
 * AchievementManager::setMaxStat(int, int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 26416
 * Address: 0x00460874  Size: 0x58
 * Instruction mode: ARM
 * Gameplay area: meta
 * Component: unassigned
 * Attribution evidence: symbol scope:AchievementManager
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 26416
 * Status: analysis listing
 */

00460874 <_ZN18AchievementManager10setMaxStatEii>:
  460874:	e59f304c 	ldr	r3, [pc, #76]	; 4608c8 <_ZN18AchievementManager10setMaxStatEii+0x54>
  460878:	e92d41f0 	push	{r4, r5, r6, r7, r8, lr}
  46087c:	e79f8003 	ldr	r8, [pc, r3]
  460880:	e0816181 	add	r6, r1, r1, lsl #3
  460884:	e1a05000 	mov	r5, r0
  460888:	e5980000 	ldr	r0, [r8]
  46088c:	e1a07002 	mov	r7, r2
  460890:	e1a06106 	lsl	r6, r6, #2
  460894:	e1a04001 	mov	r4, r1
  460898:	e0800006 	add	r0, r0, r6
  46089c:	ebfff44d 	bl	45d9d8 <_ZN18AchievementManager4Stat8getValueEv>
  4608a0:	e1500007 	cmp	r0, r7
  4608a4:	a8bd81f0 	popge	{r4, r5, r6, r7, r8, pc}
  4608a8:	e5980000 	ldr	r0, [r8]
  4608ac:	e1a01007 	mov	r1, r7
  4608b0:	e0800006 	add	r0, r0, r6
  4608b4:	ebfff44c 	bl	45d9ec <_ZN18AchievementManager4Stat8setValueEi>
  4608b8:	e1a00005 	mov	r0, r5
  4608bc:	e1a01004 	mov	r1, r4
  4608c0:	e8bd41f0 	pop	{r4, r5, r6, r7, r8, lr}
  4608c4:	eafff8d3 	b	45ec18 <_ZN18AchievementManager10updateStatEi>
  4608c8:	00a2712c 	.word	0x00a2712c
