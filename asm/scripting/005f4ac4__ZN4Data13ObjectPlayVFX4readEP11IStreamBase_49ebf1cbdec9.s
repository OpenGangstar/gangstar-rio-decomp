/* _ZN4Data13ObjectPlayVFX4readEP11IStreamBase
 * Data::ObjectPlayVFX::read(IStreamBase*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 21622
 * Address: 0x005f4ac4  Size: 0x100
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: ScriptCommand template argument:Data::ObjectPlayVFX
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 21622
 * Status: analysis listing
 */

005f4ac4 <_ZN4Data13ObjectPlayVFX4readEP11IStreamBase>:
  5f4ac4:	e92d40f0 	push	{r4, r5, r6, r7, lr}
  5f4ac8:	e1a04001 	mov	r4, r1
  5f4acc:	e24dd00c 	sub	sp, sp, #12	; 0xc
  5f4ad0:	e2801004 	add	r1, r0, #4	; 0x4
  5f4ad4:	e3a03000 	mov	r3, #0	; 0x0
  5f4ad8:	e1a05000 	mov	r5, r0
  5f4adc:	e594c000 	ldr	ip, [r4]
  5f4ae0:	e1a00004 	mov	r0, r4
  5f4ae4:	e3a02004 	mov	r2, #4	; 0x4
  5f4ae8:	e1a0e00f 	mov	lr, pc
  5f4aec:	e59cf014 	ldr	pc, [ip, #20]
  5f4af0:	e3a03001 	mov	r3, #1	; 0x1
  5f4af4:	e3530000 	cmp	r3, #0	; 0x0
  5f4af8:	e58d3000 	str	r3, [sp]
  5f4afc:	1a00000f 	bne	5f4b40 <_ZN4Data13ObjectPlayVFX4readEP11IStreamBase+0x7c>
  5f4b00:	e2853005 	add	r3, r5, #5	; 0x5
  5f4b04:	e2852006 	add	r2, r5, #6	; 0x6
  5f4b08:	e5d20001 	ldrb	r0, [r2, #1]
  5f4b0c:	e1530002 	cmp	r3, r2
  5f4b10:	e5531001 	ldrb	r1, [r3, #-1]
  5f4b14:	e0201001 	eor	r1, r0, r1
  5f4b18:	e5431001 	strb	r1, [r3, #-1]
  5f4b1c:	e5d20001 	ldrb	r0, [r2, #1]
  5f4b20:	e0211000 	eor	r1, r1, r0
  5f4b24:	e5c21001 	strb	r1, [r2, #1]
  5f4b28:	e5530001 	ldrb	r0, [r3, #-1]
  5f4b2c:	e2422001 	sub	r2, r2, #1	; 0x1
  5f4b30:	e0211000 	eor	r1, r1, r0
  5f4b34:	e5431001 	strb	r1, [r3, #-1]
  5f4b38:	e2833001 	add	r3, r3, #1	; 0x1
  5f4b3c:	3afffff1 	bcc	5f4b08 <_ZN4Data13ObjectPlayVFX4readEP11IStreamBase+0x44>
  5f4b40:	e2857008 	add	r7, r5, #8	; 0x8
  5f4b44:	e594c000 	ldr	ip, [r4]
  5f4b48:	e3a02004 	mov	r2, #4	; 0x4
  5f4b4c:	e3a03000 	mov	r3, #0	; 0x0
  5f4b50:	e1a00004 	mov	r0, r4
  5f4b54:	e1a01007 	mov	r1, r7
  5f4b58:	e1a0e00f 	mov	lr, pc
  5f4b5c:	e59cf014 	ldr	pc, [ip, #20]
  5f4b60:	e28d6004 	add	r6, sp, #4	; 0x4
  5f4b64:	e1a00007 	mov	r0, r7
  5f4b68:	e285500c 	add	r5, r5, #12	; 0xc
  5f4b6c:	ebfd4d15 	bl	547fc8 <_ZN6Endian22SwapFromLittleToSystemIiEEvPT_>
  5f4b70:	e3a02004 	mov	r2, #4	; 0x4
  5f4b74:	e3a03000 	mov	r3, #0	; 0x0
  5f4b78:	e594c000 	ldr	ip, [r4]
  5f4b7c:	e1a00004 	mov	r0, r4
  5f4b80:	e1a01006 	mov	r1, r6
  5f4b84:	e1a0e00f 	mov	lr, pc
  5f4b88:	e59cf014 	ldr	pc, [ip, #20]
  5f4b8c:	e1a00006 	mov	r0, r6
  5f4b90:	eb008582 	bl	6161a0 <_ZN6Endian22SwapFromLittleToSystemIjEEvPT_>
  5f4b94:	e59d1004 	ldr	r1, [sp, #4]
  5f4b98:	e1a00005 	mov	r0, r5
  5f4b9c:	ebfd4f61 	bl	548928 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE6resizeEj>
  5f4ba0:	e1a00005 	mov	r0, r5
  5f4ba4:	eb008cce 	bl	617ee4 <_ZN13ScriptCommandIN4Data11ActorAttackEE8readDataEP11IStreamBase+0x334>
  5f4ba8:	e59d2004 	ldr	r2, [sp, #4]
  5f4bac:	e3a03000 	mov	r3, #0	; 0x0
  5f4bb0:	e1a01000 	mov	r1, r0
  5f4bb4:	e1a00004 	mov	r0, r4
  5f4bb8:	ebf66a18 	bl	38f420 <_ZN12StreamReader12readStringExEP11IStreamBasePcy>
  5f4bbc:	e28dd00c 	add	sp, sp, #12	; 0xc
  5f4bc0:	e8bd80f0 	pop	{r4, r5, r6, r7, pc}
