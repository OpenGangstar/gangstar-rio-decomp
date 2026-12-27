/* _ZN4Data9ActorMove4readEP11IStreamBase
 * Data::ActorMove::read(IStreamBase*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 20339
 * Address: 0x005ef048  Size: 0xd8
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: ScriptCommand template argument:Data::ActorMove
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 20339
 * Status: analysis listing
 */

005ef048 <_ZN4Data9ActorMove4readEP11IStreamBase>:
  5ef048:	e92d4070 	push	{r4, r5, r6, lr}
  5ef04c:	e1a04001 	mov	r4, r1
  5ef050:	e24dd008 	sub	sp, sp, #8	; 0x8
  5ef054:	e2801004 	add	r1, r0, #4	; 0x4
  5ef058:	e3a03000 	mov	r3, #0	; 0x0
  5ef05c:	e1a05000 	mov	r5, r0
  5ef060:	e594c000 	ldr	ip, [r4]
  5ef064:	e1a00004 	mov	r0, r4
  5ef068:	e3a02004 	mov	r2, #4	; 0x4
  5ef06c:	e1a0e00f 	mov	lr, pc
  5ef070:	e59cf014 	ldr	pc, [ip, #20]
  5ef074:	e3a03001 	mov	r3, #1	; 0x1
  5ef078:	e3530000 	cmp	r3, #0	; 0x0
  5ef07c:	e58d3000 	str	r3, [sp]
  5ef080:	1a00000f 	bne	5ef0c4 <_ZN4Data9ActorMove4readEP11IStreamBase+0x7c>
  5ef084:	e2853005 	add	r3, r5, #5	; 0x5
  5ef088:	e2852006 	add	r2, r5, #6	; 0x6
  5ef08c:	e5d20001 	ldrb	r0, [r2, #1]
  5ef090:	e1530002 	cmp	r3, r2
  5ef094:	e5531001 	ldrb	r1, [r3, #-1]
  5ef098:	e0201001 	eor	r1, r0, r1
  5ef09c:	e5431001 	strb	r1, [r3, #-1]
  5ef0a0:	e5d20001 	ldrb	r0, [r2, #1]
  5ef0a4:	e0211000 	eor	r1, r1, r0
  5ef0a8:	e5c21001 	strb	r1, [r2, #1]
  5ef0ac:	e5530001 	ldrb	r0, [r3, #-1]
  5ef0b0:	e2422001 	sub	r2, r2, #1	; 0x1
  5ef0b4:	e0211000 	eor	r1, r1, r0
  5ef0b8:	e5431001 	strb	r1, [r3, #-1]
  5ef0bc:	e2833001 	add	r3, r3, #1	; 0x1
  5ef0c0:	3afffff1 	bcc	5ef08c <_ZN4Data9ActorMove4readEP11IStreamBase+0x44>
  5ef0c4:	e28d6004 	add	r6, sp, #4	; 0x4
  5ef0c8:	e3a02004 	mov	r2, #4	; 0x4
  5ef0cc:	e3a03000 	mov	r3, #0	; 0x0
  5ef0d0:	e594c000 	ldr	ip, [r4]
  5ef0d4:	e1a00004 	mov	r0, r4
  5ef0d8:	e1a01006 	mov	r1, r6
  5ef0dc:	e1a0e00f 	mov	lr, pc
  5ef0e0:	e59cf014 	ldr	pc, [ip, #20]
  5ef0e4:	e2855008 	add	r5, r5, #8	; 0x8
  5ef0e8:	e1a00006 	mov	r0, r6
  5ef0ec:	eb009c2b 	bl	6161a0 <_ZN6Endian22SwapFromLittleToSystemIjEEvPT_>
  5ef0f0:	e59d1004 	ldr	r1, [sp, #4]
  5ef0f4:	e1a00005 	mov	r0, r5
  5ef0f8:	ebfd660a 	bl	548928 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE6resizeEj>
  5ef0fc:	e1a00005 	mov	r0, r5
  5ef100:	eb00a377 	bl	617ee4 <_ZN13ScriptCommandIN4Data11ActorAttackEE8readDataEP11IStreamBase+0x334>
  5ef104:	e59d2004 	ldr	r2, [sp, #4]
  5ef108:	e3a03000 	mov	r3, #0	; 0x0
  5ef10c:	e1a01000 	mov	r1, r0
  5ef110:	e1a00004 	mov	r0, r4
  5ef114:	ebf680c1 	bl	38f420 <_ZN12StreamReader12readStringExEP11IStreamBasePcy>
  5ef118:	e28dd008 	add	sp, sp, #8	; 0x8
  5ef11c:	e8bd8070 	pop	{r4, r5, r6, pc}
