/* _ZN4Data9ActorFlee4readEP11IStreamBase
 * Data::ActorFlee::read(IStreamBase*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 7833
 * Address: 0x005ee2a0  Size: 0xf4
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: ScriptCommand template argument:Data::ActorFlee
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 7833
 * Status: analysis listing
 */

005ee2a0 <_ZN4Data9ActorFlee4readEP11IStreamBase>:
  5ee2a0:	e92d4070 	push	{r4, r5, r6, lr}
  5ee2a4:	e1a04001 	mov	r4, r1
  5ee2a8:	e24dd008 	sub	sp, sp, #8	; 0x8
  5ee2ac:	e2801004 	add	r1, r0, #4	; 0x4
  5ee2b0:	e3a03000 	mov	r3, #0	; 0x0
  5ee2b4:	e1a05000 	mov	r5, r0
  5ee2b8:	e594c000 	ldr	ip, [r4]
  5ee2bc:	e1a00004 	mov	r0, r4
  5ee2c0:	e3a02004 	mov	r2, #4	; 0x4
  5ee2c4:	e1a0e00f 	mov	lr, pc
  5ee2c8:	e59cf014 	ldr	pc, [ip, #20]
  5ee2cc:	e3a03001 	mov	r3, #1	; 0x1
  5ee2d0:	e3530000 	cmp	r3, #0	; 0x0
  5ee2d4:	e58d3000 	str	r3, [sp]
  5ee2d8:	1a00000f 	bne	5ee31c <_ZN4Data9ActorFlee4readEP11IStreamBase+0x7c>
  5ee2dc:	e2853005 	add	r3, r5, #5	; 0x5
  5ee2e0:	e2852006 	add	r2, r5, #6	; 0x6
  5ee2e4:	e5d20001 	ldrb	r0, [r2, #1]
  5ee2e8:	e1520003 	cmp	r2, r3
  5ee2ec:	e5531001 	ldrb	r1, [r3, #-1]
  5ee2f0:	e0201001 	eor	r1, r0, r1
  5ee2f4:	e5431001 	strb	r1, [r3, #-1]
  5ee2f8:	e5d20001 	ldrb	r0, [r2, #1]
  5ee2fc:	e0211000 	eor	r1, r1, r0
  5ee300:	e5c21001 	strb	r1, [r2, #1]
  5ee304:	e5530001 	ldrb	r0, [r3, #-1]
  5ee308:	e2422001 	sub	r2, r2, #1	; 0x1
  5ee30c:	e0211000 	eor	r1, r1, r0
  5ee310:	e5431001 	strb	r1, [r3, #-1]
  5ee314:	e2833001 	add	r3, r3, #1	; 0x1
  5ee318:	8afffff1 	bhi	5ee2e4 <_ZN4Data9ActorFlee4readEP11IStreamBase+0x44>
  5ee31c:	e28d6004 	add	r6, sp, #4	; 0x4
  5ee320:	e594c000 	ldr	ip, [r4]
  5ee324:	e3a02001 	mov	r2, #1	; 0x1
  5ee328:	e3a03000 	mov	r3, #0	; 0x0
  5ee32c:	e1a00004 	mov	r0, r4
  5ee330:	e2851008 	add	r1, r5, #8	; 0x8
  5ee334:	e1a0e00f 	mov	lr, pc
  5ee338:	e59cf014 	ldr	pc, [ip, #20]
  5ee33c:	e3a02004 	mov	r2, #4	; 0x4
  5ee340:	e3a03000 	mov	r3, #0	; 0x0
  5ee344:	e594c000 	ldr	ip, [r4]
  5ee348:	e1a00004 	mov	r0, r4
  5ee34c:	e1a01006 	mov	r1, r6
  5ee350:	e1a0e00f 	mov	lr, pc
  5ee354:	e59cf014 	ldr	pc, [ip, #20]
  5ee358:	e285500c 	add	r5, r5, #12	; 0xc
  5ee35c:	e1a00006 	mov	r0, r6
  5ee360:	eb009f8e 	bl	6161a0 <_ZN6Endian22SwapFromLittleToSystemIjEEvPT_>
  5ee364:	e59d1004 	ldr	r1, [sp, #4]
  5ee368:	e1a00005 	mov	r0, r5
  5ee36c:	ebfd696d 	bl	548928 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE6resizeEj>
  5ee370:	e1a00005 	mov	r0, r5
  5ee374:	eb00a6da 	bl	617ee4 <_ZN13ScriptCommandIN4Data11ActorAttackEE8readDataEP11IStreamBase+0x334>
  5ee378:	e59d2004 	ldr	r2, [sp, #4]
  5ee37c:	e3a03000 	mov	r3, #0	; 0x0
  5ee380:	e1a01000 	mov	r1, r0
  5ee384:	e1a00004 	mov	r0, r4
  5ee388:	ebf68424 	bl	38f420 <_ZN12StreamReader12readStringExEP11IStreamBasePcy>
  5ee38c:	e28dd008 	add	sp, sp, #8	; 0x8
  5ee390:	e8bd8070 	pop	{r4, r5, r6, pc}
