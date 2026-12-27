/* _ZN4Data18VehicleUnlockDoors4readEP11IStreamBase
 * Data::VehicleUnlockDoors::read(IStreamBase*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 1647
 * Address: 0x005fa3a8  Size: 0xd8
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: ScriptCommand template argument:Data::VehicleUnlockDoors
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 1647
 * Status: analysis listing
 */

005fa3a8 <_ZN4Data18VehicleUnlockDoors4readEP11IStreamBase>:
  5fa3a8:	e92d4070 	push	{r4, r5, r6, lr}
  5fa3ac:	e1a04001 	mov	r4, r1
  5fa3b0:	e24dd008 	sub	sp, sp, #8	; 0x8
  5fa3b4:	e2801004 	add	r1, r0, #4	; 0x4
  5fa3b8:	e3a03000 	mov	r3, #0	; 0x0
  5fa3bc:	e1a05000 	mov	r5, r0
  5fa3c0:	e594c000 	ldr	ip, [r4]
  5fa3c4:	e1a00004 	mov	r0, r4
  5fa3c8:	e3a02004 	mov	r2, #4	; 0x4
  5fa3cc:	e1a0e00f 	mov	lr, pc
  5fa3d0:	e59cf014 	ldr	pc, [ip, #20]
  5fa3d4:	e3a03001 	mov	r3, #1	; 0x1
  5fa3d8:	e3530000 	cmp	r3, #0	; 0x0
  5fa3dc:	e58d3000 	str	r3, [sp]
  5fa3e0:	1a00000f 	bne	5fa424 <_ZN4Data18VehicleUnlockDoors4readEP11IStreamBase+0x7c>
  5fa3e4:	e2853005 	add	r3, r5, #5	; 0x5
  5fa3e8:	e2852006 	add	r2, r5, #6	; 0x6
  5fa3ec:	e5d20001 	ldrb	r0, [r2, #1]
  5fa3f0:	e1530002 	cmp	r3, r2
  5fa3f4:	e5531001 	ldrb	r1, [r3, #-1]
  5fa3f8:	e0201001 	eor	r1, r0, r1
  5fa3fc:	e5431001 	strb	r1, [r3, #-1]
  5fa400:	e5d20001 	ldrb	r0, [r2, #1]
  5fa404:	e0211000 	eor	r1, r1, r0
  5fa408:	e5c21001 	strb	r1, [r2, #1]
  5fa40c:	e5530001 	ldrb	r0, [r3, #-1]
  5fa410:	e2422001 	sub	r2, r2, #1	; 0x1
  5fa414:	e0211000 	eor	r1, r1, r0
  5fa418:	e5431001 	strb	r1, [r3, #-1]
  5fa41c:	e2833001 	add	r3, r3, #1	; 0x1
  5fa420:	3afffff1 	bcc	5fa3ec <_ZN4Data18VehicleUnlockDoors4readEP11IStreamBase+0x44>
  5fa424:	e28d6004 	add	r6, sp, #4	; 0x4
  5fa428:	e3a02004 	mov	r2, #4	; 0x4
  5fa42c:	e3a03000 	mov	r3, #0	; 0x0
  5fa430:	e594c000 	ldr	ip, [r4]
  5fa434:	e1a00004 	mov	r0, r4
  5fa438:	e1a01006 	mov	r1, r6
  5fa43c:	e1a0e00f 	mov	lr, pc
  5fa440:	e59cf014 	ldr	pc, [ip, #20]
  5fa444:	e2855008 	add	r5, r5, #8	; 0x8
  5fa448:	e1a00006 	mov	r0, r6
  5fa44c:	eb006f53 	bl	6161a0 <_ZN6Endian22SwapFromLittleToSystemIjEEvPT_>
  5fa450:	e59d1004 	ldr	r1, [sp, #4]
  5fa454:	e1a00005 	mov	r0, r5
  5fa458:	ebfd3932 	bl	548928 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE6resizeEj>
  5fa45c:	e1a00005 	mov	r0, r5
  5fa460:	eb00769f 	bl	617ee4 <_ZN13ScriptCommandIN4Data11ActorAttackEE8readDataEP11IStreamBase+0x334>
  5fa464:	e59d2004 	ldr	r2, [sp, #4]
  5fa468:	e3a03000 	mov	r3, #0	; 0x0
  5fa46c:	e1a01000 	mov	r1, r0
  5fa470:	e1a00004 	mov	r0, r4
  5fa474:	ebf653e9 	bl	38f420 <_ZN12StreamReader12readStringExEP11IStreamBasePcy>
  5fa478:	e28dd008 	add	sp, sp, #8	; 0x8
  5fa47c:	e8bd8070 	pop	{r4, r5, r6, pc}
