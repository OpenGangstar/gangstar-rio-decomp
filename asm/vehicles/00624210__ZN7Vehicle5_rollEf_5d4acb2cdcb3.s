/* _ZN7Vehicle5_rollEf
 * Vehicle::_roll(float)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 29634
 * Address: 0x00624210  Size: 0xb0
 * Instruction mode: ARM
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Vehicle; source candidate from embedded path
 * Source file candidate: Vehicle.cpp
 * Section: .text
 * Alias symbol indices: 29634
 * Status: analysis listing
 */

00624210 <_ZN7Vehicle5_rollEf>:
  624210:	ee031a10 	fmsr	s6, r1
  624214:	eddf7a27 	flds	s15, [pc, #156]
  624218:	ee236a27 	fmuls	s12, s6, s15
  62421c:	ed9f7b23 	vldr	d7, [pc, #140]	; 6242b0 <_ZN7Vehicle5_rollEf+0xa0>
  624220:	e92d4010 	push	{r4, lr}
  624224:	ed2d8b04 	vstmdb	sp!, {d8-d9}
  624228:	e1a04000 	mov	r4, r0
  62422c:	eeb76ac6 	fcvtds	d6, s12
  624230:	ee269b07 	fmuld	d9, d6, d7
  624234:	ec510b19 	vmov	r0, r1, d9
  624238:	ebf53183 	bl	37084c <_ZN3glf11GlobalsBaseD1Ev-0xcfc>
  62423c:	ec410b17 	vmov	d7, r0, r1
  624240:	ec510b19 	vmov	r0, r1, d9
  624244:	eeb78bc7 	fcvtsd	s16, d7
  624248:	ebf5312b 	bl	3706fc <_ZN3glf11GlobalsBaseD1Ev-0xe4c>
  62424c:	edd45aac 	flds	s11, [r4, #688]
  624250:	edd46aaf 	flds	s13, [r4, #700]
  624254:	ed944aaa 	flds	s8, [r4, #680]
  624258:	edd44aad 	flds	s9, [r4, #692]
  62425c:	eddf7a16 	flds	s15, [pc, #88]
  624260:	ee285a26 	fmuls	s10, s16, s13
  624264:	ee286a25 	fmuls	s12, s16, s11
  624268:	ec410b13 	vmov	d3, r0, r1
  62426c:	eeb77bc3 	fcvtsd	s14, d3
  624270:	ee675a25 	fmuls	s11, s14, s11
  624274:	ee676a26 	fmuls	s13, s14, s13
  624278:	ee075a24 	fmacs	s10, s14, s9
  62427c:	ee076a04 	fmacs	s12, s14, s8
  624280:	ee585a04 	fmscs	s11, s16, s8
  624284:	ee586a24 	fmscs	s13, s16, s9
  624288:	ee355a27 	fadds	s10, s10, s15
  62428c:	ee755aa7 	fadds	s11, s11, s15
  624290:	ed845aaf 	fsts	s10, [r4, #700]
  624294:	ee366a27 	fadds	s12, s12, s15
  624298:	edc45aaa 	fsts	s11, [r4, #680]
  62429c:	ee767aa7 	fadds	s15, s13, s15
  6242a0:	ed846aac 	fsts	s12, [r4, #688]
  6242a4:	edc47aad 	fsts	s15, [r4, #692]
  6242a8:	ecbd8b04 	vldmia	sp!, {d8-d9}
  6242ac:	e8bd8010 	pop	{r4, pc}
  6242b0:	a2529d39 	.word	0xa2529d39
  6242b4:	3f91df46 	.word	0x3f91df46
  6242b8:	42652ee0 	.word	0x42652ee0
  6242bc:	00000000 	.word	0x00000000
