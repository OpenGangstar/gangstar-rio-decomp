/* _ZN4Data34ObjectPlayProjectileExplosionSound4readEP11IStreamBase
 * Data::ObjectPlayProjectileExplosionSound::read(IStreamBase*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 15953
 * Address: 0x005f47c4  Size: 0xd8
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: ScriptCommand template argument:Data::ObjectPlayProjectileExplosionSound
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 15953
 * Status: analysis listing
 */

005f47c4 <_ZN4Data34ObjectPlayProjectileExplosionSound4readEP11IStreamBase>:
  5f47c4:	e92d4070 	push	{r4, r5, r6, lr}
  5f47c8:	e1a04001 	mov	r4, r1
  5f47cc:	e24dd008 	sub	sp, sp, #8	; 0x8
  5f47d0:	e2801004 	add	r1, r0, #4	; 0x4
  5f47d4:	e3a03000 	mov	r3, #0	; 0x0
  5f47d8:	e1a05000 	mov	r5, r0
  5f47dc:	e594c000 	ldr	ip, [r4]
  5f47e0:	e1a00004 	mov	r0, r4
  5f47e4:	e3a02004 	mov	r2, #4	; 0x4
  5f47e8:	e1a0e00f 	mov	lr, pc
  5f47ec:	e59cf014 	ldr	pc, [ip, #20]
  5f47f0:	e3a03001 	mov	r3, #1	; 0x1
  5f47f4:	e3530000 	cmp	r3, #0	; 0x0
  5f47f8:	e58d3000 	str	r3, [sp]
  5f47fc:	1a00000f 	bne	5f4840 <_ZN4Data34ObjectPlayProjectileExplosionSound4readEP11IStreamBase+0x7c>
  5f4800:	e2853005 	add	r3, r5, #5	; 0x5
  5f4804:	e2852006 	add	r2, r5, #6	; 0x6
  5f4808:	e5d20001 	ldrb	r0, [r2, #1]
  5f480c:	e1530002 	cmp	r3, r2
  5f4810:	e5531001 	ldrb	r1, [r3, #-1]
  5f4814:	e0201001 	eor	r1, r0, r1
  5f4818:	e5431001 	strb	r1, [r3, #-1]
  5f481c:	e5d20001 	ldrb	r0, [r2, #1]
  5f4820:	e0211000 	eor	r1, r1, r0
  5f4824:	e5c21001 	strb	r1, [r2, #1]
  5f4828:	e5530001 	ldrb	r0, [r3, #-1]
  5f482c:	e2422001 	sub	r2, r2, #1	; 0x1
  5f4830:	e0211000 	eor	r1, r1, r0
  5f4834:	e5431001 	strb	r1, [r3, #-1]
  5f4838:	e2833001 	add	r3, r3, #1	; 0x1
  5f483c:	3afffff1 	bcc	5f4808 <_ZN4Data34ObjectPlayProjectileExplosionSound4readEP11IStreamBase+0x44>
  5f4840:	e28d6004 	add	r6, sp, #4	; 0x4
  5f4844:	e3a02004 	mov	r2, #4	; 0x4
  5f4848:	e3a03000 	mov	r3, #0	; 0x0
  5f484c:	e594c000 	ldr	ip, [r4]
  5f4850:	e1a00004 	mov	r0, r4
  5f4854:	e1a01006 	mov	r1, r6
  5f4858:	e1a0e00f 	mov	lr, pc
  5f485c:	e59cf014 	ldr	pc, [ip, #20]
  5f4860:	e2855008 	add	r5, r5, #8	; 0x8
  5f4864:	e1a00006 	mov	r0, r6
  5f4868:	eb00864c 	bl	6161a0 <_ZN6Endian22SwapFromLittleToSystemIjEEvPT_>
  5f486c:	e59d1004 	ldr	r1, [sp, #4]
  5f4870:	e1a00005 	mov	r0, r5
  5f4874:	ebfd502b 	bl	548928 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE6resizeEj>
  5f4878:	e1a00005 	mov	r0, r5
  5f487c:	eb008d98 	bl	617ee4 <_ZN13ScriptCommandIN4Data11ActorAttackEE8readDataEP11IStreamBase+0x334>
  5f4880:	e59d2004 	ldr	r2, [sp, #4]
  5f4884:	e3a03000 	mov	r3, #0	; 0x0
  5f4888:	e1a01000 	mov	r1, r0
  5f488c:	e1a00004 	mov	r0, r4
  5f4890:	ebf66ae2 	bl	38f420 <_ZN12StreamReader12readStringExEP11IStreamBasePcy>
  5f4894:	e28dd008 	add	sp, sp, #8	; 0x8
  5f4898:	e8bd8070 	pop	{r4, r5, r6, pc}
