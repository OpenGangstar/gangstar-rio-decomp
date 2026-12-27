/* _ZN4Data23ActorSetDetectionRadius4readEP11IStreamBase
 * Data::ActorSetDetectionRadius::read(IStreamBase*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 21515
 * Address: 0x005efd3c  Size: 0x100
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: ScriptCommand template argument:Data::ActorSetDetectionRadius
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 21515
 * Status: analysis listing
 */

005efd3c <_ZN4Data23ActorSetDetectionRadius4readEP11IStreamBase>:
  5efd3c:	e92d4070 	push	{r4, r5, r6, lr}
  5efd40:	e2806004 	add	r6, r0, #4	; 0x4
  5efd44:	e24dd008 	sub	sp, sp, #8	; 0x8
  5efd48:	e591c000 	ldr	ip, [r1]
  5efd4c:	e1a04001 	mov	r4, r1
  5efd50:	e3a02004 	mov	r2, #4	; 0x4
  5efd54:	e3a03000 	mov	r3, #0	; 0x0
  5efd58:	e1a05000 	mov	r5, r0
  5efd5c:	e1a00001 	mov	r0, r1
  5efd60:	e1a01006 	mov	r1, r6
  5efd64:	e1a0e00f 	mov	lr, pc
  5efd68:	e59cf014 	ldr	pc, [ip, #20]
  5efd6c:	e1a00006 	mov	r0, r6
  5efd70:	ebfd6094 	bl	547fc8 <_ZN6Endian22SwapFromLittleToSystemIiEEvPT_>
  5efd74:	e3a03000 	mov	r3, #0	; 0x0
  5efd78:	e594c000 	ldr	ip, [r4]
  5efd7c:	e1a00004 	mov	r0, r4
  5efd80:	e2851008 	add	r1, r5, #8	; 0x8
  5efd84:	e3a02004 	mov	r2, #4	; 0x4
  5efd88:	e1a0e00f 	mov	lr, pc
  5efd8c:	e59cf014 	ldr	pc, [ip, #20]
  5efd90:	e3a03001 	mov	r3, #1	; 0x1
  5efd94:	e3530000 	cmp	r3, #0	; 0x0
  5efd98:	e58d3000 	str	r3, [sp]
  5efd9c:	1a00000f 	bne	5efde0 <_ZN4Data23ActorSetDetectionRadius4readEP11IStreamBase+0xa4>
  5efda0:	e2853009 	add	r3, r5, #9	; 0x9
  5efda4:	e285200a 	add	r2, r5, #10	; 0xa
  5efda8:	e5d20001 	ldrb	r0, [r2, #1]
  5efdac:	e1530002 	cmp	r3, r2
  5efdb0:	e5531001 	ldrb	r1, [r3, #-1]
  5efdb4:	e0201001 	eor	r1, r0, r1
  5efdb8:	e5431001 	strb	r1, [r3, #-1]
  5efdbc:	e5d20001 	ldrb	r0, [r2, #1]
  5efdc0:	e0211000 	eor	r1, r1, r0
  5efdc4:	e5c21001 	strb	r1, [r2, #1]
  5efdc8:	e5530001 	ldrb	r0, [r3, #-1]
  5efdcc:	e2422001 	sub	r2, r2, #1	; 0x1
  5efdd0:	e0211000 	eor	r1, r1, r0
  5efdd4:	e5431001 	strb	r1, [r3, #-1]
  5efdd8:	e2833001 	add	r3, r3, #1	; 0x1
  5efddc:	3afffff1 	bcc	5efda8 <_ZN4Data23ActorSetDetectionRadius4readEP11IStreamBase+0x6c>
  5efde0:	e28d6004 	add	r6, sp, #4	; 0x4
  5efde4:	e3a02004 	mov	r2, #4	; 0x4
  5efde8:	e3a03000 	mov	r3, #0	; 0x0
  5efdec:	e594c000 	ldr	ip, [r4]
  5efdf0:	e1a00004 	mov	r0, r4
  5efdf4:	e1a01006 	mov	r1, r6
  5efdf8:	e1a0e00f 	mov	lr, pc
  5efdfc:	e59cf014 	ldr	pc, [ip, #20]
  5efe00:	e285500c 	add	r5, r5, #12	; 0xc
  5efe04:	e1a00006 	mov	r0, r6
  5efe08:	eb0098e4 	bl	6161a0 <_ZN6Endian22SwapFromLittleToSystemIjEEvPT_>
  5efe0c:	e59d1004 	ldr	r1, [sp, #4]
  5efe10:	e1a00005 	mov	r0, r5
  5efe14:	ebfd62c3 	bl	548928 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE6resizeEj>
  5efe18:	e1a00005 	mov	r0, r5
  5efe1c:	eb00a030 	bl	617ee4 <_ZN13ScriptCommandIN4Data11ActorAttackEE8readDataEP11IStreamBase+0x334>
  5efe20:	e59d2004 	ldr	r2, [sp, #4]
  5efe24:	e3a03000 	mov	r3, #0	; 0x0
  5efe28:	e1a01000 	mov	r1, r0
  5efe2c:	e1a00004 	mov	r0, r4
  5efe30:	ebf67d7a 	bl	38f420 <_ZN12StreamReader12readStringExEP11IStreamBasePcy>
  5efe34:	e28dd008 	add	sp, sp, #8	; 0x8
  5efe38:	e8bd8070 	pop	{r4, r5, r6, pc}
