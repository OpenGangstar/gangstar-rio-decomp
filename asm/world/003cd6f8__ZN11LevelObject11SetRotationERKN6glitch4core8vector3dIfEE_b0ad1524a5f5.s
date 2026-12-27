/* _ZN11LevelObject11SetRotationERKN6glitch4core8vector3dIfEE
 * LevelObject::SetRotation(glitch::core::vector3d<float> const&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 20915
 * Address: 0x003cd6f8  Size: 0x6c
 * Instruction mode: ARM
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:LevelObject; source candidate from embedded path
 * Source file candidate: LevelObject.cpp
 * Section: .text
 * Alias symbol indices: 20915
 * Status: analysis listing
 */

003cd6f8 <_ZN11LevelObject11SetRotationERKN6glitch4core8vector3dIfEE>:
  3cd6f8:	e92d4070 	push	{r4, r5, r6, lr}
  3cd6fc:	e5904024 	ldr	r4, [r0, #36]
  3cd700:	e24dd020 	sub	sp, sp, #32	; 0x20
  3cd704:	e3540000 	cmp	r4, #0	; 0x0
  3cd708:	0a000012 	beq	3cd758 <_ZN11LevelObject11SetRotationERKN6glitch4core8vector3dIfEE+0x60>
  3cd70c:	ed917a02 	flds	s14, [r1, #8]
  3cd710:	edd16a01 	flds	s13, [r1, #4]
  3cd714:	eddf7a11 	flds	s15, [pc, #68]
  3cd718:	ee276a27 	fmuls	s12, s14, s15
  3cd71c:	ed917a00 	flds	s14, [r1]
  3cd720:	e5943000 	ldr	r3, [r4]
  3cd724:	e28d5004 	add	r5, sp, #4	; 0x4
  3cd728:	e28d1014 	add	r1, sp, #20	; 0x14
  3cd72c:	e1a00005 	mov	r0, r5
  3cd730:	e59360a0 	ldr	r6, [r3, #160]
  3cd734:	ee277a27 	fmuls	s14, s14, s15
  3cd738:	ed8d6a07 	fsts	s12, [sp, #28]
  3cd73c:	ee667aa7 	fmuls	s15, s13, s15
  3cd740:	ed8d7a05 	fsts	s14, [sp, #20]
  3cd744:	edcd7a06 	fsts	s15, [sp, #24]
  3cd748:	ebfeee91 	bl	389194 <_ZN6glitch4core10quaternionC1ERKNS0_8vector3dIfEE>
  3cd74c:	e1a00004 	mov	r0, r4
  3cd750:	e1a01005 	mov	r1, r5
  3cd754:	e12fff36 	blx	r6
  3cd758:	e28dd020 	add	sp, sp, #32	; 0x20
  3cd75c:	e8bd8070 	pop	{r4, r5, r6, pc}
  3cd760:	3c8efa35 	.word	0x3c8efa35
