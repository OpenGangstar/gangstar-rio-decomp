/* _ZN4Data12ActorDriveTo4readEP11IStreamBase
 * Data::ActorDriveTo::read(IStreamBase*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 21223
 * Address: 0x005edcc0  Size: 0x12c
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: ScriptCommand template argument:Data::ActorDriveTo
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 21223
 * Status: analysis listing
 */

005edcc0 <_ZN4Data12ActorDriveTo4readEP11IStreamBase>:
  5edcc0:	e92d40f0 	push	{r4, r5, r6, r7, lr}
  5edcc4:	e1a04001 	mov	r4, r1
  5edcc8:	e24dd014 	sub	sp, sp, #20	; 0x14
  5edccc:	e2801004 	add	r1, r0, #4	; 0x4
  5edcd0:	e3a03000 	mov	r3, #0	; 0x0
  5edcd4:	e1a05000 	mov	r5, r0
  5edcd8:	e594c000 	ldr	ip, [r4]
  5edcdc:	e1a00004 	mov	r0, r4
  5edce0:	e3a02004 	mov	r2, #4	; 0x4
  5edce4:	e1a0e00f 	mov	lr, pc
  5edce8:	e59cf014 	ldr	pc, [ip, #20]
  5edcec:	e3a03001 	mov	r3, #1	; 0x1
  5edcf0:	e3530000 	cmp	r3, #0	; 0x0
  5edcf4:	e58d3004 	str	r3, [sp, #4]
  5edcf8:	1a00000f 	bne	5edd3c <_ZN4Data12ActorDriveTo4readEP11IStreamBase+0x7c>
  5edcfc:	e2853005 	add	r3, r5, #5	; 0x5
  5edd00:	e2852006 	add	r2, r5, #6	; 0x6
  5edd04:	e5d20001 	ldrb	r0, [r2, #1]
  5edd08:	e1530002 	cmp	r3, r2
  5edd0c:	e5531001 	ldrb	r1, [r3, #-1]
  5edd10:	e0201001 	eor	r1, r0, r1
  5edd14:	e5431001 	strb	r1, [r3, #-1]
  5edd18:	e5d20001 	ldrb	r0, [r2, #1]
  5edd1c:	e0211000 	eor	r1, r1, r0
  5edd20:	e5c21001 	strb	r1, [r2, #1]
  5edd24:	e5530001 	ldrb	r0, [r3, #-1]
  5edd28:	e2422001 	sub	r2, r2, #1	; 0x1
  5edd2c:	e0211000 	eor	r1, r1, r0
  5edd30:	e5431001 	strb	r1, [r3, #-1]
  5edd34:	e2833001 	add	r3, r3, #1	; 0x1
  5edd38:	3afffff1 	bcc	5edd04 <_ZN4Data12ActorDriveTo4readEP11IStreamBase+0x44>
  5edd3c:	e28d700c 	add	r7, sp, #12	; 0xc
  5edd40:	e594c000 	ldr	ip, [r4]
  5edd44:	e3a02004 	mov	r2, #4	; 0x4
  5edd48:	e3a03000 	mov	r3, #0	; 0x0
  5edd4c:	e1a00004 	mov	r0, r4
  5edd50:	e1a01007 	mov	r1, r7
  5edd54:	e1a0e00f 	mov	lr, pc
  5edd58:	e59cf014 	ldr	pc, [ip, #20]
  5edd5c:	e2856008 	add	r6, r5, #8	; 0x8
  5edd60:	e1a00007 	mov	r0, r7
  5edd64:	e28d7008 	add	r7, sp, #8	; 0x8
  5edd68:	eb00a10c 	bl	6161a0 <_ZN6Endian22SwapFromLittleToSystemIjEEvPT_>
  5edd6c:	e59d100c 	ldr	r1, [sp, #12]
  5edd70:	e1a00006 	mov	r0, r6
  5edd74:	e285500c 	add	r5, r5, #12	; 0xc
  5edd78:	ebfd6aea 	bl	548928 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE6resizeEj>
  5edd7c:	e1a00006 	mov	r0, r6
  5edd80:	eb00a857 	bl	617ee4 <_ZN13ScriptCommandIN4Data11ActorAttackEE8readDataEP11IStreamBase+0x334>
  5edd84:	e59d200c 	ldr	r2, [sp, #12]
  5edd88:	e3a03000 	mov	r3, #0	; 0x0
  5edd8c:	e1a01000 	mov	r1, r0
  5edd90:	e1a00004 	mov	r0, r4
  5edd94:	ebf685a1 	bl	38f420 <_ZN12StreamReader12readStringExEP11IStreamBasePcy>
  5edd98:	e3a02004 	mov	r2, #4	; 0x4
  5edd9c:	e3a03000 	mov	r3, #0	; 0x0
  5edda0:	e594c000 	ldr	ip, [r4]
  5edda4:	e1a00004 	mov	r0, r4
  5edda8:	e1a01007 	mov	r1, r7
  5eddac:	e1a0e00f 	mov	lr, pc
  5eddb0:	e59cf014 	ldr	pc, [ip, #20]
  5eddb4:	e1a00007 	mov	r0, r7
  5eddb8:	eb00a0f8 	bl	6161a0 <_ZN6Endian22SwapFromLittleToSystemIjEEvPT_>
  5eddbc:	e59d1008 	ldr	r1, [sp, #8]
  5eddc0:	e1a00005 	mov	r0, r5
  5eddc4:	ebfd6ad7 	bl	548928 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE6resizeEj>
  5eddc8:	e1a00005 	mov	r0, r5
  5eddcc:	eb00a844 	bl	617ee4 <_ZN13ScriptCommandIN4Data11ActorAttackEE8readDataEP11IStreamBase+0x334>
  5eddd0:	e59d2008 	ldr	r2, [sp, #8]
  5eddd4:	e3a03000 	mov	r3, #0	; 0x0
  5eddd8:	e1a01000 	mov	r1, r0
  5edddc:	e1a00004 	mov	r0, r4
  5edde0:	ebf6858e 	bl	38f420 <_ZN12StreamReader12readStringExEP11IStreamBasePcy>
  5edde4:	e28dd014 	add	sp, sp, #20	; 0x14
  5edde8:	e8bd80f0 	pop	{r4, r5, r6, r7, pc}
