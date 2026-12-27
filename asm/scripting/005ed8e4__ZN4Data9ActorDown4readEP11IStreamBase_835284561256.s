/* _ZN4Data9ActorDown4readEP11IStreamBase
 * Data::ActorDown::read(IStreamBase*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 1094
 * Address: 0x005ed8e4  Size: 0xd8
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: ScriptCommand template argument:Data::ActorDown
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 1094
 * Status: analysis listing
 */

005ed8e4 <_ZN4Data9ActorDown4readEP11IStreamBase>:
  5ed8e4:	e92d4070 	push	{r4, r5, r6, lr}
  5ed8e8:	e1a04001 	mov	r4, r1
  5ed8ec:	e24dd008 	sub	sp, sp, #8	; 0x8
  5ed8f0:	e2801004 	add	r1, r0, #4	; 0x4
  5ed8f4:	e3a03000 	mov	r3, #0	; 0x0
  5ed8f8:	e1a05000 	mov	r5, r0
  5ed8fc:	e594c000 	ldr	ip, [r4]
  5ed900:	e1a00004 	mov	r0, r4
  5ed904:	e3a02004 	mov	r2, #4	; 0x4
  5ed908:	e1a0e00f 	mov	lr, pc
  5ed90c:	e59cf014 	ldr	pc, [ip, #20]
  5ed910:	e3a03001 	mov	r3, #1	; 0x1
  5ed914:	e3530000 	cmp	r3, #0	; 0x0
  5ed918:	e58d3000 	str	r3, [sp]
  5ed91c:	1a00000f 	bne	5ed960 <_ZN4Data9ActorDown4readEP11IStreamBase+0x7c>
  5ed920:	e2853005 	add	r3, r5, #5	; 0x5
  5ed924:	e2852006 	add	r2, r5, #6	; 0x6
  5ed928:	e5d20001 	ldrb	r0, [r2, #1]
  5ed92c:	e1530002 	cmp	r3, r2
  5ed930:	e5531001 	ldrb	r1, [r3, #-1]
  5ed934:	e0201001 	eor	r1, r0, r1
  5ed938:	e5431001 	strb	r1, [r3, #-1]
  5ed93c:	e5d20001 	ldrb	r0, [r2, #1]
  5ed940:	e0211000 	eor	r1, r1, r0
  5ed944:	e5c21001 	strb	r1, [r2, #1]
  5ed948:	e5530001 	ldrb	r0, [r3, #-1]
  5ed94c:	e2422001 	sub	r2, r2, #1	; 0x1
  5ed950:	e0211000 	eor	r1, r1, r0
  5ed954:	e5431001 	strb	r1, [r3, #-1]
  5ed958:	e2833001 	add	r3, r3, #1	; 0x1
  5ed95c:	3afffff1 	bcc	5ed928 <_ZN4Data9ActorDown4readEP11IStreamBase+0x44>
  5ed960:	e28d6004 	add	r6, sp, #4	; 0x4
  5ed964:	e3a02004 	mov	r2, #4	; 0x4
  5ed968:	e3a03000 	mov	r3, #0	; 0x0
  5ed96c:	e594c000 	ldr	ip, [r4]
  5ed970:	e1a00004 	mov	r0, r4
  5ed974:	e1a01006 	mov	r1, r6
  5ed978:	e1a0e00f 	mov	lr, pc
  5ed97c:	e59cf014 	ldr	pc, [ip, #20]
  5ed980:	e2855008 	add	r5, r5, #8	; 0x8
  5ed984:	e1a00006 	mov	r0, r6
  5ed988:	eb00a204 	bl	6161a0 <_ZN6Endian22SwapFromLittleToSystemIjEEvPT_>
  5ed98c:	e59d1004 	ldr	r1, [sp, #4]
  5ed990:	e1a00005 	mov	r0, r5
  5ed994:	ebfd6be3 	bl	548928 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE6resizeEj>
  5ed998:	e1a00005 	mov	r0, r5
  5ed99c:	eb00a950 	bl	617ee4 <_ZN13ScriptCommandIN4Data11ActorAttackEE8readDataEP11IStreamBase+0x334>
  5ed9a0:	e59d2004 	ldr	r2, [sp, #4]
  5ed9a4:	e3a03000 	mov	r3, #0	; 0x0
  5ed9a8:	e1a01000 	mov	r1, r0
  5ed9ac:	e1a00004 	mov	r0, r4
  5ed9b0:	ebf6869a 	bl	38f420 <_ZN12StreamReader12readStringExEP11IStreamBasePcy>
  5ed9b4:	e28dd008 	add	sp, sp, #8	; 0x8
  5ed9b8:	e8bd8070 	pop	{r4, r5, r6, pc}
