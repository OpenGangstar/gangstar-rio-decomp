/* _ZN4Data17ActorAllowCatchup4readEP11IStreamBase
 * Data::ActorAllowCatchup::read(IStreamBase*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 28755
 * Address: 0x005ecb74  Size: 0xd8
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: ScriptCommand template argument:Data::ActorAllowCatchup
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 28755
 * Status: analysis listing
 */

005ecb74 <_ZN4Data17ActorAllowCatchup4readEP11IStreamBase>:
  5ecb74:	e92d4070 	push	{r4, r5, r6, lr}
  5ecb78:	e1a04001 	mov	r4, r1
  5ecb7c:	e24dd008 	sub	sp, sp, #8	; 0x8
  5ecb80:	e2801004 	add	r1, r0, #4	; 0x4
  5ecb84:	e3a03000 	mov	r3, #0	; 0x0
  5ecb88:	e1a05000 	mov	r5, r0
  5ecb8c:	e594c000 	ldr	ip, [r4]
  5ecb90:	e1a00004 	mov	r0, r4
  5ecb94:	e3a02004 	mov	r2, #4	; 0x4
  5ecb98:	e1a0e00f 	mov	lr, pc
  5ecb9c:	e59cf014 	ldr	pc, [ip, #20]
  5ecba0:	e3a03001 	mov	r3, #1	; 0x1
  5ecba4:	e3530000 	cmp	r3, #0	; 0x0
  5ecba8:	e58d3000 	str	r3, [sp]
  5ecbac:	1a00000f 	bne	5ecbf0 <_ZN4Data17ActorAllowCatchup4readEP11IStreamBase+0x7c>
  5ecbb0:	e2853005 	add	r3, r5, #5	; 0x5
  5ecbb4:	e2852006 	add	r2, r5, #6	; 0x6
  5ecbb8:	e5d20001 	ldrb	r0, [r2, #1]
  5ecbbc:	e1530002 	cmp	r3, r2
  5ecbc0:	e5531001 	ldrb	r1, [r3, #-1]
  5ecbc4:	e0201001 	eor	r1, r0, r1
  5ecbc8:	e5431001 	strb	r1, [r3, #-1]
  5ecbcc:	e5d20001 	ldrb	r0, [r2, #1]
  5ecbd0:	e0211000 	eor	r1, r1, r0
  5ecbd4:	e5c21001 	strb	r1, [r2, #1]
  5ecbd8:	e5530001 	ldrb	r0, [r3, #-1]
  5ecbdc:	e2422001 	sub	r2, r2, #1	; 0x1
  5ecbe0:	e0211000 	eor	r1, r1, r0
  5ecbe4:	e5431001 	strb	r1, [r3, #-1]
  5ecbe8:	e2833001 	add	r3, r3, #1	; 0x1
  5ecbec:	3afffff1 	bcc	5ecbb8 <_ZN4Data17ActorAllowCatchup4readEP11IStreamBase+0x44>
  5ecbf0:	e28d6004 	add	r6, sp, #4	; 0x4
  5ecbf4:	e3a02004 	mov	r2, #4	; 0x4
  5ecbf8:	e3a03000 	mov	r3, #0	; 0x0
  5ecbfc:	e594c000 	ldr	ip, [r4]
  5ecc00:	e1a00004 	mov	r0, r4
  5ecc04:	e1a01006 	mov	r1, r6
  5ecc08:	e1a0e00f 	mov	lr, pc
  5ecc0c:	e59cf014 	ldr	pc, [ip, #20]
  5ecc10:	e2855008 	add	r5, r5, #8	; 0x8
  5ecc14:	e1a00006 	mov	r0, r6
  5ecc18:	eb00a560 	bl	6161a0 <_ZN6Endian22SwapFromLittleToSystemIjEEvPT_>
  5ecc1c:	e59d1004 	ldr	r1, [sp, #4]
  5ecc20:	e1a00005 	mov	r0, r5
  5ecc24:	ebfd6f3f 	bl	548928 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE6resizeEj>
  5ecc28:	e1a00005 	mov	r0, r5
  5ecc2c:	eb00acac 	bl	617ee4 <_ZN13ScriptCommandIN4Data11ActorAttackEE8readDataEP11IStreamBase+0x334>
  5ecc30:	e59d2004 	ldr	r2, [sp, #4]
  5ecc34:	e3a03000 	mov	r3, #0	; 0x0
  5ecc38:	e1a01000 	mov	r1, r0
  5ecc3c:	e1a00004 	mov	r0, r4
  5ecc40:	ebf689f6 	bl	38f420 <_ZN12StreamReader12readStringExEP11IStreamBasePcy>
  5ecc44:	e28dd008 	add	sp, sp, #8	; 0x8
  5ecc48:	e8bd8070 	pop	{r4, r5, r6, pc}
