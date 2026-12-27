/* _ZN4Data23GhettoBlasterUnlockTune4readEP11IStreamBase
 * Data::GhettoBlasterUnlockTune::read(IStreamBase*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 31174
 * Address: 0x005f2ef4  Size: 0xd8
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: ScriptCommand template argument:Data::GhettoBlasterUnlockTune
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 31174
 * Status: analysis listing
 */

005f2ef4 <_ZN4Data23GhettoBlasterUnlockTune4readEP11IStreamBase>:
  5f2ef4:	e92d4070 	push	{r4, r5, r6, lr}
  5f2ef8:	e1a04001 	mov	r4, r1
  5f2efc:	e24dd008 	sub	sp, sp, #8	; 0x8
  5f2f00:	e2801004 	add	r1, r0, #4	; 0x4
  5f2f04:	e3a03000 	mov	r3, #0	; 0x0
  5f2f08:	e1a05000 	mov	r5, r0
  5f2f0c:	e594c000 	ldr	ip, [r4]
  5f2f10:	e1a00004 	mov	r0, r4
  5f2f14:	e3a02004 	mov	r2, #4	; 0x4
  5f2f18:	e1a0e00f 	mov	lr, pc
  5f2f1c:	e59cf014 	ldr	pc, [ip, #20]
  5f2f20:	e3a03001 	mov	r3, #1	; 0x1
  5f2f24:	e3530000 	cmp	r3, #0	; 0x0
  5f2f28:	e58d3000 	str	r3, [sp]
  5f2f2c:	1a00000f 	bne	5f2f70 <_ZN4Data23GhettoBlasterUnlockTune4readEP11IStreamBase+0x7c>
  5f2f30:	e2853005 	add	r3, r5, #5	; 0x5
  5f2f34:	e2852006 	add	r2, r5, #6	; 0x6
  5f2f38:	e5d20001 	ldrb	r0, [r2, #1]
  5f2f3c:	e1530002 	cmp	r3, r2
  5f2f40:	e5531001 	ldrb	r1, [r3, #-1]
  5f2f44:	e0201001 	eor	r1, r0, r1
  5f2f48:	e5431001 	strb	r1, [r3, #-1]
  5f2f4c:	e5d20001 	ldrb	r0, [r2, #1]
  5f2f50:	e0211000 	eor	r1, r1, r0
  5f2f54:	e5c21001 	strb	r1, [r2, #1]
  5f2f58:	e5530001 	ldrb	r0, [r3, #-1]
  5f2f5c:	e2422001 	sub	r2, r2, #1	; 0x1
  5f2f60:	e0211000 	eor	r1, r1, r0
  5f2f64:	e5431001 	strb	r1, [r3, #-1]
  5f2f68:	e2833001 	add	r3, r3, #1	; 0x1
  5f2f6c:	3afffff1 	bcc	5f2f38 <_ZN4Data23GhettoBlasterUnlockTune4readEP11IStreamBase+0x44>
  5f2f70:	e28d6004 	add	r6, sp, #4	; 0x4
  5f2f74:	e3a02004 	mov	r2, #4	; 0x4
  5f2f78:	e3a03000 	mov	r3, #0	; 0x0
  5f2f7c:	e594c000 	ldr	ip, [r4]
  5f2f80:	e1a00004 	mov	r0, r4
  5f2f84:	e1a01006 	mov	r1, r6
  5f2f88:	e1a0e00f 	mov	lr, pc
  5f2f8c:	e59cf014 	ldr	pc, [ip, #20]
  5f2f90:	e2855008 	add	r5, r5, #8	; 0x8
  5f2f94:	e1a00006 	mov	r0, r6
  5f2f98:	eb008c80 	bl	6161a0 <_ZN6Endian22SwapFromLittleToSystemIjEEvPT_>
  5f2f9c:	e59d1004 	ldr	r1, [sp, #4]
  5f2fa0:	e1a00005 	mov	r0, r5
  5f2fa4:	ebfd565f 	bl	548928 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE6resizeEj>
  5f2fa8:	e1a00005 	mov	r0, r5
  5f2fac:	eb0093cc 	bl	617ee4 <_ZN13ScriptCommandIN4Data11ActorAttackEE8readDataEP11IStreamBase+0x334>
  5f2fb0:	e59d2004 	ldr	r2, [sp, #4]
  5f2fb4:	e3a03000 	mov	r3, #0	; 0x0
  5f2fb8:	e1a01000 	mov	r1, r0
  5f2fbc:	e1a00004 	mov	r0, r4
  5f2fc0:	ebf67116 	bl	38f420 <_ZN12StreamReader12readStringExEP11IStreamBasePcy>
  5f2fc4:	e28dd008 	add	sp, sp, #8	; 0x8
  5f2fc8:	e8bd8070 	pop	{r4, r5, r6, pc}
