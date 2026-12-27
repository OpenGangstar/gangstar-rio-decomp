/* _ZN6Stream5WriteERS_i
 * Stream::Write(Stream&, int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 14199
 * Address: 0x00536424  Size: 0xac
 * Instruction mode: ARM
 * Gameplay area: persistence
 * Component: unassigned
 * Attribution evidence: symbol scope:Stream
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 14199
 * Status: analysis listing
 */

00536424 <_ZN6Stream5WriteERS_i>:
  536424:	e92d47f0 	push	{r4, r5, r6, r7, r8, r9, sl, lr}
  536428:	e59fa098 	ldr	sl, [pc, #152]	; 5364c8 <_ZN6Stream5WriteERS_i+0xa4>
  53642c:	e59f9098 	ldr	r9, [pc, #152]	; 5364cc <_ZN6Stream5WriteERS_i+0xa8>
  536430:	e24ddb01 	sub	sp, sp, #1024	; 0x400
  536434:	e08fa00a 	add	sl, pc, sl
  536438:	e24dd008 	sub	sp, sp, #8	; 0x8
  53643c:	e2525000 	subs	r5, r2, #0	; 0x0
  536440:	e1a07000 	mov	r7, r0
  536444:	e79a3009 	ldr	r3, [sl, r9]
  536448:	e1a08001 	mov	r8, r1
  53644c:	e5933000 	ldr	r3, [r3]
  536450:	e58d3404 	str	r3, [sp, #1028]
  536454:	0a000012 	beq	5364a4 <_ZN6Stream5WriteERS_i+0x80>
  536458:	e28d6008 	add	r6, sp, #8	; 0x8
  53645c:	e2466004 	sub	r6, r6, #4	; 0x4
  536460:	e3550b01 	cmp	r5, #1024	; 0x400
  536464:	b1a04005 	movlt	r4, r5
  536468:	a3a04b01 	movge	r4, #1024	; 0x400
  53646c:	e1a01006 	mov	r1, r6
  536470:	e1a02004 	mov	r2, r4
  536474:	e5983000 	ldr	r3, [r8]
  536478:	e1a00008 	mov	r0, r8
  53647c:	e1a0e00f 	mov	lr, pc
  536480:	e593f00c 	ldr	pc, [r3, #12]
  536484:	e5973000 	ldr	r3, [r7]
  536488:	e1a00007 	mov	r0, r7
  53648c:	e1a01006 	mov	r1, r6
  536490:	e1a02004 	mov	r2, r4
  536494:	e1a0e00f 	mov	lr, pc
  536498:	e593f010 	ldr	pc, [r3, #16]
  53649c:	e0555004 	subs	r5, r5, r4
  5364a0:	1affffee 	bne	536460 <_ZN6Stream5WriteERS_i+0x3c>
  5364a4:	e79a3009 	ldr	r3, [sl, r9]
  5364a8:	e59d2404 	ldr	r2, [sp, #1028]
  5364ac:	e5933000 	ldr	r3, [r3]
  5364b0:	e1520003 	cmp	r2, r3
  5364b4:	1a000002 	bne	5364c4 <_ZN6Stream5WriteERS_i+0xa0>
  5364b8:	e28dd008 	add	sp, sp, #8	; 0x8
  5364bc:	e28ddb01 	add	sp, sp, #1024	; 0x400
  5364c0:	e8bd87f0 	pop	{r4, r5, r6, r7, r8, r9, sl, pc}
  5364c4:	ebf8e958 	bl	370a2c <_ZN3glf11GlobalsBaseD1Ev-0xb1c>
  5364c8:	0094f070 	.word	0x0094f070
  5364cc:	00004038 	.word	0x00004038
