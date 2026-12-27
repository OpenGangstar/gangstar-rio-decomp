/* _ZN4Data9ActorWalk4readEP11IStreamBase
 * Data::ActorWalk::read(IStreamBase*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 8358
 * Address: 0x005f1da8  Size: 0xd8
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: ScriptCommand template argument:Data::ActorWalk
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 8358
 * Status: analysis listing
 */

005f1da8 <_ZN4Data9ActorWalk4readEP11IStreamBase>:
  5f1da8:	e92d4070 	push	{r4, r5, r6, lr}
  5f1dac:	e1a04001 	mov	r4, r1
  5f1db0:	e24dd008 	sub	sp, sp, #8	; 0x8
  5f1db4:	e2801004 	add	r1, r0, #4	; 0x4
  5f1db8:	e3a03000 	mov	r3, #0	; 0x0
  5f1dbc:	e1a05000 	mov	r5, r0
  5f1dc0:	e594c000 	ldr	ip, [r4]
  5f1dc4:	e1a00004 	mov	r0, r4
  5f1dc8:	e3a02004 	mov	r2, #4	; 0x4
  5f1dcc:	e1a0e00f 	mov	lr, pc
  5f1dd0:	e59cf014 	ldr	pc, [ip, #20]
  5f1dd4:	e3a03001 	mov	r3, #1	; 0x1
  5f1dd8:	e3530000 	cmp	r3, #0	; 0x0
  5f1ddc:	e58d3000 	str	r3, [sp]
  5f1de0:	1a00000f 	bne	5f1e24 <_ZN4Data9ActorWalk4readEP11IStreamBase+0x7c>
  5f1de4:	e2853005 	add	r3, r5, #5	; 0x5
  5f1de8:	e2852006 	add	r2, r5, #6	; 0x6
  5f1dec:	e5d20001 	ldrb	r0, [r2, #1]
  5f1df0:	e1530002 	cmp	r3, r2
  5f1df4:	e5531001 	ldrb	r1, [r3, #-1]
  5f1df8:	e0201001 	eor	r1, r0, r1
  5f1dfc:	e5431001 	strb	r1, [r3, #-1]
  5f1e00:	e5d20001 	ldrb	r0, [r2, #1]
  5f1e04:	e0211000 	eor	r1, r1, r0
  5f1e08:	e5c21001 	strb	r1, [r2, #1]
  5f1e0c:	e5530001 	ldrb	r0, [r3, #-1]
  5f1e10:	e2422001 	sub	r2, r2, #1	; 0x1
  5f1e14:	e0211000 	eor	r1, r1, r0
  5f1e18:	e5431001 	strb	r1, [r3, #-1]
  5f1e1c:	e2833001 	add	r3, r3, #1	; 0x1
  5f1e20:	3afffff1 	bcc	5f1dec <_ZN4Data9ActorWalk4readEP11IStreamBase+0x44>
  5f1e24:	e28d6004 	add	r6, sp, #4	; 0x4
  5f1e28:	e3a02004 	mov	r2, #4	; 0x4
  5f1e2c:	e3a03000 	mov	r3, #0	; 0x0
  5f1e30:	e594c000 	ldr	ip, [r4]
  5f1e34:	e1a00004 	mov	r0, r4
  5f1e38:	e1a01006 	mov	r1, r6
  5f1e3c:	e1a0e00f 	mov	lr, pc
  5f1e40:	e59cf014 	ldr	pc, [ip, #20]
  5f1e44:	e2855008 	add	r5, r5, #8	; 0x8
  5f1e48:	e1a00006 	mov	r0, r6
  5f1e4c:	eb0090d3 	bl	6161a0 <_ZN6Endian22SwapFromLittleToSystemIjEEvPT_>
  5f1e50:	e59d1004 	ldr	r1, [sp, #4]
  5f1e54:	e1a00005 	mov	r0, r5
  5f1e58:	ebfd5ab2 	bl	548928 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE6resizeEj>
  5f1e5c:	e1a00005 	mov	r0, r5
  5f1e60:	eb00981f 	bl	617ee4 <_ZN13ScriptCommandIN4Data11ActorAttackEE8readDataEP11IStreamBase+0x334>
  5f1e64:	e59d2004 	ldr	r2, [sp, #4]
  5f1e68:	e3a03000 	mov	r3, #0	; 0x0
  5f1e6c:	e1a01000 	mov	r1, r0
  5f1e70:	e1a00004 	mov	r0, r4
  5f1e74:	ebf67569 	bl	38f420 <_ZN12StreamReader12readStringExEP11IStreamBasePcy>
  5f1e78:	e28dd008 	add	sp, sp, #8	; 0x8
  5f1e7c:	e8bd8070 	pop	{r4, r5, r6, pc}
