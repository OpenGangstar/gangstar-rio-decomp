/* _ZN9Character22triggerVoodooParticlesEv
 * Character::triggerVoodooParticles()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 1662
 * Address: 0x005752f8  Size: 0xf0
 * Instruction mode: ARM
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Character; source candidate from embedded path
 * Source file candidate: Character.cpp
 * Section: .text
 * Alias symbol indices: 1662
 * Status: analysis listing
 */

005752f8 <_ZN9Character22triggerVoodooParticlesEv>:
  5752f8:	e92d41f0 	push	{r4, r5, r6, r7, r8, lr}
  5752fc:	e59037f4 	ldr	r3, [r0, #2036]
  575300:	e24dd010 	sub	sp, sp, #16	; 0x10
  575304:	e1a04000 	mov	r4, r0
  575308:	e3530000 	cmp	r3, #0	; 0x0
  57530c:	0a000001 	beq	575318 <_ZN9Character22triggerVoodooParticlesEv+0x20>
  575310:	e28dd010 	add	sp, sp, #16	; 0x10
  575314:	e8bd81f0 	pop	{r4, r5, r6, r7, r8, pc}
  575318:	e2805e7f 	add	r5, r0, #2032	; 0x7f0
  57531c:	e59f30b4 	ldr	r3, [pc, #180]	; 5753d8 <_ZN9Character22triggerVoodooParticlesEv+0xe0>
  575320:	e2855004 	add	r5, r5, #4	; 0x4
  575324:	e79f1003 	ldr	r1, [pc, r3]
  575328:	e1a00005 	mov	r0, r5
  57532c:	ebf96525 	bl	3ce7c8 <_ZN11LevelObject22AttachedParticleSystem4grabEi>
  575330:	e5946024 	ldr	r6, [r4, #36]
  575334:	e3560000 	cmp	r6, #0	; 0x0
  575338:	0a00001b 	beq	5753ac <_ZN9Character22triggerVoodooParticlesEv+0xb4>
  57533c:	e5963000 	ldr	r3, [r6]
  575340:	e28d700c 	add	r7, sp, #12	; 0xc
  575344:	e59417f4 	ldr	r1, [r4, #2036]
  575348:	e1a00007 	mov	r0, r7
  57534c:	e5938070 	ldr	r8, [r3, #112]
  575350:	eb008f0c 	bl	598f88 <_ZSt22__uninitialized_move_aIPN12CharacterTab10ModuleInfoES2_13GameAllocatorIS1_EET0_T_S6_S5_RT1_+0xd14>
  575354:	e1a01007 	mov	r1, r7
  575358:	e1a00006 	mov	r0, r6
  57535c:	e12fff38 	blx	r8
  575360:	e1a00007 	mov	r0, r7
  575364:	ebf9fe55 	bl	3f4cc0 <_ZN5boost13intrusive_ptrIN6glitch5scene10ISceneNodeEED1Ev>
  575368:	e59437f4 	ldr	r3, [r4, #2036]
  57536c:	eddf7a18 	flds	s15, [pc, #96]
  575370:	e1a0100d 	mov	r1, sp
  575374:	e1a00003 	mov	r0, r3
  575378:	e5933000 	ldr	r3, [r3]
  57537c:	e59330a8 	ldr	r3, [r3, #168]
  575380:	edcd7a02 	fsts	s15, [sp, #8]
  575384:	edcd7a00 	fsts	s15, [sp]
  575388:	edcd7a01 	fsts	s15, [sp, #4]
  57538c:	e12fff33 	blx	r3
  575390:	e3a01000 	mov	r1, #0	; 0x0
  575394:	e3a03001 	mov	r3, #1	; 0x1
  575398:	e1a00005 	mov	r0, r5
  57539c:	e5c43800 	strb	r3, [r4, #2048]
  5753a0:	e1a02001 	mov	r2, r1
  5753a4:	ebf96682 	bl	3cedb4 <_ZN11LevelObject16startParticlesFXERNS_22AttachedParticleSystemEbb>
  5753a8:	eaffffd8 	b	575310 <_ZN9Character22triggerVoodooParticlesEv+0x18>
  5753ac:	e59f0028 	ldr	r0, [pc, #40]	; 5753dc <_ZN9Character22triggerVoodooParticlesEv+0xe4>
  5753b0:	e3a010a6 	mov	r1, #166	; 0xa6
  5753b4:	e59f2024 	ldr	r2, [pc, #36]	; 5753e0 <_ZN9Character22triggerVoodooParticlesEv+0xe8>
  5753b8:	e59f3024 	ldr	r3, [pc, #36]	; 5753e4 <_ZN9Character22triggerVoodooParticlesEv+0xec>
  5753bc:	e08f0000 	add	r0, pc, r0
  5753c0:	e08f2002 	add	r2, pc, r2
  5753c4:	e08f3003 	add	r3, pc, r3
  5753c8:	ebf7efec 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  5753cc:	e5946024 	ldr	r6, [r4, #36]
  5753d0:	eaffffd9 	b	57533c <_ZN9Character22triggerVoodooParticlesEv+0x44>
  5753d4:	00000000 	.word	0x00000000
  5753d8:	00917238 	.word	0x00917238
  5753dc:	007b49d8 	.word	0x007b49d8
  5753e0:	007da5c0 	.word	0x007da5c0
  5753e4:	007b4a0c 	.word	0x007b4a0c
