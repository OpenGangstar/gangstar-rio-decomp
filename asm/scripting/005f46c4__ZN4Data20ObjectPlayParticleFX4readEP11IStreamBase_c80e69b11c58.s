/* _ZN4Data20ObjectPlayParticleFX4readEP11IStreamBase
 * Data::ObjectPlayParticleFX::read(IStreamBase*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 32452
 * Address: 0x005f46c4  Size: 0x100
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: ScriptCommand template argument:Data::ObjectPlayParticleFX
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 32452
 * Status: analysis listing
 */

005f46c4 <_ZN4Data20ObjectPlayParticleFX4readEP11IStreamBase>:
  5f46c4:	e92d40f0 	push	{r4, r5, r6, r7, lr}
  5f46c8:	e1a04001 	mov	r4, r1
  5f46cc:	e24dd00c 	sub	sp, sp, #12	; 0xc
  5f46d0:	e2801004 	add	r1, r0, #4	; 0x4
  5f46d4:	e3a03000 	mov	r3, #0	; 0x0
  5f46d8:	e1a05000 	mov	r5, r0
  5f46dc:	e594c000 	ldr	ip, [r4]
  5f46e0:	e1a00004 	mov	r0, r4
  5f46e4:	e3a02004 	mov	r2, #4	; 0x4
  5f46e8:	e1a0e00f 	mov	lr, pc
  5f46ec:	e59cf014 	ldr	pc, [ip, #20]
  5f46f0:	e3a03001 	mov	r3, #1	; 0x1
  5f46f4:	e3530000 	cmp	r3, #0	; 0x0
  5f46f8:	e58d3000 	str	r3, [sp]
  5f46fc:	1a00000f 	bne	5f4740 <_ZN4Data20ObjectPlayParticleFX4readEP11IStreamBase+0x7c>
  5f4700:	e2853005 	add	r3, r5, #5	; 0x5
  5f4704:	e2852006 	add	r2, r5, #6	; 0x6
  5f4708:	e5d20001 	ldrb	r0, [r2, #1]
  5f470c:	e1530002 	cmp	r3, r2
  5f4710:	e5531001 	ldrb	r1, [r3, #-1]
  5f4714:	e0201001 	eor	r1, r0, r1
  5f4718:	e5431001 	strb	r1, [r3, #-1]
  5f471c:	e5d20001 	ldrb	r0, [r2, #1]
  5f4720:	e0211000 	eor	r1, r1, r0
  5f4724:	e5c21001 	strb	r1, [r2, #1]
  5f4728:	e5530001 	ldrb	r0, [r3, #-1]
  5f472c:	e2422001 	sub	r2, r2, #1	; 0x1
  5f4730:	e0211000 	eor	r1, r1, r0
  5f4734:	e5431001 	strb	r1, [r3, #-1]
  5f4738:	e2833001 	add	r3, r3, #1	; 0x1
  5f473c:	3afffff1 	bcc	5f4708 <_ZN4Data20ObjectPlayParticleFX4readEP11IStreamBase+0x44>
  5f4740:	e2857008 	add	r7, r5, #8	; 0x8
  5f4744:	e594c000 	ldr	ip, [r4]
  5f4748:	e3a02004 	mov	r2, #4	; 0x4
  5f474c:	e3a03000 	mov	r3, #0	; 0x0
  5f4750:	e1a00004 	mov	r0, r4
  5f4754:	e1a01007 	mov	r1, r7
  5f4758:	e1a0e00f 	mov	lr, pc
  5f475c:	e59cf014 	ldr	pc, [ip, #20]
  5f4760:	e28d6004 	add	r6, sp, #4	; 0x4
  5f4764:	e1a00007 	mov	r0, r7
  5f4768:	e285500c 	add	r5, r5, #12	; 0xc
  5f476c:	ebfd4e15 	bl	547fc8 <_ZN6Endian22SwapFromLittleToSystemIiEEvPT_>
  5f4770:	e3a02004 	mov	r2, #4	; 0x4
  5f4774:	e3a03000 	mov	r3, #0	; 0x0
  5f4778:	e594c000 	ldr	ip, [r4]
  5f477c:	e1a00004 	mov	r0, r4
  5f4780:	e1a01006 	mov	r1, r6
  5f4784:	e1a0e00f 	mov	lr, pc
  5f4788:	e59cf014 	ldr	pc, [ip, #20]
  5f478c:	e1a00006 	mov	r0, r6
  5f4790:	eb008682 	bl	6161a0 <_ZN6Endian22SwapFromLittleToSystemIjEEvPT_>
  5f4794:	e59d1004 	ldr	r1, [sp, #4]
  5f4798:	e1a00005 	mov	r0, r5
  5f479c:	ebfd5061 	bl	548928 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE6resizeEj>
  5f47a0:	e1a00005 	mov	r0, r5
  5f47a4:	eb008dce 	bl	617ee4 <_ZN13ScriptCommandIN4Data11ActorAttackEE8readDataEP11IStreamBase+0x334>
  5f47a8:	e59d2004 	ldr	r2, [sp, #4]
  5f47ac:	e3a03000 	mov	r3, #0	; 0x0
  5f47b0:	e1a01000 	mov	r1, r0
  5f47b4:	e1a00004 	mov	r0, r4
  5f47b8:	ebf66b18 	bl	38f420 <_ZN12StreamReader12readStringExEP11IStreamBasePcy>
  5f47bc:	e28dd00c 	add	sp, sp, #12	; 0xc
  5f47c0:	e8bd80f0 	pop	{r4, r5, r6, r7, pc}
