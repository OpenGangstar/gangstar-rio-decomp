/* _ZN4Data10ActorGuard4readEP11IStreamBase
 * Data::ActorGuard::read(IStreamBase*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 10977
 * Address: 0x005ee944  Size: 0xd8
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: ScriptCommand template argument:Data::ActorGuard
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 10977
 * Status: analysis listing
 */

005ee944 <_ZN4Data10ActorGuard4readEP11IStreamBase>:
  5ee944:	e92d4070 	push	{r4, r5, r6, lr}
  5ee948:	e1a04001 	mov	r4, r1
  5ee94c:	e24dd008 	sub	sp, sp, #8	; 0x8
  5ee950:	e2801004 	add	r1, r0, #4	; 0x4
  5ee954:	e3a03000 	mov	r3, #0	; 0x0
  5ee958:	e1a05000 	mov	r5, r0
  5ee95c:	e594c000 	ldr	ip, [r4]
  5ee960:	e1a00004 	mov	r0, r4
  5ee964:	e3a02004 	mov	r2, #4	; 0x4
  5ee968:	e1a0e00f 	mov	lr, pc
  5ee96c:	e59cf014 	ldr	pc, [ip, #20]
  5ee970:	e3a03001 	mov	r3, #1	; 0x1
  5ee974:	e3530000 	cmp	r3, #0	; 0x0
  5ee978:	e58d3000 	str	r3, [sp]
  5ee97c:	1a00000f 	bne	5ee9c0 <_ZN4Data10ActorGuard4readEP11IStreamBase+0x7c>
  5ee980:	e2853005 	add	r3, r5, #5	; 0x5
  5ee984:	e2852006 	add	r2, r5, #6	; 0x6
  5ee988:	e5d20001 	ldrb	r0, [r2, #1]
  5ee98c:	e1530002 	cmp	r3, r2
  5ee990:	e5531001 	ldrb	r1, [r3, #-1]
  5ee994:	e0201001 	eor	r1, r0, r1
  5ee998:	e5431001 	strb	r1, [r3, #-1]
  5ee99c:	e5d20001 	ldrb	r0, [r2, #1]
  5ee9a0:	e0211000 	eor	r1, r1, r0
  5ee9a4:	e5c21001 	strb	r1, [r2, #1]
  5ee9a8:	e5530001 	ldrb	r0, [r3, #-1]
  5ee9ac:	e2422001 	sub	r2, r2, #1	; 0x1
  5ee9b0:	e0211000 	eor	r1, r1, r0
  5ee9b4:	e5431001 	strb	r1, [r3, #-1]
  5ee9b8:	e2833001 	add	r3, r3, #1	; 0x1
  5ee9bc:	3afffff1 	bcc	5ee988 <_ZN4Data10ActorGuard4readEP11IStreamBase+0x44>
  5ee9c0:	e28d6004 	add	r6, sp, #4	; 0x4
  5ee9c4:	e3a02004 	mov	r2, #4	; 0x4
  5ee9c8:	e3a03000 	mov	r3, #0	; 0x0
  5ee9cc:	e594c000 	ldr	ip, [r4]
  5ee9d0:	e1a00004 	mov	r0, r4
  5ee9d4:	e1a01006 	mov	r1, r6
  5ee9d8:	e1a0e00f 	mov	lr, pc
  5ee9dc:	e59cf014 	ldr	pc, [ip, #20]
  5ee9e0:	e2855008 	add	r5, r5, #8	; 0x8
  5ee9e4:	e1a00006 	mov	r0, r6
  5ee9e8:	eb009dec 	bl	6161a0 <_ZN6Endian22SwapFromLittleToSystemIjEEvPT_>
  5ee9ec:	e59d1004 	ldr	r1, [sp, #4]
  5ee9f0:	e1a00005 	mov	r0, r5
  5ee9f4:	ebfd67cb 	bl	548928 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE6resizeEj>
  5ee9f8:	e1a00005 	mov	r0, r5
  5ee9fc:	eb00a538 	bl	617ee4 <_ZN13ScriptCommandIN4Data11ActorAttackEE8readDataEP11IStreamBase+0x334>
  5eea00:	e59d2004 	ldr	r2, [sp, #4]
  5eea04:	e3a03000 	mov	r3, #0	; 0x0
  5eea08:	e1a01000 	mov	r1, r0
  5eea0c:	e1a00004 	mov	r0, r4
  5eea10:	ebf68282 	bl	38f420 <_ZN12StreamReader12readStringExEP11IStreamBasePcy>
  5eea14:	e28dd008 	add	sp, sp, #8	; 0x8
  5eea18:	e8bd8070 	pop	{r4, r5, r6, pc}
