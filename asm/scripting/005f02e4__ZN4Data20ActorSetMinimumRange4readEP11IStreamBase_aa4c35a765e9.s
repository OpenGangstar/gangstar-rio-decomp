/* _ZN4Data20ActorSetMinimumRange4readEP11IStreamBase
 * Data::ActorSetMinimumRange::read(IStreamBase*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 6265
 * Address: 0x005f02e4  Size: 0x100
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: ScriptCommand template argument:Data::ActorSetMinimumRange
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 6265
 * Status: analysis listing
 */

005f02e4 <_ZN4Data20ActorSetMinimumRange4readEP11IStreamBase>:
  5f02e4:	e92d40f0 	push	{r4, r5, r6, r7, lr}
  5f02e8:	e1a04001 	mov	r4, r1
  5f02ec:	e24dd00c 	sub	sp, sp, #12	; 0xc
  5f02f0:	e2801004 	add	r1, r0, #4	; 0x4
  5f02f4:	e3a03000 	mov	r3, #0	; 0x0
  5f02f8:	e1a05000 	mov	r5, r0
  5f02fc:	e594c000 	ldr	ip, [r4]
  5f0300:	e1a00004 	mov	r0, r4
  5f0304:	e3a02004 	mov	r2, #4	; 0x4
  5f0308:	e1a0e00f 	mov	lr, pc
  5f030c:	e59cf014 	ldr	pc, [ip, #20]
  5f0310:	e3a03001 	mov	r3, #1	; 0x1
  5f0314:	e3530000 	cmp	r3, #0	; 0x0
  5f0318:	e58d3000 	str	r3, [sp]
  5f031c:	1a00000f 	bne	5f0360 <_ZN4Data20ActorSetMinimumRange4readEP11IStreamBase+0x7c>
  5f0320:	e2853005 	add	r3, r5, #5	; 0x5
  5f0324:	e2852006 	add	r2, r5, #6	; 0x6
  5f0328:	e5d20001 	ldrb	r0, [r2, #1]
  5f032c:	e1530002 	cmp	r3, r2
  5f0330:	e5531001 	ldrb	r1, [r3, #-1]
  5f0334:	e0201001 	eor	r1, r0, r1
  5f0338:	e5431001 	strb	r1, [r3, #-1]
  5f033c:	e5d20001 	ldrb	r0, [r2, #1]
  5f0340:	e0211000 	eor	r1, r1, r0
  5f0344:	e5c21001 	strb	r1, [r2, #1]
  5f0348:	e5530001 	ldrb	r0, [r3, #-1]
  5f034c:	e2422001 	sub	r2, r2, #1	; 0x1
  5f0350:	e0211000 	eor	r1, r1, r0
  5f0354:	e5431001 	strb	r1, [r3, #-1]
  5f0358:	e2833001 	add	r3, r3, #1	; 0x1
  5f035c:	3afffff1 	bcc	5f0328 <_ZN4Data20ActorSetMinimumRange4readEP11IStreamBase+0x44>
  5f0360:	e2857008 	add	r7, r5, #8	; 0x8
  5f0364:	e594c000 	ldr	ip, [r4]
  5f0368:	e3a02004 	mov	r2, #4	; 0x4
  5f036c:	e3a03000 	mov	r3, #0	; 0x0
  5f0370:	e1a00004 	mov	r0, r4
  5f0374:	e1a01007 	mov	r1, r7
  5f0378:	e1a0e00f 	mov	lr, pc
  5f037c:	e59cf014 	ldr	pc, [ip, #20]
  5f0380:	e28d6004 	add	r6, sp, #4	; 0x4
  5f0384:	e1a00007 	mov	r0, r7
  5f0388:	e285500c 	add	r5, r5, #12	; 0xc
  5f038c:	ebfd5f0d 	bl	547fc8 <_ZN6Endian22SwapFromLittleToSystemIiEEvPT_>
  5f0390:	e3a02004 	mov	r2, #4	; 0x4
  5f0394:	e3a03000 	mov	r3, #0	; 0x0
  5f0398:	e594c000 	ldr	ip, [r4]
  5f039c:	e1a00004 	mov	r0, r4
  5f03a0:	e1a01006 	mov	r1, r6
  5f03a4:	e1a0e00f 	mov	lr, pc
  5f03a8:	e59cf014 	ldr	pc, [ip, #20]
  5f03ac:	e1a00006 	mov	r0, r6
  5f03b0:	eb00977a 	bl	6161a0 <_ZN6Endian22SwapFromLittleToSystemIjEEvPT_>
  5f03b4:	e59d1004 	ldr	r1, [sp, #4]
  5f03b8:	e1a00005 	mov	r0, r5
  5f03bc:	ebfd6159 	bl	548928 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE6resizeEj>
  5f03c0:	e1a00005 	mov	r0, r5
  5f03c4:	eb009ec6 	bl	617ee4 <_ZN13ScriptCommandIN4Data11ActorAttackEE8readDataEP11IStreamBase+0x334>
  5f03c8:	e59d2004 	ldr	r2, [sp, #4]
  5f03cc:	e3a03000 	mov	r3, #0	; 0x0
  5f03d0:	e1a01000 	mov	r1, r0
  5f03d4:	e1a00004 	mov	r0, r4
  5f03d8:	ebf67c10 	bl	38f420 <_ZN12StreamReader12readStringExEP11IStreamBasePcy>
  5f03dc:	e28dd00c 	add	sp, sp, #12	; 0xc
  5f03e0:	e8bd80f0 	pop	{r4, r5, r6, r7, pc}
