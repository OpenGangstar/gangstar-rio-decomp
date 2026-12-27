/* _ZN10WeaponItemC2EPN7Structs8ShopItemEi
 * WeaponItem::WeaponItem(Structs::ShopItem*, int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 34648
 * Address: 0x004bb288  Size: 0x68
 * Instruction mode: ARM
 * Gameplay area: meta
 * Component: unassigned
 * Attribution evidence: symbol scope:WeaponItem
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 34648
 * Status: analysis listing
 */

004bb288 <_ZN10WeaponItemC2EPN7Structs8ShopItemEi>:
  4bb288:	e92d4070 	push	{r4, r5, r6, lr}
  4bb28c:	e59f6054 	ldr	r6, [pc, #84]	; 4bb2e8 <_ZN10WeaponItemC2EPN7Structs8ShopItemEi+0x60>
  4bb290:	e1a04000 	mov	r4, r0
  4bb294:	e1a05001 	mov	r5, r1
  4bb298:	ebfffa7e 	bl	4b9c98 <_ZN8ShopItemC2EPN7Structs8ShopItemEi>
  4bb29c:	e59f3048 	ldr	r3, [pc, #72]	; 4bb2ec <_ZN10WeaponItemC2EPN7Structs8ShopItemEi+0x64>
  4bb2a0:	e08f6006 	add	r6, pc, r6
  4bb2a4:	e3a02000 	mov	r2, #0	; 0x0
  4bb2a8:	e1a00004 	mov	r0, r4
  4bb2ac:	e7963003 	ldr	r3, [r6, r3]
  4bb2b0:	e2833008 	add	r3, r3, #8	; 0x8
  4bb2b4:	e5843000 	str	r3, [r4]
  4bb2b8:	e5953000 	ldr	r3, [r5]
  4bb2bc:	e5843038 	str	r3, [r4, #56]
  4bb2c0:	e5953018 	ldr	r3, [r5, #24]
  4bb2c4:	e584303c 	str	r3, [r4, #60]
  4bb2c8:	e5953044 	ldr	r3, [r5, #68]
  4bb2cc:	e5c42044 	strb	r2, [r4, #68]
  4bb2d0:	e5843040 	str	r3, [r4, #64]
  4bb2d4:	e5953038 	ldr	r3, [r5, #56]
  4bb2d8:	e5843048 	str	r3, [r4, #72]
  4bb2dc:	e5953028 	ldr	r3, [r5, #40]
  4bb2e0:	e584304c 	str	r3, [r4, #76]
  4bb2e4:	e8bd8070 	pop	{r4, r5, r6, pc}
  4bb2e8:	009ca204 	.word	0x009ca204
  4bb2ec:	00001dcc 	.word	0x00001dcc
