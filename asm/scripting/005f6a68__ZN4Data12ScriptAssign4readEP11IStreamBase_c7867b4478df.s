/* _ZN4Data12ScriptAssign4readEP11IStreamBase
 * Data::ScriptAssign::read(IStreamBase*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 16959
 * Address: 0x005f6a68  Size: 0x12c
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: ScriptCommand template argument:Data::ScriptAssign
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 16959
 * Status: analysis listing
 */

005f6a68 <_ZN4Data12ScriptAssign4readEP11IStreamBase>:
  5f6a68:	e92d40f0 	push	{r4, r5, r6, r7, lr}
  5f6a6c:	e1a04001 	mov	r4, r1
  5f6a70:	e24dd014 	sub	sp, sp, #20	; 0x14
  5f6a74:	e2801004 	add	r1, r0, #4	; 0x4
  5f6a78:	e3a03000 	mov	r3, #0	; 0x0
  5f6a7c:	e1a05000 	mov	r5, r0
  5f6a80:	e594c000 	ldr	ip, [r4]
  5f6a84:	e1a00004 	mov	r0, r4
  5f6a88:	e3a02004 	mov	r2, #4	; 0x4
  5f6a8c:	e1a0e00f 	mov	lr, pc
  5f6a90:	e59cf014 	ldr	pc, [ip, #20]
  5f6a94:	e3a03001 	mov	r3, #1	; 0x1
  5f6a98:	e3530000 	cmp	r3, #0	; 0x0
  5f6a9c:	e58d3004 	str	r3, [sp, #4]
  5f6aa0:	1a00000f 	bne	5f6ae4 <_ZN4Data12ScriptAssign4readEP11IStreamBase+0x7c>
  5f6aa4:	e2853005 	add	r3, r5, #5	; 0x5
  5f6aa8:	e2852006 	add	r2, r5, #6	; 0x6
  5f6aac:	e5d20001 	ldrb	r0, [r2, #1]
  5f6ab0:	e1530002 	cmp	r3, r2
  5f6ab4:	e5531001 	ldrb	r1, [r3, #-1]
  5f6ab8:	e0201001 	eor	r1, r0, r1
  5f6abc:	e5431001 	strb	r1, [r3, #-1]
  5f6ac0:	e5d20001 	ldrb	r0, [r2, #1]
  5f6ac4:	e0211000 	eor	r1, r1, r0
  5f6ac8:	e5c21001 	strb	r1, [r2, #1]
  5f6acc:	e5530001 	ldrb	r0, [r3, #-1]
  5f6ad0:	e2422001 	sub	r2, r2, #1	; 0x1
  5f6ad4:	e0211000 	eor	r1, r1, r0
  5f6ad8:	e5431001 	strb	r1, [r3, #-1]
  5f6adc:	e2833001 	add	r3, r3, #1	; 0x1
  5f6ae0:	3afffff1 	bcc	5f6aac <_ZN4Data12ScriptAssign4readEP11IStreamBase+0x44>
  5f6ae4:	e28d700c 	add	r7, sp, #12	; 0xc
  5f6ae8:	e594c000 	ldr	ip, [r4]
  5f6aec:	e3a02004 	mov	r2, #4	; 0x4
  5f6af0:	e3a03000 	mov	r3, #0	; 0x0
  5f6af4:	e1a00004 	mov	r0, r4
  5f6af8:	e1a01007 	mov	r1, r7
  5f6afc:	e1a0e00f 	mov	lr, pc
  5f6b00:	e59cf014 	ldr	pc, [ip, #20]
  5f6b04:	e2856008 	add	r6, r5, #8	; 0x8
  5f6b08:	e1a00007 	mov	r0, r7
  5f6b0c:	e28d7008 	add	r7, sp, #8	; 0x8
  5f6b10:	eb007da2 	bl	6161a0 <_ZN6Endian22SwapFromLittleToSystemIjEEvPT_>
  5f6b14:	e59d100c 	ldr	r1, [sp, #12]
  5f6b18:	e1a00006 	mov	r0, r6
  5f6b1c:	e285500c 	add	r5, r5, #12	; 0xc
  5f6b20:	ebfd4780 	bl	548928 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE6resizeEj>
  5f6b24:	e1a00006 	mov	r0, r6
  5f6b28:	eb0084ed 	bl	617ee4 <_ZN13ScriptCommandIN4Data11ActorAttackEE8readDataEP11IStreamBase+0x334>
  5f6b2c:	e59d200c 	ldr	r2, [sp, #12]
  5f6b30:	e3a03000 	mov	r3, #0	; 0x0
  5f6b34:	e1a01000 	mov	r1, r0
  5f6b38:	e1a00004 	mov	r0, r4
  5f6b3c:	ebf66237 	bl	38f420 <_ZN12StreamReader12readStringExEP11IStreamBasePcy>
  5f6b40:	e3a02004 	mov	r2, #4	; 0x4
  5f6b44:	e3a03000 	mov	r3, #0	; 0x0
  5f6b48:	e594c000 	ldr	ip, [r4]
  5f6b4c:	e1a00004 	mov	r0, r4
  5f6b50:	e1a01007 	mov	r1, r7
  5f6b54:	e1a0e00f 	mov	lr, pc
  5f6b58:	e59cf014 	ldr	pc, [ip, #20]
  5f6b5c:	e1a00007 	mov	r0, r7
  5f6b60:	eb007d8e 	bl	6161a0 <_ZN6Endian22SwapFromLittleToSystemIjEEvPT_>
  5f6b64:	e59d1008 	ldr	r1, [sp, #8]
  5f6b68:	e1a00005 	mov	r0, r5
  5f6b6c:	ebfd476d 	bl	548928 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE6resizeEj>
  5f6b70:	e1a00005 	mov	r0, r5
  5f6b74:	eb0084da 	bl	617ee4 <_ZN13ScriptCommandIN4Data11ActorAttackEE8readDataEP11IStreamBase+0x334>
  5f6b78:	e59d2008 	ldr	r2, [sp, #8]
  5f6b7c:	e3a03000 	mov	r3, #0	; 0x0
  5f6b80:	e1a01000 	mov	r1, r0
  5f6b84:	e1a00004 	mov	r0, r4
  5f6b88:	ebf66224 	bl	38f420 <_ZN12StreamReader12readStringExEP11IStreamBasePcy>
  5f6b8c:	e28dd014 	add	sp, sp, #20	; 0x14
  5f6b90:	e8bd80f0 	pop	{r4, r5, r6, r7, pc}
