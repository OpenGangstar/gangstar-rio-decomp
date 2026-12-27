/* _ZN9FPSCamera4zoomEf
 * FPSCamera::zoom(float)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 21627
 * Address: 0x0050733c  Size: 0x4c
 * Instruction mode: ARM
 * Gameplay area: core
 * Component: unassigned
 * Attribution evidence: symbol scope:FPSCamera
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 21627
 * Status: analysis listing
 */

0050733c <_ZN9FPSCamera4zoomEf>:
  50733c:	eef17a08 	fconsts	s15, #24
  507340:	e92d4010 	push	{r4, lr}
  507344:	ed2d8b02 	vstmdb	sp!, {d8}
  507348:	ee081a10 	fmsr	s16, r1
  50734c:	eeb48ae7 	fcmpes	s16, s15
  507350:	eef1fa10 	fmstat
  507354:	ba000003 	blt	507368 <_ZN9FPSCamera4zoomEf+0x2c>
  507358:	eddf7a09 	flds	s15, [pc, #36]
  50735c:	eeb48ae7 	fcmpes	s16, s15
  507360:	eef1fa10 	fmstat
  507364:	9a000001 	bls	507370 <_ZN9FPSCamera4zoomEf+0x34>
  507368:	ecbd8b02 	vldmia	sp!, {d8}
  50736c:	e8bd8010 	pop	{r4, pc}
  507370:	ebffe88b 	bl	5015a4 <_ZN13CameraManager11getInstanceEv>
  507374:	ee181a10 	fmrs	r1, s16
  507378:	ecbd8b02 	vldmia	sp!, {d8}
  50737c:	e8bd4010 	pop	{r4, lr}
  507380:	eaffead0 	b	501ec8 <_ZN13CameraManager6setFOVEf>
  507384:	42480000 	.word	0x42480000
