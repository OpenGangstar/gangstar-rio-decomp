/* _ZN10CustomItem8ThrowOutEP6Player
 * CustomItem::ThrowOut(Player*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 25303
 * Address: 0x004bad4c  Size: 0x4c
 * Instruction mode: ARM
 * Gameplay area: meta
 * Component: unassigned
 * Attribution evidence: symbol scope:CustomItem
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 25303
 * Status: analysis listing
 */

004bad4c <_ZN10CustomItem8ThrowOutEP6Player>:
  4bad4c:	e5901004 	ldr	r1, [r0, #4]
  4bad50:	e305202b 	movw	r2, #20523	; 0x502b
  4bad54:	e3a03000 	mov	r3, #0	; 0x0
  4bad58:	e5c03010 	strb	r3, [r0, #16]
  4bad5c:	e1510002 	cmp	r1, r2
  4bad60:	da000005 	ble	4bad7c <_ZN10CustomItem8ThrowOutEP6Player+0x30>
  4bad64:	e59f2024 	ldr	r2, [pc, #36]	; 4bad90 <_ZN10CustomItem8ThrowOutEP6Player+0x44>
  4bad68:	e2411a05 	sub	r1, r1, #20480	; 0x5000
  4bad6c:	e241102c 	sub	r1, r1, #44	; 0x2c
  4bad70:	e79f0002 	ldr	r0, [pc, r2]
  4bad74:	e3a02001 	mov	r2, #1	; 0x1
  4bad78:	eafe963c 	b	460670 <_ZN18AchievementManager13recordClothesEibi>
  4bad7c:	e59f0010 	ldr	r0, [pc, #16]	; 4bad94 <_ZN10CustomItem8ThrowOutEP6Player+0x48>
  4bad80:	e2411a05 	sub	r1, r1, #20480	; 0x5000
  4bad84:	e3a02001 	mov	r2, #1	; 0x1
  4bad88:	e79f0000 	ldr	r0, [pc, r0]
  4bad8c:	eafe9637 	b	460670 <_ZN18AchievementManager13recordClothesEibi>
  4bad90:	009cbda4 	.word	0x009cbda4
  4bad94:	009cbd8c 	.word	0x009cbd8c
