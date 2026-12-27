/* _ZN8ShopItemC1EPN7Structs8ShopItemEi
 * ShopItem::ShopItem(Structs::ShopItem*, int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 6568
 * Address: 0x004b9d48  Size: 0xb0
 * Instruction mode: ARM
 * Gameplay area: meta
 * Component: unassigned
 * Attribution evidence: symbol scope:ShopItem
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 6568
 * Status: analysis listing
 */

004b9d48 <_ZN8ShopItemC1EPN7Structs8ShopItemEi>:
  4b9d48:	e59f30a0 	ldr	r3, [pc, #160]	; 4b9df0 <_ZN8ShopItemC1EPN7Structs8ShopItemEi+0xa8>
  4b9d4c:	e59fc0a0 	ldr	ip, [pc, #160]	; 4b9df4 <_ZN8ShopItemC1EPN7Structs8ShopItemEi+0xac>
  4b9d50:	e08f3003 	add	r3, pc, r3
  4b9d54:	e92d0030 	push	{r4, r5}
  4b9d58:	e793c00c 	ldr	ip, [r3, ip]
  4b9d5c:	e3a04000 	mov	r4, #0	; 0x0
  4b9d60:	e3a05001 	mov	r5, #1	; 0x1
  4b9d64:	e28cc008 	add	ip, ip, #8	; 0x8
  4b9d68:	e580c000 	str	ip, [r0]
  4b9d6c:	e5913040 	ldr	r3, [r1, #64]
  4b9d70:	e5803004 	str	r3, [r0, #4]
  4b9d74:	e5913014 	ldr	r3, [r1, #20]
  4b9d78:	e5c04010 	strb	r4, [r0, #16]
  4b9d7c:	e5c05011 	strb	r5, [r0, #17]
  4b9d80:	e1530004 	cmp	r3, r4
  4b9d84:	e5c05013 	strb	r5, [r0, #19]
  4b9d88:	e580200c 	str	r2, [r0, #12]
  4b9d8c:	e5803008 	str	r3, [r0, #8]
  4b9d90:	e5c04012 	strb	r4, [r0, #18]
  4b9d94:	e5913020 	ldr	r3, [r1, #32]
  4b9d98:	e5803014 	str	r3, [r0, #20]
  4b9d9c:	e5913050 	ldr	r3, [r1, #80]
  4b9da0:	e5803018 	str	r3, [r0, #24]
  4b9da4:	e5913038 	ldr	r3, [r1, #56]
  4b9da8:	e580301c 	str	r3, [r0, #28]
  4b9dac:	e591301c 	ldr	r3, [r1, #28]
  4b9db0:	e5803020 	str	r3, [r0, #32]
  4b9db4:	e5913048 	ldr	r3, [r1, #72]
  4b9db8:	e5803024 	str	r3, [r0, #36]
  4b9dbc:	e5d13024 	ldrb	r3, [r1, #36]
  4b9dc0:	e5c03028 	strb	r3, [r0, #40]
  4b9dc4:	e5913030 	ldr	r3, [r1, #48]
  4b9dc8:	e580302c 	str	r3, [r0, #44]
  4b9dcc:	e5913034 	ldr	r3, [r1, #52]
  4b9dd0:	e5803030 	str	r3, [r0, #48]
  4b9dd4:	e591302c 	ldr	r3, [r1, #44]
  4b9dd8:	d5c04011 	strble	r4, [r0, #17]
  4b9ddc:	d5c05010 	strble	r5, [r0, #16]
  4b9de0:	e5803034 	str	r3, [r0, #52]
  4b9de4:	d5c04013 	strble	r4, [r0, #19]
  4b9de8:	e8bd0030 	pop	{r4, r5}
  4b9dec:	e12fff1e 	bx	lr
  4b9df0:	009cb754 	.word	0x009cb754
  4b9df4:	00000924 	.word	0x00000924
