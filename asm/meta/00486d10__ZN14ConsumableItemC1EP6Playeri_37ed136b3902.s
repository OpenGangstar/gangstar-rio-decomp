/* _ZN14ConsumableItemC1EP6Playeri
 * ConsumableItem::ConsumableItem(Player*, int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 8072
 * Address: 0x00486d10  Size: 0x44
 * Instruction mode: ARM
 * Gameplay area: meta
 * Component: unassigned
 * Attribution evidence: symbol scope:ConsumableItem
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 8072
 * Status: analysis listing
 */

00486d10 <_ZN14ConsumableItemC1EP6Playeri>:
  486d10:	e59f3034 	ldr	r3, [pc, #52]	; 486d4c <_ZN14ConsumableItemC1EP6Playeri+0x3c>
  486d14:	e59fc034 	ldr	ip, [pc, #52]	; 486d50 <_ZN14ConsumableItemC1EP6Playeri+0x40>
  486d18:	e08f3003 	add	r3, pc, r3
  486d1c:	e92d4010 	push	{r4, lr}
  486d20:	e793c00c 	ldr	ip, [r3, ip]
  486d24:	e1a04000 	mov	r4, r0
  486d28:	e580100c 	str	r1, [r0, #12]
  486d2c:	e5802014 	str	r2, [r0, #20]
  486d30:	e3a01000 	mov	r1, #0	; 0x0
  486d34:	e28cc008 	add	ip, ip, #8	; 0x8
  486d38:	e5801010 	str	r1, [r0, #16]
  486d3c:	e580c000 	str	ip, [r0]
  486d40:	eb00003c 	bl	486e38 <_ZN14ConsumableItem6encodeEv>
  486d44:	e1a00004 	mov	r0, r4
  486d48:	e8bd8010 	pop	{r4, pc}
  486d4c:	009fe78c 	.word	0x009fe78c
  486d50:	00001630 	.word	0x00001630
