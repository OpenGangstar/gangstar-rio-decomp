/* _ZN9Character7elevateEf
 * Character::elevate(float)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 26803
 * Address: 0x0056d4d4  Size: 0x134
 * Instruction mode: ARM
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Character; source candidate from embedded path
 * Source file candidate: Character.cpp
 * Section: .text
 * Alias symbol indices: 26803
 * Status: analysis listing
 */

0056d4d4 <_ZN9Character7elevateEf>:
  56d4d4:	e92d4030 	push	{r4, r5, lr}
  56d4d8:	ed2d8b02 	vstmdb	sp!, {d8}
  56d4dc:	e5903024 	ldr	r3, [r0, #36]
  56d4e0:	ee081a10 	fmsr	s16, r1
  56d4e4:	e24dd04c 	sub	sp, sp, #76	; 0x4c
  56d4e8:	e1a04000 	mov	r4, r0
  56d4ec:	e3530000 	cmp	r3, #0	; 0x0
  56d4f0:	0a000019 	beq	56d55c <_ZN9Character7elevateEf+0x88>
  56d4f4:	e1a00003 	mov	r0, r3
  56d4f8:	e5933000 	ldr	r3, [r3]
  56d4fc:	e1a0e00f 	mov	lr, pc
  56d500:	e593f050 	ldr	pc, [r3, #80]
  56d504:	e28d5004 	add	r5, sp, #4	; 0x4
  56d508:	e1a01000 	mov	r1, r0
  56d50c:	e1a00005 	mov	r0, r5
  56d510:	eb00ae94 	bl	598f68 <_ZSt22__uninitialized_move_aIPN12CharacterTab10ModuleInfoES2_13GameAllocatorIS1_EET0_T_S6_S5_RT1_+0xcf4>
  56d514:	eddd7a0f 	flds	s15, [sp, #60]
  56d518:	ee378a88 	fadds	s16, s15, s16
  56d51c:	e5940024 	ldr	r0, [r4, #36]
  56d520:	e3a03000 	mov	r3, #0	; 0x0
  56d524:	e5cd3044 	strb	r3, [sp, #68]
  56d528:	e1500003 	cmp	r0, r3
  56d52c:	ed8d8a0f 	fsts	s16, [sp, #60]
  56d530:	0a000013 	beq	56d584 <_ZN9Character7elevateEf+0xb0>
  56d534:	e1a01005 	mov	r1, r5
  56d538:	eb04a951 	bl	697a84 <_ZN6glitch5scene10ISceneNode25setAbsoluteTransformationERKNS_4core8CMatrix4IfEE>
  56d53c:	e5940024 	ldr	r0, [r4, #36]
  56d540:	e3500000 	cmp	r0, #0	; 0x0
  56d544:	0a00001c 	beq	56d5bc <_ZN9Character7elevateEf+0xe8>
  56d548:	e3a01000 	mov	r1, #0	; 0x0
  56d54c:	eb04adeb 	bl	698d00 <_ZN6glitch5scene10ISceneNode22updateAbsolutePositionEb>
  56d550:	e28dd04c 	add	sp, sp, #76	; 0x4c
  56d554:	ecbd8b02 	vldmia	sp!, {d8}
  56d558:	e8bd8030 	pop	{r4, r5, pc}
  56d55c:	e59f0080 	ldr	r0, [pc, #128]	; 56d5e4 <_ZN9Character7elevateEf+0x110>
  56d560:	e3a010a6 	mov	r1, #166	; 0xa6
  56d564:	e59f207c 	ldr	r2, [pc, #124]	; 56d5e8 <_ZN9Character7elevateEf+0x114>
  56d568:	e59f307c 	ldr	r3, [pc, #124]	; 56d5ec <_ZN9Character7elevateEf+0x118>
  56d56c:	e08f0000 	add	r0, pc, r0
  56d570:	e08f2002 	add	r2, pc, r2
  56d574:	e08f3003 	add	r3, pc, r3
  56d578:	ebf80f80 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  56d57c:	e5943024 	ldr	r3, [r4, #36]
  56d580:	eaffffdb 	b	56d4f4 <_ZN9Character7elevateEf+0x20>
  56d584:	e59f0064 	ldr	r0, [pc, #100]	; 56d5f0 <_ZN9Character7elevateEf+0x11c>
  56d588:	e3a010a6 	mov	r1, #166	; 0xa6
  56d58c:	e59f2060 	ldr	r2, [pc, #96]	; 56d5f4 <_ZN9Character7elevateEf+0x120>
  56d590:	e59f3060 	ldr	r3, [pc, #96]	; 56d5f8 <_ZN9Character7elevateEf+0x124>
  56d594:	e08f0000 	add	r0, pc, r0
  56d598:	e08f2002 	add	r2, pc, r2
  56d59c:	e08f3003 	add	r3, pc, r3
  56d5a0:	ebf80f76 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  56d5a4:	e5940024 	ldr	r0, [r4, #36]
  56d5a8:	e1a01005 	mov	r1, r5
  56d5ac:	eb04a934 	bl	697a84 <_ZN6glitch5scene10ISceneNode25setAbsoluteTransformationERKNS_4core8CMatrix4IfEE>
  56d5b0:	e5940024 	ldr	r0, [r4, #36]
  56d5b4:	e3500000 	cmp	r0, #0	; 0x0
  56d5b8:	1affffe2 	bne	56d548 <_ZN9Character7elevateEf+0x74>
  56d5bc:	e59f0038 	ldr	r0, [pc, #56]	; 56d5fc <_ZN9Character7elevateEf+0x128>
  56d5c0:	e3a010a6 	mov	r1, #166	; 0xa6
  56d5c4:	e59f2034 	ldr	r2, [pc, #52]	; 56d600 <_ZN9Character7elevateEf+0x12c>
  56d5c8:	e59f3034 	ldr	r3, [pc, #52]	; 56d604 <_ZN9Character7elevateEf+0x130>
  56d5cc:	e08f0000 	add	r0, pc, r0
  56d5d0:	e08f2002 	add	r2, pc, r2
  56d5d4:	e08f3003 	add	r3, pc, r3
  56d5d8:	ebf80f68 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  56d5dc:	e5940024 	ldr	r0, [r4, #36]
  56d5e0:	eaffffd8 	b	56d548 <_ZN9Character7elevateEf+0x74>
  56d5e4:	007bc828 	.word	0x007bc828
  56d5e8:	007e2410 	.word	0x007e2410
  56d5ec:	007bc85c 	.word	0x007bc85c
  56d5f0:	007bc800 	.word	0x007bc800
  56d5f4:	007e23e8 	.word	0x007e23e8
  56d5f8:	007bc834 	.word	0x007bc834
  56d5fc:	007bc7c8 	.word	0x007bc7c8
  56d600:	007e23b0 	.word	0x007e23b0
  56d604:	007bc7fc 	.word	0x007bc7fc
