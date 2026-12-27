/* _ZN9CarSounds20InterpolateFlatEndedEiiiff
 * CarSounds::InterpolateFlatEnded(int, int, int, float, float)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 2888
 * Address: 0x00538cf0  Size: 0x7c
 * Instruction mode: ARM
 * Gameplay area: audio
 * Component: unassigned
 * Attribution evidence: symbol scope:CarSounds
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 2888
 * Status: analysis listing
 */

00538cf0 <_ZN9CarSounds20InterpolateFlatEndedEiiiff>:
  538cf0:	e92d4010 	push	{r4, lr}
  538cf4:	ed2d8b02 	vstmdb	sp!, {d8}
  538cf8:	ed9d8a04 	flds	s16, [sp, #16]
  538cfc:	eddd8a05 	flds	s17, [sp, #20]
  538d00:	eef48a48 	fcmps	s17, s16
  538d04:	eef1fa10 	fmstat
  538d08:	0a000013 	beq	538d5c <_ZN9CarSounds20InterpolateFlatEndedEiiiff+0x6c>
  538d0c:	e0612002 	rsb	r2, r1, r2
  538d10:	e0613003 	rsb	r3, r1, r3
  538d14:	ee072a90 	fmsr	s15, r2
  538d18:	ee073a10 	fmsr	s14, r3
  538d1c:	eef87ae7 	fsitos	s15, s15
  538d20:	eeb87ac7 	fsitos	s14, s14
  538d24:	ee877a27 	fdivs	s14, s14, s15
  538d28:	eddf7a0e 	flds	s15, [pc, #56]
  538d2c:	ee677a27 	fmuls	s15, s14, s15
  538d30:	eeb76ae7 	fcvtds	d6, s15
  538d34:	ec510b16 	vmov	r0, r1, d6
  538d38:	ee788ac8 	fsubs	s17, s17, s16
  538d3c:	ebf8dec2 	bl	37084c <_ZN3glf11GlobalsBaseD1Ev-0xcfc>
  538d40:	eeb76b00 	fconstd	d6, #112
  538d44:	ec410b17 	vmov	d7, r0, r1
  538d48:	ee366b47 	fsubd	d6, d6, d7
  538d4c:	eeb67b00 	fconstd	d7, #96
  538d50:	ee267b07 	fmuld	d7, d6, d7
  538d54:	eef77bc7 	fcvtsd	s15, d7
  538d58:	ee088aa7 	fmacs	s16, s17, s15
  538d5c:	ee180a10 	fmrs	r0, s16
  538d60:	ecbd8b02 	vldmia	sp!, {d8}
  538d64:	e8bd8010 	pop	{r4, pc}
  538d68:	40490fdb 	.word	0x40490fdb
