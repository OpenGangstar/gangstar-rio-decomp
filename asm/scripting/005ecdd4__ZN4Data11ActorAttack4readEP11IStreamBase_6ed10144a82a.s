/* _ZN4Data11ActorAttack4readEP11IStreamBase
 * Data::ActorAttack::read(IStreamBase*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 23612
 * Address: 0x005ecdd4  Size: 0x170
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: ScriptCommand template argument:Data::ActorAttack
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 23612
 * Status: analysis listing
 */

005ecdd4 <_ZN4Data11ActorAttack4readEP11IStreamBase>:
  5ecdd4:	e92d41f0 	push	{r4, r5, r6, r7, r8, lr}
  5ecdd8:	e1a04001 	mov	r4, r1
  5ecddc:	e24dd010 	sub	sp, sp, #16	; 0x10
  5ecde0:	e2801004 	add	r1, r0, #4	; 0x4
  5ecde4:	e3a03000 	mov	r3, #0	; 0x0
  5ecde8:	e1a05000 	mov	r5, r0
  5ecdec:	e594c000 	ldr	ip, [r4]
  5ecdf0:	e1a00004 	mov	r0, r4
  5ecdf4:	e3a02004 	mov	r2, #4	; 0x4
  5ecdf8:	e1a0e00f 	mov	lr, pc
  5ecdfc:	e59cf014 	ldr	pc, [ip, #20]
  5ece00:	e3a03001 	mov	r3, #1	; 0x1
  5ece04:	e3530000 	cmp	r3, #0	; 0x0
  5ece08:	e58d3004 	str	r3, [sp, #4]
  5ece0c:	1a00000f 	bne	5ece50 <_ZN4Data11ActorAttack4readEP11IStreamBase+0x7c>
  5ece10:	e2853005 	add	r3, r5, #5	; 0x5
  5ece14:	e2852006 	add	r2, r5, #6	; 0x6
  5ece18:	e5d20001 	ldrb	r0, [r2, #1]
  5ece1c:	e1520003 	cmp	r2, r3
  5ece20:	e5531001 	ldrb	r1, [r3, #-1]
  5ece24:	e0201001 	eor	r1, r0, r1
  5ece28:	e5431001 	strb	r1, [r3, #-1]
  5ece2c:	e5d20001 	ldrb	r0, [r2, #1]
  5ece30:	e0211000 	eor	r1, r1, r0
  5ece34:	e5c21001 	strb	r1, [r2, #1]
  5ece38:	e5530001 	ldrb	r0, [r3, #-1]
  5ece3c:	e2422001 	sub	r2, r2, #1	; 0x1
  5ece40:	e0211000 	eor	r1, r1, r0
  5ece44:	e5431001 	strb	r1, [r3, #-1]
  5ece48:	e2833001 	add	r3, r3, #1	; 0x1
  5ece4c:	8afffff1 	bhi	5ece18 <_ZN4Data11ActorAttack4readEP11IStreamBase+0x44>
  5ece50:	e285600c 	add	r6, r5, #12	; 0xc
  5ece54:	e594c000 	ldr	ip, [r4]
  5ece58:	e3a02001 	mov	r2, #1	; 0x1
  5ece5c:	e3a03000 	mov	r3, #0	; 0x0
  5ece60:	e1a00004 	mov	r0, r4
  5ece64:	e2851008 	add	r1, r5, #8	; 0x8
  5ece68:	e1a0e00f 	mov	lr, pc
  5ece6c:	e59cf014 	ldr	pc, [ip, #20]
  5ece70:	e594c000 	ldr	ip, [r4]
  5ece74:	e3a02004 	mov	r2, #4	; 0x4
  5ece78:	e3a03000 	mov	r3, #0	; 0x0
  5ece7c:	e1a00004 	mov	r0, r4
  5ece80:	e1a01006 	mov	r1, r6
  5ece84:	e1a0e00f 	mov	lr, pc
  5ece88:	e59cf014 	ldr	pc, [ip, #20]
  5ece8c:	e28d700c 	add	r7, sp, #12	; 0xc
  5ece90:	e1a00006 	mov	r0, r6
  5ece94:	e2858010 	add	r8, r5, #16	; 0x10
  5ece98:	ebfd6c4a 	bl	547fc8 <_ZN6Endian22SwapFromLittleToSystemIiEEvPT_>
  5ece9c:	e594c000 	ldr	ip, [r4]
  5ecea0:	e3a02004 	mov	r2, #4	; 0x4
  5ecea4:	e3a03000 	mov	r3, #0	; 0x0
  5ecea8:	e1a00004 	mov	r0, r4
  5eceac:	e1a01007 	mov	r1, r7
  5eceb0:	e1a0e00f 	mov	lr, pc
  5eceb4:	e59cf014 	ldr	pc, [ip, #20]
  5eceb8:	e1a00007 	mov	r0, r7
  5ecebc:	eb00a4b7 	bl	6161a0 <_ZN6Endian22SwapFromLittleToSystemIjEEvPT_>
  5ecec0:	e59d100c 	ldr	r1, [sp, #12]
  5ecec4:	e1a00008 	mov	r0, r8
  5ecec8:	e28d6008 	add	r6, sp, #8	; 0x8
  5ececc:	ebfd6e95 	bl	548928 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE6resizeEj>
  5eced0:	e1a00008 	mov	r0, r8
  5eced4:	eb00ac02 	bl	617ee4 <_ZN13ScriptCommandIN4Data11ActorAttackEE8readDataEP11IStreamBase+0x334>
  5eced8:	e59d200c 	ldr	r2, [sp, #12]
  5ecedc:	e3a03000 	mov	r3, #0	; 0x0
  5ecee0:	e2855014 	add	r5, r5, #20	; 0x14
  5ecee4:	e1a01000 	mov	r1, r0
  5ecee8:	e1a00004 	mov	r0, r4
  5eceec:	ebf6894b 	bl	38f420 <_ZN12StreamReader12readStringExEP11IStreamBasePcy>
  5ecef0:	e3a02004 	mov	r2, #4	; 0x4
  5ecef4:	e3a03000 	mov	r3, #0	; 0x0
  5ecef8:	e594c000 	ldr	ip, [r4]
  5ecefc:	e1a00004 	mov	r0, r4
  5ecf00:	e1a01006 	mov	r1, r6
  5ecf04:	e1a0e00f 	mov	lr, pc
  5ecf08:	e59cf014 	ldr	pc, [ip, #20]
  5ecf0c:	e1a00006 	mov	r0, r6
  5ecf10:	eb00a4a2 	bl	6161a0 <_ZN6Endian22SwapFromLittleToSystemIjEEvPT_>
  5ecf14:	e59d1008 	ldr	r1, [sp, #8]
  5ecf18:	e1a00005 	mov	r0, r5
  5ecf1c:	ebfd6e81 	bl	548928 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE6resizeEj>
  5ecf20:	e1a00005 	mov	r0, r5
  5ecf24:	eb00abee 	bl	617ee4 <_ZN13ScriptCommandIN4Data11ActorAttackEE8readDataEP11IStreamBase+0x334>
  5ecf28:	e59d2008 	ldr	r2, [sp, #8]
  5ecf2c:	e3a03000 	mov	r3, #0	; 0x0
  5ecf30:	e1a01000 	mov	r1, r0
  5ecf34:	e1a00004 	mov	r0, r4
  5ecf38:	ebf68938 	bl	38f420 <_ZN12StreamReader12readStringExEP11IStreamBasePcy>
  5ecf3c:	e28dd010 	add	sp, sp, #16	; 0x10
  5ecf40:	e8bd81f0 	pop	{r4, r5, r6, r7, r8, pc}
