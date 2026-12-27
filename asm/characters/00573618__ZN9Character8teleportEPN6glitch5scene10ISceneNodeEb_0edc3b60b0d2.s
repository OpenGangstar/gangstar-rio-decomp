/* _ZN9Character8teleportEPN6glitch5scene10ISceneNodeEb
 * Character::teleport(glitch::scene::ISceneNode*, bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 21497
 * Address: 0x00573618  Size: 0x154
 * Instruction mode: ARM
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Character; source candidate from embedded path
 * Source file candidate: Character.cpp
 * Section: .text
 * Alias symbol indices: 21497
 * Status: analysis listing
 */

00573618 <_ZN9Character8teleportEPN6glitch5scene10ISceneNodeEb>:
  573618:	e92d40f0 	push	{r4, r5, r6, r7, lr}
  57361c:	e1a04000 	mov	r4, r0
  573620:	e24dd0cc 	sub	sp, sp, #204	; 0xcc
  573624:	e5913000 	ldr	r3, [r1]
  573628:	e1a00001 	mov	r0, r1
  57362c:	e1a06002 	mov	r6, r2
  573630:	e1a0e00f 	mov	lr, pc
  573634:	e593f050 	ldr	pc, [r3, #80]
  573638:	e28d5048 	add	r5, sp, #72	; 0x48
  57363c:	e1a01000 	mov	r1, r0
  573640:	e1a00005 	mov	r0, r5
  573644:	eb009647 	bl	598f68 <_ZSt22__uninitialized_move_aIPN12CharacterTab10ModuleInfoES2_13GameAllocatorIS1_EET0_T_S6_S5_RT1_+0xcf4>
  573648:	e3560000 	cmp	r6, #0	; 0x0
  57364c:	0a000039 	beq	573738 <_ZN9Character8teleportEPN6glitch5scene10ISceneNodeEb+0x120>
  573650:	e5943024 	ldr	r3, [r4, #36]
  573654:	e28d7004 	add	r7, sp, #4	; 0x4
  573658:	e28d609c 	add	r6, sp, #156	; 0x9c
  57365c:	e1a00003 	mov	r0, r3
  573660:	e5933000 	ldr	r3, [r3]
  573664:	e1a0e00f 	mov	lr, pc
  573668:	e593f050 	ldr	pc, [r3, #80]
  57366c:	e1a01000 	mov	r1, r0
  573670:	e1a00007 	mov	r0, r7
  573674:	eb00963b 	bl	598f68 <_ZSt22__uninitialized_move_aIPN12CharacterTab10ModuleInfoES2_13GameAllocatorIS1_EET0_T_S6_S5_RT1_+0xcf4>
  573678:	e1a01007 	mov	r1, r7
  57367c:	e28d00ac 	add	r0, sp, #172	; 0xac
  573680:	ebfcbde6 	bl	4a2e20 <_ZN6glitch4core10quaternionC1ERKNS0_8CMatrix4IfEE>
  573684:	e1a01005 	mov	r1, r5
  573688:	e1a00006 	mov	r0, r6
  57368c:	ebfcbde3 	bl	4a2e20 <_ZN6glitch4core10quaternionC1ERKNS0_8CMatrix4IfEE>
  573690:	e3001fdb 	movw	r1, #4059	; 0xfdb
  573694:	e3441049 	movt	r1, #16457	; 0x4049
  573698:	e28d008c 	add	r0, sp, #140	; 0x8c
  57369c:	eddd7a2b 	flds	s15, [sp, #172]
  5736a0:	edcd7a27 	fsts	s15, [sp, #156]
  5736a4:	eddd7a2c 	flds	s15, [sp, #176]
  5736a8:	edcd7a28 	fsts	s15, [sp, #160]
  5736ac:	eb0095ef 	bl	598e70 <_ZSt22__uninitialized_move_aIPN12CharacterTab10ModuleInfoES2_13GameAllocatorIS1_EET0_T_S6_S5_RT1_+0xbfc>
  5736b0:	ed9d5a27 	flds	s10, [sp, #156]
  5736b4:	ed9d2a2a 	flds	s4, [sp, #168]
  5736b8:	ed9d4a23 	flds	s8, [sp, #140]
  5736bc:	eddd5a24 	flds	s11, [sp, #144]
  5736c0:	ed9d3a25 	flds	s6, [sp, #148]
  5736c4:	ee256a04 	fmuls	s12, s10, s8
  5736c8:	eddd4a29 	flds	s9, [sp, #164]
  5736cc:	eddd3a28 	flds	s7, [sp, #160]
  5736d0:	eddd2a26 	flds	s5, [sp, #152]
  5736d4:	e5943024 	ldr	r3, [r4, #36]
  5736d8:	e1a01006 	mov	r1, r6
  5736dc:	e1a00003 	mov	r0, r3
  5736e0:	ee646a02 	fmuls	s13, s8, s4
  5736e4:	ee227a25 	fmuls	s14, s4, s11
  5736e8:	ee627a03 	fmuls	s15, s4, s6
  5736ec:	ee126a82 	fmscs	s12, s5, s4
  5736f0:	ee426a85 	fmacs	s13, s5, s10
  5736f4:	ee027aa3 	fmacs	s14, s5, s7
  5736f8:	ee427aa4 	fmacs	s15, s5, s9
  5736fc:	ee056ae3 	fnmacs	s12, s11, s7
  573700:	ee456aa4 	fmacs	s13, s11, s9
  573704:	ee057a03 	fmacs	s14, s10, s6
  573708:	ee447a23 	fmacs	s15, s8, s7
  57370c:	ee046ac3 	fnmacs	s12, s9, s6
  573710:	ee436a63 	fnmacs	s13, s6, s7
  573714:	ed8d6a2a 	fsts	s12, [sp, #168]
  573718:	ee047a64 	fnmacs	s14, s8, s9
  57371c:	edcd6a27 	fsts	s13, [sp, #156]
  573720:	ee457a65 	fnmacs	s15, s10, s11
  573724:	ed8d7a28 	fsts	s14, [sp, #160]
  573728:	edcd7a29 	fsts	s15, [sp, #164]
  57372c:	e5933000 	ldr	r3, [r3]
  573730:	e1a0e00f 	mov	lr, pc
  573734:	e593f0a0 	ldr	pc, [r3, #160]
  573738:	e5943000 	ldr	r3, [r4]
  57373c:	eddd7a1f 	flds	s15, [sp, #124]
  573740:	e1a00004 	mov	r0, r4
  573744:	e28d10bc 	add	r1, sp, #188	; 0xbc
  573748:	e593307c 	ldr	r3, [r3, #124]
  57374c:	edcd7a30 	fsts	s15, [sp, #192]
  573750:	eddd7a1e 	flds	s15, [sp, #120]
  573754:	edcd7a2f 	fsts	s15, [sp, #188]
  573758:	eddd7a20 	flds	s15, [sp, #128]
  57375c:	edcd7a31 	fsts	s15, [sp, #196]
  573760:	e12fff33 	blx	r3
  573764:	e28dd0cc 	add	sp, sp, #204	; 0xcc
  573768:	e8bd80f0 	pop	{r4, r5, r6, r7, pc}
