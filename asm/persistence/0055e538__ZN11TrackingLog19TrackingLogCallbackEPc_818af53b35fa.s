/* _ZN11TrackingLog19TrackingLogCallbackEPc
 * TrackingLog::TrackingLogCallback(char*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 9390
 * Address: 0x0055e538  Size: 0x63c
 * Instruction mode: ARM
 * Gameplay area: persistence
 * Component: unassigned
 * Attribution evidence: symbol scope:TrackingLog; source candidate from embedded path
 * Source file candidate: TrackingLog.cpp
 * Section: .text
 * Alias symbol indices: 9390
 * Status: analysis listing
 */

0055e538 <_ZN11TrackingLog19TrackingLogCallbackEPc>:
  55e538:	e92d4ff0 	push	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
  55e53c:	e1a00001 	mov	r0, r1
  55e540:	e1a04001 	mov	r4, r1
  55e544:	e59f15b0 	ldr	r1, [pc, #1456]	; 55eafc <_ZN11TrackingLog19TrackingLogCallbackEPc+0x5c4>
  55e548:	e24dd01c 	sub	sp, sp, #28	; 0x1c
  55e54c:	e59f65ac 	ldr	r6, [pc, #1452]	; 55eb00 <_ZN11TrackingLog19TrackingLogCallbackEPc+0x5c8>
  55e550:	e08f1001 	add	r1, pc, r1
  55e554:	ebf84b68 	bl	3712fc <_ZN3glf11GlobalsBaseD1Ev-0x24c>
  55e558:	e08f6006 	add	r6, pc, r6
  55e55c:	e1540000 	cmp	r4, r0
  55e560:	0a000056 	beq	55e6c0 <_ZN11TrackingLog19TrackingLogCallbackEPc+0x188>
  55e564:	e59f1598 	ldr	r1, [pc, #1432]	; 55eb04 <_ZN11TrackingLog19TrackingLogCallbackEPc+0x5cc>
  55e568:	e1a00004 	mov	r0, r4
  55e56c:	e08f1001 	add	r1, pc, r1
  55e570:	ebf84b61 	bl	3712fc <_ZN3glf11GlobalsBaseD1Ev-0x24c>
  55e574:	e1500004 	cmp	r0, r4
  55e578:	0a0000ff 	beq	55e97c <_ZN11TrackingLog19TrackingLogCallbackEPc+0x444>
  55e57c:	e59f1584 	ldr	r1, [pc, #1412]	; 55eb08 <_ZN11TrackingLog19TrackingLogCallbackEPc+0x5d0>
  55e580:	e1a00004 	mov	r0, r4
  55e584:	e08f1001 	add	r1, pc, r1
  55e588:	ebf84b5b 	bl	3712fc <_ZN3glf11GlobalsBaseD1Ev-0x24c>
  55e58c:	e1500004 	cmp	r0, r4
  55e590:	0a000101 	beq	55e99c <_ZN11TrackingLog19TrackingLogCallbackEPc+0x464>
  55e594:	e59f1570 	ldr	r1, [pc, #1392]	; 55eb0c <_ZN11TrackingLog19TrackingLogCallbackEPc+0x5d4>
  55e598:	e1a00004 	mov	r0, r4
  55e59c:	e08f1001 	add	r1, pc, r1
  55e5a0:	ebf84b55 	bl	3712fc <_ZN3glf11GlobalsBaseD1Ev-0x24c>
  55e5a4:	e1500004 	cmp	r0, r4
  55e5a8:	0a000103 	beq	55e9bc <_ZN11TrackingLog19TrackingLogCallbackEPc+0x484>
  55e5ac:	e59f155c 	ldr	r1, [pc, #1372]	; 55eb10 <_ZN11TrackingLog19TrackingLogCallbackEPc+0x5d8>
  55e5b0:	e1a00004 	mov	r0, r4
  55e5b4:	e08f1001 	add	r1, pc, r1
  55e5b8:	ebf84b4f 	bl	3712fc <_ZN3glf11GlobalsBaseD1Ev-0x24c>
  55e5bc:	e1500004 	cmp	r0, r4
  55e5c0:	0a000105 	beq	55e9dc <_ZN11TrackingLog19TrackingLogCallbackEPc+0x4a4>
  55e5c4:	e59f1548 	ldr	r1, [pc, #1352]	; 55eb14 <_ZN11TrackingLog19TrackingLogCallbackEPc+0x5dc>
  55e5c8:	e1a00004 	mov	r0, r4
  55e5cc:	e08f1001 	add	r1, pc, r1
  55e5d0:	ebf84b49 	bl	3712fc <_ZN3glf11GlobalsBaseD1Ev-0x24c>
  55e5d4:	e1500004 	cmp	r0, r4
  55e5d8:	0a000107 	beq	55e9fc <_ZN11TrackingLog19TrackingLogCallbackEPc+0x4c4>
  55e5dc:	e59f1534 	ldr	r1, [pc, #1332]	; 55eb18 <_ZN11TrackingLog19TrackingLogCallbackEPc+0x5e0>
  55e5e0:	e1a00004 	mov	r0, r4
  55e5e4:	e08f1001 	add	r1, pc, r1
  55e5e8:	ebf84b43 	bl	3712fc <_ZN3glf11GlobalsBaseD1Ev-0x24c>
  55e5ec:	e1500004 	cmp	r0, r4
  55e5f0:	0a000109 	beq	55ea1c <_ZN11TrackingLog19TrackingLogCallbackEPc+0x4e4>
  55e5f4:	e59f1520 	ldr	r1, [pc, #1312]	; 55eb1c <_ZN11TrackingLog19TrackingLogCallbackEPc+0x5e4>
  55e5f8:	e1a00004 	mov	r0, r4
  55e5fc:	e08f1001 	add	r1, pc, r1
  55e600:	ebf84b3d 	bl	3712fc <_ZN3glf11GlobalsBaseD1Ev-0x24c>
  55e604:	e1500004 	cmp	r0, r4
  55e608:	0a00010b 	beq	55ea3c <_ZN11TrackingLog19TrackingLogCallbackEPc+0x504>
  55e60c:	e59f150c 	ldr	r1, [pc, #1292]	; 55eb20 <_ZN11TrackingLog19TrackingLogCallbackEPc+0x5e8>
  55e610:	e1a00004 	mov	r0, r4
  55e614:	e08f1001 	add	r1, pc, r1
  55e618:	ebf84b37 	bl	3712fc <_ZN3glf11GlobalsBaseD1Ev-0x24c>
  55e61c:	e1500004 	cmp	r0, r4
  55e620:	0a00010d 	beq	55ea5c <_ZN11TrackingLog19TrackingLogCallbackEPc+0x524>
  55e624:	e59f14f8 	ldr	r1, [pc, #1272]	; 55eb24 <_ZN11TrackingLog19TrackingLogCallbackEPc+0x5ec>
  55e628:	e1a00004 	mov	r0, r4
  55e62c:	e08f1001 	add	r1, pc, r1
  55e630:	ebf84b31 	bl	3712fc <_ZN3glf11GlobalsBaseD1Ev-0x24c>
  55e634:	e1500004 	cmp	r0, r4
  55e638:	0a00010f 	beq	55ea7c <_ZN11TrackingLog19TrackingLogCallbackEPc+0x544>
  55e63c:	e59f14e4 	ldr	r1, [pc, #1252]	; 55eb28 <_ZN11TrackingLog19TrackingLogCallbackEPc+0x5f0>
  55e640:	e1a00004 	mov	r0, r4
  55e644:	e08f1001 	add	r1, pc, r1
  55e648:	ebf84b2b 	bl	3712fc <_ZN3glf11GlobalsBaseD1Ev-0x24c>
  55e64c:	e1540000 	cmp	r4, r0
  55e650:	0a000111 	beq	55ea9c <_ZN11TrackingLog19TrackingLogCallbackEPc+0x564>
  55e654:	e59f14d0 	ldr	r1, [pc, #1232]	; 55eb2c <_ZN11TrackingLog19TrackingLogCallbackEPc+0x5f4>
  55e658:	e1a00004 	mov	r0, r4
  55e65c:	e08f1001 	add	r1, pc, r1
  55e660:	ebf84b25 	bl	3712fc <_ZN3glf11GlobalsBaseD1Ev-0x24c>
  55e664:	e1540000 	cmp	r4, r0
  55e668:	0a00000c 	beq	55e6a0 <_ZN11TrackingLog19TrackingLogCallbackEPc+0x168>
  55e66c:	e59f34bc 	ldr	r3, [pc, #1212]	; 55eb30 <_ZN11TrackingLog19TrackingLogCallbackEPc+0x5f8>
  55e670:	e59f84bc 	ldr	r8, [pc, #1212]	; 55eb34 <_ZN11TrackingLog19TrackingLogCallbackEPc+0x5fc>
  55e674:	e08f3003 	add	r3, pc, r3
  55e678:	e8930007 	ldm	r3, {r0, r1, r2}
  55e67c:	e59f34b4 	ldr	r3, [pc, #1204]	; 55eb38 <_ZN11TrackingLog19TrackingLogCallbackEPc+0x600>
  55e680:	e7963003 	ldr	r3, [r6, r3]
  55e684:	e8830007 	stm	r3, {r0, r1, r2}
  55e688:	e7963008 	ldr	r3, [r6, r8]
  55e68c:	e3a02000 	mov	r2, #0	; 0x0
  55e690:	e5933000 	ldr	r3, [r3]
  55e694:	e5c32015 	strb	r2, [r3, #21]
  55e698:	e28dd01c 	add	sp, sp, #28	; 0x1c
  55e69c:	e8bd8ff0 	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
  55e6a0:	e59f3490 	ldr	r3, [pc, #1168]	; 55eb38 <_ZN11TrackingLog19TrackingLogCallbackEPc+0x600>
  55e6a4:	e1a02004 	mov	r2, r4
  55e6a8:	e59f148c 	ldr	r1, [pc, #1164]	; 55eb3c <_ZN11TrackingLog19TrackingLogCallbackEPc+0x604>
  55e6ac:	e59f8480 	ldr	r8, [pc, #1152]	; 55eb34 <_ZN11TrackingLog19TrackingLogCallbackEPc+0x5fc>
  55e6b0:	e7960003 	ldr	r0, [r6, r3]
  55e6b4:	e08f1001 	add	r1, pc, r1
  55e6b8:	ebf84ad3 	bl	37120c <_ZN3glf11GlobalsBaseD1Ev-0x33c>
  55e6bc:	eafffff1 	b	55e688 <_ZN11TrackingLog19TrackingLogCallbackEPc+0x150>
  55e6c0:	e59f846c 	ldr	r8, [pc, #1132]	; 55eb34 <_ZN11TrackingLog19TrackingLogCallbackEPc+0x5fc>
  55e6c4:	e7963008 	ldr	r3, [r6, r8]
  55e6c8:	e5933000 	ldr	r3, [r3]
  55e6cc:	e58d3004 	str	r3, [sp, #4]
  55e6d0:	e5933010 	ldr	r3, [r3, #16]
  55e6d4:	e3530000 	cmp	r3, #0	; 0x0
  55e6d8:	da000057 	ble	55e83c <_ZN11TrackingLog19TrackingLogCallbackEPc+0x304>
  55e6dc:	e59d1004 	ldr	r1, [sp, #4]
  55e6e0:	e3a05034 	mov	r5, #52	; 0x34
  55e6e4:	e59d2004 	ldr	r2, [sp, #4]
  55e6e8:	e5911004 	ldr	r1, [r1, #4]
  55e6ec:	e0251395 	mla	r5, r5, r3, r1
  55e6f0:	e58d100c 	str	r1, [sp, #12]
  55e6f4:	e5924008 	ldr	r4, [r2, #8]
  55e6f8:	e1550004 	cmp	r5, r4
  55e6fc:	03a07000 	moveq	r7, #0	; 0x0
  55e700:	0a000039 	beq	55e7ec <_ZN11TrackingLog19TrackingLogCallbackEPc+0x2b4>
  55e704:	e0657004 	rsb	r7, r5, r4
  55e708:	e3043ec5 	movw	r3, #20165	; 0x4ec5
  55e70c:	e34c34ec 	movt	r3, #50412	; 0xc4ec
  55e710:	e58d5010 	str	r5, [sp, #16]
  55e714:	e1a07147 	asr	r7, r7, #2
  55e718:	e0070793 	mul	r7, r3, r7
  55e71c:	e3570000 	cmp	r7, #0	; 0x0
  55e720:	da000031 	ble	55e7ec <_ZN11TrackingLog19TrackingLogCallbackEPc+0x2b4>
  55e724:	e59f3414 	ldr	r3, [pc, #1044]	; 55eb40 <_ZN11TrackingLog19TrackingLogCallbackEPc+0x608>
  55e728:	e59d400c 	ldr	r4, [sp, #12]
  55e72c:	e58d8014 	str	r8, [sp, #20]
  55e730:	e58d3008 	str	r3, [sp, #8]
  55e734:	e5953000 	ldr	r3, [r5]
  55e738:	e285e00c 	add	lr, r5, #12	; 0xc
  55e73c:	e284c00c 	add	ip, r4, #12	; 0xc
  55e740:	e5843000 	str	r3, [r4]
  55e744:	e5953004 	ldr	r3, [r5, #4]
  55e748:	e5843004 	str	r3, [r4, #4]
  55e74c:	e5953008 	ldr	r3, [r5, #8]
  55e750:	e5843008 	str	r3, [r4, #8]
  55e754:	e8be000f 	ldm	lr!, {r0, r1, r2, r3}
  55e758:	e8ac000f 	stmia	ip!, {r0, r1, r2, r3}
  55e75c:	e89e0007 	ldm	lr, {r0, r1, r2}
  55e760:	e88c0007 	stm	ip, {r0, r1, r2}
  55e764:	e5953028 	ldr	r3, [r5, #40]
  55e768:	e5949030 	ldr	r9, [r4, #48]
  55e76c:	e5843028 	str	r3, [r4, #40]
  55e770:	e595302c 	ldr	r3, [r5, #44]
  55e774:	e584302c 	str	r3, [r4, #44]
  55e778:	e5958030 	ldr	r8, [r5, #48]
  55e77c:	e1590008 	cmp	r9, r8
  55e780:	0a00000c 	beq	55e7b8 <_ZN11TrackingLog19TrackingLogCallbackEPc+0x280>
  55e784:	e248b00c 	sub	fp, r8, #12	; 0xc
  55e788:	e59b3008 	ldr	r3, [fp, #8]
  55e78c:	e3530000 	cmp	r3, #0	; 0x0
  55e790:	ba000037 	blt	55e874 <_ZN11TrackingLog19TrackingLogCallbackEPc+0x33c>
  55e794:	e59d1008 	ldr	r1, [sp, #8]
  55e798:	e7968001 	ldr	r8, [r6, r1]
  55e79c:	e15b0008 	cmp	fp, r8
  55e7a0:	1a000068 	bne	55e948 <_ZN11TrackingLog19TrackingLogCallbackEPc+0x410>
  55e7a4:	e28ba00c 	add	sl, fp, #12	; 0xc
  55e7a8:	e249900c 	sub	r9, r9, #12	; 0xc
  55e7ac:	e1580009 	cmp	r8, r9
  55e7b0:	1a00005b 	bne	55e924 <_ZN11TrackingLog19TrackingLogCallbackEPc+0x3ec>
  55e7b4:	e584a030 	str	sl, [r4, #48]
  55e7b8:	e2577001 	subs	r7, r7, #1	; 0x1
  55e7bc:	12855034 	addne	r5, r5, #52	; 0x34
  55e7c0:	12844034 	addne	r4, r4, #52	; 0x34
  55e7c4:	1affffda 	bne	55e734 <_ZN11TrackingLog19TrackingLogCallbackEPc+0x1fc>
  55e7c8:	e59d3004 	ldr	r3, [sp, #4]
  55e7cc:	e59d1010 	ldr	r1, [sp, #16]
  55e7d0:	e59d8014 	ldr	r8, [sp, #20]
  55e7d4:	e5934008 	ldr	r4, [r3, #8]
  55e7d8:	e3043ec5 	movw	r3, #20165	; 0x4ec5
  55e7dc:	e34c34ec 	movt	r3, #50412	; 0xc4ec
  55e7e0:	e0617004 	rsb	r7, r1, r4
  55e7e4:	e1a07147 	asr	r7, r7, #2
  55e7e8:	e0070793 	mul	r7, r3, r7
  55e7ec:	e59d200c 	ldr	r2, [sp, #12]
  55e7f0:	e3a03034 	mov	r3, #52	; 0x34
  55e7f4:	e0272793 	mla	r7, r3, r7, r2
  55e7f8:	e1570004 	cmp	r7, r4
  55e7fc:	0a000009 	beq	55e828 <_ZN11TrackingLog19TrackingLogCallbackEPc+0x2f0>
  55e800:	e59f3338 	ldr	r3, [pc, #824]	; 55eb40 <_ZN11TrackingLog19TrackingLogCallbackEPc+0x608>
  55e804:	e1a05007 	mov	r5, r7
  55e808:	e7969003 	ldr	r9, [r6, r3]
  55e80c:	e595a030 	ldr	sl, [r5, #48]
  55e810:	e24aa00c 	sub	sl, sl, #12	; 0xc
  55e814:	e15a0009 	cmp	sl, r9
  55e818:	1a0000ab 	bne	55eacc <_ZN11TrackingLog19TrackingLogCallbackEPc+0x594>
  55e81c:	e2855034 	add	r5, r5, #52	; 0x34
  55e820:	e1550004 	cmp	r5, r4
  55e824:	1afffff8 	bne	55e80c <_ZN11TrackingLog19TrackingLogCallbackEPc+0x2d4>
  55e828:	e59d1004 	ldr	r1, [sp, #4]
  55e82c:	e7963008 	ldr	r3, [r6, r8]
  55e830:	e5817008 	str	r7, [r1, #8]
  55e834:	e5933000 	ldr	r3, [r3]
  55e838:	e58d3004 	str	r3, [sp, #4]
  55e83c:	e7963008 	ldr	r3, [r6, r8]
  55e840:	e3a02000 	mov	r2, #0	; 0x0
  55e844:	e59d1004 	ldr	r1, [sp, #4]
  55e848:	e5812010 	str	r2, [r1, #16]
  55e84c:	e5930000 	ldr	r0, [r3]
  55e850:	ebfffe22 	bl	55e0e0 <_ZN11TrackingLog7SaveLogEv>
  55e854:	e59f22e8 	ldr	r2, [pc, #744]	; 55eb44 <_ZN11TrackingLog19TrackingLogCallbackEPc+0x60c>
  55e858:	e59f32d8 	ldr	r3, [pc, #728]	; 55eb38 <_ZN11TrackingLog19TrackingLogCallbackEPc+0x600>
  55e85c:	e08f2002 	add	r2, pc, r2
  55e860:	e7963003 	ldr	r3, [r6, r3]
  55e864:	e8920003 	ldm	r2, {r0, r1}
  55e868:	e5c31004 	strb	r1, [r3, #4]
  55e86c:	e5830000 	str	r0, [r3]
  55e870:	eaffff84 	b	55e688 <_ZN11TrackingLog19TrackingLogCallbackEPc+0x150>
  55e874:	e518a00c 	ldr	sl, [r8, #-12]
  55e878:	e59b3004 	ldr	r3, [fp, #4]
  55e87c:	e37a0113 	cmn	sl, #-1073741820	; 0xc0000004
  55e880:	8a00009a 	bhi	55eaf0 <_ZN11TrackingLog19TrackingLogCallbackEPc+0x5b8>
  55e884:	e15a0003 	cmp	sl, r3
  55e888:	9a000002 	bls	55e898 <_ZN11TrackingLog19TrackingLogCallbackEPc+0x360>
  55e88c:	e1a02083 	lsl	r2, r3, #1
  55e890:	e15a0002 	cmp	sl, r2
  55e894:	31a0a002 	movcc	sl, r2
  55e898:	e28a201d 	add	r2, sl, #29	; 0x1d
  55e89c:	e28a000d 	add	r0, sl, #13	; 0xd
  55e8a0:	e3520a01 	cmp	r2, #4096	; 0x1000
  55e8a4:	93a01000 	movls	r1, #0	; 0x0
  55e8a8:	83a01001 	movhi	r1, #1	; 0x1
  55e8ac:	e153000a 	cmp	r3, sl
  55e8b0:	23a01000 	movcs	r1, #0	; 0x0
  55e8b4:	e3510000 	cmp	r1, #0	; 0x0
  55e8b8:	0a000007 	beq	55e8dc <_ZN11TrackingLog19TrackingLogCallbackEPc+0x3a4>
  55e8bc:	e1a02a02 	lsl	r2, r2, #20
  55e8c0:	e28aaa01 	add	sl, sl, #4096	; 0x1000
  55e8c4:	e1a02a22 	lsr	r2, r2, #20
  55e8c8:	e062200a 	rsb	r2, r2, sl
  55e8cc:	e3e0a10f 	mvn	sl, #-1073741821	; 0xc0000003
  55e8d0:	e152000a 	cmp	r2, sl
  55e8d4:	31a0a002 	movcc	sl, r2
  55e8d8:	e28a000d 	add	r0, sl, #13	; 0xd
  55e8dc:	ebf8b6a1 	bl	38c368 <_Z11CustomAllocj>
  55e8e0:	e3a02000 	mov	r2, #0	; 0x0
  55e8e4:	e580a004 	str	sl, [r0, #4]
  55e8e8:	e1a09000 	mov	r9, r0
  55e8ec:	e5802008 	str	r2, [r0, #8]
  55e8f0:	e518200c 	ldr	r2, [r8, #-12]
  55e8f4:	e3520000 	cmp	r2, #0	; 0x0
  55e8f8:	0280a00c 	addeq	sl, r0, #12	; 0xc
  55e8fc:	03a03000 	moveq	r3, #0	; 0x0
  55e900:	1a000015 	bne	55e95c <_ZN11TrackingLog19TrackingLogCallbackEPc+0x424>
  55e904:	e5893000 	str	r3, [r9]
  55e908:	e3a01000 	mov	r1, #0	; 0x0
  55e90c:	e5891008 	str	r1, [r9, #8]
  55e910:	e7ca1003 	strb	r1, [sl, r3]
  55e914:	e59d2008 	ldr	r2, [sp, #8]
  55e918:	e5949030 	ldr	r9, [r4, #48]
  55e91c:	e7968002 	ldr	r8, [r6, r2]
  55e920:	eaffffa0 	b	55e7a8 <_ZN11TrackingLog19TrackingLogCallbackEPc+0x270>
  55e924:	e2890008 	add	r0, r9, #8	; 0x8
  55e928:	e3e01000 	mvn	r1, #0	; 0x0
  55e92c:	eb1c956b 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  55e930:	e3500000 	cmp	r0, #0	; 0x0
  55e934:	caffff9e 	bgt	55e7b4 <_ZN11TrackingLog19TrackingLogCallbackEPc+0x27c>
  55e938:	e1a00009 	mov	r0, r9
  55e93c:	e3a01000 	mov	r1, #0	; 0x0
  55e940:	ebf8b68e 	bl	38c380 <_Z10CustomFreePvi>
  55e944:	eaffff9a 	b	55e7b4 <_ZN11TrackingLog19TrackingLogCallbackEPc+0x27c>
  55e948:	e28b0008 	add	r0, fp, #8	; 0x8
  55e94c:	e3a01001 	mov	r1, #1	; 0x1
  55e950:	eb1c95ab 	bl	c84004 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bec8>
  55e954:	e5949030 	ldr	r9, [r4, #48]
  55e958:	eaffff91 	b	55e7a4 <_ZN11TrackingLog19TrackingLogCallbackEPc+0x26c>
  55e95c:	e3520001 	cmp	r2, #1	; 0x1
  55e960:	e280a00c 	add	sl, r0, #12	; 0xc
  55e964:	e28b100c 	add	r1, fp, #12	; 0xc
  55e968:	0a000053 	beq	55eabc <_ZN11TrackingLog19TrackingLogCallbackEPc+0x584>
  55e96c:	e1a0000a 	mov	r0, sl
  55e970:	ebf8498f 	bl	370fb4 <_ZN3glf11GlobalsBaseD1Ev-0x594>
  55e974:	e518300c 	ldr	r3, [r8, #-12]
  55e978:	eaffffe1 	b	55e904 <_ZN11TrackingLog19TrackingLogCallbackEPc+0x3cc>
  55e97c:	e59f31b4 	ldr	r3, [pc, #436]	; 55eb38 <_ZN11TrackingLog19TrackingLogCallbackEPc+0x600>
  55e980:	e1a02000 	mov	r2, r0
  55e984:	e59f11bc 	ldr	r1, [pc, #444]	; 55eb48 <_ZN11TrackingLog19TrackingLogCallbackEPc+0x610>
  55e988:	e59f81a4 	ldr	r8, [pc, #420]	; 55eb34 <_ZN11TrackingLog19TrackingLogCallbackEPc+0x5fc>
  55e98c:	e7960003 	ldr	r0, [r6, r3]
  55e990:	e08f1001 	add	r1, pc, r1
  55e994:	ebf84a1c 	bl	37120c <_ZN3glf11GlobalsBaseD1Ev-0x33c>
  55e998:	eaffff3a 	b	55e688 <_ZN11TrackingLog19TrackingLogCallbackEPc+0x150>
  55e99c:	e59f3194 	ldr	r3, [pc, #404]	; 55eb38 <_ZN11TrackingLog19TrackingLogCallbackEPc+0x600>
  55e9a0:	e1a02000 	mov	r2, r0
  55e9a4:	e59f11a0 	ldr	r1, [pc, #416]	; 55eb4c <_ZN11TrackingLog19TrackingLogCallbackEPc+0x614>
  55e9a8:	e59f8184 	ldr	r8, [pc, #388]	; 55eb34 <_ZN11TrackingLog19TrackingLogCallbackEPc+0x5fc>
  55e9ac:	e7960003 	ldr	r0, [r6, r3]
  55e9b0:	e08f1001 	add	r1, pc, r1
  55e9b4:	ebf84a14 	bl	37120c <_ZN3glf11GlobalsBaseD1Ev-0x33c>
  55e9b8:	eaffff32 	b	55e688 <_ZN11TrackingLog19TrackingLogCallbackEPc+0x150>
  55e9bc:	e59f3174 	ldr	r3, [pc, #372]	; 55eb38 <_ZN11TrackingLog19TrackingLogCallbackEPc+0x600>
  55e9c0:	e1a02000 	mov	r2, r0
  55e9c4:	e59f1184 	ldr	r1, [pc, #388]	; 55eb50 <_ZN11TrackingLog19TrackingLogCallbackEPc+0x618>
  55e9c8:	e59f8164 	ldr	r8, [pc, #356]	; 55eb34 <_ZN11TrackingLog19TrackingLogCallbackEPc+0x5fc>
  55e9cc:	e7960003 	ldr	r0, [r6, r3]
  55e9d0:	e08f1001 	add	r1, pc, r1
  55e9d4:	ebf84a0c 	bl	37120c <_ZN3glf11GlobalsBaseD1Ev-0x33c>
  55e9d8:	eaffff2a 	b	55e688 <_ZN11TrackingLog19TrackingLogCallbackEPc+0x150>
  55e9dc:	e59f3154 	ldr	r3, [pc, #340]	; 55eb38 <_ZN11TrackingLog19TrackingLogCallbackEPc+0x600>
  55e9e0:	e1a02000 	mov	r2, r0
  55e9e4:	e59f1168 	ldr	r1, [pc, #360]	; 55eb54 <_ZN11TrackingLog19TrackingLogCallbackEPc+0x61c>
  55e9e8:	e59f8144 	ldr	r8, [pc, #324]	; 55eb34 <_ZN11TrackingLog19TrackingLogCallbackEPc+0x5fc>
  55e9ec:	e7960003 	ldr	r0, [r6, r3]
  55e9f0:	e08f1001 	add	r1, pc, r1
  55e9f4:	ebf84a04 	bl	37120c <_ZN3glf11GlobalsBaseD1Ev-0x33c>
  55e9f8:	eaffff22 	b	55e688 <_ZN11TrackingLog19TrackingLogCallbackEPc+0x150>
  55e9fc:	e59f3134 	ldr	r3, [pc, #308]	; 55eb38 <_ZN11TrackingLog19TrackingLogCallbackEPc+0x600>
  55ea00:	e1a02000 	mov	r2, r0
  55ea04:	e59f114c 	ldr	r1, [pc, #332]	; 55eb58 <_ZN11TrackingLog19TrackingLogCallbackEPc+0x620>
  55ea08:	e59f8124 	ldr	r8, [pc, #292]	; 55eb34 <_ZN11TrackingLog19TrackingLogCallbackEPc+0x5fc>
  55ea0c:	e7960003 	ldr	r0, [r6, r3]
  55ea10:	e08f1001 	add	r1, pc, r1
  55ea14:	ebf849fc 	bl	37120c <_ZN3glf11GlobalsBaseD1Ev-0x33c>
  55ea18:	eaffff1a 	b	55e688 <_ZN11TrackingLog19TrackingLogCallbackEPc+0x150>
  55ea1c:	e59f3114 	ldr	r3, [pc, #276]	; 55eb38 <_ZN11TrackingLog19TrackingLogCallbackEPc+0x600>
  55ea20:	e1a02000 	mov	r2, r0
  55ea24:	e59f1130 	ldr	r1, [pc, #304]	; 55eb5c <_ZN11TrackingLog19TrackingLogCallbackEPc+0x624>
  55ea28:	e59f8104 	ldr	r8, [pc, #260]	; 55eb34 <_ZN11TrackingLog19TrackingLogCallbackEPc+0x5fc>
  55ea2c:	e7960003 	ldr	r0, [r6, r3]
  55ea30:	e08f1001 	add	r1, pc, r1
  55ea34:	ebf849f4 	bl	37120c <_ZN3glf11GlobalsBaseD1Ev-0x33c>
  55ea38:	eaffff12 	b	55e688 <_ZN11TrackingLog19TrackingLogCallbackEPc+0x150>
  55ea3c:	e59f30f4 	ldr	r3, [pc, #244]	; 55eb38 <_ZN11TrackingLog19TrackingLogCallbackEPc+0x600>
  55ea40:	e1a02000 	mov	r2, r0
  55ea44:	e59f1114 	ldr	r1, [pc, #276]	; 55eb60 <_ZN11TrackingLog19TrackingLogCallbackEPc+0x628>
  55ea48:	e59f80e4 	ldr	r8, [pc, #228]	; 55eb34 <_ZN11TrackingLog19TrackingLogCallbackEPc+0x5fc>
  55ea4c:	e7960003 	ldr	r0, [r6, r3]
  55ea50:	e08f1001 	add	r1, pc, r1
  55ea54:	ebf849ec 	bl	37120c <_ZN3glf11GlobalsBaseD1Ev-0x33c>
  55ea58:	eaffff0a 	b	55e688 <_ZN11TrackingLog19TrackingLogCallbackEPc+0x150>
  55ea5c:	e59f30d4 	ldr	r3, [pc, #212]	; 55eb38 <_ZN11TrackingLog19TrackingLogCallbackEPc+0x600>
  55ea60:	e1a02000 	mov	r2, r0
  55ea64:	e59f10f8 	ldr	r1, [pc, #248]	; 55eb64 <_ZN11TrackingLog19TrackingLogCallbackEPc+0x62c>
  55ea68:	e59f80c4 	ldr	r8, [pc, #196]	; 55eb34 <_ZN11TrackingLog19TrackingLogCallbackEPc+0x5fc>
  55ea6c:	e7960003 	ldr	r0, [r6, r3]
  55ea70:	e08f1001 	add	r1, pc, r1
  55ea74:	ebf849e4 	bl	37120c <_ZN3glf11GlobalsBaseD1Ev-0x33c>
  55ea78:	eaffff02 	b	55e688 <_ZN11TrackingLog19TrackingLogCallbackEPc+0x150>
  55ea7c:	e59f30b4 	ldr	r3, [pc, #180]	; 55eb38 <_ZN11TrackingLog19TrackingLogCallbackEPc+0x600>
  55ea80:	e1a02000 	mov	r2, r0
  55ea84:	e59f10dc 	ldr	r1, [pc, #220]	; 55eb68 <_ZN11TrackingLog19TrackingLogCallbackEPc+0x630>
  55ea88:	e59f80a4 	ldr	r8, [pc, #164]	; 55eb34 <_ZN11TrackingLog19TrackingLogCallbackEPc+0x5fc>
  55ea8c:	e7960003 	ldr	r0, [r6, r3]
  55ea90:	e08f1001 	add	r1, pc, r1
  55ea94:	ebf849dc 	bl	37120c <_ZN3glf11GlobalsBaseD1Ev-0x33c>
  55ea98:	eafffefa 	b	55e688 <_ZN11TrackingLog19TrackingLogCallbackEPc+0x150>
  55ea9c:	e59f3094 	ldr	r3, [pc, #148]	; 55eb38 <_ZN11TrackingLog19TrackingLogCallbackEPc+0x600>
  55eaa0:	e1a02004 	mov	r2, r4
  55eaa4:	e59f10c0 	ldr	r1, [pc, #192]	; 55eb6c <_ZN11TrackingLog19TrackingLogCallbackEPc+0x634>
  55eaa8:	e59f8084 	ldr	r8, [pc, #132]	; 55eb34 <_ZN11TrackingLog19TrackingLogCallbackEPc+0x5fc>
  55eaac:	e7960003 	ldr	r0, [r6, r3]
  55eab0:	e08f1001 	add	r1, pc, r1
  55eab4:	ebf849d4 	bl	37120c <_ZN3glf11GlobalsBaseD1Ev-0x33c>
  55eab8:	eafffef2 	b	55e688 <_ZN11TrackingLog19TrackingLogCallbackEPc+0x150>
  55eabc:	e5db300c 	ldrb	r3, [fp, #12]
  55eac0:	e5c0300c 	strb	r3, [r0, #12]
  55eac4:	e518300c 	ldr	r3, [r8, #-12]
  55eac8:	eaffff8d 	b	55e904 <_ZN11TrackingLog19TrackingLogCallbackEPc+0x3cc>
  55eacc:	e28a0008 	add	r0, sl, #8	; 0x8
  55ead0:	e3e01000 	mvn	r1, #0	; 0x0
  55ead4:	eb1c9501 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  55ead8:	e3500000 	cmp	r0, #0	; 0x0
  55eadc:	caffff4e 	bgt	55e81c <_ZN11TrackingLog19TrackingLogCallbackEPc+0x2e4>
  55eae0:	e1a0000a 	mov	r0, sl
  55eae4:	e3a01000 	mov	r1, #0	; 0x0
  55eae8:	ebf8b624 	bl	38c380 <_Z10CustomFreePvi>
  55eaec:	eaffff4a 	b	55e81c <_ZN11TrackingLog19TrackingLogCallbackEPc+0x2e4>
  55eaf0:	e59f0078 	ldr	r0, [pc, #120]	; 55eb70 <_ZN11TrackingLog19TrackingLogCallbackEPc+0x638>
  55eaf4:	e08f0000 	add	r0, pc, r0
  55eaf8:	eb1b6a8c 	bl	c39530 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x13f4>
  55eafc:	007da218 	.word	0x007da218
  55eb00:	00926f4c 	.word	0x00926f4c
  55eb04:	007edfac 	.word	0x007edfac
  55eb08:	007edfa4 	.word	0x007edfa4
  55eb0c:	0073168c 	.word	0x0073168c
  55eb10:	007edf78 	.word	0x007edf78
  55eb14:	007edf64 	.word	0x007edf64
  55eb18:	007edf50 	.word	0x007edf50
  55eb1c:	007edf3c 	.word	0x007edf3c
  55eb20:	007edf28 	.word	0x007edf28
  55eb24:	007ec704 	.word	0x007ec704
  55eb28:	007edefc 	.word	0x007edefc
  55eb2c:	007edee8 	.word	0x007edee8
  55eb30:	007eded4 	.word	0x007eded4
  55eb34:	000031fc 	.word	0x000031fc
  55eb38:	00003068 	.word	0x00003068
  55eb3c:	007ede68 	.word	0x007ede68
  55eb40:	000041b8 	.word	0x000041b8
  55eb44:	0085437c 	.word	0x0085437c
  55eb48:	007edb8c 	.word	0x007edb8c
  55eb4c:	007edb6c 	.word	0x007edb6c
  55eb50:	007edb4c 	.word	0x007edb4c
  55eb54:	007edb2c 	.word	0x007edb2c
  55eb58:	007edb0c 	.word	0x007edb0c
  55eb5c:	007edaec 	.word	0x007edaec
  55eb60:	007edacc 	.word	0x007edacc
  55eb64:	007edaac 	.word	0x007edaac
  55eb68:	007eda8c 	.word	0x007eda8c
  55eb6c:	007eda6c 	.word	0x007eda6c
  55eb70:	007cf7e8 	.word	0x007cf7e8
