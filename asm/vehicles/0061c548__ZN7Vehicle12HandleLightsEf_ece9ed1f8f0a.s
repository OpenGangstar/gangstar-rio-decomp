/* _ZN7Vehicle12HandleLightsEf
 * Vehicle::HandleLights(float)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 5032
 * Address: 0x0061c548  Size: 0x4c8
 * Instruction mode: ARM
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Vehicle; source candidate from embedded path
 * Source file candidate: Vehicle.cpp
 * Section: .text
 * Alias symbol indices: 5032
 * Status: analysis listing
 */

0061c548 <_ZN7Vehicle12HandleLightsEf>:
  61c548:	e92d4ff0 	push	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
  61c54c:	e59f5490 	ldr	r5, [pc, #1168]	; 61c9e4 <_ZN7Vehicle12HandleLightsEf+0x49c>
  61c550:	e59f7490 	ldr	r7, [pc, #1168]	; 61c9e8 <_ZN7Vehicle12HandleLightsEf+0x4a0>
  61c554:	e24dd014 	sub	sp, sp, #20	; 0x14
  61c558:	e08f5005 	add	r5, pc, r5
  61c55c:	e1a04000 	mov	r4, r0
  61c560:	e1a0b001 	mov	fp, r1
  61c564:	e2808f7d 	add	r8, r0, #500	; 0x1f4
  61c568:	e7953007 	ldr	r3, [r5, r7]
  61c56c:	e2809f95 	add	r9, r0, #596	; 0x254
  61c570:	e280af89 	add	sl, r0, #548	; 0x224
  61c574:	e5932000 	ldr	r2, [r3]
  61c578:	e3120001 	tst	r2, #1	; 0x1
  61c57c:	0a0000c0 	beq	61c884 <_ZN7Vehicle12HandleLightsEf+0x33c>
  61c580:	e59f6464 	ldr	r6, [pc, #1124]	; 61c9ec <_ZN7Vehicle12HandleLightsEf+0x4a4>
  61c584:	e7953006 	ldr	r3, [r5, r6]
  61c588:	e1a00003 	mov	r0, r3
  61c58c:	e58d300c 	str	r3, [sp, #12]
  61c590:	ebfed7f7 	bl	5d2574 <_ZNK7DayTime7getHourEv>
  61c594:	e3500011 	cmp	r0, #17	; 0x11
  61c598:	da0000d5 	ble	61c8f4 <_ZN7Vehicle12HandleLightsEf+0x3ac>
  61c59c:	e3a02001 	mov	r2, #1	; 0x1
  61c5a0:	e59437d0 	ldr	r3, [r4, #2000]
  61c5a4:	e3530000 	cmp	r3, #0	; 0x0
  61c5a8:	d3a03000 	movle	r3, #0	; 0x0
  61c5ac:	da000003 	ble	61c5c0 <_ZN7Vehicle12HandleLightsEf+0x78>
  61c5b0:	e59437dc 	ldr	r3, [r4, #2012]
  61c5b4:	e5933000 	ldr	r3, [r3]
  61c5b8:	e2533000 	subs	r3, r3, #0	; 0x0
  61c5bc:	13a03001 	movne	r3, #1	; 0x1
  61c5c0:	e59405cc 	ldr	r0, [r4, #1484]
  61c5c4:	e3500000 	cmp	r0, #0	; 0x0
  61c5c8:	0a000001 	beq	61c5d4 <_ZN7Vehicle12HandleLightsEf+0x8c>
  61c5cc:	e3520000 	cmp	r2, #0	; 0x0
  61c5d0:	1a000045 	bne	61c6ec <_ZN7Vehicle12HandleLightsEf+0x1a4>
  61c5d4:	e3a01000 	mov	r1, #0	; 0x0
  61c5d8:	e1a0000a 	mov	r0, sl
  61c5dc:	e1a02001 	mov	r2, r1
  61c5e0:	ebfff545 	bl	619afc <_ZN7Vehicle13LightNodeInfo10SetVisibleEbb>
  61c5e4:	e5943518 	ldr	r3, [r4, #1304]
  61c5e8:	e3130002 	tst	r3, #2	; 0x2
  61c5ec:	1a00004c 	bne	61c724 <_ZN7Vehicle12HandleLightsEf+0x1dc>
  61c5f0:	e1a00008 	mov	r0, r8
  61c5f4:	ebfff523 	bl	619a88 <_ZN7Vehicle13LightNodeInfo10HasDummiesEv>
  61c5f8:	e3500000 	cmp	r0, #0	; 0x0
  61c5fc:	1a00006b 	bne	61c7b0 <_ZN7Vehicle12HandleLightsEf+0x268>
  61c600:	e59431a4 	ldr	r3, [r4, #420]
  61c604:	e3530000 	cmp	r3, #0	; 0x0
  61c608:	0a000035 	beq	61c6e4 <_ZN7Vehicle12HandleLightsEf+0x19c>
  61c60c:	e5942518 	ldr	r2, [r4, #1304]
  61c610:	e3120302 	tst	r2, #134217728	; 0x8000000
  61c614:	0a000070 	beq	61c7dc <_ZN7Vehicle12HandleLightsEf+0x294>
  61c618:	e59320f8 	ldr	r2, [r3, #248]
  61c61c:	e2022018 	and	r2, r2, #24	; 0x18
  61c620:	e3520018 	cmp	r2, #24	; 0x18
  61c624:	0a00002e 	beq	61c6e4 <_ZN7Vehicle12HandleLightsEf+0x19c>
  61c628:	e1a00003 	mov	r0, r3
  61c62c:	e3a01001 	mov	r1, #1	; 0x1
  61c630:	e5933000 	ldr	r3, [r3]
  61c634:	e1a0e00f 	mov	lr, pc
  61c638:	e593f054 	ldr	pc, [r3, #84]
  61c63c:	e59401a4 	ldr	r0, [r4, #420]
  61c640:	eb01f011 	bl	69868c <_ZNK6glitch5scene10ISceneNode12getAnimatorsEv>
  61c644:	e5903000 	ldr	r3, [r0]
  61c648:	e1530000 	cmp	r3, r0
  61c64c:	0a00001e 	beq	61c6cc <_ZN7Vehicle12HandleLightsEf+0x184>
  61c650:	e5933000 	ldr	r3, [r3]
  61c654:	e1500003 	cmp	r0, r3
  61c658:	1afffffc 	bne	61c650 <_ZN7Vehicle12HandleLightsEf+0x108>
  61c65c:	e59401a4 	ldr	r0, [r4, #420]
  61c660:	eb01f009 	bl	69868c <_ZNK6glitch5scene10ISceneNode12getAnimatorsEv>
  61c664:	e5905000 	ldr	r5, [r0]
  61c668:	e5953008 	ldr	r3, [r5, #8]
  61c66c:	e3530000 	cmp	r3, #0	; 0x0
  61c670:	0a0000ce 	beq	61c9b0 <_ZN7Vehicle12HandleLightsEf+0x468>
  61c674:	e1a00003 	mov	r0, r3
  61c678:	e5933000 	ldr	r3, [r3]
  61c67c:	e1a0e00f 	mov	lr, pc
  61c680:	e593f044 	ldr	pc, [r3, #68]
  61c684:	e5905000 	ldr	r5, [r0]
  61c688:	e3550000 	cmp	r5, #0	; 0x0
  61c68c:	0a00000e 	beq	61c6cc <_ZN7Vehicle12HandleLightsEf+0x184>
  61c690:	e1a00005 	mov	r0, r5
  61c694:	e3a01001 	mov	r1, #1	; 0x1
  61c698:	e5953000 	ldr	r3, [r5]
  61c69c:	e1a0e00f 	mov	lr, pc
  61c6a0:	e593f044 	ldr	pc, [r3, #68]
  61c6a4:	e1a00005 	mov	r0, r5
  61c6a8:	e5951010 	ldr	r1, [r5, #16]
  61c6ac:	e5953000 	ldr	r3, [r5]
  61c6b0:	e1a0e00f 	mov	lr, pc
  61c6b4:	e593f010 	ldr	pc, [r3, #16]
  61c6b8:	e1a00005 	mov	r0, r5
  61c6bc:	e5953000 	ldr	r3, [r5]
  61c6c0:	e3a015fe 	mov	r1, #1065353216	; 0x3f800000
  61c6c4:	e1a0e00f 	mov	lr, pc
  61c6c8:	e593f04c 	ldr	pc, [r3, #76]
  61c6cc:	e59431a4 	ldr	r3, [r4, #420]
  61c6d0:	e3530000 	cmp	r3, #0	; 0x0
  61c6d4:	0a000002 	beq	61c6e4 <_ZN7Vehicle12HandleLightsEf+0x19c>
  61c6d8:	e5942518 	ldr	r2, [r4, #1304]
  61c6dc:	e3120302 	tst	r2, #134217728	; 0x8000000
  61c6e0:	0a00003d 	beq	61c7dc <_ZN7Vehicle12HandleLightsEf+0x294>
  61c6e4:	e28dd014 	add	sp, sp, #20	; 0x14
  61c6e8:	e8bd8ff0 	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
  61c6ec:	e3530000 	cmp	r3, #0	; 0x0
  61c6f0:	0affffb7 	beq	61c5d4 <_ZN7Vehicle12HandleLightsEf+0x8c>
  61c6f4:	ebf942ed 	bl	46d2b0 <_ZN16CCarMorphingMesh14getFrontWeightEv>
  61c6f8:	ee07ba10 	fmsr	s14, fp
  61c6fc:	eddf7ab7 	flds	s15, [pc, #732]
  61c700:	ee677a27 	fmuls	s15, s14, s15
  61c704:	eefd7ae7 	ftosizs	s15, s15
  61c708:	ee171a90 	fmrs	r1, s15
  61c70c:	e1a02000 	mov	r2, r0
  61c710:	e1a0000a 	mov	r0, sl
  61c714:	ebffff27 	bl	61c3b8 <_ZN7Vehicle13LightNodeInfo13UpdateVisibleEif>
  61c718:	e5943518 	ldr	r3, [r4, #1304]
  61c71c:	e3130002 	tst	r3, #2	; 0x2
  61c720:	0affffb2 	beq	61c5f0 <_ZN7Vehicle12HandleLightsEf+0xa8>
  61c724:	e1a00008 	mov	r0, r8
  61c728:	ebfff4d6 	bl	619a88 <_ZN7Vehicle13LightNodeInfo10HasDummiesEv>
  61c72c:	e3500000 	cmp	r0, #0	; 0x0
  61c730:	0a000016 	beq	61c790 <_ZN7Vehicle12HandleLightsEf+0x248>
  61c734:	e59405cc 	ldr	r0, [r4, #1484]
  61c738:	e3500000 	cmp	r0, #0	; 0x0
  61c73c:	0a000006 	beq	61c75c <_ZN7Vehicle12HandleLightsEf+0x214>
  61c740:	ebf942dd 	bl	46d2bc <_ZN16CCarMorphingMesh13getBackWeightEv>
  61c744:	ee070a90 	fmsr	s15, r0
  61c748:	eeb76ae7 	fcvtds	d6, s15
  61c74c:	ed9f7ba1 	vldr	d7, [pc, #644]	; 61c9d8 <_ZN7Vehicle12HandleLightsEf+0x490>
  61c750:	eeb46bc7 	fcmped	d6, d7
  61c754:	eef1fa10 	fmstat
  61c758:	5a00000c 	bpl	61c790 <_ZN7Vehicle12HandleLightsEf+0x248>
  61c75c:	e59412c4 	ldr	r1, [r4, #708]
  61c760:	e3510003 	cmp	r1, #3	; 0x3
  61c764:	0a00007b 	beq	61c958 <_ZN7Vehicle12HandleLightsEf+0x410>
  61c768:	e3510001 	cmp	r1, #1	; 0x1
  61c76c:	1a000007 	bne	61c790 <_ZN7Vehicle12HandleLightsEf+0x248>
  61c770:	e1a00008 	mov	r0, r8
  61c774:	ebfff4cb 	bl	619aa8 <_ZN7Vehicle13LightNodeInfo10SetVisibleEb>
  61c778:	e1a00009 	mov	r0, r9
  61c77c:	e3a01000 	mov	r1, #0	; 0x0
  61c780:	ebfff4c8 	bl	619aa8 <_ZN7Vehicle13LightNodeInfo10SetVisibleEb>
  61c784:	e1a00008 	mov	r0, r8
  61c788:	e3a01000 	mov	r1, #0	; 0x0
  61c78c:	ebfff504 	bl	619ba4 <_ZN7Vehicle13LightNodeInfo9StartAnimEb>
  61c790:	e5943518 	ldr	r3, [r4, #1304]
  61c794:	e2033002 	and	r3, r3, #2	; 0x2
  61c798:	e3530000 	cmp	r3, #0	; 0x0
  61c79c:	1affff97 	bne	61c600 <_ZN7Vehicle12HandleLightsEf+0xb8>
  61c7a0:	e1a00008 	mov	r0, r8
  61c7a4:	ebfff4b7 	bl	619a88 <_ZN7Vehicle13LightNodeInfo10HasDummiesEv>
  61c7a8:	e3500000 	cmp	r0, #0	; 0x0
  61c7ac:	0affff93 	beq	61c600 <_ZN7Vehicle12HandleLightsEf+0xb8>
  61c7b0:	e1a00008 	mov	r0, r8
  61c7b4:	ebfff541 	bl	619cc0 <_ZN7Vehicle13LightNodeInfo9ResetAnimEv>
  61c7b8:	e1a00009 	mov	r0, r9
  61c7bc:	ebfff53f 	bl	619cc0 <_ZN7Vehicle13LightNodeInfo9ResetAnimEv>
  61c7c0:	e1a00008 	mov	r0, r8
  61c7c4:	e3a01000 	mov	r1, #0	; 0x0
  61c7c8:	ebfff4b6 	bl	619aa8 <_ZN7Vehicle13LightNodeInfo10SetVisibleEb>
  61c7cc:	e1a00009 	mov	r0, r9
  61c7d0:	e3a01000 	mov	r1, #0	; 0x0
  61c7d4:	ebfff4b3 	bl	619aa8 <_ZN7Vehicle13LightNodeInfo10SetVisibleEb>
  61c7d8:	eaffff88 	b	61c600 <_ZN7Vehicle12HandleLightsEf+0xb8>
  61c7dc:	e1a00003 	mov	r0, r3
  61c7e0:	e3a01000 	mov	r1, #0	; 0x0
  61c7e4:	e5933000 	ldr	r3, [r3]
  61c7e8:	e1a0e00f 	mov	lr, pc
  61c7ec:	e593f054 	ldr	pc, [r3, #84]
  61c7f0:	e59401a4 	ldr	r0, [r4, #420]
  61c7f4:	eb01efa4 	bl	69868c <_ZNK6glitch5scene10ISceneNode12getAnimatorsEv>
  61c7f8:	e5903000 	ldr	r3, [r0]
  61c7fc:	e1530000 	cmp	r3, r0
  61c800:	0affffb7 	beq	61c6e4 <_ZN7Vehicle12HandleLightsEf+0x19c>
  61c804:	e5933000 	ldr	r3, [r3]
  61c808:	e1500003 	cmp	r0, r3
  61c80c:	1afffffc 	bne	61c804 <_ZN7Vehicle12HandleLightsEf+0x2bc>
  61c810:	e59401a4 	ldr	r0, [r4, #420]
  61c814:	eb01ef9c 	bl	69868c <_ZNK6glitch5scene10ISceneNode12getAnimatorsEv>
  61c818:	e5904000 	ldr	r4, [r0]
  61c81c:	e5943008 	ldr	r3, [r4, #8]
  61c820:	e3530000 	cmp	r3, #0	; 0x0
  61c824:	0a000057 	beq	61c988 <_ZN7Vehicle12HandleLightsEf+0x440>
  61c828:	e1a00003 	mov	r0, r3
  61c82c:	e5933000 	ldr	r3, [r3]
  61c830:	e1a0e00f 	mov	lr, pc
  61c834:	e593f044 	ldr	pc, [r3, #68]
  61c838:	e5904000 	ldr	r4, [r0]
  61c83c:	e3540000 	cmp	r4, #0	; 0x0
  61c840:	0affffa7 	beq	61c6e4 <_ZN7Vehicle12HandleLightsEf+0x19c>
  61c844:	e1a00004 	mov	r0, r4
  61c848:	e5943000 	ldr	r3, [r4]
  61c84c:	e3a01000 	mov	r1, #0	; 0x0
  61c850:	e1a0e00f 	mov	lr, pc
  61c854:	e593f044 	ldr	pc, [r3, #68]
  61c858:	e1a00004 	mov	r0, r4
  61c85c:	e5941010 	ldr	r1, [r4, #16]
  61c860:	e5943000 	ldr	r3, [r4]
  61c864:	e1a0e00f 	mov	lr, pc
  61c868:	e593f010 	ldr	pc, [r3, #16]
  61c86c:	e1a00004 	mov	r0, r4
  61c870:	e5943000 	ldr	r3, [r4]
  61c874:	e3a01000 	mov	r1, #0	; 0x0
  61c878:	e1a0e00f 	mov	lr, pc
  61c87c:	e593f04c 	ldr	pc, [r3, #76]
  61c880:	eaffff97 	b	61c6e4 <_ZN7Vehicle12HandleLightsEf+0x19c>
  61c884:	e1a00003 	mov	r0, r3
  61c888:	e58d3004 	str	r3, [sp, #4]
  61c88c:	ebf55189 	bl	370eb8 <_ZN3glf11GlobalsBaseD1Ev-0x690>
  61c890:	e59d3004 	ldr	r3, [sp, #4]
  61c894:	e3500000 	cmp	r0, #0	; 0x0
  61c898:	0affff38 	beq	61c580 <_ZN7Vehicle12HandleLightsEf+0x38>
  61c89c:	e59f6148 	ldr	r6, [pc, #328]	; 61c9ec <_ZN7Vehicle12HandleLightsEf+0x4a4>
  61c8a0:	e58d3004 	str	r3, [sp, #4]
  61c8a4:	e7952006 	ldr	r2, [r5, r6]
  61c8a8:	e1a00002 	mov	r0, r2
  61c8ac:	e58d2008 	str	r2, [sp, #8]
  61c8b0:	ebfed0e7 	bl	5d0c54 <_ZN7DayTimeC1Ev>
  61c8b4:	e59d3004 	ldr	r3, [sp, #4]
  61c8b8:	e1a00003 	mov	r0, r3
  61c8bc:	ebf5522b 	bl	371170 <_ZN3glf11GlobalsBaseD1Ev-0x3d8>
  61c8c0:	e59f3128 	ldr	r3, [pc, #296]	; 61c9f0 <_ZN7Vehicle12HandleLightsEf+0x4a8>
  61c8c4:	e59d2008 	ldr	r2, [sp, #8]
  61c8c8:	e7951003 	ldr	r1, [r5, r3]
  61c8cc:	e1a00002 	mov	r0, r2
  61c8d0:	e59f311c 	ldr	r3, [pc, #284]	; 61c9f4 <_ZN7Vehicle12HandleLightsEf+0x4ac>
  61c8d4:	e7952003 	ldr	r2, [r5, r3]
  61c8d8:	ebf55050 	bl	370a20 <_ZN3glf11GlobalsBaseD1Ev-0xb28>
  61c8dc:	e7953006 	ldr	r3, [r5, r6]
  61c8e0:	e1a00003 	mov	r0, r3
  61c8e4:	e58d300c 	str	r3, [sp, #12]
  61c8e8:	ebfed721 	bl	5d2574 <_ZNK7DayTime7getHourEv>
  61c8ec:	e3500011 	cmp	r0, #17	; 0x11
  61c8f0:	caffff29 	bgt	61c59c <_ZN7Vehicle12HandleLightsEf+0x54>
  61c8f4:	e7957007 	ldr	r7, [r5, r7]
  61c8f8:	e5973000 	ldr	r3, [r7]
  61c8fc:	e3130001 	tst	r3, #1	; 0x1
  61c900:	0a000005 	beq	61c91c <_ZN7Vehicle12HandleLightsEf+0x3d4>
  61c904:	e7950006 	ldr	r0, [r5, r6]
  61c908:	ebfed719 	bl	5d2574 <_ZNK7DayTime7getHourEv>
  61c90c:	e3500004 	cmp	r0, #4	; 0x4
  61c910:	c3a02000 	movgt	r2, #0	; 0x0
  61c914:	caffff21 	bgt	61c5a0 <_ZN7Vehicle12HandleLightsEf+0x58>
  61c918:	eaffff1f 	b	61c59c <_ZN7Vehicle12HandleLightsEf+0x54>
  61c91c:	e1a00007 	mov	r0, r7
  61c920:	ebf55164 	bl	370eb8 <_ZN3glf11GlobalsBaseD1Ev-0x690>
  61c924:	e3500000 	cmp	r0, #0	; 0x0
  61c928:	0afffff5 	beq	61c904 <_ZN7Vehicle12HandleLightsEf+0x3bc>
  61c92c:	e59d000c 	ldr	r0, [sp, #12]
  61c930:	ebfed0c7 	bl	5d0c54 <_ZN7DayTimeC1Ev>
  61c934:	e1a00007 	mov	r0, r7
  61c938:	ebf5520c 	bl	371170 <_ZN3glf11GlobalsBaseD1Ev-0x3d8>
  61c93c:	e59f30ac 	ldr	r3, [pc, #172]	; 61c9f0 <_ZN7Vehicle12HandleLightsEf+0x4a8>
  61c940:	e59d000c 	ldr	r0, [sp, #12]
  61c944:	e7951003 	ldr	r1, [r5, r3]
  61c948:	e59f30a4 	ldr	r3, [pc, #164]	; 61c9f4 <_ZN7Vehicle12HandleLightsEf+0x4ac>
  61c94c:	e7952003 	ldr	r2, [r5, r3]
  61c950:	ebf55032 	bl	370a20 <_ZN3glf11GlobalsBaseD1Ev-0xb28>
  61c954:	eaffffea 	b	61c904 <_ZN7Vehicle12HandleLightsEf+0x3bc>
  61c958:	e3a01000 	mov	r1, #0	; 0x0
  61c95c:	e1a00008 	mov	r0, r8
  61c960:	ebfff450 	bl	619aa8 <_ZN7Vehicle13LightNodeInfo10SetVisibleEb>
  61c964:	e1a00009 	mov	r0, r9
  61c968:	e3a01001 	mov	r1, #1	; 0x1
  61c96c:	ebfff44d 	bl	619aa8 <_ZN7Vehicle13LightNodeInfo10SetVisibleEb>
  61c970:	e1a00009 	mov	r0, r9
  61c974:	e3a01000 	mov	r1, #0	; 0x0
  61c978:	ebfff489 	bl	619ba4 <_ZN7Vehicle13LightNodeInfo9StartAnimEb>
  61c97c:	e5943518 	ldr	r3, [r4, #1304]
  61c980:	e2033002 	and	r3, r3, #2	; 0x2
  61c984:	eaffff83 	b	61c798 <_ZN7Vehicle12HandleLightsEf+0x250>
  61c988:	e59f0068 	ldr	r0, [pc, #104]	; 61c9f8 <_ZN7Vehicle12HandleLightsEf+0x4b0>
  61c98c:	e3a010a6 	mov	r1, #166	; 0xa6
  61c990:	e59f2064 	ldr	r2, [pc, #100]	; 61c9fc <_ZN7Vehicle12HandleLightsEf+0x4b4>
  61c994:	e59f3064 	ldr	r3, [pc, #100]	; 61ca00 <_ZN7Vehicle12HandleLightsEf+0x4b8>
  61c998:	e08f0000 	add	r0, pc, r0
  61c99c:	e08f2002 	add	r2, pc, r2
  61c9a0:	e08f3003 	add	r3, pc, r3
  61c9a4:	ebf55275 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  61c9a8:	e5943008 	ldr	r3, [r4, #8]
  61c9ac:	eaffff9d 	b	61c828 <_ZN7Vehicle12HandleLightsEf+0x2e0>
  61c9b0:	e59f004c 	ldr	r0, [pc, #76]	; 61ca04 <_ZN7Vehicle12HandleLightsEf+0x4bc>
  61c9b4:	e3a010a6 	mov	r1, #166	; 0xa6
  61c9b8:	e59f2048 	ldr	r2, [pc, #72]	; 61ca08 <_ZN7Vehicle12HandleLightsEf+0x4c0>
  61c9bc:	e59f3048 	ldr	r3, [pc, #72]	; 61ca0c <_ZN7Vehicle12HandleLightsEf+0x4c4>
  61c9c0:	e08f0000 	add	r0, pc, r0
  61c9c4:	e08f2002 	add	r2, pc, r2
  61c9c8:	e08f3003 	add	r3, pc, r3
  61c9cc:	ebf5526b 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  61c9d0:	e5953008 	ldr	r3, [r5, #8]
  61c9d4:	eaffff26 	b	61c674 <_ZN7Vehicle12HandleLightsEf+0x12c>
  61c9d8:	66666666 	.word	0x66666666
  61c9dc:	3fd66666 	.word	0x3fd66666
  61c9e0:	447a0000 	.word	0x447a0000
  61c9e4:	00868f4c 	.word	0x00868f4c
  61c9e8:	00002a20 	.word	0x00002a20
  61c9ec:	000037d8 	.word	0x000037d8
  61c9f0:	00003878 	.word	0x00003878
  61c9f4:	00001838 	.word	0x00001838
  61c9f8:	0070d3fc 	.word	0x0070d3fc
  61c9fc:	0073948c 	.word	0x0073948c
  61ca00:	0070d430 	.word	0x0070d430
  61ca04:	0070d3d4 	.word	0x0070d3d4
  61ca08:	00739464 	.word	0x00739464
  61ca0c:	0070d408 	.word	0x0070d408
