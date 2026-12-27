/* _ZN8ShopItemC2EPN7Structs8ShopItemEi
 * ShopItem::ShopItem(Structs::ShopItem*, int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 10111
 * Address: 0x004b9c98  Size: 0xb0
 * Instruction mode: ARM
 * Gameplay area: meta
 * Component: unassigned
 * Attribution evidence: symbol scope:ShopItem
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 10111
 * Status: analysis listing
 */

004b9c98 <_ZN8ShopItemC2EPN7Structs8ShopItemEi>:
  4b9c98:	e59f30a0 	ldr	r3, [pc, #160]	; 4b9d40 <_ZN8ShopItemC2EPN7Structs8ShopItemEi+0xa8>
  4b9c9c:	e59fc0a0 	ldr	ip, [pc, #160]	; 4b9d44 <_ZN8ShopItemC2EPN7Structs8ShopItemEi+0xac>
  4b9ca0:	e08f3003 	add	r3, pc, r3
  4b9ca4:	e92d0030 	push	{r4, r5}
  4b9ca8:	e793c00c 	ldr	ip, [r3, ip]
  4b9cac:	e3a04000 	mov	r4, #0	; 0x0
  4b9cb0:	e3a05001 	mov	r5, #1	; 0x1
  4b9cb4:	e28cc008 	add	ip, ip, #8	; 0x8
  4b9cb8:	e580c000 	str	ip, [r0]
  4b9cbc:	e5913040 	ldr	r3, [r1, #64]
  4b9cc0:	e5803004 	str	r3, [r0, #4]
  4b9cc4:	e5913014 	ldr	r3, [r1, #20]
  4b9cc8:	e5c04010 	strb	r4, [r0, #16]
  4b9ccc:	e5c05011 	strb	r5, [r0, #17]
  4b9cd0:	e1530004 	cmp	r3, r4
  4b9cd4:	e5c05013 	strb	r5, [r0, #19]
  4b9cd8:	e580200c 	str	r2, [r0, #12]
  4b9cdc:	e5803008 	str	r3, [r0, #8]
  4b9ce0:	e5c04012 	strb	r4, [r0, #18]
  4b9ce4:	e5913020 	ldr	r3, [r1, #32]
  4b9ce8:	e5803014 	str	r3, [r0, #20]
  4b9cec:	e5913050 	ldr	r3, [r1, #80]
  4b9cf0:	e5803018 	str	r3, [r0, #24]
  4b9cf4:	e5913038 	ldr	r3, [r1, #56]
  4b9cf8:	e580301c 	str	r3, [r0, #28]
  4b9cfc:	e591301c 	ldr	r3, [r1, #28]
  4b9d00:	e5803020 	str	r3, [r0, #32]
  4b9d04:	e5913048 	ldr	r3, [r1, #72]
  4b9d08:	e5803024 	str	r3, [r0, #36]
  4b9d0c:	e5d13024 	ldrb	r3, [r1, #36]
  4b9d10:	e5c03028 	strb	r3, [r0, #40]
  4b9d14:	e5913030 	ldr	r3, [r1, #48]
  4b9d18:	e580302c 	str	r3, [r0, #44]
  4b9d1c:	e5913034 	ldr	r3, [r1, #52]
  4b9d20:	e5803030 	str	r3, [r0, #48]
  4b9d24:	e591302c 	ldr	r3, [r1, #44]
  4b9d28:	d5c04011 	strble	r4, [r0, #17]
  4b9d2c:	d5c05010 	strble	r5, [r0, #16]
  4b9d30:	e5803034 	str	r3, [r0, #52]
  4b9d34:	d5c04013 	strble	r4, [r0, #19]
  4b9d38:	e8bd0030 	pop	{r4, r5}
  4b9d3c:	e12fff1e 	bx	lr
  4b9d40:	009cb804 	.word	0x009cb804
  4b9d44:	00000924 	.word	0x00000924
