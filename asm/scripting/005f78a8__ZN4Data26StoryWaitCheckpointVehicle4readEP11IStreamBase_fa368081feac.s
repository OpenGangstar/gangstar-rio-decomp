/* _ZN4Data26StoryWaitCheckpointVehicle4readEP11IStreamBase
 * Data::StoryWaitCheckpointVehicle::read(IStreamBase*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 22958
 * Address: 0x005f78a8  Size: 0x1a4
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: ScriptCommand template argument:Data::StoryWaitCheckpointVehicle
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 22958
 * Status: analysis listing
 */

005f78a8 <_ZN4Data26StoryWaitCheckpointVehicle4readEP11IStreamBase>:
  5f78a8:	e92d40f0 	push	{r4, r5, r6, r7, lr}
  5f78ac:	e1a04001 	mov	r4, r1
  5f78b0:	e24dd014 	sub	sp, sp, #20	; 0x14
  5f78b4:	e2801004 	add	r1, r0, #4	; 0x4
  5f78b8:	e3a03000 	mov	r3, #0	; 0x0
  5f78bc:	e1a05000 	mov	r5, r0
  5f78c0:	e594c000 	ldr	ip, [r4]
  5f78c4:	e1a00004 	mov	r0, r4
  5f78c8:	e3a02004 	mov	r2, #4	; 0x4
  5f78cc:	e1a0e00f 	mov	lr, pc
  5f78d0:	e59cf014 	ldr	pc, [ip, #20]
  5f78d4:	e3a03001 	mov	r3, #1	; 0x1
  5f78d8:	e3530000 	cmp	r3, #0	; 0x0
  5f78dc:	e58d3004 	str	r3, [sp, #4]
  5f78e0:	1a00000f 	bne	5f7924 <_ZN4Data26StoryWaitCheckpointVehicle4readEP11IStreamBase+0x7c>
  5f78e4:	e2853005 	add	r3, r5, #5	; 0x5
  5f78e8:	e2852006 	add	r2, r5, #6	; 0x6
  5f78ec:	e5d20001 	ldrb	r0, [r2, #1]
  5f78f0:	e1530002 	cmp	r3, r2
  5f78f4:	e5531001 	ldrb	r1, [r3, #-1]
  5f78f8:	e0201001 	eor	r1, r0, r1
  5f78fc:	e5431001 	strb	r1, [r3, #-1]
  5f7900:	e5d20001 	ldrb	r0, [r2, #1]
  5f7904:	e0211000 	eor	r1, r1, r0
  5f7908:	e5c21001 	strb	r1, [r2, #1]
  5f790c:	e5530001 	ldrb	r0, [r3, #-1]
  5f7910:	e2422001 	sub	r2, r2, #1	; 0x1
  5f7914:	e0211000 	eor	r1, r1, r0
  5f7918:	e5431001 	strb	r1, [r3, #-1]
  5f791c:	e2833001 	add	r3, r3, #1	; 0x1
  5f7920:	3afffff1 	bcc	5f78ec <_ZN4Data26StoryWaitCheckpointVehicle4readEP11IStreamBase+0x44>
  5f7924:	e28d700c 	add	r7, sp, #12	; 0xc
  5f7928:	e594c000 	ldr	ip, [r4]
  5f792c:	e3a02004 	mov	r2, #4	; 0x4
  5f7930:	e3a03000 	mov	r3, #0	; 0x0
  5f7934:	e1a00004 	mov	r0, r4
  5f7938:	e1a01007 	mov	r1, r7
  5f793c:	e1a0e00f 	mov	lr, pc
  5f7940:	e59cf014 	ldr	pc, [ip, #20]
  5f7944:	e2856008 	add	r6, r5, #8	; 0x8
  5f7948:	e1a00007 	mov	r0, r7
  5f794c:	e285700c 	add	r7, r5, #12	; 0xc
  5f7950:	eb007a12 	bl	6161a0 <_ZN6Endian22SwapFromLittleToSystemIjEEvPT_>
  5f7954:	e59d100c 	ldr	r1, [sp, #12]
  5f7958:	e1a00006 	mov	r0, r6
  5f795c:	ebfd43f1 	bl	548928 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE6resizeEj>
  5f7960:	e1a00006 	mov	r0, r6
  5f7964:	eb00815e 	bl	617ee4 <_ZN13ScriptCommandIN4Data11ActorAttackEE8readDataEP11IStreamBase+0x334>
  5f7968:	e59d200c 	ldr	r2, [sp, #12]
  5f796c:	e3a03000 	mov	r3, #0	; 0x0
  5f7970:	e2856010 	add	r6, r5, #16	; 0x10
  5f7974:	e1a01000 	mov	r1, r0
  5f7978:	e1a00004 	mov	r0, r4
  5f797c:	ebf65ea7 	bl	38f420 <_ZN12StreamReader12readStringExEP11IStreamBasePcy>
  5f7980:	e594c000 	ldr	ip, [r4]
  5f7984:	e3a02004 	mov	r2, #4	; 0x4
  5f7988:	e3a03000 	mov	r3, #0	; 0x0
  5f798c:	e1a00004 	mov	r0, r4
  5f7990:	e1a01007 	mov	r1, r7
  5f7994:	e1a0e00f 	mov	lr, pc
  5f7998:	e59cf014 	ldr	pc, [ip, #20]
  5f799c:	e1a00007 	mov	r0, r7
  5f79a0:	ebfd4188 	bl	547fc8 <_ZN6Endian22SwapFromLittleToSystemIiEEvPT_>
  5f79a4:	e594c000 	ldr	ip, [r4]
  5f79a8:	e3a02004 	mov	r2, #4	; 0x4
  5f79ac:	e3a03000 	mov	r3, #0	; 0x0
  5f79b0:	e1a00004 	mov	r0, r4
  5f79b4:	e1a01006 	mov	r1, r6
  5f79b8:	e1a0e00f 	mov	lr, pc
  5f79bc:	e59cf014 	ldr	pc, [ip, #20]
  5f79c0:	e28d7008 	add	r7, sp, #8	; 0x8
  5f79c4:	e1a00006 	mov	r0, r6
  5f79c8:	e2856014 	add	r6, r5, #20	; 0x14
  5f79cc:	ebfd417d 	bl	547fc8 <_ZN6Endian22SwapFromLittleToSystemIiEEvPT_>
  5f79d0:	e594c000 	ldr	ip, [r4]
  5f79d4:	e3a02004 	mov	r2, #4	; 0x4
  5f79d8:	e3a03000 	mov	r3, #0	; 0x0
  5f79dc:	e1a00004 	mov	r0, r4
  5f79e0:	e1a01007 	mov	r1, r7
  5f79e4:	e1a0e00f 	mov	lr, pc
  5f79e8:	e59cf014 	ldr	pc, [ip, #20]
  5f79ec:	e1a00007 	mov	r0, r7
  5f79f0:	eb0079ea 	bl	6161a0 <_ZN6Endian22SwapFromLittleToSystemIjEEvPT_>
  5f79f4:	e59d1008 	ldr	r1, [sp, #8]
  5f79f8:	e1a00006 	mov	r0, r6
  5f79fc:	e2855018 	add	r5, r5, #24	; 0x18
  5f7a00:	ebfd43c8 	bl	548928 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE6resizeEj>
  5f7a04:	e1a00006 	mov	r0, r6
  5f7a08:	eb008135 	bl	617ee4 <_ZN13ScriptCommandIN4Data11ActorAttackEE8readDataEP11IStreamBase+0x334>
  5f7a0c:	e59d2008 	ldr	r2, [sp, #8]
  5f7a10:	e3a03000 	mov	r3, #0	; 0x0
  5f7a14:	e1a01000 	mov	r1, r0
  5f7a18:	e1a00004 	mov	r0, r4
  5f7a1c:	ebf65e7f 	bl	38f420 <_ZN12StreamReader12readStringExEP11IStreamBasePcy>
  5f7a20:	e1a00004 	mov	r0, r4
  5f7a24:	e594c000 	ldr	ip, [r4]
  5f7a28:	e1a01005 	mov	r1, r5
  5f7a2c:	e3a02004 	mov	r2, #4	; 0x4
  5f7a30:	e3a03000 	mov	r3, #0	; 0x0
  5f7a34:	e1a0e00f 	mov	lr, pc
  5f7a38:	e59cf014 	ldr	pc, [ip, #20]
  5f7a3c:	e1a00005 	mov	r0, r5
  5f7a40:	ebfd4160 	bl	547fc8 <_ZN6Endian22SwapFromLittleToSystemIiEEvPT_>
  5f7a44:	e28dd014 	add	sp, sp, #20	; 0x14
  5f7a48:	e8bd80f0 	pop	{r4, r5, r6, r7, pc}
