/* _ZN9Character11triggerFireEv
 * Character::triggerFire()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 35
 * Address: 0x00575208  Size: 0xf0
 * Instruction mode: ARM
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Character; source candidate from embedded path
 * Source file candidate: Character.cpp
 * Section: .text
 * Alias symbol indices: 35
 * Status: analysis listing
 */

00575208 <_ZN9Character11triggerFireEv>:
  575208:	e92d41f0 	push	{r4, r5, r6, r7, r8, lr}
  57520c:	e59037a4 	ldr	r3, [r0, #1956]
  575210:	e24dd010 	sub	sp, sp, #16	; 0x10
  575214:	e1a04000 	mov	r4, r0
  575218:	e3530000 	cmp	r3, #0	; 0x0
  57521c:	0a000001 	beq	575228 <_ZN9Character11triggerFireEv+0x20>
  575220:	e28dd010 	add	sp, sp, #16	; 0x10
  575224:	e8bd81f0 	pop	{r4, r5, r6, r7, r8, pc}
  575228:	e59f30b8 	ldr	r3, [pc, #184]	; 5752e8 <_ZN9Character11triggerFireEv+0xe0>
  57522c:	e2805e7a 	add	r5, r0, #1952	; 0x7a0
  575230:	e2855004 	add	r5, r5, #4	; 0x4
  575234:	e79f3003 	ldr	r3, [pc, r3]
  575238:	e1a00005 	mov	r0, r5
  57523c:	e5931000 	ldr	r1, [r3]
  575240:	ebf96560 	bl	3ce7c8 <_ZN11LevelObject22AttachedParticleSystem4grabEi>
  575244:	e5946024 	ldr	r6, [r4, #36]
  575248:	e3560000 	cmp	r6, #0	; 0x0
  57524c:	0a00001a 	beq	5752bc <_ZN9Character11triggerFireEv+0xb4>
  575250:	e5963000 	ldr	r3, [r6]
  575254:	e28d700c 	add	r7, sp, #12	; 0xc
  575258:	e59417a4 	ldr	r1, [r4, #1956]
  57525c:	e1a00007 	mov	r0, r7
  575260:	e5938070 	ldr	r8, [r3, #112]
  575264:	eb008f47 	bl	598f88 <_ZSt22__uninitialized_move_aIPN12CharacterTab10ModuleInfoES2_13GameAllocatorIS1_EET0_T_S6_S5_RT1_+0xd14>
  575268:	e1a01007 	mov	r1, r7
  57526c:	e1a00006 	mov	r0, r6
  575270:	e12fff38 	blx	r8
  575274:	e1a00007 	mov	r0, r7
  575278:	ebf9fe90 	bl	3f4cc0 <_ZN5boost13intrusive_ptrIN6glitch5scene10ISceneNodeEED1Ev>
  57527c:	e59437a4 	ldr	r3, [r4, #1956]
  575280:	eddf7a17 	flds	s15, [pc, #92]
  575284:	e1a0100d 	mov	r1, sp
  575288:	e1a00003 	mov	r0, r3
  57528c:	e5933000 	ldr	r3, [r3]
  575290:	e59330a8 	ldr	r3, [r3, #168]
  575294:	edcd7a01 	fsts	s15, [sp, #4]
  575298:	edcd7a00 	fsts	s15, [sp]
  57529c:	eef07a08 	fconsts	s15, #8
  5752a0:	edcd7a02 	fsts	s15, [sp, #8]
  5752a4:	e12fff33 	blx	r3
  5752a8:	e1a00005 	mov	r0, r5
  5752ac:	e3a01001 	mov	r1, #1	; 0x1
  5752b0:	e3a02000 	mov	r2, #0	; 0x0
  5752b4:	ebf966be 	bl	3cedb4 <_ZN11LevelObject16startParticlesFXERNS_22AttachedParticleSystemEbb>
  5752b8:	eaffffd8 	b	575220 <_ZN9Character11triggerFireEv+0x18>
  5752bc:	e59f0028 	ldr	r0, [pc, #40]	; 5752ec <_ZN9Character11triggerFireEv+0xe4>
  5752c0:	e3a010a6 	mov	r1, #166	; 0xa6
  5752c4:	e59f2024 	ldr	r2, [pc, #36]	; 5752f0 <_ZN9Character11triggerFireEv+0xe8>
  5752c8:	e59f3024 	ldr	r3, [pc, #36]	; 5752f4 <_ZN9Character11triggerFireEv+0xec>
  5752cc:	e08f0000 	add	r0, pc, r0
  5752d0:	e08f2002 	add	r2, pc, r2
  5752d4:	e08f3003 	add	r3, pc, r3
  5752d8:	ebf7f028 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  5752dc:	e5946024 	ldr	r6, [r4, #36]
  5752e0:	eaffffda 	b	575250 <_ZN9Character11triggerFireEv+0x48>
  5752e4:	00000000 	.word	0x00000000
  5752e8:	009121d4 	.word	0x009121d4
  5752ec:	007b4ac8 	.word	0x007b4ac8
  5752f0:	007da6b0 	.word	0x007da6b0
  5752f4:	007b4afc 	.word	0x007b4afc
