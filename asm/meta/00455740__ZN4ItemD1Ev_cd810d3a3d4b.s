/* _ZN4ItemD1Ev
 * Item::~Item()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 10429
 * Address: 0x00455740  Size: 0x74
 * Instruction mode: ARM
 * Gameplay area: meta
 * Component: unassigned
 * Attribution evidence: symbol scope:Item
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 10429
 * Status: analysis listing
 */

00455740 <_ZN4ItemD1Ev>:
  455740:	e92d4030 	push	{r4, r5, lr}
  455744:	e59f505c 	ldr	r5, [pc, #92]	; 4557a8 <_ZN4ItemD1Ev+0x68>
  455748:	e59f305c 	ldr	r3, [pc, #92]	; 4557ac <_ZN4ItemD1Ev+0x6c>
  45574c:	e1a04000 	mov	r4, r0
  455750:	e08f5005 	add	r5, pc, r5
  455754:	e59000a0 	ldr	r0, [r0, #160]
  455758:	e24dd00c 	sub	sp, sp, #12	; 0xc
  45575c:	e7953003 	ldr	r3, [r5, r3]
  455760:	e28d1004 	add	r1, sp, #4	; 0x4
  455764:	e240000c 	sub	r0, r0, #12	; 0xc
  455768:	e2832f45 	add	r2, r3, #276	; 0x114
  45576c:	e2833008 	add	r3, r3, #8	; 0x8
  455770:	e5842004 	str	r2, [r4, #4]
  455774:	e5843000 	str	r3, [r4]
  455778:	ebfebe38 	bl	405060 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE4_Rep10_M_disposeERKS2_>
  45577c:	e59f302c 	ldr	r3, [pc, #44]	; 4557b0 <_ZN4ItemD1Ev+0x70>
  455780:	e1a00004 	mov	r0, r4
  455784:	e7953003 	ldr	r3, [r5, r3]
  455788:	e2832f45 	add	r2, r3, #276	; 0x114
  45578c:	e2833008 	add	r3, r3, #8	; 0x8
  455790:	e5842004 	str	r2, [r4, #4]
  455794:	e5843000 	str	r3, [r4]
  455798:	ebfdd471 	bl	3ca964 <_ZN11LevelObjectD2Ev>
  45579c:	e1a00004 	mov	r0, r4
  4557a0:	e28dd00c 	add	sp, sp, #12	; 0xc
  4557a4:	e8bd8030 	pop	{r4, r5, pc}
  4557a8:	00a2fd54 	.word	0x00a2fd54
  4557ac:	0000443c 	.word	0x0000443c
  4557b0:	00000824 	.word	0x00000824
