/* _ZN13CarRentalItemC2EPN7Structs8ShopItemEi
 * CarRentalItem::CarRentalItem(Structs::ShopItem*, int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 25955
 * Address: 0x004b9e70  Size: 0x94
 * Instruction mode: ARM
 * Gameplay area: meta
 * Component: unassigned
 * Attribution evidence: symbol scope:CarRentalItem
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 25955
 * Status: analysis listing
 */

004b9e70 <_ZN13CarRentalItemC2EPN7Structs8ShopItemEi>:
  4b9e70:	e92d4070 	push	{r4, r5, r6, lr}
  4b9e74:	e59f407c 	ldr	r4, [pc, #124]	; 4b9ef8 <_ZN13CarRentalItemC2EPN7Structs8ShopItemEi+0x88>
  4b9e78:	e24dd008 	sub	sp, sp, #8	; 0x8
  4b9e7c:	e1a05000 	mov	r5, r0
  4b9e80:	e1a06001 	mov	r6, r1
  4b9e84:	ebffff83 	bl	4b9c98 <_ZN8ShopItemC2EPN7Structs8ShopItemEi>
  4b9e88:	e59f306c 	ldr	r3, [pc, #108]	; 4b9efc <_ZN13CarRentalItemC2EPN7Structs8ShopItemEi+0x8c>
  4b9e8c:	e08f4004 	add	r4, pc, r4
  4b9e90:	e7943003 	ldr	r3, [r4, r3]
  4b9e94:	e2833008 	add	r3, r3, #8	; 0x8
  4b9e98:	e5853000 	str	r3, [r5]
  4b9e9c:	e5966010 	ldr	r6, [r6, #16]
  4b9ea0:	e246600c 	sub	r6, r6, #12	; 0xc
  4b9ea4:	e5963008 	ldr	r3, [r6, #8]
  4b9ea8:	e3530000 	cmp	r3, #0	; 0x0
  4b9eac:	ba000008 	blt	4b9ed4 <_ZN13CarRentalItemC2EPN7Structs8ShopItemEi+0x64>
  4b9eb0:	e59f3048 	ldr	r3, [pc, #72]	; 4b9f00 <_ZN13CarRentalItemC2EPN7Structs8ShopItemEi+0x90>
  4b9eb4:	e7943003 	ldr	r3, [r4, r3]
  4b9eb8:	e1560003 	cmp	r6, r3
  4b9ebc:	1a000009 	bne	4b9ee8 <_ZN13CarRentalItemC2EPN7Structs8ShopItemEi+0x78>
  4b9ec0:	e286000c 	add	r0, r6, #12	; 0xc
  4b9ec4:	e5850038 	str	r0, [r5, #56]
  4b9ec8:	e1a00005 	mov	r0, r5
  4b9ecc:	e28dd008 	add	sp, sp, #8	; 0x8
  4b9ed0:	e8bd8070 	pop	{r4, r5, r6, pc}
  4b9ed4:	e1a00006 	mov	r0, r6
  4b9ed8:	e28d1004 	add	r1, sp, #4	; 0x4
  4b9edc:	e3a02000 	mov	r2, #0	; 0x0
  4b9ee0:	ebfd41b6 	bl	40a5c0 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE4_Rep8_M_cloneERKS2_j>
  4b9ee4:	eafffff6 	b	4b9ec4 <_ZN13CarRentalItemC2EPN7Structs8ShopItemEi+0x54>
  4b9ee8:	e2860008 	add	r0, r6, #8	; 0x8
  4b9eec:	e3a01001 	mov	r1, #1	; 0x1
  4b9ef0:	eb1f2843 	bl	c84004 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bec8>
  4b9ef4:	eafffff1 	b	4b9ec0 <_ZN13CarRentalItemC2EPN7Structs8ShopItemEi+0x50>
  4b9ef8:	009cb618 	.word	0x009cb618
  4b9efc:	00000f34 	.word	0x00000f34
  4b9f00:	000041b8 	.word	0x000041b8
