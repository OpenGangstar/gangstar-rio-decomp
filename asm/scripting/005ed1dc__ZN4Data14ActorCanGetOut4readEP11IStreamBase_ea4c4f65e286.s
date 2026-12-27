/* _ZN4Data14ActorCanGetOut4readEP11IStreamBase
 * Data::ActorCanGetOut::read(IStreamBase*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 19139
 * Address: 0x005ed1dc  Size: 0xf4
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: ScriptCommand template argument:Data::ActorCanGetOut
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 19139
 * Status: analysis listing
 */

005ed1dc <_ZN4Data14ActorCanGetOut4readEP11IStreamBase>:
  5ed1dc:	e92d4070 	push	{r4, r5, r6, lr}
  5ed1e0:	e1a04001 	mov	r4, r1
  5ed1e4:	e24dd008 	sub	sp, sp, #8	; 0x8
  5ed1e8:	e2801004 	add	r1, r0, #4	; 0x4
  5ed1ec:	e3a03000 	mov	r3, #0	; 0x0
  5ed1f0:	e1a05000 	mov	r5, r0
  5ed1f4:	e594c000 	ldr	ip, [r4]
  5ed1f8:	e1a00004 	mov	r0, r4
  5ed1fc:	e3a02004 	mov	r2, #4	; 0x4
  5ed200:	e1a0e00f 	mov	lr, pc
  5ed204:	e59cf014 	ldr	pc, [ip, #20]
  5ed208:	e3a03001 	mov	r3, #1	; 0x1
  5ed20c:	e3530000 	cmp	r3, #0	; 0x0
  5ed210:	e58d3000 	str	r3, [sp]
  5ed214:	1a00000f 	bne	5ed258 <_ZN4Data14ActorCanGetOut4readEP11IStreamBase+0x7c>
  5ed218:	e2853005 	add	r3, r5, #5	; 0x5
  5ed21c:	e2852006 	add	r2, r5, #6	; 0x6
  5ed220:	e5d20001 	ldrb	r0, [r2, #1]
  5ed224:	e1520003 	cmp	r2, r3
  5ed228:	e5531001 	ldrb	r1, [r3, #-1]
  5ed22c:	e0201001 	eor	r1, r0, r1
  5ed230:	e5431001 	strb	r1, [r3, #-1]
  5ed234:	e5d20001 	ldrb	r0, [r2, #1]
  5ed238:	e0211000 	eor	r1, r1, r0
  5ed23c:	e5c21001 	strb	r1, [r2, #1]
  5ed240:	e5530001 	ldrb	r0, [r3, #-1]
  5ed244:	e2422001 	sub	r2, r2, #1	; 0x1
  5ed248:	e0211000 	eor	r1, r1, r0
  5ed24c:	e5431001 	strb	r1, [r3, #-1]
  5ed250:	e2833001 	add	r3, r3, #1	; 0x1
  5ed254:	8afffff1 	bhi	5ed220 <_ZN4Data14ActorCanGetOut4readEP11IStreamBase+0x44>
  5ed258:	e28d6004 	add	r6, sp, #4	; 0x4
  5ed25c:	e594c000 	ldr	ip, [r4]
  5ed260:	e3a02001 	mov	r2, #1	; 0x1
  5ed264:	e3a03000 	mov	r3, #0	; 0x0
  5ed268:	e1a00004 	mov	r0, r4
  5ed26c:	e2851008 	add	r1, r5, #8	; 0x8
  5ed270:	e1a0e00f 	mov	lr, pc
  5ed274:	e59cf014 	ldr	pc, [ip, #20]
  5ed278:	e3a02004 	mov	r2, #4	; 0x4
  5ed27c:	e3a03000 	mov	r3, #0	; 0x0
  5ed280:	e594c000 	ldr	ip, [r4]
  5ed284:	e1a00004 	mov	r0, r4
  5ed288:	e1a01006 	mov	r1, r6
  5ed28c:	e1a0e00f 	mov	lr, pc
  5ed290:	e59cf014 	ldr	pc, [ip, #20]
  5ed294:	e285500c 	add	r5, r5, #12	; 0xc
  5ed298:	e1a00006 	mov	r0, r6
  5ed29c:	eb00a3bf 	bl	6161a0 <_ZN6Endian22SwapFromLittleToSystemIjEEvPT_>
  5ed2a0:	e59d1004 	ldr	r1, [sp, #4]
  5ed2a4:	e1a00005 	mov	r0, r5
  5ed2a8:	ebfd6d9e 	bl	548928 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE6resizeEj>
  5ed2ac:	e1a00005 	mov	r0, r5
  5ed2b0:	eb00ab0b 	bl	617ee4 <_ZN13ScriptCommandIN4Data11ActorAttackEE8readDataEP11IStreamBase+0x334>
  5ed2b4:	e59d2004 	ldr	r2, [sp, #4]
  5ed2b8:	e3a03000 	mov	r3, #0	; 0x0
  5ed2bc:	e1a01000 	mov	r1, r0
  5ed2c0:	e1a00004 	mov	r0, r4
  5ed2c4:	ebf68855 	bl	38f420 <_ZN12StreamReader12readStringExEP11IStreamBasePcy>
  5ed2c8:	e28dd008 	add	sp, sp, #8	; 0x8
  5ed2cc:	e8bd8070 	pop	{r4, r5, r6, pc}
