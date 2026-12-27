/* _ZN10CustomShop3BuyEiP6Player
 * CustomShop::Buy(int, Player*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 27043
 * Address: 0x00631600  Size: 0x128
 * Instruction mode: ARM
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:CustomShop
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 27043
 * Status: analysis listing
 */

00631600 <_ZN10CustomShop3BuyEiP6Player>:
  631600:	e92d41f0 	push	{r4, r5, r6, r7, r8, lr}
  631604:	e2528000 	subs	r8, r2, #0	; 0x0
  631608:	e59f610c 	ldr	r6, [pc, #268]	; 63171c <_ZN10CustomShop3BuyEiP6Player+0x11c>
  63160c:	e24dd050 	sub	sp, sp, #80	; 0x50
  631610:	e1a05001 	mov	r5, r1
  631614:	e08f6006 	add	r6, pc, r6
  631618:	0a00003b 	beq	63170c <_ZN10CustomShop3BuyEiP6Player+0x10c>
  63161c:	e59f00fc 	ldr	r0, [pc, #252]	; 631720 <_ZN10CustomShop3BuyEiP6Player+0x120>
  631620:	e3073aec 	movw	r3, #31468	; 0x7aec
  631624:	e3403001 	movt	r3, #1	; 0x1
  631628:	e1a01005 	mov	r1, r5
  63162c:	e1a02008 	mov	r2, r8
  631630:	e7960000 	ldr	r0, [r6, r0]
  631634:	e5900000 	ldr	r0, [r0]
  631638:	e7907003 	ldr	r7, [r0, r3]
  63163c:	e1a00007 	mov	r0, r7
  631640:	ebf6dc2d 	bl	3e86fc <_ZN15ShopItemManager3BuyEiP6Player>
  631644:	e2504000 	subs	r4, r0, #0	; 0x0
  631648:	0a00002c 	beq	631700 <_ZN10CustomShop3BuyEiP6Player+0x100>
  63164c:	e1a01005 	mov	r1, r5
  631650:	e1a00007 	mov	r0, r7
  631654:	ebf6da96 	bl	3e80b4 <_ZN15ShopItemManager11getShopItemEi>
  631658:	e1a01005 	mov	r1, r5
  63165c:	e5905008 	ldr	r5, [r0, #8]
  631660:	e1a00007 	mov	r0, r7
  631664:	ebf6da92 	bl	3e80b4 <_ZN15ShopItemManager11getShopItemEi>
  631668:	e1a01005 	mov	r1, r5
  63166c:	e5907018 	ldr	r7, [r0, #24]
  631670:	e1a00008 	mov	r0, r8
  631674:	ebfa0eef 	bl	4b5238 <_ZN6Player7subCashEi>
  631678:	eb17fd68 	bl	c30c20 <_ZN4glot15TrackingManager11GetInstanceEv>
  63167c:	e59f30a0 	ldr	r3, [pc, #160]	; 631724 <_ZN10CustomShop3BuyEiP6Player+0x124>
  631680:	e7963003 	ldr	r3, [r6, r3]
  631684:	e5933000 	ldr	r3, [r3]
  631688:	e593667c 	ldr	r6, [r3, #1660]
  63168c:	e2866001 	add	r6, r6, #1	; 0x1
  631690:	e1a08000 	mov	r8, r0
  631694:	e1a00003 	mov	r0, r3
  631698:	ebfa0f25 	bl	4b5334 <_ZN6Player7getCashEv>
  63169c:	e3a0c000 	mov	ip, #0	; 0x0
  6316a0:	e30213d7 	movw	r1, #9175	; 0x23d7
  6316a4:	e1a0200c 	mov	r2, ip
  6316a8:	e3023335 	movw	r3, #9013	; 0x2335
  6316ac:	e58d7000 	str	r7, [sp]
  6316b0:	e58d6004 	str	r6, [sp, #4]
  6316b4:	e58d5008 	str	r5, [sp, #8]
  6316b8:	e58dc010 	str	ip, [sp, #16]
  6316bc:	e58dc014 	str	ip, [sp, #20]
  6316c0:	e58dc018 	str	ip, [sp, #24]
  6316c4:	e58dc01c 	str	ip, [sp, #28]
  6316c8:	e58dc020 	str	ip, [sp, #32]
  6316cc:	e58dc024 	str	ip, [sp, #36]
  6316d0:	e58dc028 	str	ip, [sp, #40]
  6316d4:	e58dc02c 	str	ip, [sp, #44]
  6316d8:	e58dc030 	str	ip, [sp, #48]
  6316dc:	e58dc034 	str	ip, [sp, #52]
  6316e0:	e58dc038 	str	ip, [sp, #56]
  6316e4:	e58dc03c 	str	ip, [sp, #60]
  6316e8:	e58dc040 	str	ip, [sp, #64]
  6316ec:	e58dc044 	str	ip, [sp, #68]
  6316f0:	e58dc048 	str	ip, [sp, #72]
  6316f4:	e58d000c 	str	r0, [sp, #12]
  6316f8:	e1a00008 	mov	r0, r8
  6316fc:	eb000902 	bl	633b0c <_ZN4glot15TrackingManager8AddEventI22TRACKING_SHOP_CATEGORYiiiiiiiiiiiiiiiiiiiEEviNS_13eventPriorityET_T0_T1_T2_T3_T4_T5_T6_T7_T8_T9_T10_T11_T12_T13_T14_T15_T16_T17_T18_>
  631700:	e1a00004 	mov	r0, r4
  631704:	e28dd050 	add	sp, sp, #80	; 0x50
  631708:	e8bd81f0 	pop	{r4, r5, r6, r7, r8, pc}
  63170c:	e59f3010 	ldr	r3, [pc, #16]	; 631724 <_ZN10CustomShop3BuyEiP6Player+0x124>
  631710:	e7963003 	ldr	r3, [r6, r3]
  631714:	e5938000 	ldr	r8, [r3]
  631718:	eaffffbf 	b	63161c <_ZN10CustomShop3BuyEiP6Player+0x1c>
  63171c:	00853e90 	.word	0x00853e90
  631720:	000047e0 	.word	0x000047e0
  631724:	00003748 	.word	0x00003748
