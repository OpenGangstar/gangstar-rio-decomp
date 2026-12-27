/* _ZN9EngineCar16ForceCarRotationEP8TrainCar
 * EngineCar::ForceCarRotation(TrainCar*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 17097
 * Address: 0x004fc738  Size: 0x110
 * Instruction mode: ARM
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:EngineCar
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 17097
 * Status: analysis listing
 */

004fc738 <_ZN9EngineCar16ForceCarRotationEP8TrainCar>:
  4fc738:	e92d4070 	push	{r4, r5, r6, lr}
  4fc73c:	ed2d8b02 	vstmdb	sp!, {d8}
  4fc740:	e5906158 	ldr	r6, [r0, #344]
  4fc744:	ed9f8a3e 	flds	s16, [pc, #248]
  4fc748:	e591514c 	ldr	r5, [r1, #332]
  4fc74c:	e24dd028 	sub	sp, sp, #40	; 0x28
  4fc750:	e28d201c 	add	r2, sp, #28	; 0x1c
  4fc754:	e1a04001 	mov	r4, r1
  4fc758:	e1a00006 	mov	r0, r6
  4fc75c:	e1a01005 	mov	r1, r5
  4fc760:	ed8d8a07 	fsts	s16, [sp, #28]
  4fc764:	ed8d8a08 	fsts	s16, [sp, #32]
  4fc768:	ed8d8a09 	fsts	s16, [sp, #36]
  4fc76c:	ed8d8a04 	fsts	s16, [sp, #16]
  4fc770:	ed8d8a05 	fsts	s16, [sp, #20]
  4fc774:	ed8d8a06 	fsts	s16, [sp, #24]
  4fc778:	ed8d8a01 	fsts	s16, [sp, #4]
  4fc77c:	ed8d8a02 	fsts	s16, [sp, #8]
  4fc780:	ed8d8a03 	fsts	s16, [sp, #12]
  4fc784:	ebfec9c8 	bl	4aeeac <_ZNK4Path11getWaypointEiRN6glitch4core8vector3dIfEE>
  4fc788:	e1a00006 	mov	r0, r6
  4fc78c:	e2851001 	add	r1, r5, #1	; 0x1
  4fc790:	e28d2010 	add	r2, sp, #16	; 0x10
  4fc794:	ebfec9c4 	bl	4aeeac <_ZNK4Path11getWaypointEiRN6glitch4core8vector3dIfEE>
  4fc798:	eddd7a08 	flds	s15, [sp, #32]
  4fc79c:	ed9d7a05 	flds	s14, [sp, #20]
  4fc7a0:	ee377a67 	fsubs	s14, s14, s15
  4fc7a4:	eddd6a04 	flds	s13, [sp, #16]
  4fc7a8:	ed8d8a03 	fsts	s16, [sp, #12]
  4fc7ac:	ee677a07 	fmuls	s15, s14, s14
  4fc7b0:	ed8d7a02 	fsts	s14, [sp, #8]
  4fc7b4:	ed9d7a07 	flds	s14, [sp, #28]
  4fc7b8:	ee367ac7 	fsubs	s14, s13, s14
  4fc7bc:	ee477a07 	fmacs	s15, s14, s14
  4fc7c0:	ed8d7a01 	fsts	s14, [sp, #4]
  4fc7c4:	ee378a88 	fadds	s16, s15, s16
  4fc7c8:	eeb58a40 	fcmpzs	s16
  4fc7cc:	eef1fa10 	fmstat
  4fc7d0:	1a000007 	bne	4fc7f4 <_ZN9EngineCar16ForceCarRotationEP8TrainCar+0xbc>
  4fc7d4:	e1a00004 	mov	r0, r4
  4fc7d8:	e5943000 	ldr	r3, [r4]
  4fc7dc:	e28d1004 	add	r1, sp, #4	; 0x4
  4fc7e0:	e1a0e00f 	mov	lr, pc
  4fc7e4:	e593f080 	ldr	pc, [r3, #128]
  4fc7e8:	e28dd028 	add	sp, sp, #40	; 0x28
  4fc7ec:	ecbd8b02 	vldmia	sp!, {d8}
  4fc7f0:	e8bd8070 	pop	{r4, r5, r6, pc}
  4fc7f4:	eef17ac8 	fsqrts	s15, s16
  4fc7f8:	eef47a67 	fcmps	s15, s15
  4fc7fc:	eef1fa10 	fmstat
  4fc800:	1a00000b 	bne	4fc834 <_ZN9EngineCar16ForceCarRotationEP8TrainCar+0xfc>
  4fc804:	eeb77a00 	fconsts	s14, #112
  4fc808:	eec77a27 	fdivs	s15, s14, s15
  4fc80c:	ed9d7a03 	flds	s14, [sp, #12]
  4fc810:	ee676a27 	fmuls	s13, s14, s15
  4fc814:	ed9d7a01 	flds	s14, [sp, #4]
  4fc818:	edcd6a03 	fsts	s13, [sp, #12]
  4fc81c:	ee277a27 	fmuls	s14, s14, s15
  4fc820:	eddd6a02 	flds	s13, [sp, #8]
  4fc824:	ee667aa7 	fmuls	s15, s13, s15
  4fc828:	ed8d7a01 	fsts	s14, [sp, #4]
  4fc82c:	edcd7a02 	fsts	s15, [sp, #8]
  4fc830:	eaffffe7 	b	4fc7d4 <_ZN9EngineCar16ForceCarRotationEP8TrainCar+0x9c>
  4fc834:	ee180a10 	fmrs	r0, s16
  4fc838:	ebf9cffa 	bl	370828 <_ZN3glf11GlobalsBaseD1Ev-0xd20>
  4fc83c:	ee070a90 	fmsr	s15, r0
  4fc840:	eaffffef 	b	4fc804 <_ZN9EngineCar16ForceCarRotationEP8TrainCar+0xcc>
  4fc844:	00000000 	.word	0x00000000
