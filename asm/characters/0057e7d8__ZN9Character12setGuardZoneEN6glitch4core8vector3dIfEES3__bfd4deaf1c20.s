/* _ZN9Character12setGuardZoneEN6glitch4core8vector3dIfEES3_
 * Character::setGuardZone(glitch::core::vector3d<float>, glitch::core::vector3d<float>)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 5092
 * Address: 0x0057e7d8  Size: 0x114
 * Instruction mode: ARM
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Character; source candidate from embedded path
 * Source file candidate: Character.cpp
 * Section: .text
 * Alias symbol indices: 5092
 * Status: analysis listing
 */

0057e7d8 <_ZN9Character12setGuardZoneEN6glitch4core8vector3dIfEES3_>:
  57e7d8:	eeb77a00 	fconsts	s14, #112
  57e7dc:	eddf7a41 	flds	s15, [pc, #260]
  57e7e0:	e92d4070 	push	{r4, r5, r6, lr}
  57e7e4:	e24dd030 	sub	sp, sp, #48	; 0x30
  57e7e8:	edcd7a0b 	fsts	s15, [sp, #44]
  57e7ec:	e28d6008 	add	r6, sp, #8	; 0x8
  57e7f0:	e1a05000 	mov	r5, r0
  57e7f4:	e1a04001 	mov	r4, r1
  57e7f8:	e1a00006 	mov	r0, r6
  57e7fc:	e1a01002 	mov	r1, r2
  57e800:	e28d2024 	add	r2, sp, #36	; 0x24
  57e804:	edcd7a02 	fsts	s15, [sp, #8]
  57e808:	edcd7a03 	fsts	s15, [sp, #12]
  57e80c:	edcd7a04 	fsts	s15, [sp, #16]
  57e810:	edcd7a09 	fsts	s15, [sp, #36]
  57e814:	ed8d7a0a 	fsts	s14, [sp, #40]
  57e818:	ed8d7a05 	fsts	s14, [sp, #20]
  57e81c:	ebf82aca 	bl	38934c <_ZN6glitch4core10quaternion14rotationFromToERKNS0_8vector3dIfEES5_>
  57e820:	eddd6a03 	flds	s13, [sp, #12]
  57e824:	ee667aa6 	fmuls	s15, s13, s13
  57e828:	ed9d6a02 	flds	s12, [sp, #8]
  57e82c:	ed9d7a04 	flds	s14, [sp, #16]
  57e830:	eddd5a05 	flds	s11, [sp, #20]
  57e834:	ee467a06 	fmacs	s15, s12, s12
  57e838:	ee477a07 	fmacs	s15, s14, s14
  57e83c:	ee457aa5 	fmacs	s15, s11, s11
  57e840:	eef57a40 	fcmpzs	s15
  57e844:	eef1fa10 	fmstat
  57e848:	1a00000f 	bne	57e88c <_ZN9Character12setGuardZoneEN6glitch4core8vector3dIfEES3_+0xb4>
  57e84c:	e28d1010 	add	r1, sp, #16	; 0x10
  57e850:	edd47a02 	flds	s15, [r4, #8]
  57e854:	e896000c 	ldm	r6, {r2, r3}
  57e858:	edcd7a08 	fsts	s15, [sp, #32]
  57e85c:	e8910003 	ldm	r1, {r0, r1}
  57e860:	e1a0c00d 	mov	ip, sp
  57e864:	edd47a00 	flds	s15, [r4]
  57e868:	edcd7a06 	fsts	s15, [sp, #24]
  57e86c:	edd47a01 	flds	s15, [r4, #4]
  57e870:	edcd7a07 	fsts	s15, [sp, #28]
  57e874:	e88c0003 	stm	ip, {r0, r1}
  57e878:	e1a00005 	mov	r0, r5
  57e87c:	e28d1018 	add	r1, sp, #24	; 0x18
  57e880:	ebffffc1 	bl	57e78c <_ZN9Character12setGuardZoneEN6glitch4core8vector3dIfEENS1_10quaternionE>
  57e884:	e28dd030 	add	sp, sp, #48	; 0x30
  57e888:	e8bd8070 	pop	{r4, r5, r6, pc}
  57e88c:	eeb15ae7 	fsqrts	s10, s15
  57e890:	eeb45a45 	fcmps	s10, s10
  57e894:	eef1fa10 	fmstat
  57e898:	1a00000a 	bne	57e8c8 <_ZN9Character12setGuardZoneEN6glitch4core8vector3dIfEES3_+0xf0>
  57e89c:	eef77a00 	fconsts	s15, #112
  57e8a0:	eec77a85 	fdivs	s15, s15, s10
  57e8a4:	ee655aa7 	fmuls	s11, s11, s15
  57e8a8:	ee266a27 	fmuls	s12, s12, s15
  57e8ac:	edcd5a05 	fsts	s11, [sp, #20]
  57e8b0:	ee666aa7 	fmuls	s13, s13, s15
  57e8b4:	ed8d6a02 	fsts	s12, [sp, #8]
  57e8b8:	ee677a27 	fmuls	s15, s14, s15
  57e8bc:	edcd6a03 	fsts	s13, [sp, #12]
  57e8c0:	edcd7a04 	fsts	s15, [sp, #16]
  57e8c4:	eaffffe0 	b	57e84c <_ZN9Character12setGuardZoneEN6glitch4core8vector3dIfEES3_+0x74>
  57e8c8:	ee170a90 	fmrs	r0, s15
  57e8cc:	ebf7c7d5 	bl	370828 <_ZN3glf11GlobalsBaseD1Ev-0xd20>
  57e8d0:	ed9d6a02 	flds	s12, [sp, #8]
  57e8d4:	eddd6a03 	flds	s13, [sp, #12]
  57e8d8:	ed9d7a04 	flds	s14, [sp, #16]
  57e8dc:	eddd5a05 	flds	s11, [sp, #20]
  57e8e0:	ee050a10 	fmsr	s10, r0
  57e8e4:	eaffffec 	b	57e89c <_ZN9Character12setGuardZoneEN6glitch4core8vector3dIfEES3_+0xc4>
  57e8e8:	00000000 	.word	0x00000000
