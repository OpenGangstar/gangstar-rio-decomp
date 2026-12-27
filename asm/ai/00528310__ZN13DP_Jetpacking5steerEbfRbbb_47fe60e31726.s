/* _ZN13DP_Jetpacking5steerEbfRbbb
 * DP_Jetpacking::steer(bool, float, bool&, bool, bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 26456
 * Address: 0x00528310  Size: 0x9c
 * Instruction mode: ARM
 * Gameplay area: ai
 * Component: unassigned
 * Attribution evidence: symbol scope:DP_Jetpacking
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 26456
 * Status: analysis listing
 */

00528310 <_ZN13DP_Jetpacking5steerEbfRbbb>:
  528310:	e3510000 	cmp	r1, #0	; 0x0
  528314:	ee072a90 	fmsr	s15, r2
  528318:	e92d4070 	push	{r4, r5, r6, lr}
  52831c:	e1a04003 	mov	r4, r3
  528320:	e5dd2014 	ldrb	r2, [sp, #20]
  528324:	e5dd3010 	ldrb	r3, [sp, #16]
  528328:	0a000011 	beq	528374 <_ZN13DP_Jetpacking5steerEbfRbbb+0x64>
  52832c:	e3530000 	cmp	r3, #0	; 0x0
  528330:	1a000015 	bne	52838c <_ZN13DP_Jetpacking5steerEbfRbbb+0x7c>
  528334:	e3520000 	cmp	r2, #0	; 0x0
  528338:	1d9f7a16 	fldsne	s14, [pc, #88]
  52833c:	1e777ac7 	fsubsne	s15, s15, s14
  528340:	e59f305c 	ldr	r3, [pc, #92]	; 5283a4 <_ZN13DP_Jetpacking5steerEbfRbbb+0x94>
  528344:	ee171a90 	fmrs	r1, s15
  528348:	e590000c 	ldr	r0, [r0, #12]
  52834c:	e79f5003 	ldr	r5, [pc, r3]
  528350:	e5952000 	ldr	r2, [r5]
  528354:	ebff13a5 	bl	4ed1f0 <_ZN7Jetpack4moveEff>
  528358:	ed957a00 	flds	s14, [r5]
  52835c:	eddf7a0e 	flds	s15, [pc, #56]
  528360:	ee777a27 	fadds	s15, s14, s15
  528364:	e3a03001 	mov	r3, #1	; 0x1
  528368:	edc57a00 	fsts	s15, [r5]
  52836c:	e5c43000 	strb	r3, [r4]
  528370:	e8bd8070 	pop	{r4, r5, r6, pc}
  528374:	e59f302c 	ldr	r3, [pc, #44]	; 5283a8 <_ZN13DP_Jetpacking5steerEbfRbbb+0x98>
  528378:	eddf7a08 	flds	s15, [pc, #32]
  52837c:	e5c41000 	strb	r1, [r4]
  528380:	e79f3003 	ldr	r3, [pc, r3]
  528384:	edc37a00 	fsts	s15, [r3]
  528388:	e8bd8070 	pop	{r4, r5, r6, pc}
  52838c:	ed9f7a01 	flds	s14, [pc, #4]
  528390:	ee777a87 	fadds	s15, s15, s14
  528394:	eaffffe9 	b	528340 <_ZN13DP_Jetpacking5steerEbfRbbb+0x30>
  528398:	3f490fdb 	.word	0x3f490fdb
  52839c:	3c23d70a 	.word	0x3c23d70a
  5283a0:	00000000 	.word	0x00000000
  5283a4:	0095e908 	.word	0x0095e908
  5283a8:	0095e8d4 	.word	0x0095e8d4
