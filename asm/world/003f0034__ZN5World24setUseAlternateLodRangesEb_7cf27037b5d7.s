/* _ZN5World24setUseAlternateLodRangesEb
 * World::setUseAlternateLodRanges(bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 33198
 * Address: 0x003f0034  Size: 0x94
 * Instruction mode: ARM
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:World; source candidate from embedded path
 * Source file candidate: World.cpp
 * Section: .text
 * Alias symbol indices: 33198
 * Status: analysis listing
 */

003f0034 <_ZN5World24setUseAlternateLodRangesEb>:
  3f0034:	e92d41f0 	push	{r4, r5, r6, r7, r8, lr}
  3f0038:	e59f5078 	ldr	r5, [pc, #120]	; 3f00b8 <_ZN5World24setUseAlternateLodRangesEb+0x84>
  3f003c:	e59f7078 	ldr	r7, [pc, #120]	; 3f00bc <_ZN5World24setUseAlternateLodRangesEb+0x88>
  3f0040:	e1a06000 	mov	r6, r0
  3f0044:	e08f5005 	add	r5, pc, r5
  3f0048:	e5c01014 	strb	r1, [r0, #20]
  3f004c:	e7953007 	ldr	r3, [r5, r7]
  3f0050:	e5933000 	ldr	r3, [r3]
  3f0054:	e3530000 	cmp	r3, #0	; 0x0
  3f0058:	08bd81f0 	popeq	{r4, r5, r6, r7, r8, pc}
  3f005c:	e59f205c 	ldr	r2, [pc, #92]	; 3f00c0 <_ZN5World24setUseAlternateLodRangesEb+0x8c>
  3f0060:	e08f2002 	add	r2, pc, r2
  3f0064:	e5d22000 	ldrb	r2, [r2]
  3f0068:	e1510002 	cmp	r1, r2
  3f006c:	1593406c 	ldrne	r4, [r3, #108]
  3f0070:	1a000007 	bne	3f0094 <_ZN5World24setUseAlternateLodRangesEb+0x60>
  3f0074:	ea00000b 	b	3f00a8 <_ZN5World24setUseAlternateLodRangesEb+0x74>
  3f0078:	e5941014 	ldr	r1, [r4, #20]
  3f007c:	eb000011 	bl	3f00c8 <_ZN5World14ApplySelectorsEP11MyLodRanges>
  3f0080:	e1a00004 	mov	r0, r4
  3f0084:	eb213c75 	bl	c3f260 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x7124>
  3f0088:	e7953007 	ldr	r3, [r5, r7]
  3f008c:	e5933000 	ldr	r3, [r3]
  3f0090:	e1a04000 	mov	r4, r0
  3f0094:	e2833064 	add	r3, r3, #100	; 0x64
  3f0098:	e1a00006 	mov	r0, r6
  3f009c:	e1530004 	cmp	r3, r4
  3f00a0:	1afffff4 	bne	3f0078 <_ZN5World24setUseAlternateLodRangesEb+0x44>
  3f00a4:	e5d62014 	ldrb	r2, [r6, #20]
  3f00a8:	e59f3014 	ldr	r3, [pc, #20]	; 3f00c4 <_ZN5World24setUseAlternateLodRangesEb+0x90>
  3f00ac:	e08f3003 	add	r3, pc, r3
  3f00b0:	e5c32000 	strb	r2, [r3]
  3f00b4:	e8bd81f0 	pop	{r4, r5, r6, r7, r8, pc}
  3f00b8:	00a95460 	.word	0x00a95460
  3f00bc:	00000b2c 	.word	0x00000b2c
  3f00c0:	00a9a314 	.word	0x00a9a314
  3f00c4:	00a9a2c8 	.word	0x00a9a2c8
