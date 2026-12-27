/* _ZN4Cash7setCashEi
 * Cash::setCash(int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 34233
 * Address: 0x004293c8  Size: 0x1e0
 * Instruction mode: ARM
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:Cash
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 34233
 * Status: analysis listing
 */

004293c8 <_ZN4Cash7setCashEi>:
  4293c8:	e92d47f0 	push	{r4, r5, r6, r7, r8, r9, sl, lr}
  4293cc:	e59f51bc 	ldr	r5, [pc, #444]	; 429590 <_ZN4Cash7setCashEi+0x1c8>
  4293d0:	e59f31bc 	ldr	r3, [pc, #444]	; 429594 <_ZN4Cash7setCashEi+0x1cc>
  4293d4:	e1a04000 	mov	r4, r0
  4293d8:	e08f5005 	add	r5, pc, r5
  4293dc:	e1a06001 	mov	r6, r1
  4293e0:	e7958003 	ldr	r8, [r5, r3]
  4293e4:	e5983000 	ldr	r3, [r8]
  4293e8:	e3130001 	tst	r3, #1	; 0x1
  4293ec:	0a000024 	beq	429484 <_ZN4Cash7setCashEi+0xbc>
  4293f0:	e59f71a0 	ldr	r7, [pc, #416]	; 429598 <_ZN4Cash7setCashEi+0x1d0>
  4293f4:	e7953007 	ldr	r3, [r5, r7]
  4293f8:	e59330e4 	ldr	r3, [r3, #228]
  4293fc:	e5933094 	ldr	r3, [r3, #148]
  429400:	e3530000 	cmp	r3, #0	; 0x0
  429404:	0a000033 	beq	4294d8 <_ZN4Cash7setCashEi+0x110>
  429408:	e3560000 	cmp	r6, #0	; 0x0
  42940c:	ba00004f 	blt	429550 <_ZN4Cash7setCashEi+0x188>
  429410:	e3a01001 	mov	r1, #1	; 0x1
  429414:	e1a00004 	mov	r0, r4
  429418:	e5846068 	str	r6, [r4, #104]
  42941c:	eb000061 	bl	4295a8 <_ZN4Cash8setColorEi>
  429420:	ebfd85b4 	bl	38aaf8 <_ZN11CHudManager11getInstanceEv>
  429424:	e59f3170 	ldr	r3, [pc, #368]	; 42959c <_ZN4Cash7setCashEi+0x1d4>
  429428:	e7953003 	ldr	r3, [r5, r3]
  42942c:	e59050e4 	ldr	r5, [r0, #228]
  429430:	e5930000 	ldr	r0, [r3]
  429434:	eb022fbe 	bl	4b5334 <_ZN6Player7getCashEv>
  429438:	e5941068 	ldr	r1, [r4, #104]
  42943c:	e0611000 	rsb	r1, r1, r0
  429440:	e1a00005 	mov	r0, r5
  429444:	ebffffdb 	bl	4293b8 <_ZN4Cash7SetCashEi>
  429448:	ebfd85aa 	bl	38aaf8 <_ZN11CHudManager11getInstanceEv>
  42944c:	e3a02000 	mov	r2, #0	; 0x0
  429450:	e59030e4 	ldr	r3, [r0, #228]
  429454:	e5c32089 	strb	r2, [r3, #137]
  429458:	e3a03001 	mov	r3, #1	; 0x1
  42945c:	e1a00004 	mov	r0, r4
  429460:	e5c430a0 	strb	r3, [r4, #160]
  429464:	e5943000 	ldr	r3, [r4]
  429468:	e1a0e00f 	mov	lr, pc
  42946c:	e593f014 	ldr	pc, [r3, #20]
  429470:	e3a03000 	mov	r3, #0	; 0x0
  429474:	e5843040 	str	r3, [r4, #64]
  429478:	e3a030ff 	mov	r3, #255	; 0xff
  42947c:	e5843054 	str	r3, [r4, #84]
  429480:	e8bd87f0 	pop	{r4, r5, r6, r7, r8, r9, sl, pc}
  429484:	e1a00008 	mov	r0, r8
  429488:	ebfd1e8a 	bl	370eb8 <_ZN3glf11GlobalsBaseD1Ev-0x690>
  42948c:	e3500000 	cmp	r0, #0	; 0x0
  429490:	0affffd6 	beq	4293f0 <_ZN4Cash7setCashEi+0x28>
  429494:	e59f70fc 	ldr	r7, [pc, #252]	; 429598 <_ZN4Cash7setCashEi+0x1d0>
  429498:	e795a007 	ldr	sl, [r5, r7]
  42949c:	e1a0000a 	mov	r0, sl
  4294a0:	ebffdb94 	bl	4202f8 <_ZN11CHudManagerC1Ev>
  4294a4:	e1a00008 	mov	r0, r8
  4294a8:	ebfd1f30 	bl	371170 <_ZN3glf11GlobalsBaseD1Ev-0x3d8>
  4294ac:	e59f30ec 	ldr	r3, [pc, #236]	; 4295a0 <_ZN4Cash7setCashEi+0x1d8>
  4294b0:	e1a0000a 	mov	r0, sl
  4294b4:	e7951003 	ldr	r1, [r5, r3]
  4294b8:	e59f30e4 	ldr	r3, [pc, #228]	; 4295a4 <_ZN4Cash7setCashEi+0x1dc>
  4294bc:	e7952003 	ldr	r2, [r5, r3]
  4294c0:	ebfd1d56 	bl	370a20 <_ZN3glf11GlobalsBaseD1Ev-0xb28>
  4294c4:	e7953007 	ldr	r3, [r5, r7]
  4294c8:	e59330e4 	ldr	r3, [r3, #228]
  4294cc:	e5933094 	ldr	r3, [r3, #148]
  4294d0:	e3530000 	cmp	r3, #0	; 0x0
  4294d4:	1affffcb 	bne	429408 <_ZN4Cash7setCashEi+0x40>
  4294d8:	e1a00004 	mov	r0, r4
  4294dc:	eb00005e 	bl	42965c <_ZNK4Cash8getColorEv>
  4294e0:	e3500000 	cmp	r0, #0	; 0x0
  4294e4:	1a000008 	bne	42950c <_ZN4Cash7setCashEi+0x144>
  4294e8:	e3560000 	cmp	r6, #0	; 0x0
  4294ec:	da00000a 	ble	42951c <_ZN4Cash7setCashEi+0x154>
  4294f0:	e5943068 	ldr	r3, [r4, #104]
  4294f4:	e1a00004 	mov	r0, r4
  4294f8:	e3a01001 	mov	r1, #1	; 0x1
  4294fc:	e0836006 	add	r6, r3, r6
  429500:	e5846068 	str	r6, [r4, #104]
  429504:	eb000027 	bl	4295a8 <_ZN4Cash8setColorEi>
  429508:	eaffffd2 	b	429458 <_ZN4Cash7setCashEi+0x90>
  42950c:	e1a00004 	mov	r0, r4
  429510:	eb000051 	bl	42965c <_ZNK4Cash8getColorEv>
  429514:	e3500001 	cmp	r0, #1	; 0x1
  429518:	0afffff2 	beq	4294e8 <_ZN4Cash7setCashEi+0x120>
  42951c:	e1a00004 	mov	r0, r4
  429520:	eb00004d 	bl	42965c <_ZNK4Cash8getColorEv>
  429524:	e3500002 	cmp	r0, #2	; 0x2
  429528:	1affffb6 	bne	429408 <_ZN4Cash7setCashEi+0x40>
  42952c:	e3560000 	cmp	r6, #0	; 0x0
  429530:	aaffffb6 	bge	429410 <_ZN4Cash7setCashEi+0x48>
  429534:	e5943068 	ldr	r3, [r4, #104]
  429538:	e1a01000 	mov	r1, r0
  42953c:	e1a00004 	mov	r0, r4
  429540:	e0666003 	rsb	r6, r6, r3
  429544:	e5846068 	str	r6, [r4, #104]
  429548:	eb000016 	bl	4295a8 <_ZN4Cash8setColorEi>
  42954c:	eaffffc1 	b	429458 <_ZN4Cash7setCashEi+0x90>
  429550:	e3a01002 	mov	r1, #2	; 0x2
  429554:	e1a00004 	mov	r0, r4
  429558:	e2666000 	rsb	r6, r6, #0	; 0x0
  42955c:	e5846068 	str	r6, [r4, #104]
  429560:	eb000010 	bl	4295a8 <_ZN4Cash8setColorEi>
  429564:	ebfd8563 	bl	38aaf8 <_ZN11CHudManager11getInstanceEv>
  429568:	e59f302c 	ldr	r3, [pc, #44]	; 42959c <_ZN4Cash7setCashEi+0x1d4>
  42956c:	e7953003 	ldr	r3, [r5, r3]
  429570:	e59050e4 	ldr	r5, [r0, #228]
  429574:	e5930000 	ldr	r0, [r3]
  429578:	eb022f6d 	bl	4b5334 <_ZN6Player7getCashEv>
  42957c:	e5941068 	ldr	r1, [r4, #104]
  429580:	e0801001 	add	r1, r0, r1
  429584:	e1a00005 	mov	r0, r5
  429588:	ebffff8a 	bl	4293b8 <_ZN4Cash7SetCashEi>
  42958c:	eaffffad 	b	429448 <_ZN4Cash7setCashEi+0x80>
  429590:	00a5c0cc 	.word	0x00a5c0cc
  429594:	00002200 	.word	0x00002200
  429598:	00002558 	.word	0x00002558
  42959c:	00003748 	.word	0x00003748
  4295a0:	00002714 	.word	0x00002714
  4295a4:	00001838 	.word	0x00001838
