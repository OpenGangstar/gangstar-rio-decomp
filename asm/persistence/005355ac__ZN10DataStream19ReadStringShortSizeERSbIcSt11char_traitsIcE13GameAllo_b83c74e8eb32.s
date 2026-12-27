/* _ZN10DataStream19ReadStringShortSizeERSbIcSt11char_traitsIcE13GameAllocatorIcEE
 * DataStream::ReadStringShortSize(std::basic_string<char, std::char_traits<char>, GameAllocator<char> >&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 26871
 * Address: 0x005355ac  Size: 0xa8
 * Instruction mode: ARM
 * Gameplay area: persistence
 * Component: unassigned
 * Attribution evidence: symbol scope:DataStream
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 26871
 * Status: analysis listing
 */

005355ac <_ZN10DataStream19ReadStringShortSizeERSbIcSt11char_traitsIcE13GameAllocatorIcEE>:
  5355ac:	e92d41f0 	push	{r4, r5, r6, r7, r8, lr}
  5355b0:	e1a04001 	mov	r4, r1
  5355b4:	e1a06000 	mov	r6, r0
  5355b8:	ebffff77 	bl	53539c <_ZN10DataStream17ReadUnsignedShortEv>
  5355bc:	e1a05000 	mov	r5, r0
  5355c0:	e1a00004 	mov	r0, r4
  5355c4:	e1a01005 	mov	r1, r5
  5355c8:	eb004cd6 	bl	548928 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE6resizeEj>
  5355cc:	e5941000 	ldr	r1, [r4]
  5355d0:	e5960000 	ldr	r0, [r6]
  5355d4:	e241300c 	sub	r3, r1, #12	; 0xc
  5355d8:	e5932008 	ldr	r2, [r3, #8]
  5355dc:	e590700c 	ldr	r7, [r0, #12]
  5355e0:	e3520000 	cmp	r2, #0	; 0x0
  5355e4:	ba00000f 	blt	535628 <_ZN10DataStream19ReadStringShortSizeERSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x7c>
  5355e8:	e59f0060 	ldr	r0, [pc, #96]	; 535650 <_ZN10DataStream19ReadStringShortSizeERSbIcSt11char_traitsIcE13GameAllocatorIcEE+0xa4>
  5355ec:	e79f0000 	ldr	r0, [pc, r0]
  5355f0:	e1530000 	cmp	r3, r0
  5355f4:	0a00000b 	beq	535628 <_ZN10DataStream19ReadStringShortSizeERSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x7c>
  5355f8:	e3520000 	cmp	r2, #0	; 0x0
  5355fc:	0a000006 	beq	53561c <_ZN10DataStream19ReadStringShortSizeERSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x70>
  535600:	e3a01000 	mov	r1, #0	; 0x0
  535604:	e1a00004 	mov	r0, r4
  535608:	e1a03001 	mov	r3, r1
  53560c:	e1a02001 	mov	r2, r1
  535610:	ebfc7a5a 	bl	453f80 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE9_M_mutateEjjj>
  535614:	e5943000 	ldr	r3, [r4]
  535618:	e243300c 	sub	r3, r3, #12	; 0xc
  53561c:	e3e02000 	mvn	r2, #0	; 0x0
  535620:	e5832008 	str	r2, [r3, #8]
  535624:	e5941000 	ldr	r1, [r4]
  535628:	e1a02005 	mov	r2, r5
  53562c:	e1a00006 	mov	r0, r6
  535630:	e12fff37 	blx	r7
  535634:	e1a04000 	mov	r4, r0
  535638:	e1a00006 	mov	r0, r6
  53563c:	ebffff4b 	bl	535370 <_ZN10DataStream8ReadByteEv>
  535640:	e1550004 	cmp	r5, r4
  535644:	13a00000 	movne	r0, #0	; 0x0
  535648:	03a00001 	moveq	r0, #1	; 0x1
  53564c:	e8bd81f0 	pop	{r4, r5, r6, r7, r8, pc}
  535650:	00954070 	.word	0x00954070
