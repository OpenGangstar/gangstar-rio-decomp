/* _ZN10CustomItem3BuyEP6Playerb
 * CustomItem::Buy(Player*, bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 21536
 * Address: 0x004bad08  Size: 0x44
 * Instruction mode: ARM
 * Gameplay area: meta
 * Component: unassigned
 * Attribution evidence: symbol scope:CustomItem
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 21536
 * Status: analysis listing
 */

004bad08 <_ZN10CustomItem3BuyEP6Playerb>:
  4bad08:	e92d4010 	push	{r4, lr}
  4bad0c:	e5901004 	ldr	r1, [r0, #4]
  4bad10:	e305302b 	movw	r3, #20523	; 0x502b
  4bad14:	e1a04000 	mov	r4, r0
  4bad18:	e59f0028 	ldr	r0, [pc, #40]	; 4bad48 <_ZN10CustomItem3BuyEP6Playerb+0x40>
  4bad1c:	e1510003 	cmp	r1, r3
  4bad20:	e2411a05 	sub	r1, r1, #20480	; 0x5000
  4bad24:	d3a03000 	movle	r3, #0	; 0x0
  4bad28:	c3a03001 	movgt	r3, #1	; 0x1
  4bad2c:	c241102c 	subgt	r1, r1, #44	; 0x2c
  4bad30:	e3a02000 	mov	r2, #0	; 0x0
  4bad34:	e79f0000 	ldr	r0, [pc, r0]
  4bad38:	ebfe964c 	bl	460670 <_ZN18AchievementManager13recordClothesEibi>
  4bad3c:	e3a00001 	mov	r0, #1	; 0x1
  4bad40:	e5c40010 	strb	r0, [r4, #16]
  4bad44:	e8bd8010 	pop	{r4, pc}
  4bad48:	009cbde0 	.word	0x009cbde0
