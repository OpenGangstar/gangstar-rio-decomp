/* _ZN8ShopItem13getCostStringEv
 * ShopItem::getCostString()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 31068
 * Address: 0x004b9df8  Size: 0x54
 * Instruction mode: ARM
 * Gameplay area: meta
 * Component: unassigned
 * Attribution evidence: symbol scope:ShopItem
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 31068
 * Status: analysis listing
 */

004b9df8 <_ZN8ShopItem13getCostStringEv>:
  4b9df8:	e92d4010 	push	{r4, lr}
  4b9dfc:	e1a04000 	mov	r4, r0
  4b9e00:	e59f0040 	ldr	r0, [pc, #64]	; 4b9e48 <_ZN8ShopItem13getCostStringEv+0x50>
  4b9e04:	e307cae8 	movw	ip, #31464	; 0x7ae8
  4b9e08:	e340c001 	movt	ip, #1	; 0x1
  4b9e0c:	e24dd008 	sub	sp, sp, #8	; 0x8
  4b9e10:	e79f0000 	ldr	r0, [pc, r0]
  4b9e14:	e3a03001 	mov	r3, #1	; 0x1
  4b9e18:	e5911008 	ldr	r1, [r1, #8]
  4b9e1c:	e3a02000 	mov	r2, #0	; 0x0
  4b9e20:	e5900000 	ldr	r0, [r0]
  4b9e24:	e790000c 	ldr	r0, [r0, ip]
  4b9e28:	eb01aa75 	bl	524804 <_ZNK13StringManager12formatAmountEibb>
  4b9e2c:	e28d2004 	add	r2, sp, #4	; 0x4
  4b9e30:	e1a01000 	mov	r1, r0
  4b9e34:	e1a00004 	mov	r0, r4
  4b9e38:	ebfcec82 	bl	3f5048 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEEC1EPKcRKS2_>
  4b9e3c:	e1a00004 	mov	r0, r4
  4b9e40:	e28dd008 	add	sp, sp, #8	; 0x8
  4b9e44:	e8bd8010 	pop	{r4, pc}
  4b9e48:	009cfe74 	.word	0x009cfe74
