/* _ZN13CameraManager6subFovEiif
 * CameraManager::subFov(int, int, float)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 19712
 * Address: 0x005016cc  Size: 0x74
 * Instruction mode: ARM
 * Gameplay area: core
 * Component: unassigned
 * Attribution evidence: symbol scope:CameraManager; source candidate from embedded path
 * Source file candidate: CameraManager.cpp
 * Section: .text
 * Alias symbol indices: 19712
 * Status: analysis listing
 */

005016cc <_ZN13CameraManager6subFovEiif>:
  5016cc:	e92d4070 	push	{r4, r5, r6, lr}
  5016d0:	ed2d8b02 	vstmdb	sp!, {d8}
  5016d4:	e1a04001 	mov	r4, r1
  5016d8:	ee082a90 	fmsr	s17, r2
  5016dc:	ee083a10 	fmsr	s16, r3
  5016e0:	e1a05000 	mov	r5, r0
  5016e4:	eb000207 	bl	501f08 <_ZNK13CameraManager6getFOVEv>
  5016e8:	eef88ae8 	fsitos	s17, s17
  5016ec:	ee070a10 	fmsr	s14, r0
  5016f0:	eeb47a68 	fcmps	s14, s17
  5016f4:	eef1fa10 	fmstat
  5016f8:	ca000001 	bgt	501704 <_ZN13CameraManager6subFovEiif+0x38>
  5016fc:	ecbd8b02 	vldmia	sp!, {d8}
  501700:	e8bd8070 	pop	{r4, r5, r6, pc}
  501704:	e1a00005 	mov	r0, r5
  501708:	eb0001fe 	bl	501f08 <_ZNK13CameraManager6getFOVEv>
  50170c:	ee074a90 	fmsr	s15, r4
  501710:	eeb87ae7 	fsitos	s14, s15
  501714:	eddf7a08 	flds	s15, [pc, #32]
  501718:	eec77a27 	fdivs	s15, s14, s15
  50171c:	ee070a10 	fmsr	s14, r0
  501720:	e1a00005 	mov	r0, r5
  501724:	ee077a88 	fmacs	s14, s15, s16
  501728:	eeb08a47 	fcpys	s16, s14
  50172c:	ee171a10 	fmrs	r1, s14
  501730:	ecbd8b02 	vldmia	sp!, {d8}
  501734:	e8bd4070 	pop	{r4, r5, r6, lr}
  501738:	ea0001e2 	b	501ec8 <_ZN13CameraManager6setFOVEf>
  50173c:	c2480000 	.word	0xc2480000
