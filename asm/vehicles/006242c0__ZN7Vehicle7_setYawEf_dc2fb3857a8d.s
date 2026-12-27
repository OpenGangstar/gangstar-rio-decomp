/* _ZN7Vehicle7_setYawEf
 * Vehicle::_setYaw(float)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 16588
 * Address: 0x006242c0  Size: 0x98
 * Instruction mode: ARM
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Vehicle; source candidate from embedded path
 * Source file candidate: Vehicle.cpp
 * Section: .text
 * Alias symbol indices: 16588
 * Status: analysis listing
 */

006242c0 <_ZN7Vehicle7_setYawEf>:
  6242c0:	ee051a10 	fmsr	s10, r1
  6242c4:	eddf7a21 	flds	s15, [pc, #132]
  6242c8:	ee256a27 	fmuls	s12, s10, s15
  6242cc:	ed9f7b1d 	vldr	d7, [pc, #116]	; 624348 <_ZN7Vehicle7_setYawEf+0x88>
  6242d0:	e92d4010 	push	{r4, lr}
  6242d4:	ed2d8b04 	vstmdb	sp!, {d8-d9}
  6242d8:	e1a04000 	mov	r4, r0
  6242dc:	ed9f8a1c 	flds	s16, [pc, #112]
  6242e0:	ed808aa9 	fsts	s16, [r0, #676]
  6242e4:	ed808aac 	fsts	s16, [r0, #688]
  6242e8:	eeb76ac6 	fcvtds	d6, s12
  6242ec:	ee269b07 	fmuld	d9, d6, d7
  6242f0:	ec510b19 	vmov	r0, r1, d9
  6242f4:	ebf53154 	bl	37084c <_ZN3glf11GlobalsBaseD1Ev-0xcfc>
  6242f8:	ec410b17 	vmov	d7, r0, r1
  6242fc:	ec510b19 	vmov	r0, r1, d9
  624300:	eef78bc7 	fcvtsd	s17, d7
  624304:	ebf530fc 	bl	3706fc <_ZN3glf11GlobalsBaseD1Ev-0xe4c>
  624308:	ee686a88 	fmuls	s13, s17, s16
  62430c:	ec410b15 	vmov	d5, r0, r1
  624310:	eef77bc5 	fcvtsd	s15, d5
  624314:	ee277a88 	fmuls	s14, s15, s16
  624318:	ee775aa6 	fadds	s11, s15, s13
  62431c:	ee386ac7 	fsubs	s12, s17, s14
  624320:	ee377a68 	fsubs	s14, s14, s17
  624324:	ee755a88 	fadds	s11, s11, s16
  624328:	ee377a08 	fadds	s14, s14, s16
  62432c:	edc45aab 	fsts	s11, [r4, #684]
  624330:	edc45aa7 	fsts	s11, [r4, #668]
  624334:	ee368a08 	fadds	s16, s12, s16
  624338:	ed847aa8 	fsts	s14, [r4, #672]
  62433c:	ed848aaa 	fsts	s16, [r4, #680]
  624340:	ecbd8b04 	vldmia	sp!, {d8-d9}
  624344:	e8bd8010 	pop	{r4, pc}
  624348:	a2529d39 	.word	0xa2529d39
  62434c:	3f91df46 	.word	0x3f91df46
  624350:	42652ee0 	.word	0x42652ee0
  624354:	00000000 	.word	0x00000000
