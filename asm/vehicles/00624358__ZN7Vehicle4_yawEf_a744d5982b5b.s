/* _ZN7Vehicle4_yawEf
 * Vehicle::_yaw(float)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 27806
 * Address: 0x00624358  Size: 0xb0
 * Instruction mode: ARM
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Vehicle; source candidate from embedded path
 * Source file candidate: Vehicle.cpp
 * Section: .text
 * Alias symbol indices: 27806
 * Status: analysis listing
 */

00624358 <_ZN7Vehicle4_yawEf>:
  624358:	ee031a10 	fmsr	s6, r1
  62435c:	eddf7a27 	flds	s15, [pc, #156]
  624360:	ee236a27 	fmuls	s12, s6, s15
  624364:	ed9f7b23 	vldr	d7, [pc, #140]	; 6243f8 <_ZN7Vehicle4_yawEf+0xa0>
  624368:	e92d4010 	push	{r4, lr}
  62436c:	ed2d8b04 	vstmdb	sp!, {d8-d9}
  624370:	e1a04000 	mov	r4, r0
  624374:	eeb76ac6 	fcvtds	d6, s12
  624378:	ee269b07 	fmuld	d9, d6, d7
  62437c:	ec510b19 	vmov	r0, r1, d9
  624380:	ebf53131 	bl	37084c <_ZN3glf11GlobalsBaseD1Ev-0xcfc>
  624384:	ec410b17 	vmov	d7, r0, r1
  624388:	ec510b19 	vmov	r0, r1, d9
  62438c:	eeb78bc7 	fcvtsd	s16, d7
  624390:	ebf530d9 	bl	3706fc <_ZN3glf11GlobalsBaseD1Ev-0xe4c>
  624394:	edd45aa8 	flds	s11, [r4, #672]
  624398:	edd46aab 	flds	s13, [r4, #684]
  62439c:	ed944aa7 	flds	s8, [r4, #668]
  6243a0:	edd44aaa 	flds	s9, [r4, #680]
  6243a4:	eddf7a16 	flds	s15, [pc, #88]
  6243a8:	ee285a26 	fmuls	s10, s16, s13
  6243ac:	ee286a25 	fmuls	s12, s16, s11
  6243b0:	ec410b13 	vmov	d3, r0, r1
  6243b4:	eeb77bc3 	fcvtsd	s14, d3
  6243b8:	ee675a25 	fmuls	s11, s14, s11
  6243bc:	ee676a26 	fmuls	s13, s14, s13
  6243c0:	ee075a24 	fmacs	s10, s14, s9
  6243c4:	ee076a04 	fmacs	s12, s14, s8
  6243c8:	ee585a04 	fmscs	s11, s16, s8
  6243cc:	ee586a24 	fmscs	s13, s16, s9
  6243d0:	ee355a27 	fadds	s10, s10, s15
  6243d4:	ee755aa7 	fadds	s11, s11, s15
  6243d8:	ed845aab 	fsts	s10, [r4, #684]
  6243dc:	ee366a27 	fadds	s12, s12, s15
  6243e0:	edc45aa7 	fsts	s11, [r4, #668]
  6243e4:	ee767aa7 	fadds	s15, s13, s15
  6243e8:	ed846aa8 	fsts	s12, [r4, #672]
  6243ec:	edc47aaa 	fsts	s15, [r4, #680]
  6243f0:	ecbd8b04 	vldmia	sp!, {d8-d9}
  6243f4:	e8bd8010 	pop	{r4, pc}
  6243f8:	a2529d39 	.word	0xa2529d39
  6243fc:	3f91df46 	.word	0x3f91df46
  624400:	42652ee0 	.word	0x42652ee0
  624404:	00000000 	.word	0x00000000
