/* _ZN4Data16ActorMeleeAttack4readEP11IStreamBase
 * Data::ActorMeleeAttack::read(IStreamBase*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 33125
 * Address: 0x005eece8  Size: 0xd8
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: ScriptCommand template argument:Data::ActorMeleeAttack
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 33125
 * Status: analysis listing
 */

005eece8 <_ZN4Data16ActorMeleeAttack4readEP11IStreamBase>:
  5eece8:	e92d4070 	push	{r4, r5, r6, lr}
  5eecec:	e1a04001 	mov	r4, r1
  5eecf0:	e24dd008 	sub	sp, sp, #8	; 0x8
  5eecf4:	e2801004 	add	r1, r0, #4	; 0x4
  5eecf8:	e3a03000 	mov	r3, #0	; 0x0
  5eecfc:	e1a05000 	mov	r5, r0
  5eed00:	e594c000 	ldr	ip, [r4]
  5eed04:	e1a00004 	mov	r0, r4
  5eed08:	e3a02004 	mov	r2, #4	; 0x4
  5eed0c:	e1a0e00f 	mov	lr, pc
  5eed10:	e59cf014 	ldr	pc, [ip, #20]
  5eed14:	e3a03001 	mov	r3, #1	; 0x1
  5eed18:	e3530000 	cmp	r3, #0	; 0x0
  5eed1c:	e58d3000 	str	r3, [sp]
  5eed20:	1a00000f 	bne	5eed64 <_ZN4Data16ActorMeleeAttack4readEP11IStreamBase+0x7c>
  5eed24:	e2853005 	add	r3, r5, #5	; 0x5
  5eed28:	e2852006 	add	r2, r5, #6	; 0x6
  5eed2c:	e5d20001 	ldrb	r0, [r2, #1]
  5eed30:	e1530002 	cmp	r3, r2
  5eed34:	e5531001 	ldrb	r1, [r3, #-1]
  5eed38:	e0201001 	eor	r1, r0, r1
  5eed3c:	e5431001 	strb	r1, [r3, #-1]
  5eed40:	e5d20001 	ldrb	r0, [r2, #1]
  5eed44:	e0211000 	eor	r1, r1, r0
  5eed48:	e5c21001 	strb	r1, [r2, #1]
  5eed4c:	e5530001 	ldrb	r0, [r3, #-1]
  5eed50:	e2422001 	sub	r2, r2, #1	; 0x1
  5eed54:	e0211000 	eor	r1, r1, r0
  5eed58:	e5431001 	strb	r1, [r3, #-1]
  5eed5c:	e2833001 	add	r3, r3, #1	; 0x1
  5eed60:	3afffff1 	bcc	5eed2c <_ZN4Data16ActorMeleeAttack4readEP11IStreamBase+0x44>
  5eed64:	e28d6004 	add	r6, sp, #4	; 0x4
  5eed68:	e3a02004 	mov	r2, #4	; 0x4
  5eed6c:	e3a03000 	mov	r3, #0	; 0x0
  5eed70:	e594c000 	ldr	ip, [r4]
  5eed74:	e1a00004 	mov	r0, r4
  5eed78:	e1a01006 	mov	r1, r6
  5eed7c:	e1a0e00f 	mov	lr, pc
  5eed80:	e59cf014 	ldr	pc, [ip, #20]
  5eed84:	e2855008 	add	r5, r5, #8	; 0x8
  5eed88:	e1a00006 	mov	r0, r6
  5eed8c:	eb009d03 	bl	6161a0 <_ZN6Endian22SwapFromLittleToSystemIjEEvPT_>
  5eed90:	e59d1004 	ldr	r1, [sp, #4]
  5eed94:	e1a00005 	mov	r0, r5
  5eed98:	ebfd66e2 	bl	548928 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE6resizeEj>
  5eed9c:	e1a00005 	mov	r0, r5
  5eeda0:	eb00a44f 	bl	617ee4 <_ZN13ScriptCommandIN4Data11ActorAttackEE8readDataEP11IStreamBase+0x334>
  5eeda4:	e59d2004 	ldr	r2, [sp, #4]
  5eeda8:	e3a03000 	mov	r3, #0	; 0x0
  5eedac:	e1a01000 	mov	r1, r0
  5eedb0:	e1a00004 	mov	r0, r4
  5eedb4:	ebf68199 	bl	38f420 <_ZN12StreamReader12readStringExEP11IStreamBasePcy>
  5eedb8:	e28dd008 	add	sp, sp, #8	; 0x8
  5eedbc:	e8bd8070 	pop	{r4, r5, r6, pc}
