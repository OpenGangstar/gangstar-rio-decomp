/* _ZN4Data14ActorSetWeapon4readEP11IStreamBase
 * Data::ActorSetWeapon::read(IStreamBase*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 14515
 * Address: 0x005f0a30  Size: 0x128
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: ScriptCommand template argument:Data::ActorSetWeapon
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 14515
 * Status: analysis listing
 */

005f0a30 <_ZN4Data14ActorSetWeapon4readEP11IStreamBase>:
  5f0a30:	e92d40f0 	push	{r4, r5, r6, r7, lr}
  5f0a34:	e1a04001 	mov	r4, r1
  5f0a38:	e24dd00c 	sub	sp, sp, #12	; 0xc
  5f0a3c:	e2801004 	add	r1, r0, #4	; 0x4
  5f0a40:	e3a03000 	mov	r3, #0	; 0x0
  5f0a44:	e1a05000 	mov	r5, r0
  5f0a48:	e594c000 	ldr	ip, [r4]
  5f0a4c:	e1a00004 	mov	r0, r4
  5f0a50:	e3a02004 	mov	r2, #4	; 0x4
  5f0a54:	e1a0e00f 	mov	lr, pc
  5f0a58:	e59cf014 	ldr	pc, [ip, #20]
  5f0a5c:	e3a03001 	mov	r3, #1	; 0x1
  5f0a60:	e3530000 	cmp	r3, #0	; 0x0
  5f0a64:	e58d3000 	str	r3, [sp]
  5f0a68:	1a00000f 	bne	5f0aac <_ZN4Data14ActorSetWeapon4readEP11IStreamBase+0x7c>
  5f0a6c:	e2853005 	add	r3, r5, #5	; 0x5
  5f0a70:	e2852006 	add	r2, r5, #6	; 0x6
  5f0a74:	e5d20001 	ldrb	r0, [r2, #1]
  5f0a78:	e1530002 	cmp	r3, r2
  5f0a7c:	e5531001 	ldrb	r1, [r3, #-1]
  5f0a80:	e0201001 	eor	r1, r0, r1
  5f0a84:	e5431001 	strb	r1, [r3, #-1]
  5f0a88:	e5d20001 	ldrb	r0, [r2, #1]
  5f0a8c:	e0211000 	eor	r1, r1, r0
  5f0a90:	e5c21001 	strb	r1, [r2, #1]
  5f0a94:	e5530001 	ldrb	r0, [r3, #-1]
  5f0a98:	e2422001 	sub	r2, r2, #1	; 0x1
  5f0a9c:	e0211000 	eor	r1, r1, r0
  5f0aa0:	e5431001 	strb	r1, [r3, #-1]
  5f0aa4:	e2833001 	add	r3, r3, #1	; 0x1
  5f0aa8:	3afffff1 	bcc	5f0a74 <_ZN4Data14ActorSetWeapon4readEP11IStreamBase+0x44>
  5f0aac:	e2857008 	add	r7, r5, #8	; 0x8
  5f0ab0:	e594c000 	ldr	ip, [r4]
  5f0ab4:	e3a02004 	mov	r2, #4	; 0x4
  5f0ab8:	e3a03000 	mov	r3, #0	; 0x0
  5f0abc:	e1a00004 	mov	r0, r4
  5f0ac0:	e1a01007 	mov	r1, r7
  5f0ac4:	e1a0e00f 	mov	lr, pc
  5f0ac8:	e59cf014 	ldr	pc, [ip, #20]
  5f0acc:	e28d6004 	add	r6, sp, #4	; 0x4
  5f0ad0:	e1a00007 	mov	r0, r7
  5f0ad4:	e285700c 	add	r7, r5, #12	; 0xc
  5f0ad8:	ebfd5d3a 	bl	547fc8 <_ZN6Endian22SwapFromLittleToSystemIiEEvPT_>
  5f0adc:	e594c000 	ldr	ip, [r4]
  5f0ae0:	e3a02004 	mov	r2, #4	; 0x4
  5f0ae4:	e3a03000 	mov	r3, #0	; 0x0
  5f0ae8:	e1a00004 	mov	r0, r4
  5f0aec:	e1a01006 	mov	r1, r6
  5f0af0:	e1a0e00f 	mov	lr, pc
  5f0af4:	e59cf014 	ldr	pc, [ip, #20]
  5f0af8:	e1a00006 	mov	r0, r6
  5f0afc:	eb0095a7 	bl	6161a0 <_ZN6Endian22SwapFromLittleToSystemIjEEvPT_>
  5f0b00:	e59d1004 	ldr	r1, [sp, #4]
  5f0b04:	e1a00007 	mov	r0, r7
  5f0b08:	e2855010 	add	r5, r5, #16	; 0x10
  5f0b0c:	ebfd5f85 	bl	548928 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE6resizeEj>
  5f0b10:	e1a00007 	mov	r0, r7
  5f0b14:	eb009cf2 	bl	617ee4 <_ZN13ScriptCommandIN4Data11ActorAttackEE8readDataEP11IStreamBase+0x334>
  5f0b18:	e59d2004 	ldr	r2, [sp, #4]
  5f0b1c:	e3a03000 	mov	r3, #0	; 0x0
  5f0b20:	e1a01000 	mov	r1, r0
  5f0b24:	e1a00004 	mov	r0, r4
  5f0b28:	ebf67a3c 	bl	38f420 <_ZN12StreamReader12readStringExEP11IStreamBasePcy>
  5f0b2c:	e1a00004 	mov	r0, r4
  5f0b30:	e594c000 	ldr	ip, [r4]
  5f0b34:	e1a01005 	mov	r1, r5
  5f0b38:	e3a02004 	mov	r2, #4	; 0x4
  5f0b3c:	e3a03000 	mov	r3, #0	; 0x0
  5f0b40:	e1a0e00f 	mov	lr, pc
  5f0b44:	e59cf014 	ldr	pc, [ip, #20]
  5f0b48:	e1a00005 	mov	r0, r5
  5f0b4c:	ebfd5d1d 	bl	547fc8 <_ZN6Endian22SwapFromLittleToSystemIiEEvPT_>
  5f0b50:	e28dd00c 	add	sp, sp, #12	; 0xc
  5f0b54:	e8bd80f0 	pop	{r4, r5, r6, r7, pc}
