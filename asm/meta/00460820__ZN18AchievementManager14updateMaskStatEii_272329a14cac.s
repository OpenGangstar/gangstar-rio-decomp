/* _ZN18AchievementManager14updateMaskStatEii
 * AchievementManager::updateMaskStat(int, int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 23493
 * Address: 0x00460820  Size: 0x54
 * Instruction mode: ARM
 * Gameplay area: meta
 * Component: unassigned
 * Attribution evidence: symbol scope:AchievementManager
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 23493
 * Status: analysis listing
 */

00460820 <_ZN18AchievementManager14updateMaskStatEii>:
  460820:	e59f3048 	ldr	r3, [pc, #72]	; 460870 <_ZN18AchievementManager14updateMaskStatEii+0x50>
  460824:	e92d41f0 	push	{r4, r5, r6, r7, r8, lr}
  460828:	e79f7003 	ldr	r7, [pc, r3]
  46082c:	e0816181 	add	r6, r1, r1, lsl #3
  460830:	e1a05000 	mov	r5, r0
  460834:	e5970000 	ldr	r0, [r7]
  460838:	e1a04001 	mov	r4, r1
  46083c:	e1a06106 	lsl	r6, r6, #2
  460840:	e1a08002 	mov	r8, r2
  460844:	e0800006 	add	r0, r0, r6
  460848:	ebfff462 	bl	45d9d8 <_ZN18AchievementManager4Stat8getValueEv>
  46084c:	e5973000 	ldr	r3, [r7]
  460850:	e3a01001 	mov	r1, #1	; 0x1
  460854:	e1801811 	orr	r1, r0, r1, lsl r8
  460858:	e0830006 	add	r0, r3, r6
  46085c:	ebfff462 	bl	45d9ec <_ZN18AchievementManager4Stat8setValueEi>
  460860:	e1a00005 	mov	r0, r5
  460864:	e1a01004 	mov	r1, r4
  460868:	e8bd41f0 	pop	{r4, r5, r6, r7, r8, lr}
  46086c:	eafff8e9 	b	45ec18 <_ZN18AchievementManager10updateStatEi>
  460870:	00a27180 	.word	0x00a27180
