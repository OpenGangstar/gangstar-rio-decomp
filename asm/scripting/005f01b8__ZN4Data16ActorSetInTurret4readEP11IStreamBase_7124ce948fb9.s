/* _ZN4Data16ActorSetInTurret4readEP11IStreamBase
 * Data::ActorSetInTurret::read(IStreamBase*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 6335
 * Address: 0x005f01b8  Size: 0x12c
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: ScriptCommand template argument:Data::ActorSetInTurret
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 6335
 * Status: analysis listing
 */

005f01b8 <_ZN4Data16ActorSetInTurret4readEP11IStreamBase>:
  5f01b8:	e92d40f0 	push	{r4, r5, r6, r7, lr}
  5f01bc:	e1a04001 	mov	r4, r1
  5f01c0:	e24dd014 	sub	sp, sp, #20	; 0x14
  5f01c4:	e2801004 	add	r1, r0, #4	; 0x4
  5f01c8:	e3a03000 	mov	r3, #0	; 0x0
  5f01cc:	e1a05000 	mov	r5, r0
  5f01d0:	e594c000 	ldr	ip, [r4]
  5f01d4:	e1a00004 	mov	r0, r4
  5f01d8:	e3a02004 	mov	r2, #4	; 0x4
  5f01dc:	e1a0e00f 	mov	lr, pc
  5f01e0:	e59cf014 	ldr	pc, [ip, #20]
  5f01e4:	e3a03001 	mov	r3, #1	; 0x1
  5f01e8:	e3530000 	cmp	r3, #0	; 0x0
  5f01ec:	e58d3004 	str	r3, [sp, #4]
  5f01f0:	1a00000f 	bne	5f0234 <_ZN4Data16ActorSetInTurret4readEP11IStreamBase+0x7c>
  5f01f4:	e2853005 	add	r3, r5, #5	; 0x5
  5f01f8:	e2852006 	add	r2, r5, #6	; 0x6
  5f01fc:	e5d20001 	ldrb	r0, [r2, #1]
  5f0200:	e1530002 	cmp	r3, r2
  5f0204:	e5531001 	ldrb	r1, [r3, #-1]
  5f0208:	e0201001 	eor	r1, r0, r1
  5f020c:	e5431001 	strb	r1, [r3, #-1]
  5f0210:	e5d20001 	ldrb	r0, [r2, #1]
  5f0214:	e0211000 	eor	r1, r1, r0
  5f0218:	e5c21001 	strb	r1, [r2, #1]
  5f021c:	e5530001 	ldrb	r0, [r3, #-1]
  5f0220:	e2422001 	sub	r2, r2, #1	; 0x1
  5f0224:	e0211000 	eor	r1, r1, r0
  5f0228:	e5431001 	strb	r1, [r3, #-1]
  5f022c:	e2833001 	add	r3, r3, #1	; 0x1
  5f0230:	3afffff1 	bcc	5f01fc <_ZN4Data16ActorSetInTurret4readEP11IStreamBase+0x44>
  5f0234:	e28d700c 	add	r7, sp, #12	; 0xc
  5f0238:	e594c000 	ldr	ip, [r4]
  5f023c:	e3a02004 	mov	r2, #4	; 0x4
  5f0240:	e3a03000 	mov	r3, #0	; 0x0
  5f0244:	e1a00004 	mov	r0, r4
  5f0248:	e1a01007 	mov	r1, r7
  5f024c:	e1a0e00f 	mov	lr, pc
  5f0250:	e59cf014 	ldr	pc, [ip, #20]
  5f0254:	e2856008 	add	r6, r5, #8	; 0x8
  5f0258:	e1a00007 	mov	r0, r7
  5f025c:	e28d7008 	add	r7, sp, #8	; 0x8
  5f0260:	eb0097ce 	bl	6161a0 <_ZN6Endian22SwapFromLittleToSystemIjEEvPT_>
  5f0264:	e59d100c 	ldr	r1, [sp, #12]
  5f0268:	e1a00006 	mov	r0, r6
  5f026c:	e285500c 	add	r5, r5, #12	; 0xc
  5f0270:	ebfd61ac 	bl	548928 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE6resizeEj>
  5f0274:	e1a00006 	mov	r0, r6
  5f0278:	eb009f19 	bl	617ee4 <_ZN13ScriptCommandIN4Data11ActorAttackEE8readDataEP11IStreamBase+0x334>
  5f027c:	e59d200c 	ldr	r2, [sp, #12]
  5f0280:	e3a03000 	mov	r3, #0	; 0x0
  5f0284:	e1a01000 	mov	r1, r0
  5f0288:	e1a00004 	mov	r0, r4
  5f028c:	ebf67c63 	bl	38f420 <_ZN12StreamReader12readStringExEP11IStreamBasePcy>
  5f0290:	e3a02004 	mov	r2, #4	; 0x4
  5f0294:	e3a03000 	mov	r3, #0	; 0x0
  5f0298:	e594c000 	ldr	ip, [r4]
  5f029c:	e1a00004 	mov	r0, r4
  5f02a0:	e1a01007 	mov	r1, r7
  5f02a4:	e1a0e00f 	mov	lr, pc
  5f02a8:	e59cf014 	ldr	pc, [ip, #20]
  5f02ac:	e1a00007 	mov	r0, r7
  5f02b0:	eb0097ba 	bl	6161a0 <_ZN6Endian22SwapFromLittleToSystemIjEEvPT_>
  5f02b4:	e59d1008 	ldr	r1, [sp, #8]
  5f02b8:	e1a00005 	mov	r0, r5
  5f02bc:	ebfd6199 	bl	548928 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE6resizeEj>
  5f02c0:	e1a00005 	mov	r0, r5
  5f02c4:	eb009f06 	bl	617ee4 <_ZN13ScriptCommandIN4Data11ActorAttackEE8readDataEP11IStreamBase+0x334>
  5f02c8:	e59d2008 	ldr	r2, [sp, #8]
  5f02cc:	e3a03000 	mov	r3, #0	; 0x0
  5f02d0:	e1a01000 	mov	r1, r0
  5f02d4:	e1a00004 	mov	r0, r4
  5f02d8:	ebf67c50 	bl	38f420 <_ZN12StreamReader12readStringExEP11IStreamBasePcy>
  5f02dc:	e28dd014 	add	sp, sp, #20	; 0x14
  5f02e0:	e8bd80f0 	pop	{r4, r5, r6, r7, pc}
