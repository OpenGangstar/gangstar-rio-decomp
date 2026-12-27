/* _ZN10WeaponItemC1EPN7Structs8ShopItemEi
 * WeaponItem::WeaponItem(Structs::ShopItem*, int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 4471
 * Address: 0x004bb2f0  Size: 0x68
 * Instruction mode: ARM
 * Gameplay area: meta
 * Component: unassigned
 * Attribution evidence: symbol scope:WeaponItem
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 4471
 * Status: analysis listing
 */

004bb2f0 <_ZN10WeaponItemC1EPN7Structs8ShopItemEi>:
  4bb2f0:	e92d4070 	push	{r4, r5, r6, lr}
  4bb2f4:	e59f6054 	ldr	r6, [pc, #84]	; 4bb350 <_ZN10WeaponItemC1EPN7Structs8ShopItemEi+0x60>
  4bb2f8:	e1a04000 	mov	r4, r0
  4bb2fc:	e1a05001 	mov	r5, r1
  4bb300:	ebfffa64 	bl	4b9c98 <_ZN8ShopItemC2EPN7Structs8ShopItemEi>
  4bb304:	e59f3048 	ldr	r3, [pc, #72]	; 4bb354 <_ZN10WeaponItemC1EPN7Structs8ShopItemEi+0x64>
  4bb308:	e08f6006 	add	r6, pc, r6
  4bb30c:	e3a02000 	mov	r2, #0	; 0x0
  4bb310:	e1a00004 	mov	r0, r4
  4bb314:	e7963003 	ldr	r3, [r6, r3]
  4bb318:	e2833008 	add	r3, r3, #8	; 0x8
  4bb31c:	e5843000 	str	r3, [r4]
  4bb320:	e5953000 	ldr	r3, [r5]
  4bb324:	e5843038 	str	r3, [r4, #56]
  4bb328:	e5953018 	ldr	r3, [r5, #24]
  4bb32c:	e584303c 	str	r3, [r4, #60]
  4bb330:	e5953044 	ldr	r3, [r5, #68]
  4bb334:	e5c42044 	strb	r2, [r4, #68]
  4bb338:	e5843040 	str	r3, [r4, #64]
  4bb33c:	e5953038 	ldr	r3, [r5, #56]
  4bb340:	e5843048 	str	r3, [r4, #72]
  4bb344:	e5953028 	ldr	r3, [r5, #40]
  4bb348:	e584304c 	str	r3, [r4, #76]
  4bb34c:	e8bd8070 	pop	{r4, r5, r6, pc}
  4bb350:	009ca19c 	.word	0x009ca19c
  4bb354:	00001dcc 	.word	0x00001dcc
