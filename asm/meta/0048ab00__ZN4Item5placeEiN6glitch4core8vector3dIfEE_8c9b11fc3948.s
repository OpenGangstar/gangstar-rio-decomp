/* _ZN4Item5placeEiN6glitch4core8vector3dIfEE
 * Item::place(int, glitch::core::vector3d<float>)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 4382
 * Address: 0x0048ab00  Size: 0x88
 * Instruction mode: ARM
 * Gameplay area: meta
 * Component: unassigned
 * Attribution evidence: symbol scope:Item
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 4382
 * Status: analysis listing
 */

0048ab00 <_ZN4Item5placeEiN6glitch4core8vector3dIfEE>:
  48ab00:	e3700001 	cmn	r0, #1	; 0x1
  48ab04:	e92d4030 	push	{r4, r5, lr}
  48ab08:	e1a05001 	mov	r5, r1
  48ab0c:	e24dd00c 	sub	sp, sp, #12	; 0xc
  48ab10:	0a000018 	beq	48ab78 <_ZN4Item5placeEiN6glitch4core8vector3dIfEE+0x78>
  48ab14:	e59f3064 	ldr	r3, [pc, #100]	; 48ab80 <_ZN4Item5placeEiN6glitch4core8vector3dIfEE+0x80>
  48ab18:	e1a01000 	mov	r1, r0
  48ab1c:	e79f4003 	ldr	r4, [pc, r3]
  48ab20:	e1a00004 	mov	r0, r4
  48ab24:	eb054a64 	bl	5dd4bc <_ZN17GameObjectManager28CreateGameObjectFromMetatypeEi>
  48ab28:	e1a01005 	mov	r1, r5
  48ab2c:	e58d0004 	str	r0, [sp, #4]
  48ab30:	e5903000 	ldr	r3, [r0]
  48ab34:	e1a0e00f 	mov	lr, pc
  48ab38:	e593f07c 	ldr	pc, [r3, #124]
  48ab3c:	e59d3004 	ldr	r3, [sp, #4]
  48ab40:	e3a02001 	mov	r2, #1	; 0x1
  48ab44:	e1a00004 	mov	r0, r4
  48ab48:	e28d4008 	add	r4, sp, #8	; 0x8
  48ab4c:	e5931008 	ldr	r1, [r3, #8]
  48ab50:	e1811002 	orr	r1, r1, r2
  48ab54:	e5831008 	str	r1, [r3, #8]
  48ab58:	e59d1004 	ldr	r1, [sp, #4]
  48ab5c:	eb054c3d 	bl	5ddc58 <_ZN17GameObjectManager3AddEP11LevelObjecti>
  48ab60:	e5340004 	ldr	r0, [r4, #-4]!
  48ab64:	eb00030c 	bl	48b79c <_ZN4Item6unlockEv>
  48ab68:	e59f3014 	ldr	r3, [pc, #20]	; 48ab84 <_ZN4Item5placeEiN6glitch4core8vector3dIfEE+0x84>
  48ab6c:	e1a01004 	mov	r1, r4
  48ab70:	e79f0003 	ldr	r0, [pc, r3]
  48ab74:	eb001971 	bl	491140 <_ZNSt6vectorIP4Item13GameAllocatorIS1_EE9push_backERKS1_>
  48ab78:	e28dd00c 	add	sp, sp, #12	; 0xc
  48ab7c:	e8bd8030 	pop	{r4, r5, pc}
  48ab80:	009fdf88 	.word	0x009fdf88
  48ab84:	009ff2a0 	.word	0x009ff2a0
