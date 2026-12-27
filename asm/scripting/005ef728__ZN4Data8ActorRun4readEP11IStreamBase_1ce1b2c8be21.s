/* _ZN4Data8ActorRun4readEP11IStreamBase
 * Data::ActorRun::read(IStreamBase*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 30608
 * Address: 0x005ef728  Size: 0xd8
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: ScriptCommand template argument:Data::ActorRun
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 30608
 * Status: analysis listing
 */

005ef728 <_ZN4Data8ActorRun4readEP11IStreamBase>:
  5ef728:	e92d4070 	push	{r4, r5, r6, lr}
  5ef72c:	e1a04001 	mov	r4, r1
  5ef730:	e24dd008 	sub	sp, sp, #8	; 0x8
  5ef734:	e2801004 	add	r1, r0, #4	; 0x4
  5ef738:	e3a03000 	mov	r3, #0	; 0x0
  5ef73c:	e1a05000 	mov	r5, r0
  5ef740:	e594c000 	ldr	ip, [r4]
  5ef744:	e1a00004 	mov	r0, r4
  5ef748:	e3a02004 	mov	r2, #4	; 0x4
  5ef74c:	e1a0e00f 	mov	lr, pc
  5ef750:	e59cf014 	ldr	pc, [ip, #20]
  5ef754:	e3a03001 	mov	r3, #1	; 0x1
  5ef758:	e3530000 	cmp	r3, #0	; 0x0
  5ef75c:	e58d3000 	str	r3, [sp]
  5ef760:	1a00000f 	bne	5ef7a4 <_ZN4Data8ActorRun4readEP11IStreamBase+0x7c>
  5ef764:	e2853005 	add	r3, r5, #5	; 0x5
  5ef768:	e2852006 	add	r2, r5, #6	; 0x6
  5ef76c:	e5d20001 	ldrb	r0, [r2, #1]
  5ef770:	e1530002 	cmp	r3, r2
  5ef774:	e5531001 	ldrb	r1, [r3, #-1]
  5ef778:	e0201001 	eor	r1, r0, r1
  5ef77c:	e5431001 	strb	r1, [r3, #-1]
  5ef780:	e5d20001 	ldrb	r0, [r2, #1]
  5ef784:	e0211000 	eor	r1, r1, r0
  5ef788:	e5c21001 	strb	r1, [r2, #1]
  5ef78c:	e5530001 	ldrb	r0, [r3, #-1]
  5ef790:	e2422001 	sub	r2, r2, #1	; 0x1
  5ef794:	e0211000 	eor	r1, r1, r0
  5ef798:	e5431001 	strb	r1, [r3, #-1]
  5ef79c:	e2833001 	add	r3, r3, #1	; 0x1
  5ef7a0:	3afffff1 	bcc	5ef76c <_ZN4Data8ActorRun4readEP11IStreamBase+0x44>
  5ef7a4:	e28d6004 	add	r6, sp, #4	; 0x4
  5ef7a8:	e3a02004 	mov	r2, #4	; 0x4
  5ef7ac:	e3a03000 	mov	r3, #0	; 0x0
  5ef7b0:	e594c000 	ldr	ip, [r4]
  5ef7b4:	e1a00004 	mov	r0, r4
  5ef7b8:	e1a01006 	mov	r1, r6
  5ef7bc:	e1a0e00f 	mov	lr, pc
  5ef7c0:	e59cf014 	ldr	pc, [ip, #20]
  5ef7c4:	e2855008 	add	r5, r5, #8	; 0x8
  5ef7c8:	e1a00006 	mov	r0, r6
  5ef7cc:	eb009a73 	bl	6161a0 <_ZN6Endian22SwapFromLittleToSystemIjEEvPT_>
  5ef7d0:	e59d1004 	ldr	r1, [sp, #4]
  5ef7d4:	e1a00005 	mov	r0, r5
  5ef7d8:	ebfd6452 	bl	548928 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE6resizeEj>
  5ef7dc:	e1a00005 	mov	r0, r5
  5ef7e0:	eb00a1bf 	bl	617ee4 <_ZN13ScriptCommandIN4Data11ActorAttackEE8readDataEP11IStreamBase+0x334>
  5ef7e4:	e59d2004 	ldr	r2, [sp, #4]
  5ef7e8:	e3a03000 	mov	r3, #0	; 0x0
  5ef7ec:	e1a01000 	mov	r1, r0
  5ef7f0:	e1a00004 	mov	r0, r4
  5ef7f4:	ebf67f09 	bl	38f420 <_ZN12StreamReader12readStringExEP11IStreamBasePcy>
  5ef7f8:	e28dd008 	add	sp, sp, #8	; 0x8
  5ef7fc:	e8bd8070 	pop	{r4, r5, r6, pc}
