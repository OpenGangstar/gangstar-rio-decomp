/* _ZN9Character22triggerShieldParticlesEv
 * Character::triggerShieldParticles()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 21727
 * Address: 0x005753e8  Size: 0x160
 * Instruction mode: ARM
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Character; source candidate from embedded path
 * Source file candidate: Character.cpp
 * Section: .text
 * Alias symbol indices: 21727
 * Status: analysis listing
 */

005753e8 <_ZN9Character22triggerShieldParticlesEv>:
  5753e8:	e92d4ff0 	push	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
  5753ec:	ed2d8b02 	vstmdb	sp!, {d8}
  5753f0:	e5903814 	ldr	r3, [r0, #2068]
  5753f4:	e24dd02c 	sub	sp, sp, #44	; 0x2c
  5753f8:	e1a04000 	mov	r4, r0
  5753fc:	e3530000 	cmp	r3, #0	; 0x0
  575400:	0a000002 	beq	575410 <_ZN9Character22triggerShieldParticlesEv+0x28>
  575404:	e28dd02c 	add	sp, sp, #44	; 0x2c
  575408:	ecbd8b02 	vldmia	sp!, {d8}
  57540c:	e8bd8ff0 	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
  575410:	e5905824 	ldr	r5, [r0, #2084]
  575414:	e3550000 	cmp	r5, #0	; 0x0
  575418:	1afffff9 	bne	575404 <_ZN9Character22triggerShieldParticlesEv+0x1c>
  57541c:	e2803024 	add	r3, r0, #36	; 0x24
  575420:	e2808e81 	add	r8, r0, #2064	; 0x810
  575424:	e58d3004 	str	r3, [sp, #4]
  575428:	e2888004 	add	r8, r8, #4	; 0x4
  57542c:	e59f310c 	ldr	r3, [pc, #268]	; 575540 <_ZN9Character22triggerShieldParticlesEv+0x158>
  575430:	e1a00008 	mov	r0, r8
  575434:	e28da024 	add	sl, sp, #36	; 0x24
  575438:	e1a07004 	mov	r7, r4
  57543c:	e79f1003 	ldr	r1, [pc, r3]
  575440:	ed9f8a3d 	flds	s16, [pc, #244]
  575444:	ebf964df 	bl	3ce7c8 <_ZN11LevelObject22AttachedParticleSystem4grabEi>
  575448:	e59d0004 	ldr	r0, [sp, #4]
  57544c:	ebf9fe09 	bl	3f4c78 <_ZNK5boost13intrusive_ptrIN6glitch5scene10ISceneNodeEEptEv>
  575450:	e5941814 	ldr	r1, [r4, #2068]
  575454:	e28d6020 	add	r6, sp, #32	; 0x20
  575458:	e5903000 	ldr	r3, [r0]
  57545c:	e1a09000 	mov	r9, r0
  575460:	e1a0000a 	mov	r0, sl
  575464:	e593b070 	ldr	fp, [r3, #112]
  575468:	eb008ec6 	bl	598f88 <_ZSt22__uninitialized_move_aIPN12CharacterTab10ModuleInfoES2_13GameAllocatorIS1_EET0_T_S6_S5_RT1_+0xd14>
  57546c:	e1a0100a 	mov	r1, sl
  575470:	e1a00009 	mov	r0, r9
  575474:	e12fff3b 	blx	fp
  575478:	e1a0000a 	mov	r0, sl
  57547c:	ebf9fe0f 	bl	3f4cc0 <_ZN5boost13intrusive_ptrIN6glitch5scene10ISceneNodeEED1Ev>
  575480:	e5943814 	ldr	r3, [r4, #2068]
  575484:	e28d1014 	add	r1, sp, #20	; 0x14
  575488:	e1a00003 	mov	r0, r3
  57548c:	e5933000 	ldr	r3, [r3]
  575490:	e59330a8 	ldr	r3, [r3, #168]
  575494:	ed8d8a05 	fsts	s16, [sp, #20]
  575498:	ed8d8a06 	fsts	s16, [sp, #24]
  57549c:	ed8d8a07 	fsts	s16, [sp, #28]
  5754a0:	e12fff33 	blx	r3
  5754a4:	e1a02005 	mov	r2, r5
  5754a8:	e3a01001 	mov	r1, #1	; 0x1
  5754ac:	e1a00008 	mov	r0, r8
  5754b0:	e5e71820 	strb	r1, [r7, #2080]!
  5754b4:	e2877004 	add	r7, r7, #4	; 0x4
  5754b8:	ebf9663d 	bl	3cedb4 <_ZN11LevelObject16startParticlesFXERNS_22AttachedParticleSystemEbb>
  5754bc:	e59f3080 	ldr	r3, [pc, #128]	; 575544 <_ZN9Character22triggerShieldParticlesEv+0x15c>
  5754c0:	e1a00007 	mov	r0, r7
  5754c4:	e79f1003 	ldr	r1, [pc, r3]
  5754c8:	ebf964be 	bl	3ce7c8 <_ZN11LevelObject22AttachedParticleSystem4grabEi>
  5754cc:	e59d0004 	ldr	r0, [sp, #4]
  5754d0:	ebf9fde8 	bl	3f4c78 <_ZNK5boost13intrusive_ptrIN6glitch5scene10ISceneNodeEEptEv>
  5754d4:	e5941824 	ldr	r1, [r4, #2084]
  5754d8:	e1a08000 	mov	r8, r0
  5754dc:	e1a00006 	mov	r0, r6
  5754e0:	e5983000 	ldr	r3, [r8]
  5754e4:	e593a070 	ldr	sl, [r3, #112]
  5754e8:	eb008ea6 	bl	598f88 <_ZSt22__uninitialized_move_aIPN12CharacterTab10ModuleInfoES2_13GameAllocatorIS1_EET0_T_S6_S5_RT1_+0xd14>
  5754ec:	e1a01006 	mov	r1, r6
  5754f0:	e1a00008 	mov	r0, r8
  5754f4:	e12fff3a 	blx	sl
  5754f8:	e1a00006 	mov	r0, r6
  5754fc:	ebf9fdef 	bl	3f4cc0 <_ZN5boost13intrusive_ptrIN6glitch5scene10ISceneNodeEED1Ev>
  575500:	e5943824 	ldr	r3, [r4, #2084]
  575504:	e28d1008 	add	r1, sp, #8	; 0x8
  575508:	e1a00003 	mov	r0, r3
  57550c:	e5933000 	ldr	r3, [r3]
  575510:	e59330a8 	ldr	r3, [r3, #168]
  575514:	ed8d8a04 	fsts	s16, [sp, #16]
  575518:	ed8d8a02 	fsts	s16, [sp, #8]
  57551c:	ed8d8a03 	fsts	s16, [sp, #12]
  575520:	e12fff33 	blx	r3
  575524:	e1a01005 	mov	r1, r5
  575528:	e5c45830 	strb	r5, [r4, #2096]
  57552c:	e1a00007 	mov	r0, r7
  575530:	e1a02005 	mov	r2, r5
  575534:	ebf9661e 	bl	3cedb4 <_ZN11LevelObject16startParticlesFXERNS_22AttachedParticleSystemEbb>
  575538:	eaffffb1 	b	575404 <_ZN9Character22triggerShieldParticlesEv+0x1c>
  57553c:	00000000 	.word	0x00000000
  575540:	00917124 	.word	0x00917124
  575544:	009170a0 	.word	0x009170a0
