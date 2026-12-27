/* _ZN15ShopItemManager8ThrowOutERSt6vectorI13CarRentalItem13GameAllocatorIS1_EEP6Player
 * ShopItemManager::ThrowOut(std::vector<CarRentalItem, GameAllocator<CarRentalItem> >&, Player*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 10249
 * Address: 0x003e8b58  Size: 0x58
 * Instruction mode: ARM
 * Gameplay area: meta
 * Component: unassigned
 * Attribution evidence: symbol scope:ShopItemManager
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 10249
 * Status: analysis listing
 */

003e8b58 <_ZN15ShopItemManager8ThrowOutERSt6vectorI13CarRentalItem13GameAllocatorIS1_EEP6Player>:
  3e8b58:	e92d4070 	push	{r4, r5, r6, lr}
  3e8b5c:	e2526000 	subs	r6, r2, #0	; 0x0
  3e8b60:	e1a05001 	mov	r5, r1
  3e8b64:	0a00000c 	beq	3e8b9c <_ZN15ShopItemManager8ThrowOutERSt6vectorI13CarRentalItem13GameAllocatorIS1_EEP6Player+0x44>
  3e8b68:	e5954000 	ldr	r4, [r5]
  3e8b6c:	ea000002 	b	3e8b7c <_ZN15ShopItemManager8ThrowOutERSt6vectorI13CarRentalItem13GameAllocatorIS1_EEP6Player+0x24>
  3e8b70:	e514303c 	ldr	r3, [r4, #-60]
  3e8b74:	e1a0e00f 	mov	lr, pc
  3e8b78:	e593f008 	ldr	pc, [r3, #8]
  3e8b7c:	e595c004 	ldr	ip, [r5, #4]
  3e8b80:	e1a03004 	mov	r3, r4
  3e8b84:	e1a01006 	mov	r1, r6
  3e8b88:	e284403c 	add	r4, r4, #60	; 0x3c
  3e8b8c:	e15c0003 	cmp	ip, r3
  3e8b90:	e1a00003 	mov	r0, r3
  3e8b94:	1afffff5 	bne	3e8b70 <_ZN15ShopItemManager8ThrowOutERSt6vectorI13CarRentalItem13GameAllocatorIS1_EEP6Player+0x18>
  3e8b98:	e8bd8070 	pop	{r4, r5, r6, pc}
  3e8b9c:	e59f3008 	ldr	r3, [pc, #8]	; 3e8bac <_ZN15ShopItemManager8ThrowOutERSt6vectorI13CarRentalItem13GameAllocatorIS1_EEP6Player+0x54>
  3e8ba0:	e79f3003 	ldr	r3, [pc, r3]
  3e8ba4:	e5936000 	ldr	r6, [r3]
  3e8ba8:	eaffffee 	b	3e8b68 <_ZN15ShopItemManager8ThrowOutERSt6vectorI13CarRentalItem13GameAllocatorIS1_EEP6Player+0x10>
  3e8bac:	00aa004c 	.word	0x00aa004c
