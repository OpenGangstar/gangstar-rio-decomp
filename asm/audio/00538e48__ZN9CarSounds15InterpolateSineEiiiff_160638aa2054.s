/* _ZN9CarSounds15InterpolateSineEiiiff
 * CarSounds::InterpolateSine(int, int, int, float, float)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 7166
 * Address: 0x00538e48  Size: 0x74
 * Instruction mode: ARM
 * Gameplay area: audio
 * Component: unassigned
 * Attribution evidence: symbol scope:CarSounds
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 7166
 * Status: analysis listing
 */

00538e48 <_ZN9CarSounds15InterpolateSineEiiiff>:
  538e48:	e92d4010 	push	{r4, lr}
  538e4c:	ed2d8b02 	vstmdb	sp!, {d8}
  538e50:	ed9d8a04 	flds	s16, [sp, #16]
  538e54:	eddd8a05 	flds	s17, [sp, #20]
  538e58:	eeb48a68 	fcmps	s16, s17
  538e5c:	eef1fa10 	fmstat
  538e60:	0a000011 	beq	538eac <_ZN9CarSounds15InterpolateSineEiiiff+0x64>
  538e64:	e0612002 	rsb	r2, r1, r2
  538e68:	e0613003 	rsb	r3, r1, r3
  538e6c:	ee072a90 	fmsr	s15, r2
  538e70:	ee073a10 	fmsr	s14, r3
  538e74:	eef87ae7 	fsitos	s15, s15
  538e78:	eeb87ac7 	fsitos	s14, s14
  538e7c:	ee877a27 	fdivs	s14, s14, s15
  538e80:	eddf7a0c 	flds	s15, [pc, #48]
  538e84:	ee677a27 	fmuls	s15, s14, s15
  538e88:	eeb76ae7 	fcvtds	d6, s15
  538e8c:	ec510b16 	vmov	r0, r1, d6
  538e90:	ee788ac8 	fsubs	s17, s17, s16
  538e94:	ebf8de18 	bl	3706fc <_ZN3glf11GlobalsBaseD1Ev-0xe4c>
  538e98:	eeb77ae8 	fcvtds	d7, s17
  538e9c:	eeb78ac8 	fcvtds	d8, s16
  538ea0:	ec410b16 	vmov	d6, r0, r1
  538ea4:	ee078b06 	fmacd	d8, d7, d6
  538ea8:	eeb78bc8 	fcvtsd	s16, d8
  538eac:	ee180a10 	fmrs	r0, s16
  538eb0:	ecbd8b02 	vldmia	sp!, {d8}
  538eb4:	e8bd8010 	pop	{r4, pc}
  538eb8:	3fc90fdb 	.word	0x3fc90fdb
