/* _ZN9Character21triggerBigWaterSplashEv
 * Character::triggerBigWaterSplash()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 14271
 * Address: 0x00575614  Size: 0xd4
 * Instruction mode: ARM
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Character; source candidate from embedded path
 * Source file candidate: Character.cpp
 * Section: .text
 * Alias symbol indices: 14271
 * Status: analysis listing
 */

00575614 <_ZN9Character21triggerBigWaterSplashEv>:
  575614:	e92d45f0 	push	{r4, r5, r6, r7, r8, sl, lr}
  575618:	e59057b4 	ldr	r5, [r0, #1972]
  57561c:	e24dd014 	sub	sp, sp, #20	; 0x14
  575620:	e1a04000 	mov	r4, r0
  575624:	e3550000 	cmp	r5, #0	; 0x0
  575628:	0a000011 	beq	575674 <_ZN9Character21triggerBigWaterSplashEv+0x60>
  57562c:	e5953000 	ldr	r3, [r5]
  575630:	e1a00005 	mov	r0, r5
  575634:	e1a0e00f 	mov	lr, pc
  575638:	e593f0a4 	ldr	pc, [r3, #164]
  57563c:	e59437b4 	ldr	r3, [r4, #1972]
  575640:	e1a0100d 	mov	r1, sp
  575644:	edd07a00 	flds	s15, [r0]
  575648:	edcd7a00 	fsts	s15, [sp]
  57564c:	edd07a01 	flds	s15, [r0, #4]
  575650:	e1a00003 	mov	r0, r3
  575654:	edcd7a01 	fsts	s15, [sp, #4]
  575658:	eddf7a20 	flds	s15, [pc, #128]
  57565c:	edcd7a02 	fsts	s15, [sp, #8]
  575660:	e5933000 	ldr	r3, [r3]
  575664:	e1a0e00f 	mov	lr, pc
  575668:	e593f0a8 	ldr	pc, [r3, #168]
  57566c:	e28dd014 	add	sp, sp, #20	; 0x14
  575670:	e8bd85f0 	pop	{r4, r5, r6, r7, r8, sl, pc}
  575674:	e59f3068 	ldr	r3, [pc, #104]	; 5756e4 <_ZN9Character21triggerBigWaterSplashEv+0xd0>
  575678:	e2806e7b 	add	r6, r0, #1968	; 0x7b0
  57567c:	e2866004 	add	r6, r6, #4	; 0x4
  575680:	e28d700c 	add	r7, sp, #12	; 0xc
  575684:	e79f3003 	ldr	r3, [pc, r3]
  575688:	e1a00006 	mov	r0, r6
  57568c:	e5931000 	ldr	r1, [r3]
  575690:	ebf9644c 	bl	3ce7c8 <_ZN11LevelObject22AttachedParticleSystem4grabEi>
  575694:	e2840024 	add	r0, r4, #36	; 0x24
  575698:	ebf9fd76 	bl	3f4c78 <_ZNK5boost13intrusive_ptrIN6glitch5scene10ISceneNodeEEptEv>
  57569c:	e59417b4 	ldr	r1, [r4, #1972]
  5756a0:	e1a08000 	mov	r8, r0
  5756a4:	e1a00007 	mov	r0, r7
  5756a8:	e5983000 	ldr	r3, [r8]
  5756ac:	e593a070 	ldr	sl, [r3, #112]
  5756b0:	eb008e34 	bl	598f88 <_ZSt22__uninitialized_move_aIPN12CharacterTab10ModuleInfoES2_13GameAllocatorIS1_EET0_T_S6_S5_RT1_+0xd14>
  5756b4:	e1a01007 	mov	r1, r7
  5756b8:	e1a00008 	mov	r0, r8
  5756bc:	e12fff3a 	blx	sl
  5756c0:	e1a00007 	mov	r0, r7
  5756c4:	ebf9fd7d 	bl	3f4cc0 <_ZN5boost13intrusive_ptrIN6glitch5scene10ISceneNodeEED1Ev>
  5756c8:	e1a01005 	mov	r1, r5
  5756cc:	e1a02005 	mov	r2, r5
  5756d0:	e1a00006 	mov	r0, r6
  5756d4:	ebf965b6 	bl	3cedb4 <_ZN11LevelObject16startParticlesFXERNS_22AttachedParticleSystemEbb>
  5756d8:	e59457b4 	ldr	r5, [r4, #1972]
  5756dc:	eaffffd2 	b	57562c <_ZN9Character21triggerBigWaterSplashEv+0x18>
  5756e0:	430c0000 	.word	0x430c0000
  5756e4:	0091392c 	.word	0x0091392c
