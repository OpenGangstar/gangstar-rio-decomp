/* _ZN4Data13ActorMeleeHit4readEP11IStreamBase
 * Data::ActorMeleeHit::read(IStreamBase*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 12189
 * Address: 0x005eedc0  Size: 0xd8
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: ScriptCommand template argument:Data::ActorMeleeHit
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 12189
 * Status: analysis listing
 */

005eedc0 <_ZN4Data13ActorMeleeHit4readEP11IStreamBase>:
  5eedc0:	e92d4070 	push	{r4, r5, r6, lr}
  5eedc4:	e1a04001 	mov	r4, r1
  5eedc8:	e24dd008 	sub	sp, sp, #8	; 0x8
  5eedcc:	e2801004 	add	r1, r0, #4	; 0x4
  5eedd0:	e3a03000 	mov	r3, #0	; 0x0
  5eedd4:	e1a05000 	mov	r5, r0
  5eedd8:	e594c000 	ldr	ip, [r4]
  5eeddc:	e1a00004 	mov	r0, r4
  5eede0:	e3a02004 	mov	r2, #4	; 0x4
  5eede4:	e1a0e00f 	mov	lr, pc
  5eede8:	e59cf014 	ldr	pc, [ip, #20]
  5eedec:	e3a03001 	mov	r3, #1	; 0x1
  5eedf0:	e3530000 	cmp	r3, #0	; 0x0
  5eedf4:	e58d3000 	str	r3, [sp]
  5eedf8:	1a00000f 	bne	5eee3c <_ZN4Data13ActorMeleeHit4readEP11IStreamBase+0x7c>
  5eedfc:	e2853005 	add	r3, r5, #5	; 0x5
  5eee00:	e2852006 	add	r2, r5, #6	; 0x6
  5eee04:	e5d20001 	ldrb	r0, [r2, #1]
  5eee08:	e1530002 	cmp	r3, r2
  5eee0c:	e5531001 	ldrb	r1, [r3, #-1]
  5eee10:	e0201001 	eor	r1, r0, r1
  5eee14:	e5431001 	strb	r1, [r3, #-1]
  5eee18:	e5d20001 	ldrb	r0, [r2, #1]
  5eee1c:	e0211000 	eor	r1, r1, r0
  5eee20:	e5c21001 	strb	r1, [r2, #1]
  5eee24:	e5530001 	ldrb	r0, [r3, #-1]
  5eee28:	e2422001 	sub	r2, r2, #1	; 0x1
  5eee2c:	e0211000 	eor	r1, r1, r0
  5eee30:	e5431001 	strb	r1, [r3, #-1]
  5eee34:	e2833001 	add	r3, r3, #1	; 0x1
  5eee38:	3afffff1 	bcc	5eee04 <_ZN4Data13ActorMeleeHit4readEP11IStreamBase+0x44>
  5eee3c:	e28d6004 	add	r6, sp, #4	; 0x4
  5eee40:	e3a02004 	mov	r2, #4	; 0x4
  5eee44:	e3a03000 	mov	r3, #0	; 0x0
  5eee48:	e594c000 	ldr	ip, [r4]
  5eee4c:	e1a00004 	mov	r0, r4
  5eee50:	e1a01006 	mov	r1, r6
  5eee54:	e1a0e00f 	mov	lr, pc
  5eee58:	e59cf014 	ldr	pc, [ip, #20]
  5eee5c:	e2855008 	add	r5, r5, #8	; 0x8
  5eee60:	e1a00006 	mov	r0, r6
  5eee64:	eb009ccd 	bl	6161a0 <_ZN6Endian22SwapFromLittleToSystemIjEEvPT_>
  5eee68:	e59d1004 	ldr	r1, [sp, #4]
  5eee6c:	e1a00005 	mov	r0, r5
  5eee70:	ebfd66ac 	bl	548928 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE6resizeEj>
  5eee74:	e1a00005 	mov	r0, r5
  5eee78:	eb00a419 	bl	617ee4 <_ZN13ScriptCommandIN4Data11ActorAttackEE8readDataEP11IStreamBase+0x334>
  5eee7c:	e59d2004 	ldr	r2, [sp, #4]
  5eee80:	e3a03000 	mov	r3, #0	; 0x0
  5eee84:	e1a01000 	mov	r1, r0
  5eee88:	e1a00004 	mov	r0, r4
  5eee8c:	ebf68163 	bl	38f420 <_ZN12StreamReader12readStringExEP11IStreamBasePcy>
  5eee90:	e28dd008 	add	sp, sp, #8	; 0x8
  5eee94:	e8bd8070 	pop	{r4, r5, r6, pc}
