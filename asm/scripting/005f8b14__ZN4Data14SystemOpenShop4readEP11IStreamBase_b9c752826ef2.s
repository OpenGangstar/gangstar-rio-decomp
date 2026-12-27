/* _ZN4Data14SystemOpenShop4readEP11IStreamBase
 * Data::SystemOpenShop::read(IStreamBase*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 1259
 * Address: 0x005f8b14  Size: 0xd8
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: ScriptCommand template argument:Data::SystemOpenShop
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 1259
 * Status: analysis listing
 */

005f8b14 <_ZN4Data14SystemOpenShop4readEP11IStreamBase>:
  5f8b14:	e92d4070 	push	{r4, r5, r6, lr}
  5f8b18:	e1a04001 	mov	r4, r1
  5f8b1c:	e24dd008 	sub	sp, sp, #8	; 0x8
  5f8b20:	e2801004 	add	r1, r0, #4	; 0x4
  5f8b24:	e3a03000 	mov	r3, #0	; 0x0
  5f8b28:	e1a05000 	mov	r5, r0
  5f8b2c:	e594c000 	ldr	ip, [r4]
  5f8b30:	e1a00004 	mov	r0, r4
  5f8b34:	e3a02004 	mov	r2, #4	; 0x4
  5f8b38:	e1a0e00f 	mov	lr, pc
  5f8b3c:	e59cf014 	ldr	pc, [ip, #20]
  5f8b40:	e3a03001 	mov	r3, #1	; 0x1
  5f8b44:	e3530000 	cmp	r3, #0	; 0x0
  5f8b48:	e58d3000 	str	r3, [sp]
  5f8b4c:	1a00000f 	bne	5f8b90 <_ZN4Data14SystemOpenShop4readEP11IStreamBase+0x7c>
  5f8b50:	e2853005 	add	r3, r5, #5	; 0x5
  5f8b54:	e2852006 	add	r2, r5, #6	; 0x6
  5f8b58:	e5d20001 	ldrb	r0, [r2, #1]
  5f8b5c:	e1530002 	cmp	r3, r2
  5f8b60:	e5531001 	ldrb	r1, [r3, #-1]
  5f8b64:	e0201001 	eor	r1, r0, r1
  5f8b68:	e5431001 	strb	r1, [r3, #-1]
  5f8b6c:	e5d20001 	ldrb	r0, [r2, #1]
  5f8b70:	e0211000 	eor	r1, r1, r0
  5f8b74:	e5c21001 	strb	r1, [r2, #1]
  5f8b78:	e5530001 	ldrb	r0, [r3, #-1]
  5f8b7c:	e2422001 	sub	r2, r2, #1	; 0x1
  5f8b80:	e0211000 	eor	r1, r1, r0
  5f8b84:	e5431001 	strb	r1, [r3, #-1]
  5f8b88:	e2833001 	add	r3, r3, #1	; 0x1
  5f8b8c:	3afffff1 	bcc	5f8b58 <_ZN4Data14SystemOpenShop4readEP11IStreamBase+0x44>
  5f8b90:	e28d6004 	add	r6, sp, #4	; 0x4
  5f8b94:	e3a02004 	mov	r2, #4	; 0x4
  5f8b98:	e3a03000 	mov	r3, #0	; 0x0
  5f8b9c:	e594c000 	ldr	ip, [r4]
  5f8ba0:	e1a00004 	mov	r0, r4
  5f8ba4:	e1a01006 	mov	r1, r6
  5f8ba8:	e1a0e00f 	mov	lr, pc
  5f8bac:	e59cf014 	ldr	pc, [ip, #20]
  5f8bb0:	e2855008 	add	r5, r5, #8	; 0x8
  5f8bb4:	e1a00006 	mov	r0, r6
  5f8bb8:	eb007578 	bl	6161a0 <_ZN6Endian22SwapFromLittleToSystemIjEEvPT_>
  5f8bbc:	e59d1004 	ldr	r1, [sp, #4]
  5f8bc0:	e1a00005 	mov	r0, r5
  5f8bc4:	ebfd3f57 	bl	548928 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE6resizeEj>
  5f8bc8:	e1a00005 	mov	r0, r5
  5f8bcc:	eb007cc4 	bl	617ee4 <_ZN13ScriptCommandIN4Data11ActorAttackEE8readDataEP11IStreamBase+0x334>
  5f8bd0:	e59d2004 	ldr	r2, [sp, #4]
  5f8bd4:	e3a03000 	mov	r3, #0	; 0x0
  5f8bd8:	e1a01000 	mov	r1, r0
  5f8bdc:	e1a00004 	mov	r0, r4
  5f8be0:	ebf65a0e 	bl	38f420 <_ZN12StreamReader12readStringExEP11IStreamBasePcy>
  5f8be4:	e28dd008 	add	sp, sp, #8	; 0x8
  5f8be8:	e8bd8070 	pop	{r4, r5, r6, pc}
