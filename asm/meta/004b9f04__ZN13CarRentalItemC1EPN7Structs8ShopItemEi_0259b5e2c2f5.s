/* _ZN13CarRentalItemC1EPN7Structs8ShopItemEi
 * CarRentalItem::CarRentalItem(Structs::ShopItem*, int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 28813
 * Address: 0x004b9f04  Size: 0x94
 * Instruction mode: ARM
 * Gameplay area: meta
 * Component: unassigned
 * Attribution evidence: symbol scope:CarRentalItem
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 28813
 * Status: analysis listing
 */

004b9f04 <_ZN13CarRentalItemC1EPN7Structs8ShopItemEi>:
  4b9f04:	e92d4070 	push	{r4, r5, r6, lr}
  4b9f08:	e59f407c 	ldr	r4, [pc, #124]	; 4b9f8c <_ZN13CarRentalItemC1EPN7Structs8ShopItemEi+0x88>
  4b9f0c:	e24dd008 	sub	sp, sp, #8	; 0x8
  4b9f10:	e1a05000 	mov	r5, r0
  4b9f14:	e1a06001 	mov	r6, r1
  4b9f18:	ebffff5e 	bl	4b9c98 <_ZN8ShopItemC2EPN7Structs8ShopItemEi>
  4b9f1c:	e59f306c 	ldr	r3, [pc, #108]	; 4b9f90 <_ZN13CarRentalItemC1EPN7Structs8ShopItemEi+0x8c>
  4b9f20:	e08f4004 	add	r4, pc, r4
  4b9f24:	e7943003 	ldr	r3, [r4, r3]
  4b9f28:	e2833008 	add	r3, r3, #8	; 0x8
  4b9f2c:	e5853000 	str	r3, [r5]
  4b9f30:	e5966010 	ldr	r6, [r6, #16]
  4b9f34:	e246600c 	sub	r6, r6, #12	; 0xc
  4b9f38:	e5963008 	ldr	r3, [r6, #8]
  4b9f3c:	e3530000 	cmp	r3, #0	; 0x0
  4b9f40:	ba000008 	blt	4b9f68 <_ZN13CarRentalItemC1EPN7Structs8ShopItemEi+0x64>
  4b9f44:	e59f3048 	ldr	r3, [pc, #72]	; 4b9f94 <_ZN13CarRentalItemC1EPN7Structs8ShopItemEi+0x90>
  4b9f48:	e7943003 	ldr	r3, [r4, r3]
  4b9f4c:	e1560003 	cmp	r6, r3
  4b9f50:	1a000009 	bne	4b9f7c <_ZN13CarRentalItemC1EPN7Structs8ShopItemEi+0x78>
  4b9f54:	e286000c 	add	r0, r6, #12	; 0xc
  4b9f58:	e5850038 	str	r0, [r5, #56]
  4b9f5c:	e1a00005 	mov	r0, r5
  4b9f60:	e28dd008 	add	sp, sp, #8	; 0x8
  4b9f64:	e8bd8070 	pop	{r4, r5, r6, pc}
  4b9f68:	e1a00006 	mov	r0, r6
  4b9f6c:	e28d1004 	add	r1, sp, #4	; 0x4
  4b9f70:	e3a02000 	mov	r2, #0	; 0x0
  4b9f74:	ebfd4191 	bl	40a5c0 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE4_Rep8_M_cloneERKS2_j>
  4b9f78:	eafffff6 	b	4b9f58 <_ZN13CarRentalItemC1EPN7Structs8ShopItemEi+0x54>
  4b9f7c:	e2860008 	add	r0, r6, #8	; 0x8
  4b9f80:	e3a01001 	mov	r1, #1	; 0x1
  4b9f84:	eb1f281e 	bl	c84004 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bec8>
  4b9f88:	eafffff1 	b	4b9f54 <_ZN13CarRentalItemC1EPN7Structs8ShopItemEi+0x50>
  4b9f8c:	009cb584 	.word	0x009cb584
  4b9f90:	00000f34 	.word	0x00000f34
  4b9f94:	000041b8 	.word	0x000041b8
