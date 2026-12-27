/* _ZN14CJetpackingHud4showEv
 * CJetpackingHud::show()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 21830
 * Address: 0x004253dc  Size: 0x42c
 * Instruction mode: ARM
 * Gameplay area: hud
 * Component: unassigned
 * Attribution evidence: symbol scope:CJetpackingHud
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 21830
 * Status: analysis listing
 */

004253dc <_ZN14CJetpackingHud4showEv>:
  4253dc:	e92d41f0 	push	{r4, r5, r6, r7, r8, lr}
  4253e0:	e5903010 	ldr	r3, [r0, #16]
  4253e4:	e1a04000 	mov	r4, r0
  4253e8:	e3a06001 	mov	r6, #1	; 0x1
  4253ec:	e3a07000 	mov	r7, #0	; 0x0
  4253f0:	e5933038 	ldr	r3, [r3, #56]
  4253f4:	e1a00003 	mov	r0, r3
  4253f8:	e5933000 	ldr	r3, [r3]
  4253fc:	e1a0e00f 	mov	lr, pc
  425400:	e593f028 	ldr	pc, [r3, #40]
  425404:	e1c420d8 	ldrd	r2, [r4, #8]
  425408:	e3a0c001 	mov	ip, #1	; 0x1
  42540c:	e5c4c004 	strb	ip, [r4, #4]
  425410:	e0020006 	and	r0, r2, r6
  425414:	e0031007 	and	r1, r3, r7
  425418:	e190c001 	orrs	ip, r0, r1
  42541c:	1a0000f0 	bne	4257e4 <_ZN14CJetpackingHud4showEv+0x408>
  425420:	e3a06020 	mov	r6, #32	; 0x20
  425424:	e3a07000 	mov	r7, #0	; 0x0
  425428:	e0020006 	and	r0, r2, r6
  42542c:	e0031007 	and	r1, r3, r7
  425430:	e190c001 	orrs	ip, r0, r1
  425434:	1a0000e2 	bne	4257c4 <_ZN14CJetpackingHud4showEv+0x3e8>
  425438:	e3a07c01 	mov	r7, #256	; 0x100
  42543c:	e0031007 	and	r1, r3, r7
  425440:	e3510000 	cmp	r1, #0	; 0x0
  425444:	1a0000d6 	bne	4257a4 <_ZN14CJetpackingHud4showEv+0x3c8>
  425448:	e3a06040 	mov	r6, #64	; 0x40
  42544c:	e3a07000 	mov	r7, #0	; 0x0
  425450:	e0020006 	and	r0, r2, r6
  425454:	e0031007 	and	r1, r3, r7
  425458:	e190c001 	orrs	ip, r0, r1
  42545c:	1a0000c8 	bne	425784 <_ZN14CJetpackingHud4showEv+0x3a8>
  425460:	e3a06080 	mov	r6, #128	; 0x80
  425464:	e3a07000 	mov	r7, #0	; 0x0
  425468:	e0020006 	and	r0, r2, r6
  42546c:	e0031007 	and	r1, r3, r7
  425470:	e190c001 	orrs	ip, r0, r1
  425474:	1a0000ba 	bne	425764 <_ZN14CJetpackingHud4showEv+0x388>
  425478:	e3a06b01 	mov	r6, #1024	; 0x400
  42547c:	e3a07000 	mov	r7, #0	; 0x0
  425480:	e0020006 	and	r0, r2, r6
  425484:	e0031007 	and	r1, r3, r7
  425488:	e190c001 	orrs	ip, r0, r1
  42548c:	1a0000ac 	bne	425744 <_ZN14CJetpackingHud4showEv+0x368>
  425490:	e3a06202 	mov	r6, #536870912	; 0x20000000
  425494:	e3a07000 	mov	r7, #0	; 0x0
  425498:	e0020006 	and	r0, r2, r6
  42549c:	e0031007 	and	r1, r3, r7
  4254a0:	e190c001 	orrs	ip, r0, r1
  4254a4:	1a00009e 	bne	425724 <_ZN14CJetpackingHud4showEv+0x348>
  4254a8:	e3a06302 	mov	r6, #134217728	; 0x8000000
  4254ac:	e3a07000 	mov	r7, #0	; 0x0
  4254b0:	e0020006 	and	r0, r2, r6
  4254b4:	e0031007 	and	r1, r3, r7
  4254b8:	e190c001 	orrs	ip, r0, r1
  4254bc:	1a000090 	bne	425704 <_ZN14CJetpackingHud4showEv+0x328>
  4254c0:	e3a07002 	mov	r7, #2	; 0x2
  4254c4:	e0031007 	and	r1, r3, r7
  4254c8:	e3510000 	cmp	r1, #0	; 0x0
  4254cc:	1a000084 	bne	4256e4 <_ZN14CJetpackingHud4showEv+0x308>
  4254d0:	e3a06a02 	mov	r6, #8192	; 0x2000
  4254d4:	e3a07000 	mov	r7, #0	; 0x0
  4254d8:	e0020006 	and	r0, r2, r6
  4254dc:	e0031007 	and	r1, r3, r7
  4254e0:	e190c001 	orrs	ip, r0, r1
  4254e4:	1a000076 	bne	4256c4 <_ZN14CJetpackingHud4showEv+0x2e8>
  4254e8:	e3a06a01 	mov	r6, #4096	; 0x1000
  4254ec:	e3a07000 	mov	r7, #0	; 0x0
  4254f0:	e0020006 	and	r0, r2, r6
  4254f4:	e0031007 	and	r1, r3, r7
  4254f8:	e190c001 	orrs	ip, r0, r1
  4254fc:	1a000068 	bne	4256a4 <_ZN14CJetpackingHud4showEv+0x2c8>
  425500:	e3a06c01 	mov	r6, #256	; 0x100
  425504:	e3a07000 	mov	r7, #0	; 0x0
  425508:	e0020006 	and	r0, r2, r6
  42550c:	e0031007 	and	r1, r3, r7
  425510:	e190c001 	orrs	ip, r0, r1
  425514:	1a00005a 	bne	425684 <_ZN14CJetpackingHud4showEv+0x2a8>
  425518:	e3a06402 	mov	r6, #33554432	; 0x2000000
  42551c:	e3a07000 	mov	r7, #0	; 0x0
  425520:	e0020006 	and	r0, r2, r6
  425524:	e0031007 	and	r1, r3, r7
  425528:	e190c001 	orrs	ip, r0, r1
  42552c:	1a00004c 	bne	425664 <_ZN14CJetpackingHud4showEv+0x288>
  425530:	e3a06201 	mov	r6, #268435456	; 0x10000000
  425534:	e3a07000 	mov	r7, #0	; 0x0
  425538:	e0020006 	and	r0, r2, r6
  42553c:	e0031007 	and	r1, r3, r7
  425540:	e190c001 	orrs	ip, r0, r1
  425544:	1a00003e 	bne	425644 <_ZN14CJetpackingHud4showEv+0x268>
  425548:	e3a07008 	mov	r7, #8	; 0x8
  42554c:	e0031007 	and	r1, r3, r7
  425550:	e3510000 	cmp	r1, #0	; 0x0
  425554:	1a000032 	bne	425624 <_ZN14CJetpackingHud4showEv+0x248>
  425558:	e3a06401 	mov	r6, #16777216	; 0x1000000
  42555c:	e3a07000 	mov	r7, #0	; 0x0
  425560:	e0020006 	and	r0, r2, r6
  425564:	e0031007 	and	r1, r3, r7
  425568:	e190c001 	orrs	ip, r0, r1
  42556c:	1a000024 	bne	425604 <_ZN14CJetpackingHud4showEv+0x228>
  425570:	e3a06501 	mov	r6, #4194304	; 0x400000
  425574:	e3a07000 	mov	r7, #0	; 0x0
  425578:	e0020006 	and	r0, r2, r6
  42557c:	e0031007 	and	r1, r3, r7
  425580:	e190c001 	orrs	ip, r0, r1
  425584:	1a000010 	bne	4255cc <_ZN14CJetpackingHud4showEv+0x1f0>
  425588:	e3a04502 	mov	r4, #8388608	; 0x800000
  42558c:	e3a05000 	mov	r5, #0	; 0x0
  425590:	e0020004 	and	r0, r2, r4
  425594:	e0031005 	and	r1, r3, r5
  425598:	e1903001 	orrs	r3, r0, r1
  42559c:	08bd81f0 	popeq	{r4, r5, r6, r7, r8, pc}
  4255a0:	e3a00001 	mov	r0, #1	; 0x1
  4255a4:	ebff31e1 	bl	3f1d30 <_Z21activateAccelerometerb>
  4255a8:	e59f2254 	ldr	r2, [pc, #596]	; 425804 <_ZN14CJetpackingHud4showEv+0x428>
  4255ac:	e3073af4 	movw	r3, #31476	; 0x7af4
  4255b0:	e79f2002 	ldr	r2, [pc, r2]
  4255b4:	e3403001 	movt	r3, #1	; 0x1
  4255b8:	e5922000 	ldr	r2, [r2]
  4255bc:	e7923003 	ldr	r3, [r2, r3]
  4255c0:	e5930008 	ldr	r0, [r3, #8]
  4255c4:	e8bd41f0 	pop	{r4, r5, r6, r7, r8, lr}
  4255c8:	ea0065dd 	b	43ed44 <_ZN21DrivingControlHandler19enableAccelerometerEv>
  4255cc:	e5943010 	ldr	r3, [r4, #16]
  4255d0:	e3a05000 	mov	r5, #0	; 0x0
  4255d4:	e59330fc 	ldr	r3, [r3, #252]
  4255d8:	e1a00003 	mov	r0, r3
  4255dc:	e5933000 	ldr	r3, [r3]
  4255e0:	e1a0e00f 	mov	lr, pc
  4255e4:	e593f014 	ldr	pc, [r3, #20]
  4255e8:	e1c420d8 	ldrd	r2, [r4, #8]
  4255ec:	e3a04502 	mov	r4, #8388608	; 0x800000
  4255f0:	e0020004 	and	r0, r2, r4
  4255f4:	e0031005 	and	r1, r3, r5
  4255f8:	e1903001 	orrs	r3, r0, r1
  4255fc:	08bd81f0 	popeq	{r4, r5, r6, r7, r8, pc}
  425600:	eaffffe6 	b	4255a0 <_ZN14CJetpackingHud4showEv+0x1c4>
  425604:	e5943010 	ldr	r3, [r4, #16]
  425608:	e59330a4 	ldr	r3, [r3, #164]
  42560c:	e1a00003 	mov	r0, r3
  425610:	e5933000 	ldr	r3, [r3]
  425614:	e1a0e00f 	mov	lr, pc
  425618:	e593f014 	ldr	pc, [r3, #20]
  42561c:	e1c420d8 	ldrd	r2, [r4, #8]
  425620:	eaffffd2 	b	425570 <_ZN14CJetpackingHud4showEv+0x194>
  425624:	e5943010 	ldr	r3, [r4, #16]
  425628:	e5933098 	ldr	r3, [r3, #152]
  42562c:	e1a00003 	mov	r0, r3
  425630:	e5933000 	ldr	r3, [r3]
  425634:	e1a0e00f 	mov	lr, pc
  425638:	e593f014 	ldr	pc, [r3, #20]
  42563c:	e1c420d8 	ldrd	r2, [r4, #8]
  425640:	eaffffc4 	b	425558 <_ZN14CJetpackingHud4showEv+0x17c>
  425644:	e5943010 	ldr	r3, [r4, #16]
  425648:	e59330f4 	ldr	r3, [r3, #244]
  42564c:	e1a00003 	mov	r0, r3
  425650:	e5933000 	ldr	r3, [r3]
  425654:	e1a0e00f 	mov	lr, pc
  425658:	e593f014 	ldr	pc, [r3, #20]
  42565c:	e1c420d8 	ldrd	r2, [r4, #8]
  425660:	eaffffb8 	b	425548 <_ZN14CJetpackingHud4showEv+0x16c>
  425664:	e5943010 	ldr	r3, [r4, #16]
  425668:	e59330e0 	ldr	r3, [r3, #224]
  42566c:	e1a00003 	mov	r0, r3
  425670:	e5933000 	ldr	r3, [r3]
  425674:	e1a0e00f 	mov	lr, pc
  425678:	e593f014 	ldr	pc, [r3, #20]
  42567c:	e1c420d8 	ldrd	r2, [r4, #8]
  425680:	eaffffaa 	b	425530 <_ZN14CJetpackingHud4showEv+0x154>
  425684:	e5943010 	ldr	r3, [r4, #16]
  425688:	e59330f8 	ldr	r3, [r3, #248]
  42568c:	e1a00003 	mov	r0, r3
  425690:	e5933000 	ldr	r3, [r3]
  425694:	e1a0e00f 	mov	lr, pc
  425698:	e593f014 	ldr	pc, [r3, #20]
  42569c:	e1c420d8 	ldrd	r2, [r4, #8]
  4256a0:	eaffff9c 	b	425518 <_ZN14CJetpackingHud4showEv+0x13c>
  4256a4:	e5943010 	ldr	r3, [r4, #16]
  4256a8:	e59330f0 	ldr	r3, [r3, #240]
  4256ac:	e1a00003 	mov	r0, r3
  4256b0:	e5933000 	ldr	r3, [r3]
  4256b4:	e1a0e00f 	mov	lr, pc
  4256b8:	e593f014 	ldr	pc, [r3, #20]
  4256bc:	e1c420d8 	ldrd	r2, [r4, #8]
  4256c0:	eaffff8e 	b	425500 <_ZN14CJetpackingHud4showEv+0x124>
  4256c4:	e5943010 	ldr	r3, [r4, #16]
  4256c8:	e59330e4 	ldr	r3, [r3, #228]
  4256cc:	e1a00003 	mov	r0, r3
  4256d0:	e5933000 	ldr	r3, [r3]
  4256d4:	e1a0e00f 	mov	lr, pc
  4256d8:	e593f014 	ldr	pc, [r3, #20]
  4256dc:	e1c420d8 	ldrd	r2, [r4, #8]
  4256e0:	eaffff80 	b	4254e8 <_ZN14CJetpackingHud4showEv+0x10c>
  4256e4:	e5943010 	ldr	r3, [r4, #16]
  4256e8:	e59330dc 	ldr	r3, [r3, #220]
  4256ec:	e1a00003 	mov	r0, r3
  4256f0:	e5933000 	ldr	r3, [r3]
  4256f4:	e1a0e00f 	mov	lr, pc
  4256f8:	e593f014 	ldr	pc, [r3, #20]
  4256fc:	e1c420d8 	ldrd	r2, [r4, #8]
  425700:	eaffff72 	b	4254d0 <_ZN14CJetpackingHud4showEv+0xf4>
  425704:	e5943010 	ldr	r3, [r4, #16]
  425708:	e59330d8 	ldr	r3, [r3, #216]
  42570c:	e1a00003 	mov	r0, r3
  425710:	e5933000 	ldr	r3, [r3]
  425714:	e1a0e00f 	mov	lr, pc
  425718:	e593f014 	ldr	pc, [r3, #20]
  42571c:	e1c420d8 	ldrd	r2, [r4, #8]
  425720:	eaffff66 	b	4254c0 <_ZN14CJetpackingHud4showEv+0xe4>
  425724:	e5943010 	ldr	r3, [r4, #16]
  425728:	e59330d4 	ldr	r3, [r3, #212]
  42572c:	e1a00003 	mov	r0, r3
  425730:	e5933000 	ldr	r3, [r3]
  425734:	e1a0e00f 	mov	lr, pc
  425738:	e593f014 	ldr	pc, [r3, #20]
  42573c:	e1c420d8 	ldrd	r2, [r4, #8]
  425740:	eaffff58 	b	4254a8 <_ZN14CJetpackingHud4showEv+0xcc>
  425744:	e5943010 	ldr	r3, [r4, #16]
  425748:	e59330cc 	ldr	r3, [r3, #204]
  42574c:	e1a00003 	mov	r0, r3
  425750:	e5933000 	ldr	r3, [r3]
  425754:	e1a0e00f 	mov	lr, pc
  425758:	e593f014 	ldr	pc, [r3, #20]
  42575c:	e1c420d8 	ldrd	r2, [r4, #8]
  425760:	eaffff4a 	b	425490 <_ZN14CJetpackingHud4showEv+0xb4>
  425764:	e5943010 	ldr	r3, [r4, #16]
  425768:	e59330c8 	ldr	r3, [r3, #200]
  42576c:	e1a00003 	mov	r0, r3
  425770:	e5933000 	ldr	r3, [r3]
  425774:	e1a0e00f 	mov	lr, pc
  425778:	e593f014 	ldr	pc, [r3, #20]
  42577c:	e1c420d8 	ldrd	r2, [r4, #8]
  425780:	eaffff3c 	b	425478 <_ZN14CJetpackingHud4showEv+0x9c>
  425784:	e5943010 	ldr	r3, [r4, #16]
  425788:	e5933064 	ldr	r3, [r3, #100]
  42578c:	e1a00003 	mov	r0, r3
  425790:	e5933000 	ldr	r3, [r3]
  425794:	e1a0e00f 	mov	lr, pc
  425798:	e593f014 	ldr	pc, [r3, #20]
  42579c:	e1c420d8 	ldrd	r2, [r4, #8]
  4257a0:	eaffff2e 	b	425460 <_ZN14CJetpackingHud4showEv+0x84>
  4257a4:	e5943010 	ldr	r3, [r4, #16]
  4257a8:	e59330a0 	ldr	r3, [r3, #160]
  4257ac:	e1a00003 	mov	r0, r3
  4257b0:	e5933000 	ldr	r3, [r3]
  4257b4:	e1a0e00f 	mov	lr, pc
  4257b8:	e593f014 	ldr	pc, [r3, #20]
  4257bc:	e1c420d8 	ldrd	r2, [r4, #8]
  4257c0:	eaffff20 	b	425448 <_ZN14CJetpackingHud4showEv+0x6c>
  4257c4:	e5943010 	ldr	r3, [r4, #16]
  4257c8:	e5933058 	ldr	r3, [r3, #88]
  4257cc:	e1a00003 	mov	r0, r3
  4257d0:	e5933000 	ldr	r3, [r3]
  4257d4:	e1a0e00f 	mov	lr, pc
  4257d8:	e593f014 	ldr	pc, [r3, #20]
  4257dc:	e1c420d8 	ldrd	r2, [r4, #8]
  4257e0:	eaffff14 	b	425438 <_ZN14CJetpackingHud4showEv+0x5c>
  4257e4:	e5943010 	ldr	r3, [r4, #16]
  4257e8:	e5933038 	ldr	r3, [r3, #56]
  4257ec:	e1a00003 	mov	r0, r3
  4257f0:	e5933000 	ldr	r3, [r3]
  4257f4:	e1a0e00f 	mov	lr, pc
  4257f8:	e593f014 	ldr	pc, [r3, #20]
  4257fc:	e1c420d8 	ldrd	r2, [r4, #8]
  425800:	eaffff06 	b	425420 <_ZN14CJetpackingHud4showEv+0x44>
  425804:	00a646d4 	.word	0x00a646d4
