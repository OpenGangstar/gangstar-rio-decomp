/* _ZN9Character10turnTowardEN6glitch4core8vector3dIfEE
 * Character::turnToward(glitch::core::vector3d<float>)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 1196
 * Address: 0x005707cc  Size: 0x104
 * Instruction mode: ARM
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Character; source candidate from embedded path
 * Source file candidate: Character.cpp
 * Section: .text
 * Alias symbol indices: 1196
 * Status: analysis listing
 */

005707cc <_ZN9Character10turnTowardEN6glitch4core8vector3dIfEE>:
  5707cc:	e92d4030 	push	{r4, r5, lr}
  5707d0:	eddf7a3d 	flds	s15, [pc, #244]
  5707d4:	e24dd024 	sub	sp, sp, #36	; 0x24
  5707d8:	edc17a02 	fsts	s15, [r1, #8]
  5707dc:	edcd7a07 	fsts	s15, [sp, #28]
  5707e0:	edcd7a01 	fsts	s15, [sp, #4]
  5707e4:	edcd7a02 	fsts	s15, [sp, #8]
  5707e8:	edcd7a03 	fsts	s15, [sp, #12]
  5707ec:	edcd7a05 	fsts	s15, [sp, #20]
  5707f0:	eef77a00 	fconsts	s15, #112
  5707f4:	e28d5004 	add	r5, sp, #4	; 0x4
  5707f8:	e1a02001 	mov	r2, r1
  5707fc:	e1a04000 	mov	r4, r0
  570800:	e28d1014 	add	r1, sp, #20	; 0x14
  570804:	e1a00005 	mov	r0, r5
  570808:	edcd7a04 	fsts	s15, [sp, #16]
  57080c:	eeff7a00 	fconsts	s15, #240
  570810:	edcd7a06 	fsts	s15, [sp, #24]
  570814:	ebf862cc 	bl	38934c <_ZN6glitch4core10quaternion14rotationFromToERKNS0_8vector3dIfEES5_>
  570818:	eddd6a02 	flds	s13, [sp, #8]
  57081c:	ee667aa6 	fmuls	s15, s13, s13
  570820:	ed9d6a01 	flds	s12, [sp, #4]
  570824:	ed9d7a03 	flds	s14, [sp, #12]
  570828:	eddd5a04 	flds	s11, [sp, #16]
  57082c:	ee467a06 	fmacs	s15, s12, s12
  570830:	ee477a07 	fmacs	s15, s14, s14
  570834:	ee457aa5 	fmacs	s15, s11, s11
  570838:	eef57a40 	fcmpzs	s15
  57083c:	eef1fa10 	fmstat
  570840:	1a00000a 	bne	570870 <_ZN9Character10turnTowardEN6glitch4core8vector3dIfEE+0xa4>
  570844:	e5943024 	ldr	r3, [r4, #36]
  570848:	e1a01005 	mov	r1, r5
  57084c:	e1a00003 	mov	r0, r3
  570850:	e5933000 	ldr	r3, [r3]
  570854:	e1a0e00f 	mov	lr, pc
  570858:	e593f0a0 	ldr	pc, [r3, #160]
  57085c:	e5940024 	ldr	r0, [r4, #36]
  570860:	e3a01000 	mov	r1, #0	; 0x0
  570864:	eb04a125 	bl	698d00 <_ZN6glitch5scene10ISceneNode22updateAbsolutePositionEb>
  570868:	e28dd024 	add	sp, sp, #36	; 0x24
  57086c:	e8bd8030 	pop	{r4, r5, pc}
  570870:	eeb15ae7 	fsqrts	s10, s15
  570874:	eeb45a45 	fcmps	s10, s10
  570878:	eef1fa10 	fmstat
  57087c:	1a00000a 	bne	5708ac <_ZN9Character10turnTowardEN6glitch4core8vector3dIfEE+0xe0>
  570880:	eef77a00 	fconsts	s15, #112
  570884:	eec77a85 	fdivs	s15, s15, s10
  570888:	ee655aa7 	fmuls	s11, s11, s15
  57088c:	ee266a27 	fmuls	s12, s12, s15
  570890:	edcd5a04 	fsts	s11, [sp, #16]
  570894:	ee666aa7 	fmuls	s13, s13, s15
  570898:	ed8d6a01 	fsts	s12, [sp, #4]
  57089c:	ee677a27 	fmuls	s15, s14, s15
  5708a0:	edcd6a02 	fsts	s13, [sp, #8]
  5708a4:	edcd7a03 	fsts	s15, [sp, #12]
  5708a8:	eaffffe5 	b	570844 <_ZN9Character10turnTowardEN6glitch4core8vector3dIfEE+0x78>
  5708ac:	ee170a90 	fmrs	r0, s15
  5708b0:	ebf7ffdc 	bl	370828 <_ZN3glf11GlobalsBaseD1Ev-0xd20>
  5708b4:	ed9d6a01 	flds	s12, [sp, #4]
  5708b8:	eddd6a02 	flds	s13, [sp, #8]
  5708bc:	ed9d7a03 	flds	s14, [sp, #12]
  5708c0:	eddd5a04 	flds	s11, [sp, #16]
  5708c4:	ee050a10 	fmsr	s10, r0
  5708c8:	eaffffec 	b	570880 <_ZN9Character10turnTowardEN6glitch4core8vector3dIfEE+0xb4>
  5708cc:	00000000 	.word	0x00000000
