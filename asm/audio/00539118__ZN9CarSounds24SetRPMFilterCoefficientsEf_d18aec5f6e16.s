/* _ZN9CarSounds24SetRPMFilterCoefficientsEf
 * CarSounds::SetRPMFilterCoefficients(float)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 13838
 * Address: 0x00539118  Size: 0x90
 * Instruction mode: ARM
 * Gameplay area: audio
 * Component: unassigned
 * Attribution evidence: symbol scope:CarSounds
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 13838
 * Status: analysis listing
 */

00539118 <_ZN9CarSounds24SetRPMFilterCoefficientsEf>:
  539118:	ee061a10 	fmsr	s12, r1
  53911c:	eddf7a1f 	flds	s15, [pc, #124]
  539120:	ee667a27 	fmuls	s15, s12, s15
  539124:	e92d4010 	push	{r4, lr}
  539128:	ed2d8b02 	vstmdb	sp!, {d8}
  53912c:	e1a04000 	mov	r4, r0
  539130:	eeb76ae7 	fcvtds	d6, s15
  539134:	ec510b16 	vmov	r0, r1, d6
  539138:	eeb08b00 	fconstd	d8, #0
  53913c:	ebf8ddc2 	bl	37084c <_ZN3glf11GlobalsBaseD1Ev-0xcfc>
  539140:	eef77a00 	fconsts	s15, #112
  539144:	ec410b16 	vmov	d6, r0, r1
  539148:	ee388b46 	fsubd	d8, d8, d6
  53914c:	eeb78bc8 	fcvtsd	s16, d8
  539150:	ee587a08 	fmscs	s15, s16, s16
  539154:	eeb76ae7 	fcvtds	d6, s15
  539158:	eeb17bc6 	fsqrtd	d7, d6
  53915c:	eeb47b47 	fcmpd	d7, d7
  539160:	eef1fa10 	fmstat
  539164:	0a000002 	beq	539174 <_ZN9CarSounds24SetRPMFilterCoefficientsEf+0x5c>
  539168:	ec510b16 	vmov	r0, r1, d6
  53916c:	ebf8dddd 	bl	3708e8 <_ZN3glf11GlobalsBaseD1Ev-0xc60>
  539170:	ec410b17 	vmov	d7, r0, r1
  539174:	eeb78ac8 	fcvtds	d8, s16
  539178:	eddf6a09 	flds	s13, [pc, #36]
  53917c:	edc46a21 	fsts	s13, [r4, #132]
  539180:	ee377b48 	fsubd	d7, d7, d8
  539184:	eeb77bc7 	fcvtsd	s14, d7
  539188:	eef77a00 	fconsts	s15, #112
  53918c:	ed847a23 	fsts	s14, [r4, #140]
  539190:	ee777a27 	fadds	s15, s14, s15
  539194:	edc47a22 	fsts	s15, [r4, #136]
  539198:	ecbd8b02 	vldmia	sp!, {d8}
  53919c:	e8bd8010 	pop	{r4, pc}
  5391a0:	40490fdb 	.word	0x40490fdb
  5391a4:	00000000 	.word	0x00000000
