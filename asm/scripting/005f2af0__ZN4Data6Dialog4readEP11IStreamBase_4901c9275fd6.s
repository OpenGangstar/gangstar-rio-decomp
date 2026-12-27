/* _ZN4Data6Dialog4readEP11IStreamBase
 * Data::Dialog::read(IStreamBase*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 24382
 * Address: 0x005f2af0  Size: 0x21c
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: ScriptCommand template argument:Data::Dialog
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 24382
 * Status: analysis listing
 */

005f2af0 <_ZN4Data6Dialog4readEP11IStreamBase>:
  5f2af0:	e92d40f0 	push	{r4, r5, r6, r7, lr}
  5f2af4:	e1a04001 	mov	r4, r1
  5f2af8:	e24dd014 	sub	sp, sp, #20	; 0x14
  5f2afc:	e2801004 	add	r1, r0, #4	; 0x4
  5f2b00:	e3a03000 	mov	r3, #0	; 0x0
  5f2b04:	e1a05000 	mov	r5, r0
  5f2b08:	e594c000 	ldr	ip, [r4]
  5f2b0c:	e1a00004 	mov	r0, r4
  5f2b10:	e3a02004 	mov	r2, #4	; 0x4
  5f2b14:	e1a0e00f 	mov	lr, pc
  5f2b18:	e59cf014 	ldr	pc, [ip, #20]
  5f2b1c:	e3a03001 	mov	r3, #1	; 0x1
  5f2b20:	e3530000 	cmp	r3, #0	; 0x0
  5f2b24:	e58d3004 	str	r3, [sp, #4]
  5f2b28:	1a00000f 	bne	5f2b6c <_ZN4Data6Dialog4readEP11IStreamBase+0x7c>
  5f2b2c:	e2853005 	add	r3, r5, #5	; 0x5
  5f2b30:	e2852006 	add	r2, r5, #6	; 0x6
  5f2b34:	e5d20001 	ldrb	r0, [r2, #1]
  5f2b38:	e1530002 	cmp	r3, r2
  5f2b3c:	e5531001 	ldrb	r1, [r3, #-1]
  5f2b40:	e0201001 	eor	r1, r0, r1
  5f2b44:	e5431001 	strb	r1, [r3, #-1]
  5f2b48:	e5d20001 	ldrb	r0, [r2, #1]
  5f2b4c:	e0211000 	eor	r1, r1, r0
  5f2b50:	e5c21001 	strb	r1, [r2, #1]
  5f2b54:	e5530001 	ldrb	r0, [r3, #-1]
  5f2b58:	e2422001 	sub	r2, r2, #1	; 0x1
  5f2b5c:	e0211000 	eor	r1, r1, r0
  5f2b60:	e5431001 	strb	r1, [r3, #-1]
  5f2b64:	e2833001 	add	r3, r3, #1	; 0x1
  5f2b68:	3afffff1 	bcc	5f2b34 <_ZN4Data6Dialog4readEP11IStreamBase+0x44>
  5f2b6c:	e2857008 	add	r7, r5, #8	; 0x8
  5f2b70:	e594c000 	ldr	ip, [r4]
  5f2b74:	e3a02004 	mov	r2, #4	; 0x4
  5f2b78:	e3a03000 	mov	r3, #0	; 0x0
  5f2b7c:	e1a00004 	mov	r0, r4
  5f2b80:	e1a01007 	mov	r1, r7
  5f2b84:	e1a0e00f 	mov	lr, pc
  5f2b88:	e59cf014 	ldr	pc, [ip, #20]
  5f2b8c:	e285600c 	add	r6, r5, #12	; 0xc
  5f2b90:	e1a00007 	mov	r0, r7
  5f2b94:	e28d700c 	add	r7, sp, #12	; 0xc
  5f2b98:	ebfd550a 	bl	547fc8 <_ZN6Endian22SwapFromLittleToSystemIiEEvPT_>
  5f2b9c:	e594c000 	ldr	ip, [r4]
  5f2ba0:	e3a02004 	mov	r2, #4	; 0x4
  5f2ba4:	e3a03000 	mov	r3, #0	; 0x0
  5f2ba8:	e1a00004 	mov	r0, r4
  5f2bac:	e1a01006 	mov	r1, r6
  5f2bb0:	e1a0e00f 	mov	lr, pc
  5f2bb4:	e59cf014 	ldr	pc, [ip, #20]
  5f2bb8:	e1a00006 	mov	r0, r6
  5f2bbc:	ebfd5501 	bl	547fc8 <_ZN6Endian22SwapFromLittleToSystemIiEEvPT_>
  5f2bc0:	e594c000 	ldr	ip, [r4]
  5f2bc4:	e3a02004 	mov	r2, #4	; 0x4
  5f2bc8:	e3a03000 	mov	r3, #0	; 0x0
  5f2bcc:	e1a00004 	mov	r0, r4
  5f2bd0:	e1a01007 	mov	r1, r7
  5f2bd4:	e1a0e00f 	mov	lr, pc
  5f2bd8:	e59cf014 	ldr	pc, [ip, #20]
  5f2bdc:	e2856010 	add	r6, r5, #16	; 0x10
  5f2be0:	e1a00007 	mov	r0, r7
  5f2be4:	e28d7008 	add	r7, sp, #8	; 0x8
  5f2be8:	eb008d6c 	bl	6161a0 <_ZN6Endian22SwapFromLittleToSystemIjEEvPT_>
  5f2bec:	e59d100c 	ldr	r1, [sp, #12]
  5f2bf0:	e1a00006 	mov	r0, r6
  5f2bf4:	ebfd574b 	bl	548928 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE6resizeEj>
  5f2bf8:	e1a00006 	mov	r0, r6
  5f2bfc:	eb0094b8 	bl	617ee4 <_ZN13ScriptCommandIN4Data11ActorAttackEE8readDataEP11IStreamBase+0x334>
  5f2c00:	e59d200c 	ldr	r2, [sp, #12]
  5f2c04:	e3a03000 	mov	r3, #0	; 0x0
  5f2c08:	e2856014 	add	r6, r5, #20	; 0x14
  5f2c0c:	e1a01000 	mov	r1, r0
  5f2c10:	e1a00004 	mov	r0, r4
  5f2c14:	ebf67201 	bl	38f420 <_ZN12StreamReader12readStringExEP11IStreamBasePcy>
  5f2c18:	e594c000 	ldr	ip, [r4]
  5f2c1c:	e3a02004 	mov	r2, #4	; 0x4
  5f2c20:	e3a03000 	mov	r3, #0	; 0x0
  5f2c24:	e1a00004 	mov	r0, r4
  5f2c28:	e1a01007 	mov	r1, r7
  5f2c2c:	e1a0e00f 	mov	lr, pc
  5f2c30:	e59cf014 	ldr	pc, [ip, #20]
  5f2c34:	e1a00007 	mov	r0, r7
  5f2c38:	eb008d58 	bl	6161a0 <_ZN6Endian22SwapFromLittleToSystemIjEEvPT_>
  5f2c3c:	e59d1008 	ldr	r1, [sp, #8]
  5f2c40:	e1a00006 	mov	r0, r6
  5f2c44:	e2857018 	add	r7, r5, #24	; 0x18
  5f2c48:	ebfd5736 	bl	548928 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE6resizeEj>
  5f2c4c:	e1a00006 	mov	r0, r6
  5f2c50:	eb0094a3 	bl	617ee4 <_ZN13ScriptCommandIN4Data11ActorAttackEE8readDataEP11IStreamBase+0x334>
  5f2c54:	e59d2008 	ldr	r2, [sp, #8]
  5f2c58:	e3a03000 	mov	r3, #0	; 0x0
  5f2c5c:	e285601c 	add	r6, r5, #28	; 0x1c
  5f2c60:	e1a01000 	mov	r1, r0
  5f2c64:	e1a00004 	mov	r0, r4
  5f2c68:	ebf671ec 	bl	38f420 <_ZN12StreamReader12readStringExEP11IStreamBasePcy>
  5f2c6c:	e594c000 	ldr	ip, [r4]
  5f2c70:	e3a02004 	mov	r2, #4	; 0x4
  5f2c74:	e3a03000 	mov	r3, #0	; 0x0
  5f2c78:	e1a00004 	mov	r0, r4
  5f2c7c:	e1a01007 	mov	r1, r7
  5f2c80:	e1a0e00f 	mov	lr, pc
  5f2c84:	e59cf014 	ldr	pc, [ip, #20]
  5f2c88:	e1a00007 	mov	r0, r7
  5f2c8c:	ebfd54cd 	bl	547fc8 <_ZN6Endian22SwapFromLittleToSystemIiEEvPT_>
  5f2c90:	e594c000 	ldr	ip, [r4]
  5f2c94:	e3a02004 	mov	r2, #4	; 0x4
  5f2c98:	e3a03000 	mov	r3, #0	; 0x0
  5f2c9c:	e1a00004 	mov	r0, r4
  5f2ca0:	e1a01006 	mov	r1, r6
  5f2ca4:	e1a0e00f 	mov	lr, pc
  5f2ca8:	e59cf014 	ldr	pc, [ip, #20]
  5f2cac:	e2857020 	add	r7, r5, #32	; 0x20
  5f2cb0:	e1a00006 	mov	r0, r6
  5f2cb4:	e2855024 	add	r5, r5, #36	; 0x24
  5f2cb8:	ebfd54c2 	bl	547fc8 <_ZN6Endian22SwapFromLittleToSystemIiEEvPT_>
  5f2cbc:	e594c000 	ldr	ip, [r4]
  5f2cc0:	e3a02004 	mov	r2, #4	; 0x4
  5f2cc4:	e3a03000 	mov	r3, #0	; 0x0
  5f2cc8:	e1a00004 	mov	r0, r4
  5f2ccc:	e1a01007 	mov	r1, r7
  5f2cd0:	e1a0e00f 	mov	lr, pc
  5f2cd4:	e59cf014 	ldr	pc, [ip, #20]
  5f2cd8:	e1a00007 	mov	r0, r7
  5f2cdc:	ebfd54b9 	bl	547fc8 <_ZN6Endian22SwapFromLittleToSystemIiEEvPT_>
  5f2ce0:	e1a00004 	mov	r0, r4
  5f2ce4:	e594c000 	ldr	ip, [r4]
  5f2ce8:	e1a01005 	mov	r1, r5
  5f2cec:	e3a02004 	mov	r2, #4	; 0x4
  5f2cf0:	e3a03000 	mov	r3, #0	; 0x0
  5f2cf4:	e1a0e00f 	mov	lr, pc
  5f2cf8:	e59cf014 	ldr	pc, [ip, #20]
  5f2cfc:	e1a00005 	mov	r0, r5
  5f2d00:	ebfd54b0 	bl	547fc8 <_ZN6Endian22SwapFromLittleToSystemIiEEvPT_>
  5f2d04:	e28dd014 	add	sp, sp, #20	; 0x14
  5f2d08:	e8bd80f0 	pop	{r4, r5, r6, r7, pc}
