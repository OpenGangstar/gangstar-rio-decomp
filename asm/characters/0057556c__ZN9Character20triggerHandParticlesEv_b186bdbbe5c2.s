/* _ZN9Character20triggerHandParticlesEv
 * Character::triggerHandParticles()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 3234
 * Address: 0x0057556c  Size: 0xa8
 * Instruction mode: ARM
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Character; source candidate from embedded path
 * Source file candidate: Character.cpp
 * Section: .text
 * Alias symbol indices: 3234
 * Status: analysis listing
 */

0057556c <_ZN9Character20triggerHandParticlesEv>:
  57556c:	e92d45f0 	push	{r4, r5, r6, r7, r8, sl, lr}
  575570:	e5905804 	ldr	r5, [r0, #2052]
  575574:	e24dd014 	sub	sp, sp, #20	; 0x14
  575578:	e1a04000 	mov	r4, r0
  57557c:	e3550000 	cmp	r5, #0	; 0x0
  575580:	0a000001 	beq	57558c <_ZN9Character20triggerHandParticlesEv+0x20>
  575584:	e28dd014 	add	sp, sp, #20	; 0x14
  575588:	e8bd85f0 	pop	{r4, r5, r6, r7, r8, sl, pc}
  57558c:	e2806b02 	add	r6, r0, #2048	; 0x800
  575590:	e3e01000 	mvn	r1, #0	; 0x0
  575594:	e2866004 	add	r6, r6, #4	; 0x4
  575598:	e28d700c 	add	r7, sp, #12	; 0xc
  57559c:	e1a00006 	mov	r0, r6
  5755a0:	ebf96488 	bl	3ce7c8 <_ZN11LevelObject22AttachedParticleSystem4grabEi>
  5755a4:	e5948a60 	ldr	r8, [r4, #2656]
  5755a8:	e5941804 	ldr	r1, [r4, #2052]
  5755ac:	e1a00007 	mov	r0, r7
  5755b0:	e5983000 	ldr	r3, [r8]
  5755b4:	e593a070 	ldr	sl, [r3, #112]
  5755b8:	eb008e72 	bl	598f88 <_ZSt22__uninitialized_move_aIPN12CharacterTab10ModuleInfoES2_13GameAllocatorIS1_EET0_T_S6_S5_RT1_+0xd14>
  5755bc:	e1a01007 	mov	r1, r7
  5755c0:	e1a00008 	mov	r0, r8
  5755c4:	e12fff3a 	blx	sl
  5755c8:	e1a00007 	mov	r0, r7
  5755cc:	ebf9fdbb 	bl	3f4cc0 <_ZN5boost13intrusive_ptrIN6glitch5scene10ISceneNodeEED1Ev>
  5755d0:	e5943804 	ldr	r3, [r4, #2052]
  5755d4:	eddf7a0d 	flds	s15, [pc, #52]
  5755d8:	e1a0100d 	mov	r1, sp
  5755dc:	e1a00003 	mov	r0, r3
  5755e0:	e5933000 	ldr	r3, [r3]
  5755e4:	e59330a8 	ldr	r3, [r3, #168]
  5755e8:	edcd7a02 	fsts	s15, [sp, #8]
  5755ec:	edcd7a00 	fsts	s15, [sp]
  5755f0:	edcd7a01 	fsts	s15, [sp, #4]
  5755f4:	e12fff33 	blx	r3
  5755f8:	e1a01005 	mov	r1, r5
  5755fc:	e5c45810 	strb	r5, [r4, #2064]
  575600:	e1a00006 	mov	r0, r6
  575604:	e1a02005 	mov	r2, r5
  575608:	ebf965e9 	bl	3cedb4 <_ZN11LevelObject16startParticlesFXERNS_22AttachedParticleSystemEbb>
  57560c:	eaffffdc 	b	575584 <_ZN9Character20triggerHandParticlesEv+0x18>
  575610:	00000000 	.word	0x00000000
