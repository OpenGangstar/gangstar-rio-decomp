/* _ZN4Data14SystemOpenMenu4readEP11IStreamBase
 * Data::SystemOpenMenu::read(IStreamBase*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 31770
 * Address: 0x005f8a3c  Size: 0xd8
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: ScriptCommand template argument:Data::SystemOpenMenu
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 31770
 * Status: analysis listing
 */

005f8a3c <_ZN4Data14SystemOpenMenu4readEP11IStreamBase>:
  5f8a3c:	e92d4070 	push	{r4, r5, r6, lr}
  5f8a40:	e1a04001 	mov	r4, r1
  5f8a44:	e24dd008 	sub	sp, sp, #8	; 0x8
  5f8a48:	e2801004 	add	r1, r0, #4	; 0x4
  5f8a4c:	e3a03000 	mov	r3, #0	; 0x0
  5f8a50:	e1a05000 	mov	r5, r0
  5f8a54:	e594c000 	ldr	ip, [r4]
  5f8a58:	e1a00004 	mov	r0, r4
  5f8a5c:	e3a02004 	mov	r2, #4	; 0x4
  5f8a60:	e1a0e00f 	mov	lr, pc
  5f8a64:	e59cf014 	ldr	pc, [ip, #20]
  5f8a68:	e3a03001 	mov	r3, #1	; 0x1
  5f8a6c:	e3530000 	cmp	r3, #0	; 0x0
  5f8a70:	e58d3000 	str	r3, [sp]
  5f8a74:	1a00000f 	bne	5f8ab8 <_ZN4Data14SystemOpenMenu4readEP11IStreamBase+0x7c>
  5f8a78:	e2853005 	add	r3, r5, #5	; 0x5
  5f8a7c:	e2852006 	add	r2, r5, #6	; 0x6
  5f8a80:	e5d20001 	ldrb	r0, [r2, #1]
  5f8a84:	e1530002 	cmp	r3, r2
  5f8a88:	e5531001 	ldrb	r1, [r3, #-1]
  5f8a8c:	e0201001 	eor	r1, r0, r1
  5f8a90:	e5431001 	strb	r1, [r3, #-1]
  5f8a94:	e5d20001 	ldrb	r0, [r2, #1]
  5f8a98:	e0211000 	eor	r1, r1, r0
  5f8a9c:	e5c21001 	strb	r1, [r2, #1]
  5f8aa0:	e5530001 	ldrb	r0, [r3, #-1]
  5f8aa4:	e2422001 	sub	r2, r2, #1	; 0x1
  5f8aa8:	e0211000 	eor	r1, r1, r0
  5f8aac:	e5431001 	strb	r1, [r3, #-1]
  5f8ab0:	e2833001 	add	r3, r3, #1	; 0x1
  5f8ab4:	3afffff1 	bcc	5f8a80 <_ZN4Data14SystemOpenMenu4readEP11IStreamBase+0x44>
  5f8ab8:	e28d6004 	add	r6, sp, #4	; 0x4
  5f8abc:	e3a02004 	mov	r2, #4	; 0x4
  5f8ac0:	e3a03000 	mov	r3, #0	; 0x0
  5f8ac4:	e594c000 	ldr	ip, [r4]
  5f8ac8:	e1a00004 	mov	r0, r4
  5f8acc:	e1a01006 	mov	r1, r6
  5f8ad0:	e1a0e00f 	mov	lr, pc
  5f8ad4:	e59cf014 	ldr	pc, [ip, #20]
  5f8ad8:	e2855008 	add	r5, r5, #8	; 0x8
  5f8adc:	e1a00006 	mov	r0, r6
  5f8ae0:	eb0075ae 	bl	6161a0 <_ZN6Endian22SwapFromLittleToSystemIjEEvPT_>
  5f8ae4:	e59d1004 	ldr	r1, [sp, #4]
  5f8ae8:	e1a00005 	mov	r0, r5
  5f8aec:	ebfd3f8d 	bl	548928 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE6resizeEj>
  5f8af0:	e1a00005 	mov	r0, r5
  5f8af4:	eb007cfa 	bl	617ee4 <_ZN13ScriptCommandIN4Data11ActorAttackEE8readDataEP11IStreamBase+0x334>
  5f8af8:	e59d2004 	ldr	r2, [sp, #4]
  5f8afc:	e3a03000 	mov	r3, #0	; 0x0
  5f8b00:	e1a01000 	mov	r1, r0
  5f8b04:	e1a00004 	mov	r0, r4
  5f8b08:	ebf65a44 	bl	38f420 <_ZN12StreamReader12readStringExEP11IStreamBasePcy>
  5f8b0c:	e28dd008 	add	sp, sp, #8	; 0x8
  5f8b10:	e8bd8070 	pop	{r4, r5, r6, pc}
