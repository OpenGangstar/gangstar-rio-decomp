/* _ZN15CineMeshMappingC1ERKS_
 * CineMeshMapping::CineMeshMapping(CineMeshMapping const&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 21033
 * Address: 0x00553094  Size: 0x74
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:CineMeshMapping
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 21033
 * Status: analysis listing
 */

00553094 <_ZN15CineMeshMappingC1ERKS_>:
  553094:	e92d4070 	push	{r4, r5, r6, lr}
  553098:	e5913000 	ldr	r3, [r1]
  55309c:	e1a05001 	mov	r5, r1
  5530a0:	e1a04000 	mov	r4, r0
  5530a4:	e3530000 	cmp	r3, #0	; 0x0
  5530a8:	e5803000 	str	r3, [r0]
  5530ac:	0a000005 	beq	5530c8 <_ZN15CineMeshMappingC1ERKS_+0x34>
  5530b0:	e5932000 	ldr	r2, [r3]
  5530b4:	e3a01001 	mov	r1, #1	; 0x1
  5530b8:	e512000c 	ldr	r0, [r2, #-12]
  5530bc:	e2800004 	add	r0, r0, #4	; 0x4
  5530c0:	e0830000 	add	r0, r3, r0
  5530c4:	ebf8cedd 	bl	386c40 <__aeabi_uwrite8+0x610>
  5530c8:	e5953004 	ldr	r3, [r5, #4]
  5530cc:	e1a00004 	mov	r0, r4
  5530d0:	e5843004 	str	r3, [r4, #4]
  5530d4:	e5953008 	ldr	r3, [r5, #8]
  5530d8:	e5843008 	str	r3, [r4, #8]
  5530dc:	e595300c 	ldr	r3, [r5, #12]
  5530e0:	e584300c 	str	r3, [r4, #12]
  5530e4:	e5953010 	ldr	r3, [r5, #16]
  5530e8:	e5843010 	str	r3, [r4, #16]
  5530ec:	e5953014 	ldr	r3, [r5, #20]
  5530f0:	e5843014 	str	r3, [r4, #20]
  5530f4:	e5d53018 	ldrb	r3, [r5, #24]
  5530f8:	e5c43018 	strb	r3, [r4, #24]
  5530fc:	e5d53019 	ldrb	r3, [r5, #25]
  553100:	e5c43019 	strb	r3, [r4, #25]
  553104:	e8bd8070 	pop	{r4, r5, r6, pc}
