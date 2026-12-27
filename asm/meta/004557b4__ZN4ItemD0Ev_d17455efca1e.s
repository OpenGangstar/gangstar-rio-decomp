/* _ZN4ItemD0Ev
 * Item::~Item()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 3070
 * Address: 0x004557b4  Size: 0x7c
 * Instruction mode: ARM
 * Gameplay area: meta
 * Component: unassigned
 * Attribution evidence: symbol scope:Item
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 3070
 * Status: analysis listing
 */

004557b4 <_ZN4ItemD0Ev>:
  4557b4:	e92d4030 	push	{r4, r5, lr}
  4557b8:	e59f5064 	ldr	r5, [pc, #100]	; 455824 <_ZN4ItemD0Ev+0x70>
  4557bc:	e59f3064 	ldr	r3, [pc, #100]	; 455828 <_ZN4ItemD0Ev+0x74>
  4557c0:	e1a04000 	mov	r4, r0
  4557c4:	e08f5005 	add	r5, pc, r5
  4557c8:	e59000a0 	ldr	r0, [r0, #160]
  4557cc:	e24dd00c 	sub	sp, sp, #12	; 0xc
  4557d0:	e7953003 	ldr	r3, [r5, r3]
  4557d4:	e28d1004 	add	r1, sp, #4	; 0x4
  4557d8:	e240000c 	sub	r0, r0, #12	; 0xc
  4557dc:	e2832f45 	add	r2, r3, #276	; 0x114
  4557e0:	e2833008 	add	r3, r3, #8	; 0x8
  4557e4:	e5842004 	str	r2, [r4, #4]
  4557e8:	e5843000 	str	r3, [r4]
  4557ec:	ebfebe1b 	bl	405060 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE4_Rep10_M_disposeERKS2_>
  4557f0:	e59f3034 	ldr	r3, [pc, #52]	; 45582c <_ZN4ItemD0Ev+0x78>
  4557f4:	e1a00004 	mov	r0, r4
  4557f8:	e7953003 	ldr	r3, [r5, r3]
  4557fc:	e2832f45 	add	r2, r3, #276	; 0x114
  455800:	e2833008 	add	r3, r3, #8	; 0x8
  455804:	e5842004 	str	r2, [r4, #4]
  455808:	e5843000 	str	r3, [r4]
  45580c:	ebfdd454 	bl	3ca964 <_ZN11LevelObjectD2Ev>
  455810:	e1a00004 	mov	r0, r4
  455814:	ebfcdb92 	bl	38c664 <_ZdlPv>
  455818:	e1a00004 	mov	r0, r4
  45581c:	e28dd00c 	add	sp, sp, #12	; 0xc
  455820:	e8bd8030 	pop	{r4, r5, pc}
  455824:	00a2fce0 	.word	0x00a2fce0
  455828:	0000443c 	.word	0x0000443c
  45582c:	00000824 	.word	0x00000824
