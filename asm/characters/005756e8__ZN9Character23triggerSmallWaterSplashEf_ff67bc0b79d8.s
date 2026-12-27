/* _ZN9Character23triggerSmallWaterSplashEf
 * Character::triggerSmallWaterSplash(float)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 24919
 * Address: 0x005756e8  Size: 0xd0
 * Instruction mode: ARM
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Character; source candidate from embedded path
 * Source file candidate: Character.cpp
 * Section: .text
 * Alias symbol indices: 24919
 * Status: analysis listing
 */

005756e8 <_ZN9Character23triggerSmallWaterSplashEf>:
  5756e8:	e92d47f0 	push	{r4, r5, r6, r7, r8, r9, sl, lr}
  5756ec:	e59067c4 	ldr	r6, [r0, #1988]
  5756f0:	e24dd010 	sub	sp, sp, #16	; 0x10
  5756f4:	e1a04000 	mov	r4, r0
  5756f8:	e3560000 	cmp	r6, #0	; 0x0
  5756fc:	e1a05001 	mov	r5, r1
  575700:	0a000010 	beq	575748 <_ZN9Character23triggerSmallWaterSplashEf+0x60>
  575704:	e5963000 	ldr	r3, [r6]
  575708:	e1a00006 	mov	r0, r6
  57570c:	e1a0e00f 	mov	lr, pc
  575710:	e593f0a4 	ldr	pc, [r3, #164]
  575714:	e59437c4 	ldr	r3, [r4, #1988]
  575718:	e1a0100d 	mov	r1, sp
  57571c:	edd07a00 	flds	s15, [r0]
  575720:	edcd7a00 	fsts	s15, [sp]
  575724:	edd07a01 	flds	s15, [r0, #4]
  575728:	e58d5008 	str	r5, [sp, #8]
  57572c:	e1a00003 	mov	r0, r3
  575730:	edcd7a01 	fsts	s15, [sp, #4]
  575734:	e5933000 	ldr	r3, [r3]
  575738:	e1a0e00f 	mov	lr, pc
  57573c:	e593f0a8 	ldr	pc, [r3, #168]
  575740:	e28dd010 	add	sp, sp, #16	; 0x10
  575744:	e8bd87f0 	pop	{r4, r5, r6, r7, r8, r9, sl, pc}
  575748:	e59f3064 	ldr	r3, [pc, #100]	; 5757b4 <_ZN9Character23triggerSmallWaterSplashEf+0xcc>
  57574c:	e2807d1f 	add	r7, r0, #1984	; 0x7c0
  575750:	e2877004 	add	r7, r7, #4	; 0x4
  575754:	e28d800c 	add	r8, sp, #12	; 0xc
  575758:	e79f3003 	ldr	r3, [pc, r3]
  57575c:	e1a00007 	mov	r0, r7
  575760:	e5931000 	ldr	r1, [r3]
  575764:	ebf96417 	bl	3ce7c8 <_ZN11LevelObject22AttachedParticleSystem4grabEi>
  575768:	e2840024 	add	r0, r4, #36	; 0x24
  57576c:	ebf9fd41 	bl	3f4c78 <_ZNK5boost13intrusive_ptrIN6glitch5scene10ISceneNodeEEptEv>
  575770:	e59417c4 	ldr	r1, [r4, #1988]
  575774:	e1a0a000 	mov	sl, r0
  575778:	e1a00008 	mov	r0, r8
  57577c:	e59a3000 	ldr	r3, [sl]
  575780:	e5939070 	ldr	r9, [r3, #112]
  575784:	eb008dff 	bl	598f88 <_ZSt22__uninitialized_move_aIPN12CharacterTab10ModuleInfoES2_13GameAllocatorIS1_EET0_T_S6_S5_RT1_+0xd14>
  575788:	e1a01008 	mov	r1, r8
  57578c:	e1a0000a 	mov	r0, sl
  575790:	e12fff39 	blx	r9
  575794:	e1a00008 	mov	r0, r8
  575798:	ebf9fd48 	bl	3f4cc0 <_ZN5boost13intrusive_ptrIN6glitch5scene10ISceneNodeEED1Ev>
  57579c:	e1a02006 	mov	r2, r6
  5757a0:	e1a00007 	mov	r0, r7
  5757a4:	e3a01001 	mov	r1, #1	; 0x1
  5757a8:	ebf96581 	bl	3cedb4 <_ZN11LevelObject16startParticlesFXERNS_22AttachedParticleSystemEbb>
  5757ac:	e59467c4 	ldr	r6, [r4, #1988]
  5757b0:	eaffffd3 	b	575704 <_ZN9Character23triggerSmallWaterSplashEf+0x1c>
  5757b4:	00914234 	.word	0x00914234
