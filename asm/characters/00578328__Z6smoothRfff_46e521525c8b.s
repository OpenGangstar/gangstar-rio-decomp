/* _Z6smoothRfff
 * smooth(float&, float, float)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 25386
 * Address: 0x00578328  Size: 0x60
 * Instruction mode: ARM
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:smooth
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 25386
 * Status: analysis listing
 */

00578328 <_Z6smoothRfff>:
  578328:	e59f3054 	ldr	r3, [pc, #84]	; 578384 <_Z6smoothRfff+0x5c>
  57832c:	eddf7a13 	flds	s15, [pc, #76]
  578330:	ee071a10 	fmsr	s14, r1
  578334:	edd06a00 	flds	s13, [r0]
  578338:	e79f3003 	ldr	r3, [pc, r3]
  57833c:	ed936a00 	flds	s12, [r3]
  578340:	eebc6ac6 	ftouizs	s12, s12
  578344:	eeb86a46 	fuitos	s12, s12
  578348:	ee667a27 	fmuls	s15, s12, s15
  57834c:	ee062a10 	fmsr	s12, r2
  578350:	ee766ac7 	fsubs	s13, s13, s14
  578354:	ee677a86 	fmuls	s15, s15, s12
  578358:	eeb06ae6 	fabss	s12, s13
  57835c:	eeb46ae7 	fcmpes	s12, s15
  578360:	eef1fa10 	fmstat
  578364:	d12fff1e 	bxle	lr
  578368:	eef56ac0 	fcmpezs	s13
  57836c:	eef1fa10 	fmstat
  578370:	def17a67 	fnegsle	s15, s15
  578374:	ee777a87 	fadds	s15, s15, s14
  578378:	edc07a00 	fsts	s15, [r0]
  57837c:	e12fff1e 	bx	lr
  578380:	3a83126f 	.word	0x3a83126f
  578384:	0091166c 	.word	0x0091166c
