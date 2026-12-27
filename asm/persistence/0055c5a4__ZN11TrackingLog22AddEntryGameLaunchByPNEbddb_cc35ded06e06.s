/* _ZN11TrackingLog22AddEntryGameLaunchByPNEbddb
 * TrackingLog::AddEntryGameLaunchByPN(bool, double, double, bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 35723
 * Address: 0x0055c5a4  Size: 0x168
 * Instruction mode: ARM
 * Gameplay area: persistence
 * Component: unassigned
 * Attribution evidence: symbol scope:TrackingLog; source candidate from embedded path
 * Source file candidate: TrackingLog.cpp
 * Section: .text
 * Alias symbol indices: 35723
 * Status: analysis listing
 */

0055c5a4 <_ZN11TrackingLog22AddEntryGameLaunchByPNEbddb>:
  55c5a4:	ec432b17 	vmov	d7, r2, r3
  55c5a8:	eeb57b40 	fcmpzd	d7
  55c5ac:	e92d40f0 	push	{r4, r5, r6, r7, lr}
  55c5b0:	e59f3148 	ldr	r3, [pc, #328]	; 55c700 <_ZN11TrackingLog22AddEntryGameLaunchByPNEbddb+0x15c>
  55c5b4:	e24dd03c 	sub	sp, sp, #60	; 0x3c
  55c5b8:	e1a06000 	mov	r6, r0
  55c5bc:	e08f3003 	add	r3, pc, r3
  55c5c0:	eef1fa10 	fmstat
  55c5c4:	e5ddc058 	ldrb	ip, [sp, #88]
  55c5c8:	1a000023 	bne	55c65c <_ZN11TrackingLog22AddEntryGameLaunchByPNEbddb+0xb8>
  55c5cc:	e59f1130 	ldr	r1, [pc, #304]	; 55c704 <_ZN11TrackingLog22AddEntryGameLaunchByPNEbddb+0x160>
  55c5d0:	e35c0000 	cmp	ip, #0	; 0x0
  55c5d4:	e59f212c 	ldr	r2, [pc, #300]	; 55c708 <_ZN11TrackingLog22AddEntryGameLaunchByPNEbddb+0x164>
  55c5d8:	e3a07000 	mov	r7, #0	; 0x0
  55c5dc:	e3e04000 	mvn	r4, #0	; 0x0
  55c5e0:	e58d700c 	str	r7, [sp, #12]
  55c5e4:	e793e001 	ldr	lr, [r3, r1]
  55c5e8:	e28d1004 	add	r1, sp, #4	; 0x4
  55c5ec:	e7935002 	ldr	r5, [r3, r2]
  55c5f0:	e30633bd 	movw	r3, #25533	; 0x63bd
  55c5f4:	e30623bc 	movw	r2, #25532	; 0x63bc
  55c5f8:	01a0c003 	moveq	ip, r3
  55c5fc:	11a0c002 	movne	ip, r2
  55c600:	e58dc014 	str	ip, [sp, #20]
  55c604:	e5dec000 	ldrb	ip, [lr]
  55c608:	e305218c 	movw	r2, #20876	; 0x518c
  55c60c:	e30531e1 	movw	r3, #20961	; 0x51e1
  55c610:	e58d4018 	str	r4, [sp, #24]
  55c614:	e15c0007 	cmp	ip, r7
  55c618:	e58d3004 	str	r3, [sp, #4]
  55c61c:	e58d401c 	str	r4, [sp, #28]
  55c620:	e30233eb 	movw	r3, #9195	; 0x23eb
  55c624:	e58d4020 	str	r4, [sp, #32]
  55c628:	01a03002 	moveq	r3, r2
  55c62c:	e58d4024 	str	r4, [sp, #36]
  55c630:	e58d3010 	str	r3, [sp, #16]
  55c634:	e285300c 	add	r3, r5, #12	; 0xc
  55c638:	e58d4028 	str	r4, [sp, #40]
  55c63c:	e58d3034 	str	r3, [sp, #52]
  55c640:	ebfffea2 	bl	55c0d0 <_ZN11TrackingLog8AddEntryER16TrackingLogEntry>
  55c644:	e59d6034 	ldr	r6, [sp, #52]
  55c648:	e246600c 	sub	r6, r6, #12	; 0xc
  55c64c:	e1560005 	cmp	r6, r5
  55c650:	1a000021 	bne	55c6dc <_ZN11TrackingLog22AddEntryGameLaunchByPNEbddb+0x138>
  55c654:	e28dd03c 	add	sp, sp, #60	; 0x3c
  55c658:	e8bd80f0 	pop	{r4, r5, r6, r7, pc}
  55c65c:	e59fc0a0 	ldr	ip, [pc, #160]	; 55c704 <_ZN11TrackingLog22AddEntryGameLaunchByPNEbddb+0x160>
  55c660:	e3a07000 	mov	r7, #0	; 0x0
  55c664:	e59f209c 	ldr	r2, [pc, #156]	; 55c708 <_ZN11TrackingLog22AddEntryGameLaunchByPNEbddb+0x164>
  55c668:	ec510b17 	vmov	r0, r1, d7
  55c66c:	e3e04000 	mvn	r4, #0	; 0x0
  55c670:	e58d700c 	str	r7, [sp, #12]
  55c674:	e793c00c 	ldr	ip, [r3, ip]
  55c678:	e7935002 	ldr	r5, [r3, r2]
  55c67c:	e305218c 	movw	r2, #20876	; 0x518c
  55c680:	e30233dd 	movw	r3, #9181	; 0x23dd
  55c684:	e58d4014 	str	r4, [sp, #20]
  55c688:	e5dcc000 	ldrb	ip, [ip]
  55c68c:	e58d3004 	str	r3, [sp, #4]
  55c690:	e285300c 	add	r3, r5, #12	; 0xc
  55c694:	e15c0007 	cmp	ip, r7
  55c698:	e58d3034 	str	r3, [sp, #52]
  55c69c:	e58d4018 	str	r4, [sp, #24]
  55c6a0:	e30233eb 	movw	r3, #9195	; 0x23eb
  55c6a4:	e58d401c 	str	r4, [sp, #28]
  55c6a8:	01a03002 	moveq	r3, r2
  55c6ac:	e58d4020 	str	r4, [sp, #32]
  55c6b0:	e58d3010 	str	r3, [sp, #16]
  55c6b4:	e58d4024 	str	r4, [sp, #36]
  55c6b8:	e58d4028 	str	r4, [sp, #40]
  55c6bc:	ebfffd77 	bl	55bca0 <_Z5mstosd>
  55c6c0:	e58d0014 	str	r0, [sp, #20]
  55c6c4:	e1cd05d0 	ldrd	r0, [sp, #80]
  55c6c8:	ebfffd50 	bl	55bc10 <_Z5mstomd>
  55c6cc:	e28d1004 	add	r1, sp, #4	; 0x4
  55c6d0:	e58d0018 	str	r0, [sp, #24]
  55c6d4:	e1a00006 	mov	r0, r6
  55c6d8:	eaffffd8 	b	55c640 <_ZN11TrackingLog22AddEntryGameLaunchByPNEbddb+0x9c>
  55c6dc:	e1a01004 	mov	r1, r4
  55c6e0:	e2860008 	add	r0, r6, #8	; 0x8
  55c6e4:	eb1c9dfd 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  55c6e8:	e1500007 	cmp	r0, r7
  55c6ec:	caffffd8 	bgt	55c654 <_ZN11TrackingLog22AddEntryGameLaunchByPNEbddb+0xb0>
  55c6f0:	e1a00006 	mov	r0, r6
  55c6f4:	e1a01007 	mov	r1, r7
  55c6f8:	ebf8bf20 	bl	38c380 <_Z10CustomFreePvi>
  55c6fc:	eaffffd4 	b	55c654 <_ZN11TrackingLog22AddEntryGameLaunchByPNEbddb+0xb0>
  55c700:	00928ee8 	.word	0x00928ee8
  55c704:	000012d8 	.word	0x000012d8
  55c708:	000041b8 	.word	0x000041b8
