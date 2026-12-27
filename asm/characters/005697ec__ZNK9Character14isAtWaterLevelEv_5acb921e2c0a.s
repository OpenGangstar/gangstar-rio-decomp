/* _ZNK9Character14isAtWaterLevelEv
 * Character::isAtWaterLevel() const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 25790
 * Address: 0x005697ec  Size: 0x94
 * Instruction mode: ARM
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Character; source candidate from embedded path
 * Source file candidate: Character.cpp
 * Section: .text
 * Alias symbol indices: 25790
 * Status: analysis listing
 */

005697ec <_ZNK9Character14isAtWaterLevelEv>:
  5697ec:	e92d4010 	push	{r4, lr}
  5697f0:	e5903024 	ldr	r3, [r0, #36]
  5697f4:	e24dd048 	sub	sp, sp, #72	; 0x48
  5697f8:	e1a04000 	mov	r4, r0
  5697fc:	e3530000 	cmp	r3, #0	; 0x0
  569800:	0a000011 	beq	56984c <_ZNK9Character14isAtWaterLevelEv+0x60>
  569804:	e1a00003 	mov	r0, r3
  569808:	e5933000 	ldr	r3, [r3]
  56980c:	e1a0e00f 	mov	lr, pc
  569810:	e593f050 	ldr	pc, [r3, #80]
  569814:	e1a01000 	mov	r1, r0
  569818:	e28d0004 	add	r0, sp, #4	; 0x4
  56981c:	eb00bdd1 	bl	598f68 <_ZSt22__uninitialized_move_aIPN12CharacterTab10ModuleInfoES2_13GameAllocatorIS1_EET0_T_S6_S5_RT1_+0xcf4>
  569820:	e594302c 	ldr	r3, [r4, #44]
  569824:	e3a02000 	mov	r2, #0	; 0x0
  569828:	ed9d7a0f 	flds	s14, [sp, #60]
  56982c:	e5cd2044 	strb	r2, [sp, #68]
  569830:	edd37a02 	flds	s15, [r3, #8]
  569834:	eeb47ae7 	fcmpes	s14, s15
  569838:	eef1fa10 	fmstat
  56983c:	83a00000 	movhi	r0, #0	; 0x0
  569840:	93a00001 	movls	r0, #1	; 0x1
  569844:	e28dd048 	add	sp, sp, #72	; 0x48
  569848:	e8bd8010 	pop	{r4, pc}
  56984c:	e59f0020 	ldr	r0, [pc, #32]	; 569874 <_ZNK9Character14isAtWaterLevelEv+0x88>
  569850:	e3a010a6 	mov	r1, #166	; 0xa6
  569854:	e59f201c 	ldr	r2, [pc, #28]	; 569878 <_ZNK9Character14isAtWaterLevelEv+0x8c>
  569858:	e59f301c 	ldr	r3, [pc, #28]	; 56987c <_ZNK9Character14isAtWaterLevelEv+0x90>
  56985c:	e08f0000 	add	r0, pc, r0
  569860:	e08f2002 	add	r2, pc, r2
  569864:	e08f3003 	add	r3, pc, r3
  569868:	ebf81ec4 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  56986c:	e5943024 	ldr	r3, [r4, #36]
  569870:	eaffffe3 	b	569804 <_ZNK9Character14isAtWaterLevelEv+0x18>
  569874:	007c0538 	.word	0x007c0538
  569878:	007e6120 	.word	0x007e6120
  56987c:	007c056c 	.word	0x007c056c
