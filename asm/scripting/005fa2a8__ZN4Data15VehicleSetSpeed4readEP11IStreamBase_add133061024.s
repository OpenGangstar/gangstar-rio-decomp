/* _ZN4Data15VehicleSetSpeed4readEP11IStreamBase
 * Data::VehicleSetSpeed::read(IStreamBase*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 32219
 * Address: 0x005fa2a8  Size: 0x100
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: ScriptCommand template argument:Data::VehicleSetSpeed
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 32219
 * Status: analysis listing
 */

005fa2a8 <_ZN4Data15VehicleSetSpeed4readEP11IStreamBase>:
  5fa2a8:	e92d40f0 	push	{r4, r5, r6, r7, lr}
  5fa2ac:	e1a04001 	mov	r4, r1
  5fa2b0:	e24dd00c 	sub	sp, sp, #12	; 0xc
  5fa2b4:	e2801004 	add	r1, r0, #4	; 0x4
  5fa2b8:	e3a03000 	mov	r3, #0	; 0x0
  5fa2bc:	e1a05000 	mov	r5, r0
  5fa2c0:	e594c000 	ldr	ip, [r4]
  5fa2c4:	e1a00004 	mov	r0, r4
  5fa2c8:	e3a02004 	mov	r2, #4	; 0x4
  5fa2cc:	e1a0e00f 	mov	lr, pc
  5fa2d0:	e59cf014 	ldr	pc, [ip, #20]
  5fa2d4:	e3a03001 	mov	r3, #1	; 0x1
  5fa2d8:	e3530000 	cmp	r3, #0	; 0x0
  5fa2dc:	e58d3000 	str	r3, [sp]
  5fa2e0:	1a00000f 	bne	5fa324 <_ZN4Data15VehicleSetSpeed4readEP11IStreamBase+0x7c>
  5fa2e4:	e2853005 	add	r3, r5, #5	; 0x5
  5fa2e8:	e2852006 	add	r2, r5, #6	; 0x6
  5fa2ec:	e5d20001 	ldrb	r0, [r2, #1]
  5fa2f0:	e1530002 	cmp	r3, r2
  5fa2f4:	e5531001 	ldrb	r1, [r3, #-1]
  5fa2f8:	e0201001 	eor	r1, r0, r1
  5fa2fc:	e5431001 	strb	r1, [r3, #-1]
  5fa300:	e5d20001 	ldrb	r0, [r2, #1]
  5fa304:	e0211000 	eor	r1, r1, r0
  5fa308:	e5c21001 	strb	r1, [r2, #1]
  5fa30c:	e5530001 	ldrb	r0, [r3, #-1]
  5fa310:	e2422001 	sub	r2, r2, #1	; 0x1
  5fa314:	e0211000 	eor	r1, r1, r0
  5fa318:	e5431001 	strb	r1, [r3, #-1]
  5fa31c:	e2833001 	add	r3, r3, #1	; 0x1
  5fa320:	3afffff1 	bcc	5fa2ec <_ZN4Data15VehicleSetSpeed4readEP11IStreamBase+0x44>
  5fa324:	e2857008 	add	r7, r5, #8	; 0x8
  5fa328:	e594c000 	ldr	ip, [r4]
  5fa32c:	e3a02004 	mov	r2, #4	; 0x4
  5fa330:	e3a03000 	mov	r3, #0	; 0x0
  5fa334:	e1a00004 	mov	r0, r4
  5fa338:	e1a01007 	mov	r1, r7
  5fa33c:	e1a0e00f 	mov	lr, pc
  5fa340:	e59cf014 	ldr	pc, [ip, #20]
  5fa344:	e28d6004 	add	r6, sp, #4	; 0x4
  5fa348:	e1a00007 	mov	r0, r7
  5fa34c:	e285500c 	add	r5, r5, #12	; 0xc
  5fa350:	ebfd371c 	bl	547fc8 <_ZN6Endian22SwapFromLittleToSystemIiEEvPT_>
  5fa354:	e3a02004 	mov	r2, #4	; 0x4
  5fa358:	e3a03000 	mov	r3, #0	; 0x0
  5fa35c:	e594c000 	ldr	ip, [r4]
  5fa360:	e1a00004 	mov	r0, r4
  5fa364:	e1a01006 	mov	r1, r6
  5fa368:	e1a0e00f 	mov	lr, pc
  5fa36c:	e59cf014 	ldr	pc, [ip, #20]
  5fa370:	e1a00006 	mov	r0, r6
  5fa374:	eb006f89 	bl	6161a0 <_ZN6Endian22SwapFromLittleToSystemIjEEvPT_>
  5fa378:	e59d1004 	ldr	r1, [sp, #4]
  5fa37c:	e1a00005 	mov	r0, r5
  5fa380:	ebfd3968 	bl	548928 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE6resizeEj>
  5fa384:	e1a00005 	mov	r0, r5
  5fa388:	eb0076d5 	bl	617ee4 <_ZN13ScriptCommandIN4Data11ActorAttackEE8readDataEP11IStreamBase+0x334>
  5fa38c:	e59d2004 	ldr	r2, [sp, #4]
  5fa390:	e3a03000 	mov	r3, #0	; 0x0
  5fa394:	e1a01000 	mov	r1, r0
  5fa398:	e1a00004 	mov	r0, r4
  5fa39c:	ebf6541f 	bl	38f420 <_ZN12StreamReader12readStringExEP11IStreamBasePcy>
  5fa3a0:	e28dd00c 	add	sp, sp, #12	; 0xc
  5fa3a4:	e8bd80f0 	pop	{r4, r5, r6, r7, pc}
