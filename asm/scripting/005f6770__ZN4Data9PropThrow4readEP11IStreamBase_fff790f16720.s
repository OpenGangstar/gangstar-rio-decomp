/* _ZN4Data9PropThrow4readEP11IStreamBase
 * Data::PropThrow::read(IStreamBase*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 30080
 * Address: 0x005f6770  Size: 0xd8
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: ScriptCommand template argument:Data::PropThrow
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 30080
 * Status: analysis listing
 */

005f6770 <_ZN4Data9PropThrow4readEP11IStreamBase>:
  5f6770:	e92d4070 	push	{r4, r5, r6, lr}
  5f6774:	e1a04001 	mov	r4, r1
  5f6778:	e24dd008 	sub	sp, sp, #8	; 0x8
  5f677c:	e2801004 	add	r1, r0, #4	; 0x4
  5f6780:	e3a03000 	mov	r3, #0	; 0x0
  5f6784:	e1a05000 	mov	r5, r0
  5f6788:	e594c000 	ldr	ip, [r4]
  5f678c:	e1a00004 	mov	r0, r4
  5f6790:	e3a02004 	mov	r2, #4	; 0x4
  5f6794:	e1a0e00f 	mov	lr, pc
  5f6798:	e59cf014 	ldr	pc, [ip, #20]
  5f679c:	e3a03001 	mov	r3, #1	; 0x1
  5f67a0:	e3530000 	cmp	r3, #0	; 0x0
  5f67a4:	e58d3000 	str	r3, [sp]
  5f67a8:	1a00000f 	bne	5f67ec <_ZN4Data9PropThrow4readEP11IStreamBase+0x7c>
  5f67ac:	e2853005 	add	r3, r5, #5	; 0x5
  5f67b0:	e2852006 	add	r2, r5, #6	; 0x6
  5f67b4:	e5d20001 	ldrb	r0, [r2, #1]
  5f67b8:	e1530002 	cmp	r3, r2
  5f67bc:	e5531001 	ldrb	r1, [r3, #-1]
  5f67c0:	e0201001 	eor	r1, r0, r1
  5f67c4:	e5431001 	strb	r1, [r3, #-1]
  5f67c8:	e5d20001 	ldrb	r0, [r2, #1]
  5f67cc:	e0211000 	eor	r1, r1, r0
  5f67d0:	e5c21001 	strb	r1, [r2, #1]
  5f67d4:	e5530001 	ldrb	r0, [r3, #-1]
  5f67d8:	e2422001 	sub	r2, r2, #1	; 0x1
  5f67dc:	e0211000 	eor	r1, r1, r0
  5f67e0:	e5431001 	strb	r1, [r3, #-1]
  5f67e4:	e2833001 	add	r3, r3, #1	; 0x1
  5f67e8:	3afffff1 	bcc	5f67b4 <_ZN4Data9PropThrow4readEP11IStreamBase+0x44>
  5f67ec:	e28d6004 	add	r6, sp, #4	; 0x4
  5f67f0:	e3a02004 	mov	r2, #4	; 0x4
  5f67f4:	e3a03000 	mov	r3, #0	; 0x0
  5f67f8:	e594c000 	ldr	ip, [r4]
  5f67fc:	e1a00004 	mov	r0, r4
  5f6800:	e1a01006 	mov	r1, r6
  5f6804:	e1a0e00f 	mov	lr, pc
  5f6808:	e59cf014 	ldr	pc, [ip, #20]
  5f680c:	e2855008 	add	r5, r5, #8	; 0x8
  5f6810:	e1a00006 	mov	r0, r6
  5f6814:	eb007e61 	bl	6161a0 <_ZN6Endian22SwapFromLittleToSystemIjEEvPT_>
  5f6818:	e59d1004 	ldr	r1, [sp, #4]
  5f681c:	e1a00005 	mov	r0, r5
  5f6820:	ebfd4840 	bl	548928 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE6resizeEj>
  5f6824:	e1a00005 	mov	r0, r5
  5f6828:	eb0085ad 	bl	617ee4 <_ZN13ScriptCommandIN4Data11ActorAttackEE8readDataEP11IStreamBase+0x334>
  5f682c:	e59d2004 	ldr	r2, [sp, #4]
  5f6830:	e3a03000 	mov	r3, #0	; 0x0
  5f6834:	e1a01000 	mov	r1, r0
  5f6838:	e1a00004 	mov	r0, r4
  5f683c:	ebf662f7 	bl	38f420 <_ZN12StreamReader12readStringExEP11IStreamBasePcy>
  5f6840:	e28dd008 	add	sp, sp, #8	; 0x8
  5f6844:	e8bd8070 	pop	{r4, r5, r6, pc}
