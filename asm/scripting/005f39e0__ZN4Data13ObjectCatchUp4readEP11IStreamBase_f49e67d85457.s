/* _ZN4Data13ObjectCatchUp4readEP11IStreamBase
 * Data::ObjectCatchUp::read(IStreamBase*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 25802
 * Address: 0x005f39e0  Size: 0x1a4
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: ScriptCommand template argument:Data::ObjectCatchUp
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 25802
 * Status: analysis listing
 */

005f39e0 <_ZN4Data13ObjectCatchUp4readEP11IStreamBase>:
  5f39e0:	e92d40f0 	push	{r4, r5, r6, r7, lr}
  5f39e4:	e1a04001 	mov	r4, r1
  5f39e8:	e24dd014 	sub	sp, sp, #20	; 0x14
  5f39ec:	e2801004 	add	r1, r0, #4	; 0x4
  5f39f0:	e3a03000 	mov	r3, #0	; 0x0
  5f39f4:	e1a05000 	mov	r5, r0
  5f39f8:	e594c000 	ldr	ip, [r4]
  5f39fc:	e1a00004 	mov	r0, r4
  5f3a00:	e3a02004 	mov	r2, #4	; 0x4
  5f3a04:	e1a0e00f 	mov	lr, pc
  5f3a08:	e59cf014 	ldr	pc, [ip, #20]
  5f3a0c:	e3a03001 	mov	r3, #1	; 0x1
  5f3a10:	e3530000 	cmp	r3, #0	; 0x0
  5f3a14:	e58d3004 	str	r3, [sp, #4]
  5f3a18:	1a00000f 	bne	5f3a5c <_ZN4Data13ObjectCatchUp4readEP11IStreamBase+0x7c>
  5f3a1c:	e2853005 	add	r3, r5, #5	; 0x5
  5f3a20:	e2852006 	add	r2, r5, #6	; 0x6
  5f3a24:	e5d20001 	ldrb	r0, [r2, #1]
  5f3a28:	e1530002 	cmp	r3, r2
  5f3a2c:	e5531001 	ldrb	r1, [r3, #-1]
  5f3a30:	e0201001 	eor	r1, r0, r1
  5f3a34:	e5431001 	strb	r1, [r3, #-1]
  5f3a38:	e5d20001 	ldrb	r0, [r2, #1]
  5f3a3c:	e0211000 	eor	r1, r1, r0
  5f3a40:	e5c21001 	strb	r1, [r2, #1]
  5f3a44:	e5530001 	ldrb	r0, [r3, #-1]
  5f3a48:	e2422001 	sub	r2, r2, #1	; 0x1
  5f3a4c:	e0211000 	eor	r1, r1, r0
  5f3a50:	e5431001 	strb	r1, [r3, #-1]
  5f3a54:	e2833001 	add	r3, r3, #1	; 0x1
  5f3a58:	3afffff1 	bcc	5f3a24 <_ZN4Data13ObjectCatchUp4readEP11IStreamBase+0x44>
  5f3a5c:	e2857008 	add	r7, r5, #8	; 0x8
  5f3a60:	e594c000 	ldr	ip, [r4]
  5f3a64:	e3a02004 	mov	r2, #4	; 0x4
  5f3a68:	e3a03000 	mov	r3, #0	; 0x0
  5f3a6c:	e1a00004 	mov	r0, r4
  5f3a70:	e1a01007 	mov	r1, r7
  5f3a74:	e1a0e00f 	mov	lr, pc
  5f3a78:	e59cf014 	ldr	pc, [ip, #20]
  5f3a7c:	e285600c 	add	r6, r5, #12	; 0xc
  5f3a80:	e1a00007 	mov	r0, r7
  5f3a84:	e2857010 	add	r7, r5, #16	; 0x10
  5f3a88:	ebfd514e 	bl	547fc8 <_ZN6Endian22SwapFromLittleToSystemIiEEvPT_>
  5f3a8c:	e594c000 	ldr	ip, [r4]
  5f3a90:	e3a02004 	mov	r2, #4	; 0x4
  5f3a94:	e3a03000 	mov	r3, #0	; 0x0
  5f3a98:	e1a00004 	mov	r0, r4
  5f3a9c:	e1a01006 	mov	r1, r6
  5f3aa0:	e1a0e00f 	mov	lr, pc
  5f3aa4:	e59cf014 	ldr	pc, [ip, #20]
  5f3aa8:	e1a00006 	mov	r0, r6
  5f3aac:	ebfd5145 	bl	547fc8 <_ZN6Endian22SwapFromLittleToSystemIiEEvPT_>
  5f3ab0:	e594c000 	ldr	ip, [r4]
  5f3ab4:	e3a02004 	mov	r2, #4	; 0x4
  5f3ab8:	e3a03000 	mov	r3, #0	; 0x0
  5f3abc:	e1a00004 	mov	r0, r4
  5f3ac0:	e1a01007 	mov	r1, r7
  5f3ac4:	e1a0e00f 	mov	lr, pc
  5f3ac8:	e59cf014 	ldr	pc, [ip, #20]
  5f3acc:	e28d600c 	add	r6, sp, #12	; 0xc
  5f3ad0:	e1a00007 	mov	r0, r7
  5f3ad4:	e2857014 	add	r7, r5, #20	; 0x14
  5f3ad8:	ebfd513a 	bl	547fc8 <_ZN6Endian22SwapFromLittleToSystemIiEEvPT_>
  5f3adc:	e594c000 	ldr	ip, [r4]
  5f3ae0:	e3a02004 	mov	r2, #4	; 0x4
  5f3ae4:	e3a03000 	mov	r3, #0	; 0x0
  5f3ae8:	e1a00004 	mov	r0, r4
  5f3aec:	e1a01006 	mov	r1, r6
  5f3af0:	e1a0e00f 	mov	lr, pc
  5f3af4:	e59cf014 	ldr	pc, [ip, #20]
  5f3af8:	e1a00006 	mov	r0, r6
  5f3afc:	eb0089a7 	bl	6161a0 <_ZN6Endian22SwapFromLittleToSystemIjEEvPT_>
  5f3b00:	e59d100c 	ldr	r1, [sp, #12]
  5f3b04:	e1a00007 	mov	r0, r7
  5f3b08:	e28d6008 	add	r6, sp, #8	; 0x8
  5f3b0c:	ebfd5385 	bl	548928 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE6resizeEj>
  5f3b10:	e1a00007 	mov	r0, r7
  5f3b14:	eb0090f2 	bl	617ee4 <_ZN13ScriptCommandIN4Data11ActorAttackEE8readDataEP11IStreamBase+0x334>
  5f3b18:	e59d200c 	ldr	r2, [sp, #12]
  5f3b1c:	e3a03000 	mov	r3, #0	; 0x0
  5f3b20:	e2855018 	add	r5, r5, #24	; 0x18
  5f3b24:	e1a01000 	mov	r1, r0
  5f3b28:	e1a00004 	mov	r0, r4
  5f3b2c:	ebf66e3b 	bl	38f420 <_ZN12StreamReader12readStringExEP11IStreamBasePcy>
  5f3b30:	e3a02004 	mov	r2, #4	; 0x4
  5f3b34:	e3a03000 	mov	r3, #0	; 0x0
  5f3b38:	e594c000 	ldr	ip, [r4]
  5f3b3c:	e1a00004 	mov	r0, r4
  5f3b40:	e1a01006 	mov	r1, r6
  5f3b44:	e1a0e00f 	mov	lr, pc
  5f3b48:	e59cf014 	ldr	pc, [ip, #20]
  5f3b4c:	e1a00006 	mov	r0, r6
  5f3b50:	eb008992 	bl	6161a0 <_ZN6Endian22SwapFromLittleToSystemIjEEvPT_>
  5f3b54:	e59d1008 	ldr	r1, [sp, #8]
  5f3b58:	e1a00005 	mov	r0, r5
  5f3b5c:	ebfd5371 	bl	548928 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE6resizeEj>
  5f3b60:	e1a00005 	mov	r0, r5
  5f3b64:	eb0090de 	bl	617ee4 <_ZN13ScriptCommandIN4Data11ActorAttackEE8readDataEP11IStreamBase+0x334>
  5f3b68:	e59d2008 	ldr	r2, [sp, #8]
  5f3b6c:	e3a03000 	mov	r3, #0	; 0x0
  5f3b70:	e1a01000 	mov	r1, r0
  5f3b74:	e1a00004 	mov	r0, r4
  5f3b78:	ebf66e28 	bl	38f420 <_ZN12StreamReader12readStringExEP11IStreamBasePcy>
  5f3b7c:	e28dd014 	add	sp, sp, #20	; 0x14
  5f3b80:	e8bd80f0 	pop	{r4, r5, r6, r7, pc}
