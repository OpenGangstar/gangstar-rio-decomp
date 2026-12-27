/* _ZN4Data15ActorSetFaction4readEP11IStreamBase
 * Data::ActorSetFaction::read(IStreamBase*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 33170
 * Address: 0x005efe3c  Size: 0x100
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: ScriptCommand template argument:Data::ActorSetFaction
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 33170
 * Status: analysis listing
 */

005efe3c <_ZN4Data15ActorSetFaction4readEP11IStreamBase>:
  5efe3c:	e92d40f0 	push	{r4, r5, r6, r7, lr}
  5efe40:	e1a04001 	mov	r4, r1
  5efe44:	e24dd00c 	sub	sp, sp, #12	; 0xc
  5efe48:	e2801004 	add	r1, r0, #4	; 0x4
  5efe4c:	e3a03000 	mov	r3, #0	; 0x0
  5efe50:	e1a05000 	mov	r5, r0
  5efe54:	e594c000 	ldr	ip, [r4]
  5efe58:	e1a00004 	mov	r0, r4
  5efe5c:	e3a02004 	mov	r2, #4	; 0x4
  5efe60:	e1a0e00f 	mov	lr, pc
  5efe64:	e59cf014 	ldr	pc, [ip, #20]
  5efe68:	e3a03001 	mov	r3, #1	; 0x1
  5efe6c:	e3530000 	cmp	r3, #0	; 0x0
  5efe70:	e58d3000 	str	r3, [sp]
  5efe74:	1a00000f 	bne	5efeb8 <_ZN4Data15ActorSetFaction4readEP11IStreamBase+0x7c>
  5efe78:	e2853005 	add	r3, r5, #5	; 0x5
  5efe7c:	e2852006 	add	r2, r5, #6	; 0x6
  5efe80:	e5d20001 	ldrb	r0, [r2, #1]
  5efe84:	e1530002 	cmp	r3, r2
  5efe88:	e5531001 	ldrb	r1, [r3, #-1]
  5efe8c:	e0201001 	eor	r1, r0, r1
  5efe90:	e5431001 	strb	r1, [r3, #-1]
  5efe94:	e5d20001 	ldrb	r0, [r2, #1]
  5efe98:	e0211000 	eor	r1, r1, r0
  5efe9c:	e5c21001 	strb	r1, [r2, #1]
  5efea0:	e5530001 	ldrb	r0, [r3, #-1]
  5efea4:	e2422001 	sub	r2, r2, #1	; 0x1
  5efea8:	e0211000 	eor	r1, r1, r0
  5efeac:	e5431001 	strb	r1, [r3, #-1]
  5efeb0:	e2833001 	add	r3, r3, #1	; 0x1
  5efeb4:	3afffff1 	bcc	5efe80 <_ZN4Data15ActorSetFaction4readEP11IStreamBase+0x44>
  5efeb8:	e2857008 	add	r7, r5, #8	; 0x8
  5efebc:	e594c000 	ldr	ip, [r4]
  5efec0:	e3a02004 	mov	r2, #4	; 0x4
  5efec4:	e3a03000 	mov	r3, #0	; 0x0
  5efec8:	e1a00004 	mov	r0, r4
  5efecc:	e1a01007 	mov	r1, r7
  5efed0:	e1a0e00f 	mov	lr, pc
  5efed4:	e59cf014 	ldr	pc, [ip, #20]
  5efed8:	e28d6004 	add	r6, sp, #4	; 0x4
  5efedc:	e1a00007 	mov	r0, r7
  5efee0:	e285500c 	add	r5, r5, #12	; 0xc
  5efee4:	ebfd6037 	bl	547fc8 <_ZN6Endian22SwapFromLittleToSystemIiEEvPT_>
  5efee8:	e3a02004 	mov	r2, #4	; 0x4
  5efeec:	e3a03000 	mov	r3, #0	; 0x0
  5efef0:	e594c000 	ldr	ip, [r4]
  5efef4:	e1a00004 	mov	r0, r4
  5efef8:	e1a01006 	mov	r1, r6
  5efefc:	e1a0e00f 	mov	lr, pc
  5eff00:	e59cf014 	ldr	pc, [ip, #20]
  5eff04:	e1a00006 	mov	r0, r6
  5eff08:	eb0098a4 	bl	6161a0 <_ZN6Endian22SwapFromLittleToSystemIjEEvPT_>
  5eff0c:	e59d1004 	ldr	r1, [sp, #4]
  5eff10:	e1a00005 	mov	r0, r5
  5eff14:	ebfd6283 	bl	548928 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE6resizeEj>
  5eff18:	e1a00005 	mov	r0, r5
  5eff1c:	eb009ff0 	bl	617ee4 <_ZN13ScriptCommandIN4Data11ActorAttackEE8readDataEP11IStreamBase+0x334>
  5eff20:	e59d2004 	ldr	r2, [sp, #4]
  5eff24:	e3a03000 	mov	r3, #0	; 0x0
  5eff28:	e1a01000 	mov	r1, r0
  5eff2c:	e1a00004 	mov	r0, r4
  5eff30:	ebf67d3a 	bl	38f420 <_ZN12StreamReader12readStringExEP11IStreamBasePcy>
  5eff34:	e28dd00c 	add	sp, sp, #12	; 0xc
  5eff38:	e8bd80f0 	pop	{r4, r5, r6, r7, pc}
