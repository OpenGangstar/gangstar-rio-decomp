/* _ZN4Data16ActorPitManeuver4readEP11IStreamBase
 * Data::ActorPitManeuver::read(IStreamBase*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 27060
 * Address: 0x005ef354  Size: 0xd8
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: ScriptCommand template argument:Data::ActorPitManeuver
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 27060
 * Status: analysis listing
 */

005ef354 <_ZN4Data16ActorPitManeuver4readEP11IStreamBase>:
  5ef354:	e92d4070 	push	{r4, r5, r6, lr}
  5ef358:	e1a04001 	mov	r4, r1
  5ef35c:	e24dd008 	sub	sp, sp, #8	; 0x8
  5ef360:	e2801004 	add	r1, r0, #4	; 0x4
  5ef364:	e3a03000 	mov	r3, #0	; 0x0
  5ef368:	e1a05000 	mov	r5, r0
  5ef36c:	e594c000 	ldr	ip, [r4]
  5ef370:	e1a00004 	mov	r0, r4
  5ef374:	e3a02004 	mov	r2, #4	; 0x4
  5ef378:	e1a0e00f 	mov	lr, pc
  5ef37c:	e59cf014 	ldr	pc, [ip, #20]
  5ef380:	e3a03001 	mov	r3, #1	; 0x1
  5ef384:	e3530000 	cmp	r3, #0	; 0x0
  5ef388:	e58d3000 	str	r3, [sp]
  5ef38c:	1a00000f 	bne	5ef3d0 <_ZN4Data16ActorPitManeuver4readEP11IStreamBase+0x7c>
  5ef390:	e2853005 	add	r3, r5, #5	; 0x5
  5ef394:	e2852006 	add	r2, r5, #6	; 0x6
  5ef398:	e5d20001 	ldrb	r0, [r2, #1]
  5ef39c:	e1530002 	cmp	r3, r2
  5ef3a0:	e5531001 	ldrb	r1, [r3, #-1]
  5ef3a4:	e0201001 	eor	r1, r0, r1
  5ef3a8:	e5431001 	strb	r1, [r3, #-1]
  5ef3ac:	e5d20001 	ldrb	r0, [r2, #1]
  5ef3b0:	e0211000 	eor	r1, r1, r0
  5ef3b4:	e5c21001 	strb	r1, [r2, #1]
  5ef3b8:	e5530001 	ldrb	r0, [r3, #-1]
  5ef3bc:	e2422001 	sub	r2, r2, #1	; 0x1
  5ef3c0:	e0211000 	eor	r1, r1, r0
  5ef3c4:	e5431001 	strb	r1, [r3, #-1]
  5ef3c8:	e2833001 	add	r3, r3, #1	; 0x1
  5ef3cc:	3afffff1 	bcc	5ef398 <_ZN4Data16ActorPitManeuver4readEP11IStreamBase+0x44>
  5ef3d0:	e28d6004 	add	r6, sp, #4	; 0x4
  5ef3d4:	e3a02004 	mov	r2, #4	; 0x4
  5ef3d8:	e3a03000 	mov	r3, #0	; 0x0
  5ef3dc:	e594c000 	ldr	ip, [r4]
  5ef3e0:	e1a00004 	mov	r0, r4
  5ef3e4:	e1a01006 	mov	r1, r6
  5ef3e8:	e1a0e00f 	mov	lr, pc
  5ef3ec:	e59cf014 	ldr	pc, [ip, #20]
  5ef3f0:	e2855008 	add	r5, r5, #8	; 0x8
  5ef3f4:	e1a00006 	mov	r0, r6
  5ef3f8:	eb009b68 	bl	6161a0 <_ZN6Endian22SwapFromLittleToSystemIjEEvPT_>
  5ef3fc:	e59d1004 	ldr	r1, [sp, #4]
  5ef400:	e1a00005 	mov	r0, r5
  5ef404:	ebfd6547 	bl	548928 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE6resizeEj>
  5ef408:	e1a00005 	mov	r0, r5
  5ef40c:	eb00a2b4 	bl	617ee4 <_ZN13ScriptCommandIN4Data11ActorAttackEE8readDataEP11IStreamBase+0x334>
  5ef410:	e59d2004 	ldr	r2, [sp, #4]
  5ef414:	e3a03000 	mov	r3, #0	; 0x0
  5ef418:	e1a01000 	mov	r1, r0
  5ef41c:	e1a00004 	mov	r0, r4
  5ef420:	ebf67ffe 	bl	38f420 <_ZN12StreamReader12readStringExEP11IStreamBasePcy>
  5ef424:	e28dd008 	add	sp, sp, #8	; 0x8
  5ef428:	e8bd8070 	pop	{r4, r5, r6, pc}
