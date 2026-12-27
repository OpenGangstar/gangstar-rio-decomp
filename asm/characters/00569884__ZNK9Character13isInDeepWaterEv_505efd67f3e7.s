/* _ZNK9Character13isInDeepWaterEv
 * Character::isInDeepWater() const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 9839
 * Address: 0x00569884  Size: 0xa0
 * Instruction mode: ARM
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Character; source candidate from embedded path
 * Source file candidate: Character.cpp
 * Section: .text
 * Alias symbol indices: 9839
 * Status: analysis listing
 */

00569884 <_ZNK9Character13isInDeepWaterEv>:
  569884:	e92d4010 	push	{r4, lr}
  569888:	e5903024 	ldr	r3, [r0, #36]
  56988c:	e24dd048 	sub	sp, sp, #72	; 0x48
  569890:	e1a04000 	mov	r4, r0
  569894:	e3530000 	cmp	r3, #0	; 0x0
  569898:	0a000013 	beq	5698ec <_ZNK9Character13isInDeepWaterEv+0x68>
  56989c:	e1a00003 	mov	r0, r3
  5698a0:	e5933000 	ldr	r3, [r3]
  5698a4:	e1a0e00f 	mov	lr, pc
  5698a8:	e593f050 	ldr	pc, [r3, #80]
  5698ac:	e1a01000 	mov	r1, r0
  5698b0:	e28d0004 	add	r0, sp, #4	; 0x4
  5698b4:	eb00bdab 	bl	598f68 <_ZSt22__uninitialized_move_aIPN12CharacterTab10ModuleInfoES2_13GameAllocatorIS1_EET0_T_S6_S5_RT1_+0xcf4>
  5698b8:	e594302c 	ldr	r3, [r4, #44]
  5698bc:	e3a02000 	mov	r2, #0	; 0x0
  5698c0:	eddf7a13 	flds	s15, [pc, #76]
  5698c4:	e5cd2044 	strb	r2, [sp, #68]
  5698c8:	ed937a02 	flds	s14, [r3, #8]
  5698cc:	ee777a67 	fsubs	s15, s14, s15
  5698d0:	ed9d7a0f 	flds	s14, [sp, #60]
  5698d4:	eeb47ae7 	fcmpes	s14, s15
  5698d8:	eef1fa10 	fmstat
  5698dc:	83a00000 	movhi	r0, #0	; 0x0
  5698e0:	93a00001 	movls	r0, #1	; 0x1
  5698e4:	e28dd048 	add	sp, sp, #72	; 0x48
  5698e8:	e8bd8010 	pop	{r4, pc}
  5698ec:	e59f0024 	ldr	r0, [pc, #36]	; 569918 <_ZNK9Character13isInDeepWaterEv+0x94>
  5698f0:	e3a010a6 	mov	r1, #166	; 0xa6
  5698f4:	e59f2020 	ldr	r2, [pc, #32]	; 56991c <_ZNK9Character13isInDeepWaterEv+0x98>
  5698f8:	e59f3020 	ldr	r3, [pc, #32]	; 569920 <_ZNK9Character13isInDeepWaterEv+0x9c>
  5698fc:	e08f0000 	add	r0, pc, r0
  569900:	e08f2002 	add	r2, pc, r2
  569904:	e08f3003 	add	r3, pc, r3
  569908:	ebf81e9c 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  56990c:	e5943024 	ldr	r3, [r4, #36]
  569910:	eaffffe1 	b	56989c <_ZNK9Character13isInDeepWaterEv+0x18>
  569914:	430c0000 	.word	0x430c0000
  569918:	007c0498 	.word	0x007c0498
  56991c:	007e6080 	.word	0x007e6080
  569920:	007c04cc 	.word	0x007c04cc
