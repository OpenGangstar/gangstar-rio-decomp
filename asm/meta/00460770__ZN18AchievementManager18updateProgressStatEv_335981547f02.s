/* _ZN18AchievementManager18updateProgressStatEv
 * AchievementManager::updateProgressStat()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 21146
 * Address: 0x00460770  Size: 0xb0
 * Instruction mode: ARM
 * Gameplay area: meta
 * Component: unassigned
 * Attribution evidence: symbol scope:AchievementManager
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 21146
 * Status: analysis listing
 */

00460770 <_ZN18AchievementManager18updateProgressStatEv>:
  460770:	e92d4070 	push	{r4, r5, r6, lr}
  460774:	ed2d8b02 	vstmdb	sp!, {d8}
  460778:	eb0001c7 	bl	460e9c <_ZN12StoryManager11getInstanceEv>
  46077c:	e5904004 	ldr	r4, [r0, #4]
  460780:	e594307c 	ldr	r3, [r4, #124]
  460784:	e5945080 	ldr	r5, [r4, #128]
  460788:	e0855003 	add	r5, r5, r3
  46078c:	eb0001c2 	bl	460e9c <_ZN12StoryManager11getInstanceEv>
  460790:	ed9f7a20 	flds	s14, [pc, #128]
  460794:	e5903008 	ldr	r3, [r0, #8]
  460798:	e1a00004 	mov	r0, r4
  46079c:	e5933024 	ldr	r3, [r3, #36]
  4607a0:	e0853003 	add	r3, r5, r3
  4607a4:	ee073a90 	fmsr	s15, r3
  4607a8:	eef87ae7 	fsitos	s15, s15
  4607ac:	ee878a27 	fdivs	s16, s14, s15
  4607b0:	ebfcc07d 	bl	3909ac <_ZN7Mission6decodeEv>
  4607b4:	e1a00004 	mov	r0, r4
  4607b8:	e594502c 	ldr	r5, [r4, #44]
  4607bc:	ebfcc07a 	bl	3909ac <_ZN7Mission6decodeEv>
  4607c0:	e5943034 	ldr	r3, [r4, #52]
  4607c4:	e0855003 	add	r5, r5, r3
  4607c8:	eb0001b3 	bl	460e9c <_ZN12StoryManager11getInstanceEv>
  4607cc:	e5904008 	ldr	r4, [r0, #8]
  4607d0:	e594102c 	ldr	r1, [r4, #44]
  4607d4:	e5940030 	ldr	r0, [r4, #48]
  4607d8:	ebfc8354 	bl	381530 <__aeabi_idiv>
  4607dc:	e5943028 	ldr	r3, [r4, #40]
  4607e0:	e0855000 	add	r5, r5, r0
  4607e4:	ee075a90 	fmsr	s15, r5
  4607e8:	eef87ae7 	fsitos	s15, s15
  4607ec:	e1500003 	cmp	r0, r3
  4607f0:	e59f3024 	ldr	r3, [pc, #36]	; 46081c <_ZN18AchievementManager18updateProgressStatEv+0xac>
  4607f4:	15840028 	strne	r0, [r4, #40]
  4607f8:	e79f3003 	ldr	r3, [pc, r3]
  4607fc:	e5930000 	ldr	r0, [r3]
  460800:	ee687a27 	fmuls	s15, s16, s15
  460804:	eefd7ae7 	ftosizs	s15, s15
  460808:	ee171a90 	fmrs	r1, s15
  46080c:	ecbd8b02 	vldmia	sp!, {d8}
  460810:	e8bd4070 	pop	{r4, r5, r6, lr}
  460814:	eafff474 	b	45d9ec <_ZN18AchievementManager4Stat8setValueEi>
  460818:	42c80000 	.word	0x42c80000
  46081c:	00a271b0 	.word	0x00a271b0
