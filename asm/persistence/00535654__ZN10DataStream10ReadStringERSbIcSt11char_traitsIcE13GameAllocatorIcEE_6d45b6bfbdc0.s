/* _ZN10DataStream10ReadStringERSbIcSt11char_traitsIcE13GameAllocatorIcEE
 * DataStream::ReadString(std::basic_string<char, std::char_traits<char>, GameAllocator<char> >&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 8157
 * Address: 0x00535654  Size: 0x94
 * Instruction mode: ARM
 * Gameplay area: persistence
 * Component: unassigned
 * Attribution evidence: symbol scope:DataStream
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 8157
 * Status: analysis listing
 */

00535654 <_ZN10DataStream10ReadStringERSbIcSt11char_traitsIcE13GameAllocatorIcEE>:
  535654:	e92d41f0 	push	{r4, r5, r6, r7, r8, lr}
  535658:	e1a04001 	mov	r4, r1
  53565c:	e1a06000 	mov	r6, r0
  535660:	ebffff60 	bl	5353e8 <_ZN10DataStream7ReadIntEv>
  535664:	e2505000 	subs	r5, r0, #0	; 0x0
  535668:	08bd81f0 	popeq	{r4, r5, r6, r7, r8, pc}
  53566c:	e1a00004 	mov	r0, r4
  535670:	e1a01005 	mov	r1, r5
  535674:	eb004cab 	bl	548928 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE6resizeEj>
  535678:	e5941000 	ldr	r1, [r4]
  53567c:	e5960000 	ldr	r0, [r6]
  535680:	e241300c 	sub	r3, r1, #12	; 0xc
  535684:	e5932008 	ldr	r2, [r3, #8]
  535688:	e590700c 	ldr	r7, [r0, #12]
  53568c:	e3520000 	cmp	r2, #0	; 0x0
  535690:	ba00000f 	blt	5356d4 <_ZN10DataStream10ReadStringERSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x80>
  535694:	e59f0048 	ldr	r0, [pc, #72]	; 5356e4 <_ZN10DataStream10ReadStringERSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x90>
  535698:	e79f0000 	ldr	r0, [pc, r0]
  53569c:	e1530000 	cmp	r3, r0
  5356a0:	0a00000b 	beq	5356d4 <_ZN10DataStream10ReadStringERSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x80>
  5356a4:	e3520000 	cmp	r2, #0	; 0x0
  5356a8:	0a000006 	beq	5356c8 <_ZN10DataStream10ReadStringERSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x74>
  5356ac:	e3a01000 	mov	r1, #0	; 0x0
  5356b0:	e1a00004 	mov	r0, r4
  5356b4:	e1a03001 	mov	r3, r1
  5356b8:	e1a02001 	mov	r2, r1
  5356bc:	ebfc7a2f 	bl	453f80 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE9_M_mutateEjjj>
  5356c0:	e5943000 	ldr	r3, [r4]
  5356c4:	e243300c 	sub	r3, r3, #12	; 0xc
  5356c8:	e3e02000 	mvn	r2, #0	; 0x0
  5356cc:	e5832008 	str	r2, [r3, #8]
  5356d0:	e5941000 	ldr	r1, [r4]
  5356d4:	e1a00006 	mov	r0, r6
  5356d8:	e1a02005 	mov	r2, r5
  5356dc:	e12fff37 	blx	r7
  5356e0:	e8bd81f0 	pop	{r4, r5, r6, r7, r8, pc}
  5356e4:	00953fc4 	.word	0x00953fc4
