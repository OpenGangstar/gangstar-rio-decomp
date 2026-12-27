/* _ZN18AchievementManager13recordClothesEibi
 * AchievementManager::recordClothes(int, bool, int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 24834
 * Address: 0x00460670  Size: 0x94
 * Instruction mode: ARM
 * Gameplay area: meta
 * Component: unassigned
 * Attribution evidence: symbol scope:AchievementManager
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 24834
 * Status: analysis listing
 */

00460670 <_ZN18AchievementManager13recordClothesEibi>:
  460670:	e92d41f0 	push	{r4, r5, r6, r7, r8, lr}
  460674:	e3530001 	cmp	r3, #1	; 0x1
  460678:	e3004bac 	movw	r4, #2988	; 0xbac
  46067c:	13a05048 	movne	r5, #72	; 0x48
  460680:	03a05053 	moveq	r5, #83	; 0x53
  460684:	13a04ea2 	movne	r4, #2592	; 0xa20
  460688:	e3520000 	cmp	r2, #0	; 0x0
  46068c:	e1a06000 	mov	r6, r0
  460690:	e1a07001 	mov	r7, r1
  460694:	0a00000d 	beq	4606d0 <_ZN18AchievementManager13recordClothesEibi+0x60>
  460698:	e59f305c 	ldr	r3, [pc, #92]	; 4606fc <_ZN18AchievementManager13recordClothesEibi+0x8c>
  46069c:	e79f8003 	ldr	r8, [pc, r3]
  4606a0:	e5980000 	ldr	r0, [r8]
  4606a4:	e0800004 	add	r0, r0, r4
  4606a8:	ebfff4ca 	bl	45d9d8 <_ZN18AchievementManager4Stat8getValueEv>
  4606ac:	e5983000 	ldr	r3, [r8]
  4606b0:	e3a01001 	mov	r1, #1	; 0x1
  4606b4:	e1c01711 	bic	r1, r0, r1, lsl r7
  4606b8:	e0830004 	add	r0, r3, r4
  4606bc:	ebfff4ca 	bl	45d9ec <_ZN18AchievementManager4Stat8setValueEi>
  4606c0:	e1a00006 	mov	r0, r6
  4606c4:	e1a01005 	mov	r1, r5
  4606c8:	e8bd41f0 	pop	{r4, r5, r6, r7, r8, lr}
  4606cc:	eafff951 	b	45ec18 <_ZN18AchievementManager10updateStatEi>
  4606d0:	e59f3028 	ldr	r3, [pc, #40]	; 460700 <_ZN18AchievementManager13recordClothesEibi+0x90>
  4606d4:	e79f8003 	ldr	r8, [pc, r3]
  4606d8:	e5980000 	ldr	r0, [r8]
  4606dc:	e0800004 	add	r0, r0, r4
  4606e0:	ebfff4bc 	bl	45d9d8 <_ZN18AchievementManager4Stat8getValueEv>
  4606e4:	e5983000 	ldr	r3, [r8]
  4606e8:	e3a01001 	mov	r1, #1	; 0x1
  4606ec:	e1801711 	orr	r1, r0, r1, lsl r7
  4606f0:	e0830004 	add	r0, r3, r4
  4606f4:	ebfff4bc 	bl	45d9ec <_ZN18AchievementManager4Stat8setValueEi>
  4606f8:	eafffff0 	b	4606c0 <_ZN18AchievementManager13recordClothesEibi+0x50>
  4606fc:	00a2730c 	.word	0x00a2730c
  460700:	00a272d4 	.word	0x00a272d4
