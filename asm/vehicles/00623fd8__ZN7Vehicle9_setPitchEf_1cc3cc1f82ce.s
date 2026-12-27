/* _ZN7Vehicle9_setPitchEf
 * Vehicle::_setPitch(float)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 33375
 * Address: 0x00623fd8  Size: 0xa0
 * Instruction mode: ARM
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Vehicle; source candidate from embedded path
 * Source file candidate: Vehicle.cpp
 * Section: .text
 * Alias symbol indices: 33375
 * Status: analysis listing
 */

00623fd8 <_ZN7Vehicle9_setPitchEf>:
  623fd8:	ee051a10 	fmsr	s10, r1
  623fdc:	eddf7a23 	flds	s15, [pc, #140]
  623fe0:	ee256a27 	fmuls	s12, s10, s15
  623fe4:	ed9f7b1f 	vldr	d7, [pc, #124]	; 624068 <_ZN7Vehicle9_setPitchEf+0x90>
  623fe8:	e92d4010 	push	{r4, lr}
  623fec:	ed2d8b04 	vstmdb	sp!, {d8-d9}
  623ff0:	e1a04000 	mov	r4, r0
  623ff4:	ed9f8a1e 	flds	s16, [pc, #120]
  623ff8:	ed808aa7 	fsts	s16, [r0, #668]
  623ffc:	ed808aad 	fsts	s16, [r0, #692]
  624000:	eeb76ac6 	fcvtds	d6, s12
  624004:	ee269b07 	fmuld	d9, d6, d7
  624008:	ec510b19 	vmov	r0, r1, d9
  62400c:	ebf5320e 	bl	37084c <_ZN3glf11GlobalsBaseD1Ev-0xcfc>
  624010:	ec410b17 	vmov	d7, r0, r1
  624014:	ec510b19 	vmov	r0, r1, d9
  624018:	eef78bc7 	fcvtsd	s17, d7
  62401c:	ebf531b6 	bl	3706fc <_ZN3glf11GlobalsBaseD1Ev-0xe4c>
  624020:	ee686a88 	fmuls	s13, s17, s16
  624024:	ec410b15 	vmov	d5, r0, r1
  624028:	eef77bc5 	fcvtsd	s15, d5
  62402c:	ee277a88 	fmuls	s14, s15, s16
  624030:	ee765ae7 	fsubs	s11, s13, s15
  624034:	ee386a87 	fadds	s12, s17, s14
  624038:	ee777aa6 	fadds	s15, s15, s13
  62403c:	ee387ac7 	fsubs	s14, s17, s14
  624040:	ee755a88 	fadds	s11, s11, s16
  624044:	ee777a88 	fadds	s15, s15, s16
  624048:	edc45aae 	fsts	s11, [r4, #696]
  62404c:	ee377a08 	fadds	s14, s14, s16
  624050:	edc47aa9 	fsts	s15, [r4, #676]
  624054:	ee368a08 	fadds	s16, s12, s16
  624058:	ed847aa8 	fsts	s14, [r4, #672]
  62405c:	ed848aaf 	fsts	s16, [r4, #700]
  624060:	ecbd8b04 	vldmia	sp!, {d8-d9}
  624064:	e8bd8010 	pop	{r4, pc}
  624068:	a2529d39 	.word	0xa2529d39
  62406c:	3f91df46 	.word	0x3f91df46
  624070:	42652ee0 	.word	0x42652ee0
  624074:	00000000 	.word	0x00000000
