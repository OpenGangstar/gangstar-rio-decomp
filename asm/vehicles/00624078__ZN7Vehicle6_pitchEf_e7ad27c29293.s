/* _ZN7Vehicle6_pitchEf
 * Vehicle::_pitch(float)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 16890
 * Address: 0x00624078  Size: 0xb0
 * Instruction mode: ARM
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Vehicle; source candidate from embedded path
 * Source file candidate: Vehicle.cpp
 * Section: .text
 * Alias symbol indices: 16890
 * Status: analysis listing
 */

00624078 <_ZN7Vehicle6_pitchEf>:
  624078:	ee031a10 	fmsr	s6, r1
  62407c:	eddf7a27 	flds	s15, [pc, #156]
  624080:	ee236a27 	fmuls	s12, s6, s15
  624084:	ed9f7b23 	vldr	d7, [pc, #140]	; 624118 <_ZN7Vehicle6_pitchEf+0xa0>
  624088:	e92d4010 	push	{r4, lr}
  62408c:	ed2d8b04 	vstmdb	sp!, {d8-d9}
  624090:	e1a04000 	mov	r4, r0
  624094:	eeb76ac6 	fcvtds	d6, s12
  624098:	ee269b07 	fmuld	d9, d6, d7
  62409c:	ec510b19 	vmov	r0, r1, d9
  6240a0:	ebf531e9 	bl	37084c <_ZN3glf11GlobalsBaseD1Ev-0xcfc>
  6240a4:	ec410b17 	vmov	d7, r0, r1
  6240a8:	ec510b19 	vmov	r0, r1, d9
  6240ac:	eeb78bc7 	fcvtsd	s16, d7
  6240b0:	ebf53191 	bl	3706fc <_ZN3glf11GlobalsBaseD1Ev-0xe4c>
  6240b4:	ed946aa9 	flds	s12, [r4, #676]
  6240b8:	ed945aaf 	flds	s10, [r4, #700]
  6240bc:	ed944aa8 	flds	s8, [r4, #672]
  6240c0:	edd44aae 	flds	s9, [r4, #696]
  6240c4:	eddf7a16 	flds	s15, [pc, #88]
  6240c8:	ee685a06 	fmuls	s11, s16, s12
  6240cc:	ee686a05 	fmuls	s13, s16, s10
  6240d0:	ec410b13 	vmov	d3, r0, r1
  6240d4:	eeb77bc3 	fcvtsd	s14, d3
  6240d8:	ee275a05 	fmuls	s10, s14, s10
  6240dc:	ee276a06 	fmuls	s12, s14, s12
  6240e0:	ee185a24 	fmscs	s10, s16, s9
  6240e4:	ee186a04 	fmscs	s12, s16, s8
  6240e8:	ee475a04 	fmacs	s11, s14, s8
  6240ec:	ee476a24 	fmacs	s13, s14, s9
  6240f0:	ee355a27 	fadds	s10, s10, s15
  6240f4:	ee755aa7 	fadds	s11, s11, s15
  6240f8:	ed845aae 	fsts	s10, [r4, #696]
  6240fc:	ee366a27 	fadds	s12, s12, s15
  624100:	edc45aa9 	fsts	s11, [r4, #676]
  624104:	ee767aa7 	fadds	s15, s13, s15
  624108:	ed846aa8 	fsts	s12, [r4, #672]
  62410c:	edc47aaf 	fsts	s15, [r4, #700]
  624110:	ecbd8b04 	vldmia	sp!, {d8-d9}
  624114:	e8bd8010 	pop	{r4, pc}
  624118:	a2529d39 	.word	0xa2529d39
  62411c:	3f91df46 	.word	0x3f91df46
  624120:	42652ee0 	.word	0x42652ee0
  624124:	00000000 	.word	0x00000000
