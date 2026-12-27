/* _ZN4Data14ActorMeleeKick4readEP11IStreamBase
 * Data::ActorMeleeKick::read(IStreamBase*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 27976
 * Address: 0x005eee98  Size: 0xd8
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: ScriptCommand template argument:Data::ActorMeleeKick
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 27976
 * Status: analysis listing
 */

005eee98 <_ZN4Data14ActorMeleeKick4readEP11IStreamBase>:
  5eee98:	e92d4070 	push	{r4, r5, r6, lr}
  5eee9c:	e1a04001 	mov	r4, r1
  5eeea0:	e24dd008 	sub	sp, sp, #8	; 0x8
  5eeea4:	e2801004 	add	r1, r0, #4	; 0x4
  5eeea8:	e3a03000 	mov	r3, #0	; 0x0
  5eeeac:	e1a05000 	mov	r5, r0
  5eeeb0:	e594c000 	ldr	ip, [r4]
  5eeeb4:	e1a00004 	mov	r0, r4
  5eeeb8:	e3a02004 	mov	r2, #4	; 0x4
  5eeebc:	e1a0e00f 	mov	lr, pc
  5eeec0:	e59cf014 	ldr	pc, [ip, #20]
  5eeec4:	e3a03001 	mov	r3, #1	; 0x1
  5eeec8:	e3530000 	cmp	r3, #0	; 0x0
  5eeecc:	e58d3000 	str	r3, [sp]
  5eeed0:	1a00000f 	bne	5eef14 <_ZN4Data14ActorMeleeKick4readEP11IStreamBase+0x7c>
  5eeed4:	e2853005 	add	r3, r5, #5	; 0x5
  5eeed8:	e2852006 	add	r2, r5, #6	; 0x6
  5eeedc:	e5d20001 	ldrb	r0, [r2, #1]
  5eeee0:	e1530002 	cmp	r3, r2
  5eeee4:	e5531001 	ldrb	r1, [r3, #-1]
  5eeee8:	e0201001 	eor	r1, r0, r1
  5eeeec:	e5431001 	strb	r1, [r3, #-1]
  5eeef0:	e5d20001 	ldrb	r0, [r2, #1]
  5eeef4:	e0211000 	eor	r1, r1, r0
  5eeef8:	e5c21001 	strb	r1, [r2, #1]
  5eeefc:	e5530001 	ldrb	r0, [r3, #-1]
  5eef00:	e2422001 	sub	r2, r2, #1	; 0x1
  5eef04:	e0211000 	eor	r1, r1, r0
  5eef08:	e5431001 	strb	r1, [r3, #-1]
  5eef0c:	e2833001 	add	r3, r3, #1	; 0x1
  5eef10:	3afffff1 	bcc	5eeedc <_ZN4Data14ActorMeleeKick4readEP11IStreamBase+0x44>
  5eef14:	e28d6004 	add	r6, sp, #4	; 0x4
  5eef18:	e3a02004 	mov	r2, #4	; 0x4
  5eef1c:	e3a03000 	mov	r3, #0	; 0x0
  5eef20:	e594c000 	ldr	ip, [r4]
  5eef24:	e1a00004 	mov	r0, r4
  5eef28:	e1a01006 	mov	r1, r6
  5eef2c:	e1a0e00f 	mov	lr, pc
  5eef30:	e59cf014 	ldr	pc, [ip, #20]
  5eef34:	e2855008 	add	r5, r5, #8	; 0x8
  5eef38:	e1a00006 	mov	r0, r6
  5eef3c:	eb009c97 	bl	6161a0 <_ZN6Endian22SwapFromLittleToSystemIjEEvPT_>
  5eef40:	e59d1004 	ldr	r1, [sp, #4]
  5eef44:	e1a00005 	mov	r0, r5
  5eef48:	ebfd6676 	bl	548928 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE6resizeEj>
  5eef4c:	e1a00005 	mov	r0, r5
  5eef50:	eb00a3e3 	bl	617ee4 <_ZN13ScriptCommandIN4Data11ActorAttackEE8readDataEP11IStreamBase+0x334>
  5eef54:	e59d2004 	ldr	r2, [sp, #4]
  5eef58:	e3a03000 	mov	r3, #0	; 0x0
  5eef5c:	e1a01000 	mov	r1, r0
  5eef60:	e1a00004 	mov	r0, r4
  5eef64:	ebf6812d 	bl	38f420 <_ZN12StreamReader12readStringExEP11IStreamBasePcy>
  5eef68:	e28dd008 	add	sp, sp, #8	; 0x8
  5eef6c:	e8bd8070 	pop	{r4, r5, r6, pc}
