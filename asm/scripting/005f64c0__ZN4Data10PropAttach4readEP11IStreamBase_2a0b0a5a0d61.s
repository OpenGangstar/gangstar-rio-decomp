/* _ZN4Data10PropAttach4readEP11IStreamBase
 * Data::PropAttach::read(IStreamBase*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 26218
 * Address: 0x005f64c0  Size: 0x100
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: ScriptCommand template argument:Data::PropAttach
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 26218
 * Status: analysis listing
 */

005f64c0 <_ZN4Data10PropAttach4readEP11IStreamBase>:
  5f64c0:	e92d40f0 	push	{r4, r5, r6, r7, lr}
  5f64c4:	e1a04001 	mov	r4, r1
  5f64c8:	e24dd00c 	sub	sp, sp, #12	; 0xc
  5f64cc:	e2801004 	add	r1, r0, #4	; 0x4
  5f64d0:	e3a03000 	mov	r3, #0	; 0x0
  5f64d4:	e1a05000 	mov	r5, r0
  5f64d8:	e594c000 	ldr	ip, [r4]
  5f64dc:	e1a00004 	mov	r0, r4
  5f64e0:	e3a02004 	mov	r2, #4	; 0x4
  5f64e4:	e1a0e00f 	mov	lr, pc
  5f64e8:	e59cf014 	ldr	pc, [ip, #20]
  5f64ec:	e3a03001 	mov	r3, #1	; 0x1
  5f64f0:	e3530000 	cmp	r3, #0	; 0x0
  5f64f4:	e58d3000 	str	r3, [sp]
  5f64f8:	1a00000f 	bne	5f653c <_ZN4Data10PropAttach4readEP11IStreamBase+0x7c>
  5f64fc:	e2853005 	add	r3, r5, #5	; 0x5
  5f6500:	e2852006 	add	r2, r5, #6	; 0x6
  5f6504:	e5d20001 	ldrb	r0, [r2, #1]
  5f6508:	e1530002 	cmp	r3, r2
  5f650c:	e5531001 	ldrb	r1, [r3, #-1]
  5f6510:	e0201001 	eor	r1, r0, r1
  5f6514:	e5431001 	strb	r1, [r3, #-1]
  5f6518:	e5d20001 	ldrb	r0, [r2, #1]
  5f651c:	e0211000 	eor	r1, r1, r0
  5f6520:	e5c21001 	strb	r1, [r2, #1]
  5f6524:	e5530001 	ldrb	r0, [r3, #-1]
  5f6528:	e2422001 	sub	r2, r2, #1	; 0x1
  5f652c:	e0211000 	eor	r1, r1, r0
  5f6530:	e5431001 	strb	r1, [r3, #-1]
  5f6534:	e2833001 	add	r3, r3, #1	; 0x1
  5f6538:	3afffff1 	bcc	5f6504 <_ZN4Data10PropAttach4readEP11IStreamBase+0x44>
  5f653c:	e2857008 	add	r7, r5, #8	; 0x8
  5f6540:	e594c000 	ldr	ip, [r4]
  5f6544:	e3a02004 	mov	r2, #4	; 0x4
  5f6548:	e3a03000 	mov	r3, #0	; 0x0
  5f654c:	e1a00004 	mov	r0, r4
  5f6550:	e1a01007 	mov	r1, r7
  5f6554:	e1a0e00f 	mov	lr, pc
  5f6558:	e59cf014 	ldr	pc, [ip, #20]
  5f655c:	e28d6004 	add	r6, sp, #4	; 0x4
  5f6560:	e1a00007 	mov	r0, r7
  5f6564:	e285500c 	add	r5, r5, #12	; 0xc
  5f6568:	ebfd4696 	bl	547fc8 <_ZN6Endian22SwapFromLittleToSystemIiEEvPT_>
  5f656c:	e3a02004 	mov	r2, #4	; 0x4
  5f6570:	e3a03000 	mov	r3, #0	; 0x0
  5f6574:	e594c000 	ldr	ip, [r4]
  5f6578:	e1a00004 	mov	r0, r4
  5f657c:	e1a01006 	mov	r1, r6
  5f6580:	e1a0e00f 	mov	lr, pc
  5f6584:	e59cf014 	ldr	pc, [ip, #20]
  5f6588:	e1a00006 	mov	r0, r6
  5f658c:	eb007f03 	bl	6161a0 <_ZN6Endian22SwapFromLittleToSystemIjEEvPT_>
  5f6590:	e59d1004 	ldr	r1, [sp, #4]
  5f6594:	e1a00005 	mov	r0, r5
  5f6598:	ebfd48e2 	bl	548928 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE6resizeEj>
  5f659c:	e1a00005 	mov	r0, r5
  5f65a0:	eb00864f 	bl	617ee4 <_ZN13ScriptCommandIN4Data11ActorAttackEE8readDataEP11IStreamBase+0x334>
  5f65a4:	e59d2004 	ldr	r2, [sp, #4]
  5f65a8:	e3a03000 	mov	r3, #0	; 0x0
  5f65ac:	e1a01000 	mov	r1, r0
  5f65b0:	e1a00004 	mov	r0, r4
  5f65b4:	ebf66399 	bl	38f420 <_ZN12StreamReader12readStringExEP11IStreamBasePcy>
  5f65b8:	e28dd00c 	add	sp, sp, #12	; 0xc
  5f65bc:	e8bd80f0 	pop	{r4, r5, r6, r7, pc}
