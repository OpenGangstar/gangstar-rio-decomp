/* _ZN4Data13ActorWaitStop4readEP11IStreamBase
 * Data::ActorWaitStop::read(IStreamBase*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 29333
 * Address: 0x005f1cd0  Size: 0xd8
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: ScriptCommand template argument:Data::ActorWaitStop
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 29333
 * Status: analysis listing
 */

005f1cd0 <_ZN4Data13ActorWaitStop4readEP11IStreamBase>:
  5f1cd0:	e92d4070 	push	{r4, r5, r6, lr}
  5f1cd4:	e1a04001 	mov	r4, r1
  5f1cd8:	e24dd008 	sub	sp, sp, #8	; 0x8
  5f1cdc:	e2801004 	add	r1, r0, #4	; 0x4
  5f1ce0:	e3a03000 	mov	r3, #0	; 0x0
  5f1ce4:	e1a05000 	mov	r5, r0
  5f1ce8:	e594c000 	ldr	ip, [r4]
  5f1cec:	e1a00004 	mov	r0, r4
  5f1cf0:	e3a02004 	mov	r2, #4	; 0x4
  5f1cf4:	e1a0e00f 	mov	lr, pc
  5f1cf8:	e59cf014 	ldr	pc, [ip, #20]
  5f1cfc:	e3a03001 	mov	r3, #1	; 0x1
  5f1d00:	e3530000 	cmp	r3, #0	; 0x0
  5f1d04:	e58d3000 	str	r3, [sp]
  5f1d08:	1a00000f 	bne	5f1d4c <_ZN4Data13ActorWaitStop4readEP11IStreamBase+0x7c>
  5f1d0c:	e2853005 	add	r3, r5, #5	; 0x5
  5f1d10:	e2852006 	add	r2, r5, #6	; 0x6
  5f1d14:	e5d20001 	ldrb	r0, [r2, #1]
  5f1d18:	e1530002 	cmp	r3, r2
  5f1d1c:	e5531001 	ldrb	r1, [r3, #-1]
  5f1d20:	e0201001 	eor	r1, r0, r1
  5f1d24:	e5431001 	strb	r1, [r3, #-1]
  5f1d28:	e5d20001 	ldrb	r0, [r2, #1]
  5f1d2c:	e0211000 	eor	r1, r1, r0
  5f1d30:	e5c21001 	strb	r1, [r2, #1]
  5f1d34:	e5530001 	ldrb	r0, [r3, #-1]
  5f1d38:	e2422001 	sub	r2, r2, #1	; 0x1
  5f1d3c:	e0211000 	eor	r1, r1, r0
  5f1d40:	e5431001 	strb	r1, [r3, #-1]
  5f1d44:	e2833001 	add	r3, r3, #1	; 0x1
  5f1d48:	3afffff1 	bcc	5f1d14 <_ZN4Data13ActorWaitStop4readEP11IStreamBase+0x44>
  5f1d4c:	e28d6004 	add	r6, sp, #4	; 0x4
  5f1d50:	e3a02004 	mov	r2, #4	; 0x4
  5f1d54:	e3a03000 	mov	r3, #0	; 0x0
  5f1d58:	e594c000 	ldr	ip, [r4]
  5f1d5c:	e1a00004 	mov	r0, r4
  5f1d60:	e1a01006 	mov	r1, r6
  5f1d64:	e1a0e00f 	mov	lr, pc
  5f1d68:	e59cf014 	ldr	pc, [ip, #20]
  5f1d6c:	e2855008 	add	r5, r5, #8	; 0x8
  5f1d70:	e1a00006 	mov	r0, r6
  5f1d74:	eb009109 	bl	6161a0 <_ZN6Endian22SwapFromLittleToSystemIjEEvPT_>
  5f1d78:	e59d1004 	ldr	r1, [sp, #4]
  5f1d7c:	e1a00005 	mov	r0, r5
  5f1d80:	ebfd5ae8 	bl	548928 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE6resizeEj>
  5f1d84:	e1a00005 	mov	r0, r5
  5f1d88:	eb009855 	bl	617ee4 <_ZN13ScriptCommandIN4Data11ActorAttackEE8readDataEP11IStreamBase+0x334>
  5f1d8c:	e59d2004 	ldr	r2, [sp, #4]
  5f1d90:	e3a03000 	mov	r3, #0	; 0x0
  5f1d94:	e1a01000 	mov	r1, r0
  5f1d98:	e1a00004 	mov	r0, r4
  5f1d9c:	ebf6759f 	bl	38f420 <_ZN12StreamReader12readStringExEP11IStreamBasePcy>
  5f1da0:	e28dd008 	add	sp, sp, #8	; 0x8
  5f1da4:	e8bd8070 	pop	{r4, r5, r6, pc}
