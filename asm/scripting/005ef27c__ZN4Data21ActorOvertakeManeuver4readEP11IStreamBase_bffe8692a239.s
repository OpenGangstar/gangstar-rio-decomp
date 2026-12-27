/* _ZN4Data21ActorOvertakeManeuver4readEP11IStreamBase
 * Data::ActorOvertakeManeuver::read(IStreamBase*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 35324
 * Address: 0x005ef27c  Size: 0xd8
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: ScriptCommand template argument:Data::ActorOvertakeManeuver
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 35324
 * Status: analysis listing
 */

005ef27c <_ZN4Data21ActorOvertakeManeuver4readEP11IStreamBase>:
  5ef27c:	e92d4070 	push	{r4, r5, r6, lr}
  5ef280:	e1a04001 	mov	r4, r1
  5ef284:	e24dd008 	sub	sp, sp, #8	; 0x8
  5ef288:	e2801004 	add	r1, r0, #4	; 0x4
  5ef28c:	e3a03000 	mov	r3, #0	; 0x0
  5ef290:	e1a05000 	mov	r5, r0
  5ef294:	e594c000 	ldr	ip, [r4]
  5ef298:	e1a00004 	mov	r0, r4
  5ef29c:	e3a02004 	mov	r2, #4	; 0x4
  5ef2a0:	e1a0e00f 	mov	lr, pc
  5ef2a4:	e59cf014 	ldr	pc, [ip, #20]
  5ef2a8:	e3a03001 	mov	r3, #1	; 0x1
  5ef2ac:	e3530000 	cmp	r3, #0	; 0x0
  5ef2b0:	e58d3000 	str	r3, [sp]
  5ef2b4:	1a00000f 	bne	5ef2f8 <_ZN4Data21ActorOvertakeManeuver4readEP11IStreamBase+0x7c>
  5ef2b8:	e2853005 	add	r3, r5, #5	; 0x5
  5ef2bc:	e2852006 	add	r2, r5, #6	; 0x6
  5ef2c0:	e5d20001 	ldrb	r0, [r2, #1]
  5ef2c4:	e1530002 	cmp	r3, r2
  5ef2c8:	e5531001 	ldrb	r1, [r3, #-1]
  5ef2cc:	e0201001 	eor	r1, r0, r1
  5ef2d0:	e5431001 	strb	r1, [r3, #-1]
  5ef2d4:	e5d20001 	ldrb	r0, [r2, #1]
  5ef2d8:	e0211000 	eor	r1, r1, r0
  5ef2dc:	e5c21001 	strb	r1, [r2, #1]
  5ef2e0:	e5530001 	ldrb	r0, [r3, #-1]
  5ef2e4:	e2422001 	sub	r2, r2, #1	; 0x1
  5ef2e8:	e0211000 	eor	r1, r1, r0
  5ef2ec:	e5431001 	strb	r1, [r3, #-1]
  5ef2f0:	e2833001 	add	r3, r3, #1	; 0x1
  5ef2f4:	3afffff1 	bcc	5ef2c0 <_ZN4Data21ActorOvertakeManeuver4readEP11IStreamBase+0x44>
  5ef2f8:	e28d6004 	add	r6, sp, #4	; 0x4
  5ef2fc:	e3a02004 	mov	r2, #4	; 0x4
  5ef300:	e3a03000 	mov	r3, #0	; 0x0
  5ef304:	e594c000 	ldr	ip, [r4]
  5ef308:	e1a00004 	mov	r0, r4
  5ef30c:	e1a01006 	mov	r1, r6
  5ef310:	e1a0e00f 	mov	lr, pc
  5ef314:	e59cf014 	ldr	pc, [ip, #20]
  5ef318:	e2855008 	add	r5, r5, #8	; 0x8
  5ef31c:	e1a00006 	mov	r0, r6
  5ef320:	eb009b9e 	bl	6161a0 <_ZN6Endian22SwapFromLittleToSystemIjEEvPT_>
  5ef324:	e59d1004 	ldr	r1, [sp, #4]
  5ef328:	e1a00005 	mov	r0, r5
  5ef32c:	ebfd657d 	bl	548928 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE6resizeEj>
  5ef330:	e1a00005 	mov	r0, r5
  5ef334:	eb00a2ea 	bl	617ee4 <_ZN13ScriptCommandIN4Data11ActorAttackEE8readDataEP11IStreamBase+0x334>
  5ef338:	e59d2004 	ldr	r2, [sp, #4]
  5ef33c:	e3a03000 	mov	r3, #0	; 0x0
  5ef340:	e1a01000 	mov	r1, r0
  5ef344:	e1a00004 	mov	r0, r4
  5ef348:	ebf68034 	bl	38f420 <_ZN12StreamReader12readStringExEP11IStreamBasePcy>
  5ef34c:	e28dd008 	add	sp, sp, #8	; 0x8
  5ef350:	e8bd8070 	pop	{r4, r5, r6, pc}
