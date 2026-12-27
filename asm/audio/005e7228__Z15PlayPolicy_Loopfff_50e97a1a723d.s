/* _Z15PlayPolicy_Loopfff
 * PlayPolicy_Loop(float, float, float)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 34443
 * Address: 0x005e7228  Size: 0x6c
 * Instruction mode: ARM
 * Gameplay area: audio
 * Component: unassigned
 * Attribution evidence: symbol scope:PlayPolicy_Loop
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 34443
 * Status: analysis listing
 */

005e7228 <_Z15PlayPolicy_Loopfff>:
  5e7228:	ee072a90 	fmsr	s15, r2
  5e722c:	eef57ac0 	fcmpezs	s15
  5e7230:	e92d4010 	push	{r4, lr}
  5e7234:	ee061a90 	fmsr	s13, r1
  5e7238:	ed2d8b02 	vstmdb	sp!, {d8}
  5e723c:	ee070a10 	fmsr	s14, r0
  5e7240:	eef1fa10 	fmstat
  5e7244:	ee768ac7 	fsubs	s17, s13, s14
  5e7248:	aa00000c 	bge	5e7280 <_Z15PlayPolicy_Loopfff+0x58>
  5e724c:	ee777aa8 	fadds	s15, s15, s17
  5e7250:	ee181a90 	fmrs	r1, s17
  5e7254:	ee170a90 	fmrs	r0, s15
  5e7258:	ebf62737 	bl	370f3c <_ZN3glf11GlobalsBaseD1Ev-0x60c>
  5e725c:	ee182a90 	fmrs	r2, s17
  5e7260:	e3a01000 	mov	r1, #0	; 0x0
  5e7264:	ee080a10 	fmsr	s16, r0
  5e7268:	ebffffe5 	bl	5e7204 <_Z7FSelectfff>
  5e726c:	ee070a90 	fmsr	s15, r0
  5e7270:	ee787a27 	fadds	s15, s16, s15
  5e7274:	ee170a90 	fmrs	r0, s15
  5e7278:	ecbd8b02 	vldmia	sp!, {d8}
  5e727c:	e8bd8010 	pop	{r4, pc}
  5e7280:	e1a00002 	mov	r0, r2
  5e7284:	ee181a90 	fmrs	r1, s17
  5e7288:	ecbd8b02 	vldmia	sp!, {d8}
  5e728c:	e8bd4010 	pop	{r4, lr}
  5e7290:	eaf62729 	b	370f3c <_ZN3glf11GlobalsBaseD1Ev-0x60c>
