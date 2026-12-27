/* _ZN9CarSounds21InterpolateFlatEndedfEfffff
 * CarSounds::InterpolateFlatEndedf(float, float, float, float, float)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 27377
 * Address: 0x00538d6c  Size: 0x78
 * Instruction mode: ARM
 * Gameplay area: audio
 * Component: unassigned
 * Attribution evidence: symbol scope:CarSounds
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 27377
 * Status: analysis listing
 */

00538d6c <_ZN9CarSounds21InterpolateFlatEndedfEfffff>:
  538d6c:	e92d4010 	push	{r4, lr}
  538d70:	ed2d8b02 	vstmdb	sp!, {d8}
  538d74:	ed9d8a04 	flds	s16, [sp, #16]
  538d78:	eddd8a05 	flds	s17, [sp, #20]
  538d7c:	eef48a48 	fcmps	s17, s16
  538d80:	ee071a90 	fmsr	s15, r1
  538d84:	ee062a90 	fmsr	s13, r2
  538d88:	ee073a10 	fmsr	s14, r3
  538d8c:	eef1fa10 	fmstat
  538d90:	0a00000f 	beq	538dd4 <_ZN9CarSounds21InterpolateFlatEndedfEfffff+0x68>
  538d94:	ee766ae7 	fsubs	s13, s13, s15
  538d98:	ee777a67 	fsubs	s15, s14, s15
  538d9c:	ee877aa6 	fdivs	s14, s15, s13
  538da0:	eddf7a0e 	flds	s15, [pc, #56]
  538da4:	ee677a27 	fmuls	s15, s14, s15
  538da8:	eeb76ae7 	fcvtds	d6, s15
  538dac:	ec510b16 	vmov	r0, r1, d6
  538db0:	ee788ac8 	fsubs	s17, s17, s16
  538db4:	ebf8dea4 	bl	37084c <_ZN3glf11GlobalsBaseD1Ev-0xcfc>
  538db8:	eeb76b00 	fconstd	d6, #112
  538dbc:	ec410b17 	vmov	d7, r0, r1
  538dc0:	ee366b47 	fsubd	d6, d6, d7
  538dc4:	eeb67b00 	fconstd	d7, #96
  538dc8:	ee267b07 	fmuld	d7, d6, d7
  538dcc:	eef77bc7 	fcvtsd	s15, d7
  538dd0:	ee088aa7 	fmacs	s16, s17, s15
  538dd4:	ee180a10 	fmrs	r0, s16
  538dd8:	ecbd8b02 	vldmia	sp!, {d8}
  538ddc:	e8bd8010 	pop	{r4, pc}
  538de0:	40490fdb 	.word	0x40490fdb
