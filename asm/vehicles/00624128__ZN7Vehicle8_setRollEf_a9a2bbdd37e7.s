/* _ZN7Vehicle8_setRollEf
 * Vehicle::_setRoll(float)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 31071
 * Address: 0x00624128  Size: 0xa0
 * Instruction mode: ARM
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Vehicle; source candidate from embedded path
 * Source file candidate: Vehicle.cpp
 * Section: .text
 * Alias symbol indices: 31071
 * Status: analysis listing
 */

00624128 <_ZN7Vehicle8_setRollEf>:
  624128:	ee061a90 	fmsr	s13, r1
  62412c:	eddf7a23 	flds	s15, [pc, #140]
  624130:	ee266aa7 	fmuls	s12, s13, s15
  624134:	ed9f7b1f 	vldr	d7, [pc, #124]	; 6241b8 <_ZN7Vehicle8_setRollEf+0x90>
  624138:	e92d4010 	push	{r4, lr}
  62413c:	ed2d8b04 	vstmdb	sp!, {d8-d9}
  624140:	e1a04000 	mov	r4, r0
  624144:	ed9f8a1e 	flds	s16, [pc, #120]
  624148:	ed808aab 	fsts	s16, [r0, #684]
  62414c:	ed808aae 	fsts	s16, [r0, #696]
  624150:	eeb76ac6 	fcvtds	d6, s12
  624154:	ee269b07 	fmuld	d9, d6, d7
  624158:	ec510b19 	vmov	r0, r1, d9
  62415c:	ebf531ba 	bl	37084c <_ZN3glf11GlobalsBaseD1Ev-0xcfc>
  624160:	ec410b17 	vmov	d7, r0, r1
  624164:	ec510b19 	vmov	r0, r1, d9
  624168:	eef78bc7 	fcvtsd	s17, d7
  62416c:	ebf53162 	bl	3706fc <_ZN3glf11GlobalsBaseD1Ev-0xe4c>
  624170:	ee287a88 	fmuls	s14, s17, s16
  624174:	ec410b16 	vmov	d6, r0, r1
  624178:	eef77bc6 	fcvtsd	s15, d6
  62417c:	ee676a88 	fmuls	s13, s15, s16
  624180:	ee376a67 	fsubs	s12, s14, s15
  624184:	ee785aa6 	fadds	s11, s17, s13
  624188:	ee777a87 	fadds	s15, s15, s14
  62418c:	ee786ae6 	fsubs	s13, s17, s13
  624190:	ee357a88 	fadds	s14, s11, s16
  624194:	ee766a88 	fadds	s13, s13, s16
  624198:	ed847aaf 	fsts	s14, [r4, #700]
  62419c:	ee777a88 	fadds	s15, s15, s16
  6241a0:	edc46aaa 	fsts	s13, [r4, #680]
  6241a4:	ee368a08 	fadds	s16, s12, s16
  6241a8:	edc47aac 	fsts	s15, [r4, #688]
  6241ac:	ed848aad 	fsts	s16, [r4, #692]
  6241b0:	ecbd8b04 	vldmia	sp!, {d8-d9}
  6241b4:	e8bd8010 	pop	{r4, pc}
  6241b8:	a2529d39 	.word	0xa2529d39
  6241bc:	3f91df46 	.word	0x3f91df46
  6241c0:	42652ee0 	.word	0x42652ee0
  6241c4:	00000000 	.word	0x00000000
