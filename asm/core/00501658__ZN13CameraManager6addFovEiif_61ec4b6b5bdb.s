/* _ZN13CameraManager6addFovEiif
 * CameraManager::addFov(int, int, float)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 15873
 * Address: 0x00501658  Size: 0x74
 * Instruction mode: ARM
 * Gameplay area: core
 * Component: unassigned
 * Attribution evidence: symbol scope:CameraManager; source candidate from embedded path
 * Source file candidate: CameraManager.cpp
 * Section: .text
 * Alias symbol indices: 15873
 * Status: analysis listing
 */

00501658 <_ZN13CameraManager6addFovEiif>:
  501658:	e92d4070 	push	{r4, r5, r6, lr}
  50165c:	ed2d8b02 	vstmdb	sp!, {d8}
  501660:	e1a04001 	mov	r4, r1
  501664:	ee082a90 	fmsr	s17, r2
  501668:	ee083a10 	fmsr	s16, r3
  50166c:	e1a05000 	mov	r5, r0
  501670:	eb000224 	bl	501f08 <_ZNK13CameraManager6getFOVEv>
  501674:	eef88ae8 	fsitos	s17, s17
  501678:	ee070a10 	fmsr	s14, r0
  50167c:	eeb47a68 	fcmps	s14, s17
  501680:	eef1fa10 	fmstat
  501684:	4a000001 	bmi	501690 <_ZN13CameraManager6addFovEiif+0x38>
  501688:	ecbd8b02 	vldmia	sp!, {d8}
  50168c:	e8bd8070 	pop	{r4, r5, r6, pc}
  501690:	e1a00005 	mov	r0, r5
  501694:	eb00021b 	bl	501f08 <_ZNK13CameraManager6getFOVEv>
  501698:	ee074a90 	fmsr	s15, r4
  50169c:	eeb87ae7 	fsitos	s14, s15
  5016a0:	eddf7a08 	flds	s15, [pc, #32]
  5016a4:	eec77a27 	fdivs	s15, s14, s15
  5016a8:	ee070a10 	fmsr	s14, r0
  5016ac:	e1a00005 	mov	r0, r5
  5016b0:	ee077a88 	fmacs	s14, s15, s16
  5016b4:	eeb08a47 	fcpys	s16, s14
  5016b8:	ee171a10 	fmrs	r1, s14
  5016bc:	ecbd8b02 	vldmia	sp!, {d8}
  5016c0:	e8bd4070 	pop	{r4, r5, r6, lr}
  5016c4:	ea0001ff 	b	501ec8 <_ZN13CameraManager6setFOVEf>
  5016c8:	42480000 	.word	0x42480000
