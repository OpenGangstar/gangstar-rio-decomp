/* _ZN13CarRentalShop3BuyEiP6Player
 * CarRentalShop::Buy(int, Player*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 16656
 * Address: 0x00630968  Size: 0x128
 * Instruction mode: ARM
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:CarRentalShop
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 16656
 * Status: analysis listing
 */

00630968 <_ZN13CarRentalShop3BuyEiP6Player>:
  630968:	e92d41f0 	push	{r4, r5, r6, r7, r8, lr}
  63096c:	e2528000 	subs	r8, r2, #0	; 0x0
  630970:	e59f610c 	ldr	r6, [pc, #268]	; 630a84 <_ZN13CarRentalShop3BuyEiP6Player+0x11c>
  630974:	e24dd050 	sub	sp, sp, #80	; 0x50
  630978:	e1a05001 	mov	r5, r1
  63097c:	e08f6006 	add	r6, pc, r6
  630980:	0a00003b 	beq	630a74 <_ZN13CarRentalShop3BuyEiP6Player+0x10c>
  630984:	e59f00fc 	ldr	r0, [pc, #252]	; 630a88 <_ZN13CarRentalShop3BuyEiP6Player+0x120>
  630988:	e3073aec 	movw	r3, #31468	; 0x7aec
  63098c:	e3403001 	movt	r3, #1	; 0x1
  630990:	e1a01005 	mov	r1, r5
  630994:	e1a02008 	mov	r2, r8
  630998:	e7960000 	ldr	r0, [r6, r0]
  63099c:	e5900000 	ldr	r0, [r0]
  6309a0:	e7907003 	ldr	r7, [r0, r3]
  6309a4:	e1a00007 	mov	r0, r7
  6309a8:	ebf6df53 	bl	3e86fc <_ZN15ShopItemManager3BuyEiP6Player>
  6309ac:	e2504000 	subs	r4, r0, #0	; 0x0
  6309b0:	0a00002c 	beq	630a68 <_ZN13CarRentalShop3BuyEiP6Player+0x100>
  6309b4:	e1a01005 	mov	r1, r5
  6309b8:	e1a00007 	mov	r0, r7
  6309bc:	ebf6ddbc 	bl	3e80b4 <_ZN15ShopItemManager11getShopItemEi>
  6309c0:	e1a01005 	mov	r1, r5
  6309c4:	e5905008 	ldr	r5, [r0, #8]
  6309c8:	e1a00007 	mov	r0, r7
  6309cc:	ebf6ddb8 	bl	3e80b4 <_ZN15ShopItemManager11getShopItemEi>
  6309d0:	e1a01005 	mov	r1, r5
  6309d4:	e5907018 	ldr	r7, [r0, #24]
  6309d8:	e1a00008 	mov	r0, r8
  6309dc:	ebfa1215 	bl	4b5238 <_ZN6Player7subCashEi>
  6309e0:	eb18008e 	bl	c30c20 <_ZN4glot15TrackingManager11GetInstanceEv>
  6309e4:	e59f30a0 	ldr	r3, [pc, #160]	; 630a8c <_ZN13CarRentalShop3BuyEiP6Player+0x124>
  6309e8:	e7963003 	ldr	r3, [r6, r3]
  6309ec:	e5933000 	ldr	r3, [r3]
  6309f0:	e593667c 	ldr	r6, [r3, #1660]
  6309f4:	e2866001 	add	r6, r6, #1	; 0x1
  6309f8:	e1a08000 	mov	r8, r0
  6309fc:	e1a00003 	mov	r0, r3
  630a00:	ebfa124b 	bl	4b5334 <_ZN6Player7getCashEv>
  630a04:	e3a0c000 	mov	ip, #0	; 0x0
  630a08:	e30213d7 	movw	r1, #9175	; 0x23d7
  630a0c:	e1a0200c 	mov	r2, ip
  630a10:	e3023336 	movw	r3, #9014	; 0x2336
  630a14:	e58d7000 	str	r7, [sp]
  630a18:	e58d6004 	str	r6, [sp, #4]
  630a1c:	e58d5008 	str	r5, [sp, #8]
  630a20:	e58dc010 	str	ip, [sp, #16]
  630a24:	e58dc014 	str	ip, [sp, #20]
  630a28:	e58dc018 	str	ip, [sp, #24]
  630a2c:	e58dc01c 	str	ip, [sp, #28]
  630a30:	e58dc020 	str	ip, [sp, #32]
  630a34:	e58dc024 	str	ip, [sp, #36]
  630a38:	e58dc028 	str	ip, [sp, #40]
  630a3c:	e58dc02c 	str	ip, [sp, #44]
  630a40:	e58dc030 	str	ip, [sp, #48]
  630a44:	e58dc034 	str	ip, [sp, #52]
  630a48:	e58dc038 	str	ip, [sp, #56]
  630a4c:	e58dc03c 	str	ip, [sp, #60]
  630a50:	e58dc040 	str	ip, [sp, #64]
  630a54:	e58dc044 	str	ip, [sp, #68]
  630a58:	e58dc048 	str	ip, [sp, #72]
  630a5c:	e58d000c 	str	r0, [sp, #12]
  630a60:	e1a00008 	mov	r0, r8
  630a64:	eb000c28 	bl	633b0c <_ZN4glot15TrackingManager8AddEventI22TRACKING_SHOP_CATEGORYiiiiiiiiiiiiiiiiiiiEEviNS_13eventPriorityET_T0_T1_T2_T3_T4_T5_T6_T7_T8_T9_T10_T11_T12_T13_T14_T15_T16_T17_T18_>
  630a68:	e1a00004 	mov	r0, r4
  630a6c:	e28dd050 	add	sp, sp, #80	; 0x50
  630a70:	e8bd81f0 	pop	{r4, r5, r6, r7, r8, pc}
  630a74:	e59f3010 	ldr	r3, [pc, #16]	; 630a8c <_ZN13CarRentalShop3BuyEiP6Player+0x124>
  630a78:	e7963003 	ldr	r3, [r6, r3]
  630a7c:	e5938000 	ldr	r8, [r3]
  630a80:	eaffffbf 	b	630984 <_ZN13CarRentalShop3BuyEiP6Player+0x1c>
  630a84:	00854b28 	.word	0x00854b28
  630a88:	000047e0 	.word	0x000047e0
  630a8c:	00003748 	.word	0x00003748
