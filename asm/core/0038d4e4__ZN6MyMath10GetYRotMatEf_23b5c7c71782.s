/* _ZN6MyMath10GetYRotMatEf
 * MyMath::GetYRotMat(float)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 13326
 * Address: 0x0038d4e4  Size: 0x158
 * Instruction mode: ARM
 * Gameplay area: core
 * Component: unassigned
 * Attribution evidence: symbol scope:MyMath
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 13326
 * Status: analysis listing
 */

0038d4e4 <_ZN6MyMath10GetYRotMatEf>:
  38d4e4:	e92d47f0 	push	{r4, r5, r6, r7, r8, r9, sl, lr}
  38d4e8:	ee061a10 	fmsr	s12, r1
  38d4ec:	ed2d8b04 	vstmdb	sp!, {d8-d9}
  38d4f0:	eeb79ac6 	fcvtds	d9, s12
  38d4f4:	e24dd080 	sub	sp, sp, #128	; 0x80
  38d4f8:	e1a04000 	mov	r4, r0
  38d4fc:	e28d6030 	add	r6, sp, #48	; 0x30
  38d500:	e28d5060 	add	r5, sp, #96	; 0x60
  38d504:	e28d7020 	add	r7, sp, #32	; 0x20
  38d508:	e28d8050 	add	r8, sp, #80	; 0x50
  38d50c:	e28da010 	add	sl, sp, #16	; 0x10
  38d510:	e28d9040 	add	r9, sp, #64	; 0x40
  38d514:	ec510b19 	vmov	r0, r1, d9
  38d518:	ebff8ccb 	bl	37084c <_ZN3glf11GlobalsBaseD1Ev-0xcfc>
  38d51c:	ec410b17 	vmov	d7, r0, r1
  38d520:	ec510b19 	vmov	r0, r1, d9
  38d524:	eeb78bc7 	fcvtsd	s16, d7
  38d528:	ebff8c73 	bl	3706fc <_ZN3glf11GlobalsBaseD1Ev-0xe4c>
  38d52c:	eddf7a41 	flds	s15, [pc, #260]
  38d530:	edcd7a1d 	fsts	s15, [sp, #116]
  38d534:	edcd7a1f 	fsts	s15, [sp, #124]
  38d538:	edcd7a18 	fsts	s15, [sp, #96]
  38d53c:	edcd7a1a 	fsts	s15, [sp, #104]
  38d540:	edcd7a1b 	fsts	s15, [sp, #108]
  38d544:	edcd7a12 	fsts	s15, [sp, #72]
  38d548:	edcd7a15 	fsts	s15, [sp, #84]
  38d54c:	edcd7a17 	fsts	s15, [sp, #92]
  38d550:	edcd7a10 	fsts	s15, [sp, #64]
  38d554:	edcd7a11 	fsts	s15, [sp, #68]
  38d558:	e28d3070 	add	r3, sp, #112	; 0x70
  38d55c:	eeb77a00 	fconsts	s14, #112
  38d560:	ed8d8a1c 	fsts	s16, [sp, #112]
  38d564:	ed8d8a16 	fsts	s16, [sp, #88]
  38d568:	e1a0c00d 	mov	ip, sp
  38d56c:	ed8d7a19 	fsts	s14, [sp, #100]
  38d570:	ed8d7a13 	fsts	s14, [sp, #76]
  38d574:	ec410b16 	vmov	d6, r0, r1
  38d578:	eef77bc6 	fcvtsd	s15, d6
  38d57c:	eeb17a67 	fnegs	s14, s15
  38d580:	edcd7a14 	fsts	s15, [sp, #80]
  38d584:	ed8d7a1e 	fsts	s14, [sp, #120]
  38d588:	e893000f 	ldm	r3, {r0, r1, r2, r3}
  38d58c:	e886000f 	stm	r6, {r0, r1, r2, r3}
  38d590:	e895000f 	ldm	r5, {r0, r1, r2, r3}
  38d594:	e887000f 	stm	r7, {r0, r1, r2, r3}
  38d598:	eddd7a0c 	flds	s15, [sp, #48]
  38d59c:	edc47a00 	fsts	s15, [r4]
  38d5a0:	e898000f 	ldm	r8, {r0, r1, r2, r3}
  38d5a4:	eddd7a08 	flds	s15, [sp, #32]
  38d5a8:	edc47a04 	fsts	s15, [r4, #16]
  38d5ac:	eddd7a0d 	flds	s15, [sp, #52]
  38d5b0:	edc47a01 	fsts	s15, [r4, #4]
  38d5b4:	eddd7a09 	flds	s15, [sp, #36]
  38d5b8:	edc47a05 	fsts	s15, [r4, #20]
  38d5bc:	eddd7a0e 	flds	s15, [sp, #56]
  38d5c0:	e88a000f 	stm	sl, {r0, r1, r2, r3}
  38d5c4:	ed9d7a04 	flds	s14, [sp, #16]
  38d5c8:	ed847a08 	fsts	s14, [r4, #32]
  38d5cc:	e899000f 	ldm	r9, {r0, r1, r2, r3}
  38d5d0:	ed9d7a05 	flds	s14, [sp, #20]
  38d5d4:	ed847a09 	fsts	s14, [r4, #36]
  38d5d8:	e88c000f 	stm	ip, {r0, r1, r2, r3}
  38d5dc:	ed9d7a00 	flds	s14, [sp]
  38d5e0:	ed847a0c 	fsts	s14, [r4, #48]
  38d5e4:	e1a00004 	mov	r0, r4
  38d5e8:	ed9d7a01 	flds	s14, [sp, #4]
  38d5ec:	ed847a0d 	fsts	s14, [r4, #52]
  38d5f0:	edc47a02 	fsts	s15, [r4, #8]
  38d5f4:	eddd7a0a 	flds	s15, [sp, #40]
  38d5f8:	edc47a06 	fsts	s15, [r4, #24]
  38d5fc:	eddd7a06 	flds	s15, [sp, #24]
  38d600:	edc47a0a 	fsts	s15, [r4, #40]
  38d604:	eddd7a02 	flds	s15, [sp, #8]
  38d608:	edc47a0e 	fsts	s15, [r4, #56]
  38d60c:	eddd7a0f 	flds	s15, [sp, #60]
  38d610:	edc47a03 	fsts	s15, [r4, #12]
  38d614:	eddd7a0b 	flds	s15, [sp, #44]
  38d618:	edc47a07 	fsts	s15, [r4, #28]
  38d61c:	eddd7a07 	flds	s15, [sp, #28]
  38d620:	edc47a0b 	fsts	s15, [r4, #44]
  38d624:	eddd7a03 	flds	s15, [sp, #12]
  38d628:	edc47a0f 	fsts	s15, [r4, #60]
  38d62c:	e28dd080 	add	sp, sp, #128	; 0x80
  38d630:	ecbd8b04 	vldmia	sp!, {d8-d9}
  38d634:	e8bd87f0 	pop	{r4, r5, r6, r7, r8, r9, sl, pc}
  38d638:	00000000 	.word	0x00000000
