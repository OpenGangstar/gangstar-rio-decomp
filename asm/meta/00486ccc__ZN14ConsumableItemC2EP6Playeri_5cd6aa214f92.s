/* _ZN14ConsumableItemC2EP6Playeri
 * ConsumableItem::ConsumableItem(Player*, int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 4237
 * Address: 0x00486ccc  Size: 0x44
 * Instruction mode: ARM
 * Gameplay area: meta
 * Component: unassigned
 * Attribution evidence: symbol scope:ConsumableItem
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 4237
 * Status: analysis listing
 */

00486ccc <_ZN14ConsumableItemC2EP6Playeri>:
  486ccc:	e59f3034 	ldr	r3, [pc, #52]	; 486d08 <_ZN14ConsumableItemC2EP6Playeri+0x3c>
  486cd0:	e59fc034 	ldr	ip, [pc, #52]	; 486d0c <_ZN14ConsumableItemC2EP6Playeri+0x40>
  486cd4:	e08f3003 	add	r3, pc, r3
  486cd8:	e92d4010 	push	{r4, lr}
  486cdc:	e793c00c 	ldr	ip, [r3, ip]
  486ce0:	e1a04000 	mov	r4, r0
  486ce4:	e580100c 	str	r1, [r0, #12]
  486ce8:	e5802014 	str	r2, [r0, #20]
  486cec:	e3a01000 	mov	r1, #0	; 0x0
  486cf0:	e28cc008 	add	ip, ip, #8	; 0x8
  486cf4:	e5801010 	str	r1, [r0, #16]
  486cf8:	e580c000 	str	ip, [r0]
  486cfc:	eb00004d 	bl	486e38 <_ZN14ConsumableItem6encodeEv>
  486d00:	e1a00004 	mov	r0, r4
  486d04:	e8bd8010 	pop	{r4, pc}
  486d08:	009fe7d0 	.word	0x009fe7d0
  486d0c:	00001630 	.word	0x00001630
