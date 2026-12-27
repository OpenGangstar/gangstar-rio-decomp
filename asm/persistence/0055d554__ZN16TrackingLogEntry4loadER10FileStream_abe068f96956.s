/* _ZN16TrackingLogEntry4loadER10FileStream
 * TrackingLogEntry::load(FileStream&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 3934
 * Address: 0x0055d554  Size: 0x7f8
 * Instruction mode: ARM
 * Gameplay area: persistence
 * Component: unassigned
 * Attribution evidence: symbol scope:TrackingLogEntry
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 3934
 * Status: analysis listing
 */

0055d554 <_ZN16TrackingLogEntry4loadER10FileStream>:
  55d554:	e92d4ff0 	push	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
  55d558:	e1a04001 	mov	r4, r1
  55d55c:	e24dd014 	sub	sp, sp, #20	; 0x14
  55d560:	e1a05000 	mov	r5, r0
  55d564:	e1a01000 	mov	r1, r0
  55d568:	e3a02004 	mov	r2, #4	; 0x4
  55d56c:	e5943000 	ldr	r3, [r4]
  55d570:	e1a00004 	mov	r0, r4
  55d574:	e1a0e00f 	mov	lr, pc
  55d578:	e593f00c 	ldr	pc, [r3, #12]
  55d57c:	e2851004 	add	r1, r5, #4	; 0x4
  55d580:	e3a02004 	mov	r2, #4	; 0x4
  55d584:	e5943000 	ldr	r3, [r4]
  55d588:	e1a00004 	mov	r0, r4
  55d58c:	e59f6798 	ldr	r6, [pc, #1944]	; 55dd2c <_ZN16TrackingLogEntry4loadER10FileStream+0x7d8>
  55d590:	e1a0e00f 	mov	lr, pc
  55d594:	e593f00c 	ldr	pc, [r3, #12]
  55d598:	e285100c 	add	r1, r5, #12	; 0xc
  55d59c:	e3a02004 	mov	r2, #4	; 0x4
  55d5a0:	e5943000 	ldr	r3, [r4]
  55d5a4:	e1a00004 	mov	r0, r4
  55d5a8:	e59fa780 	ldr	sl, [pc, #1920]	; 55dd30 <_ZN16TrackingLogEntry4loadER10FileStream+0x7dc>
  55d5ac:	e1a0e00f 	mov	lr, pc
  55d5b0:	e593f00c 	ldr	pc, [r3, #12]
  55d5b4:	e2851010 	add	r1, r5, #16	; 0x10
  55d5b8:	e3a02004 	mov	r2, #4	; 0x4
  55d5bc:	e5943000 	ldr	r3, [r4]
  55d5c0:	e1a00004 	mov	r0, r4
  55d5c4:	e08f6006 	add	r6, pc, r6
  55d5c8:	e1a0e00f 	mov	lr, pc
  55d5cc:	e593f00c 	ldr	pc, [r3, #12]
  55d5d0:	e2851014 	add	r1, r5, #20	; 0x14
  55d5d4:	e3a02004 	mov	r2, #4	; 0x4
  55d5d8:	e5943000 	ldr	r3, [r4]
  55d5dc:	e1a00004 	mov	r0, r4
  55d5e0:	e1a0e00f 	mov	lr, pc
  55d5e4:	e593f00c 	ldr	pc, [r3, #12]
  55d5e8:	e2851018 	add	r1, r5, #24	; 0x18
  55d5ec:	e3a02004 	mov	r2, #4	; 0x4
  55d5f0:	e5943000 	ldr	r3, [r4]
  55d5f4:	e1a00004 	mov	r0, r4
  55d5f8:	e1a0e00f 	mov	lr, pc
  55d5fc:	e593f00c 	ldr	pc, [r3, #12]
  55d600:	e285101c 	add	r1, r5, #28	; 0x1c
  55d604:	e3a02004 	mov	r2, #4	; 0x4
  55d608:	e5943000 	ldr	r3, [r4]
  55d60c:	e1a00004 	mov	r0, r4
  55d610:	e1a0e00f 	mov	lr, pc
  55d614:	e593f00c 	ldr	pc, [r3, #12]
  55d618:	e2851020 	add	r1, r5, #32	; 0x20
  55d61c:	e3a02004 	mov	r2, #4	; 0x4
  55d620:	e5943000 	ldr	r3, [r4]
  55d624:	e1a00004 	mov	r0, r4
  55d628:	e1a0e00f 	mov	lr, pc
  55d62c:	e593f00c 	ldr	pc, [r3, #12]
  55d630:	e2851024 	add	r1, r5, #36	; 0x24
  55d634:	e3a02004 	mov	r2, #4	; 0x4
  55d638:	e5943000 	ldr	r3, [r4]
  55d63c:	e1a00004 	mov	r0, r4
  55d640:	e1a0e00f 	mov	lr, pc
  55d644:	e593f00c 	ldr	pc, [r3, #12]
  55d648:	e5943000 	ldr	r3, [r4]
  55d64c:	e28d1008 	add	r1, sp, #8	; 0x8
  55d650:	e3a02004 	mov	r2, #4	; 0x4
  55d654:	e1a00004 	mov	r0, r4
  55d658:	e1a0e00f 	mov	lr, pc
  55d65c:	e593f00c 	ldr	pc, [r3, #12]
  55d660:	e59d2008 	ldr	r2, [sp, #8]
  55d664:	e796300a 	ldr	r3, [r6, sl]
  55d668:	e3720113 	cmn	r2, #-1073741820	; 0xc0000004
  55d66c:	e283800c 	add	r8, r3, #12	; 0xc
  55d670:	e1a07003 	mov	r7, r3
  55d674:	e5931000 	ldr	r1, [r3]
  55d678:	8a0001a8 	bhi	55dd20 <_ZN16TrackingLogEntry4loadER10FileStream+0x7cc>
  55d67c:	e1520001 	cmp	r2, r1
  55d680:	9a0000e4 	bls	55da18 <_ZN16TrackingLogEntry4loadER10FileStream+0x4c4>
  55d684:	e0529001 	subs	r9, r2, r1
  55d688:	0a000029 	beq	55d734 <_ZN16TrackingLogEntry4loadER10FileStream+0x1e0>
  55d68c:	e30f2ffc 	movw	r2, #65532	; 0xfffc
  55d690:	e3432fff 	movt	r2, #16383	; 0x3fff
  55d694:	e0612002 	rsb	r2, r1, r2
  55d698:	e1590002 	cmp	r9, r2
  55d69c:	8a00019c 	bhi	55dd14 <_ZN16TrackingLogEntry4loadER10FileStream+0x7c0>
  55d6a0:	e5932004 	ldr	r2, [r3, #4]
  55d6a4:	e089b001 	add	fp, r9, r1
  55d6a8:	e15b0002 	cmp	fp, r2
  55d6ac:	8a000003 	bhi	55d6c0 <_ZN16TrackingLogEntry4loadER10FileStream+0x16c>
  55d6b0:	e5932008 	ldr	r2, [r3, #8]
  55d6b4:	e3520000 	cmp	r2, #0	; 0x0
  55d6b8:	d1a07003 	movle	r7, r3
  55d6bc:	da00000e 	ble	55d6fc <_ZN16TrackingLogEntry4loadER10FileStream+0x1a8>
  55d6c0:	e28d300c 	add	r3, sp, #12	; 0xc
  55d6c4:	e15b0001 	cmp	fp, r1
  55d6c8:	2061200b 	rsbcs	r2, r1, fp
  55d6cc:	30612001 	rsbcc	r2, r1, r1
  55d6d0:	e1a00007 	mov	r0, r7
  55d6d4:	e1a01003 	mov	r1, r3
  55d6d8:	e58d3004 	str	r3, [sp, #4]
  55d6dc:	ebfab3b7 	bl	40a5c0 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE4_Rep8_M_cloneERKS2_j>
  55d6e0:	e59d3004 	ldr	r3, [sp, #4]
  55d6e4:	e1a01003 	mov	r1, r3
  55d6e8:	e1a08000 	mov	r8, r0
  55d6ec:	e1a00007 	mov	r0, r7
  55d6f0:	ebfa9e5a 	bl	405060 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE4_Rep10_M_disposeERKS2_>
  55d6f4:	e248700c 	sub	r7, r8, #12	; 0xc
  55d6f8:	e518100c 	ldr	r1, [r8, #-12]
  55d6fc:	e3590001 	cmp	r9, #1	; 0x1
  55d700:	e0880001 	add	r0, r8, r1
  55d704:	03a03000 	moveq	r3, #0	; 0x0
  55d708:	07c83001 	strbeq	r3, [r8, r1]
  55d70c:	0a000002 	beq	55d71c <_ZN16TrackingLogEntry4loadER10FileStream+0x1c8>
  55d710:	e1a02009 	mov	r2, r9
  55d714:	e3a01000 	mov	r1, #0	; 0x0
  55d718:	ebf84d14 	bl	370b70 <_ZN3glf11GlobalsBaseD1Ev-0x9d8>
  55d71c:	e1a03007 	mov	r3, r7
  55d720:	e3a02000 	mov	r2, #0	; 0x0
  55d724:	e5872008 	str	r2, [r7, #8]
  55d728:	e683b00b 	str	fp, [r3], fp
  55d72c:	e5c3200c 	strb	r2, [r3, #12]
  55d730:	e59d2008 	ldr	r2, [sp, #8]
  55d734:	e3520000 	cmp	r2, #0	; 0x0
  55d738:	d796600a 	ldrle	r6, [r6, sl]
  55d73c:	da0000b1 	ble	55da08 <_ZN16TrackingLogEntry4loadER10FileStream+0x4b4>
  55d740:	e5973008 	ldr	r3, [r7, #8]
  55d744:	e5941000 	ldr	r1, [r4]
  55d748:	e3530000 	cmp	r3, #0	; 0x0
  55d74c:	e591900c 	ldr	r9, [r1, #12]
  55d750:	ba000038 	blt	55d838 <_ZN16TrackingLogEntry4loadER10FileStream+0x2e4>
  55d754:	e796100a 	ldr	r1, [r6, sl]
  55d758:	e1570001 	cmp	r7, r1
  55d75c:	0a000035 	beq	55d838 <_ZN16TrackingLogEntry4loadER10FileStream+0x2e4>
  55d760:	e3530000 	cmp	r3, #0	; 0x0
  55d764:	01a03008 	moveq	r3, r8
  55d768:	0a00002e 	beq	55d828 <_ZN16TrackingLogEntry4loadER10FileStream+0x2d4>
  55d76c:	e597b000 	ldr	fp, [r7]
  55d770:	e5972004 	ldr	r2, [r7, #4]
  55d774:	e37b0113 	cmn	fp, #-1073741820	; 0xc0000004
  55d778:	8a000162 	bhi	55dd08 <_ZN16TrackingLogEntry4loadER10FileStream+0x7b4>
  55d77c:	e15b0002 	cmp	fp, r2
  55d780:	91a0300b 	movls	r3, fp
  55d784:	8a00010d 	bhi	55dbc0 <_ZN16TrackingLogEntry4loadER10FileStream+0x66c>
  55d788:	e283101d 	add	r1, r3, #29	; 0x1d
  55d78c:	e283000d 	add	r0, r3, #13	; 0xd
  55d790:	e3510a01 	cmp	r1, #4096	; 0x1000
  55d794:	93a0c000 	movls	ip, #0	; 0x0
  55d798:	83a0c001 	movhi	ip, #1	; 0x1
  55d79c:	e1520003 	cmp	r2, r3
  55d7a0:	23a0c000 	movcs	ip, #0	; 0x0
  55d7a4:	e35c0000 	cmp	ip, #0	; 0x0
  55d7a8:	0a000007 	beq	55d7cc <_ZN16TrackingLogEntry4loadER10FileStream+0x278>
  55d7ac:	e1a01a01 	lsl	r1, r1, #20
  55d7b0:	e2833a01 	add	r3, r3, #4096	; 0x1000
  55d7b4:	e1a01a21 	lsr	r1, r1, #20
  55d7b8:	e0611003 	rsb	r1, r1, r3
  55d7bc:	e3e0310f 	mvn	r3, #-1073741821	; 0xc0000003
  55d7c0:	e1510003 	cmp	r1, r3
  55d7c4:	31a03001 	movcc	r3, r1
  55d7c8:	e283000d 	add	r0, r3, #13	; 0xd
  55d7cc:	e58d3004 	str	r3, [sp, #4]
  55d7d0:	ebf8bae4 	bl	38c368 <_Z11CustomAllocj>
  55d7d4:	e59d3004 	ldr	r3, [sp, #4]
  55d7d8:	e35b0000 	cmp	fp, #0	; 0x0
  55d7dc:	e5803004 	str	r3, [r0, #4]
  55d7e0:	e3a03000 	mov	r3, #0	; 0x0
  55d7e4:	e5803008 	str	r3, [r0, #8]
  55d7e8:	0280300c 	addeq	r3, r0, #12	; 0xc
  55d7ec:	1a0000fb 	bne	55dbe0 <_ZN16TrackingLogEntry4loadER10FileStream+0x68c>
  55d7f0:	e2870008 	add	r0, r7, #8	; 0x8
  55d7f4:	e3e01000 	mvn	r1, #0	; 0x0
  55d7f8:	e58d3004 	str	r3, [sp, #4]
  55d7fc:	eb1c99b7 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  55d800:	e59d3004 	ldr	r3, [sp, #4]
  55d804:	e3500000 	cmp	r0, #0	; 0x0
  55d808:	da000106 	ble	55dc28 <_ZN16TrackingLogEntry4loadER10FileStream+0x6d4>
  55d80c:	e243200c 	sub	r2, r3, #12	; 0xc
  55d810:	e3a01000 	mov	r1, #0	; 0x0
  55d814:	e082000b 	add	r0, r2, fp
  55d818:	e1a07002 	mov	r7, r2
  55d81c:	e5821008 	str	r1, [r2, #8]
  55d820:	e503b00c 	str	fp, [r3, #-12]
  55d824:	e5c0100c 	strb	r1, [r0, #12]
  55d828:	e3e02000 	mvn	r2, #0	; 0x0
  55d82c:	e5872008 	str	r2, [r7, #8]
  55d830:	e59d2008 	ldr	r2, [sp, #8]
  55d834:	e1a08003 	mov	r8, r3
  55d838:	e1a00004 	mov	r0, r4
  55d83c:	e1a01008 	mov	r1, r8
  55d840:	e12fff39 	blx	r9
  55d844:	e5973008 	ldr	r3, [r7, #8]
  55d848:	e3530000 	cmp	r3, #0	; 0x0
  55d84c:	ba000034 	blt	55d924 <_ZN16TrackingLogEntry4loadER10FileStream+0x3d0>
  55d850:	e796200a 	ldr	r2, [r6, sl]
  55d854:	e1570002 	cmp	r7, r2
  55d858:	0a000031 	beq	55d924 <_ZN16TrackingLogEntry4loadER10FileStream+0x3d0>
  55d85c:	e3530000 	cmp	r3, #0	; 0x0
  55d860:	01a04008 	moveq	r4, r8
  55d864:	0a00002b 	beq	55d918 <_ZN16TrackingLogEntry4loadER10FileStream+0x3c4>
  55d868:	e5979000 	ldr	r9, [r7]
  55d86c:	e5973004 	ldr	r3, [r7, #4]
  55d870:	e3790113 	cmn	r9, #-1073741820	; 0xc0000004
  55d874:	8a000114 	bhi	55dccc <_ZN16TrackingLogEntry4loadER10FileStream+0x778>
  55d878:	e1590003 	cmp	r9, r3
  55d87c:	91a04009 	movls	r4, r9
  55d880:	8a0000d2 	bhi	55dbd0 <_ZN16TrackingLogEntry4loadER10FileStream+0x67c>
  55d884:	e284201d 	add	r2, r4, #29	; 0x1d
  55d888:	e284000d 	add	r0, r4, #13	; 0xd
  55d88c:	e3520a01 	cmp	r2, #4096	; 0x1000
  55d890:	93a01000 	movls	r1, #0	; 0x0
  55d894:	83a01001 	movhi	r1, #1	; 0x1
  55d898:	e1530004 	cmp	r3, r4
  55d89c:	23a01000 	movcs	r1, #0	; 0x0
  55d8a0:	e3510000 	cmp	r1, #0	; 0x0
  55d8a4:	0a000008 	beq	55d8cc <_ZN16TrackingLogEntry4loadER10FileStream+0x378>
  55d8a8:	e1a02a02 	lsl	r2, r2, #20
  55d8ac:	e2844a01 	add	r4, r4, #4096	; 0x1000
  55d8b0:	e3e0310f 	mvn	r3, #-1073741821	; 0xc0000003
  55d8b4:	e1a02a22 	lsr	r2, r2, #20
  55d8b8:	e0622004 	rsb	r2, r2, r4
  55d8bc:	e1520003 	cmp	r2, r3
  55d8c0:	31a04002 	movcc	r4, r2
  55d8c4:	21a04003 	movcs	r4, r3
  55d8c8:	e284000d 	add	r0, r4, #13	; 0xd
  55d8cc:	ebf8baa5 	bl	38c368 <_Z11CustomAllocj>
  55d8d0:	e3590000 	cmp	r9, #0	; 0x0
  55d8d4:	e3a03000 	mov	r3, #0	; 0x0
  55d8d8:	e5804004 	str	r4, [r0, #4]
  55d8dc:	0280400c 	addeq	r4, r0, #12	; 0xc
  55d8e0:	e5803008 	str	r3, [r0, #8]
  55d8e4:	1a0000c7 	bne	55dc08 <_ZN16TrackingLogEntry4loadER10FileStream+0x6b4>
  55d8e8:	e2870008 	add	r0, r7, #8	; 0x8
  55d8ec:	e3e01000 	mvn	r1, #0	; 0x0
  55d8f0:	eb1c997a 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  55d8f4:	e3500000 	cmp	r0, #0	; 0x0
  55d8f8:	da0000cf 	ble	55dc3c <_ZN16TrackingLogEntry4loadER10FileStream+0x6e8>
  55d8fc:	e244300c 	sub	r3, r4, #12	; 0xc
  55d900:	e3a02000 	mov	r2, #0	; 0x0
  55d904:	e0831009 	add	r1, r3, r9
  55d908:	e1a07003 	mov	r7, r3
  55d90c:	e5832008 	str	r2, [r3, #8]
  55d910:	e504900c 	str	r9, [r4, #-12]
  55d914:	e5c1200c 	strb	r2, [r1, #12]
  55d918:	e1a08004 	mov	r8, r4
  55d91c:	e3e03000 	mvn	r3, #0	; 0x0
  55d920:	e5873008 	str	r3, [r7, #8]
  55d924:	e1a00008 	mov	r0, r8
  55d928:	ebf84b0d 	bl	370564 <_ZN3glf11GlobalsBaseD1Ev-0xfe4>
  55d92c:	e1a04000 	mov	r4, r0
  55d930:	e5950030 	ldr	r0, [r5, #48]
  55d934:	e3740113 	cmn	r4, #-1073741820	; 0xc0000004
  55d938:	e240300c 	sub	r3, r0, #12	; 0xc
  55d93c:	e510200c 	ldr	r2, [r0, #-12]
  55d940:	8a0000e4 	bhi	55dcd8 <_ZN16TrackingLogEntry4loadER10FileStream+0x784>
  55d944:	e1500008 	cmp	r0, r8
  55d948:	9a000064 	bls	55dae0 <_ZN16TrackingLogEntry4loadER10FileStream+0x58c>
  55d94c:	e5932004 	ldr	r2, [r3, #4]
  55d950:	e1540002 	cmp	r4, r2
  55d954:	8a000089 	bhi	55db80 <_ZN16TrackingLogEntry4loadER10FileStream+0x62c>
  55d958:	e5931008 	ldr	r1, [r3, #8]
  55d95c:	e3510000 	cmp	r1, #0	; 0x0
  55d960:	c1a0b004 	movgt	fp, r4
  55d964:	d796600a 	ldrle	r6, [r6, sl]
  55d968:	da00001e 	ble	55d9e8 <_ZN16TrackingLogEntry4loadER10FileStream+0x494>
  55d96c:	e28b301d 	add	r3, fp, #29	; 0x1d
  55d970:	e28b000d 	add	r0, fp, #13	; 0xd
  55d974:	e3530a01 	cmp	r3, #4096	; 0x1000
  55d978:	93a01000 	movls	r1, #0	; 0x0
  55d97c:	83a01001 	movhi	r1, #1	; 0x1
  55d980:	e152000b 	cmp	r2, fp
  55d984:	23a01000 	movcs	r1, #0	; 0x0
  55d988:	e3510000 	cmp	r1, #0	; 0x0
  55d98c:	0a000008 	beq	55d9b4 <_ZN16TrackingLogEntry4loadER10FileStream+0x460>
  55d990:	e1a03a03 	lsl	r3, r3, #20
  55d994:	e28bba01 	add	fp, fp, #4096	; 0x1000
  55d998:	e3e0210f 	mvn	r2, #-1073741821	; 0xc0000003
  55d99c:	e1a03a23 	lsr	r3, r3, #20
  55d9a0:	e063300b 	rsb	r3, r3, fp
  55d9a4:	e1530002 	cmp	r3, r2
  55d9a8:	31a0b003 	movcc	fp, r3
  55d9ac:	21a0b002 	movcs	fp, r2
  55d9b0:	e28b000d 	add	r0, fp, #13	; 0xd
  55d9b4:	ebf8ba6b 	bl	38c368 <_Z11CustomAllocj>
  55d9b8:	e3a09000 	mov	r9, #0	; 0x0
  55d9bc:	e796600a 	ldr	r6, [r6, sl]
  55d9c0:	e580b004 	str	fp, [r0, #4]
  55d9c4:	e1a07000 	mov	r7, r0
  55d9c8:	e5809008 	str	r9, [r0, #8]
  55d9cc:	e595a030 	ldr	sl, [r5, #48]
  55d9d0:	e24aa00c 	sub	sl, sl, #12	; 0xc
  55d9d4:	e15a0006 	cmp	sl, r6
  55d9d8:	1a0000af 	bne	55dc9c <_ZN16TrackingLogEntry4loadER10FileStream+0x748>
  55d9dc:	e1a03007 	mov	r3, r7
  55d9e0:	e287700c 	add	r7, r7, #12	; 0xc
  55d9e4:	e5857030 	str	r7, [r5, #48]
  55d9e8:	e1a02003 	mov	r2, r3
  55d9ec:	e3540000 	cmp	r4, #0	; 0x0
  55d9f0:	e3a01000 	mov	r1, #0	; 0x0
  55d9f4:	0248700c 	subeq	r7, r8, #12	; 0xc
  55d9f8:	e5831008 	str	r1, [r3, #8]
  55d9fc:	e6824004 	str	r4, [r2], r4
  55da00:	e5c2100c 	strb	r1, [r2, #12]
  55da04:	1a000061 	bne	55db90 <_ZN16TrackingLogEntry4loadER10FileStream+0x63c>
  55da08:	e1570006 	cmp	r7, r6
  55da0c:	1a0000b4 	bne	55dce4 <_ZN16TrackingLogEntry4loadER10FileStream+0x790>
  55da10:	e28dd014 	add	sp, sp, #20	; 0x14
  55da14:	e8bd8ff0 	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
  55da18:	2affff45 	bcs	55d734 <_ZN16TrackingLogEntry4loadER10FileStream+0x1e0>
  55da1c:	e5931004 	ldr	r1, [r3, #4]
  55da20:	e1a09002 	mov	r9, r2
  55da24:	e1520001 	cmp	r2, r1
  55da28:	8a000003 	bhi	55da3c <_ZN16TrackingLogEntry4loadER10FileStream+0x4e8>
  55da2c:	e5930008 	ldr	r0, [r3, #8]
  55da30:	e3500000 	cmp	r0, #0	; 0x0
  55da34:	d1a07003 	movle	r7, r3
  55da38:	da000021 	ble	55dac4 <_ZN16TrackingLogEntry4loadER10FileStream+0x570>
  55da3c:	e3790113 	cmn	r9, #-1073741820	; 0xc0000004
  55da40:	8a00009e 	bhi	55dcc0 <_ZN16TrackingLogEntry4loadER10FileStream+0x76c>
  55da44:	e1590001 	cmp	r9, r1
  55da48:	91a07009 	movls	r7, r9
  55da4c:	8a000057 	bhi	55dbb0 <_ZN16TrackingLogEntry4loadER10FileStream+0x65c>
  55da50:	e287301d 	add	r3, r7, #29	; 0x1d
  55da54:	e287000d 	add	r0, r7, #13	; 0xd
  55da58:	e3530a01 	cmp	r3, #4096	; 0x1000
  55da5c:	93a0c000 	movls	ip, #0	; 0x0
  55da60:	83a0c001 	movhi	ip, #1	; 0x1
  55da64:	e1510007 	cmp	r1, r7
  55da68:	23a0c000 	movcs	ip, #0	; 0x0
  55da6c:	e35c0000 	cmp	ip, #0	; 0x0
  55da70:	0a000008 	beq	55da98 <_ZN16TrackingLogEntry4loadER10FileStream+0x544>
  55da74:	e1a03a03 	lsl	r3, r3, #20
  55da78:	e2877a01 	add	r7, r7, #4096	; 0x1000
  55da7c:	e3e0110f 	mvn	r1, #-1073741821	; 0xc0000003
  55da80:	e1a03a23 	lsr	r3, r3, #20
  55da84:	e0633007 	rsb	r3, r3, r7
  55da88:	e1530001 	cmp	r3, r1
  55da8c:	31a07003 	movcc	r7, r3
  55da90:	21a07001 	movcs	r7, r1
  55da94:	e287000d 	add	r0, r7, #13	; 0xd
  55da98:	e58d2004 	str	r2, [sp, #4]
  55da9c:	ebf8ba31 	bl	38c368 <_Z11CustomAllocj>
  55daa0:	e59d2004 	ldr	r2, [sp, #4]
  55daa4:	e3a03000 	mov	r3, #0	; 0x0
  55daa8:	e3520000 	cmp	r2, #0	; 0x0
  55daac:	e5807004 	str	r7, [r0, #4]
  55dab0:	0280700c 	addeq	r7, r0, #12	; 0xc
  55dab4:	e5803008 	str	r3, [r0, #8]
  55dab8:	1a000063 	bne	55dc4c <_ZN16TrackingLogEntry4loadER10FileStream+0x6f8>
  55dabc:	e1a08007 	mov	r8, r7
  55dac0:	e247700c 	sub	r7, r7, #12	; 0xc
  55dac4:	e1a02007 	mov	r2, r7
  55dac8:	e3a03000 	mov	r3, #0	; 0x0
  55dacc:	e5873008 	str	r3, [r7, #8]
  55dad0:	e6829009 	str	r9, [r2], r9
  55dad4:	e5c2300c 	strb	r3, [r2, #12]
  55dad8:	e59d2008 	ldr	r2, [sp, #8]
  55dadc:	eaffff14 	b	55d734 <_ZN16TrackingLogEntry4loadER10FileStream+0x1e0>
  55dae0:	e0802002 	add	r2, r0, r2
  55dae4:	e1580002 	cmp	r8, r2
  55dae8:	8affff97 	bhi	55d94c <_ZN16TrackingLogEntry4loadER10FileStream+0x3f8>
  55daec:	e5932008 	ldr	r2, [r3, #8]
  55daf0:	e3520000 	cmp	r2, #0	; 0x0
  55daf4:	caffff94 	bgt	55d94c <_ZN16TrackingLogEntry4loadER10FileStream+0x3f8>
  55daf8:	e0602008 	rsb	r2, r0, r8
  55dafc:	e1540002 	cmp	r4, r2
  55db00:	9a000011 	bls	55db4c <_ZN16TrackingLogEntry4loadER10FileStream+0x5f8>
  55db04:	e3520000 	cmp	r2, #0	; 0x0
  55db08:	01a01003 	moveq	r1, r3
  55db0c:	0a000006 	beq	55db2c <_ZN16TrackingLogEntry4loadER10FileStream+0x5d8>
  55db10:	e3540001 	cmp	r4, #1	; 0x1
  55db14:	0a000014 	beq	55db6c <_ZN16TrackingLogEntry4loadER10FileStream+0x618>
  55db18:	e1a01008 	mov	r1, r8
  55db1c:	e1a02004 	mov	r2, r4
  55db20:	ebf84ac2 	bl	370630 <_ZN3glf11GlobalsBaseD1Ev-0xf18>
  55db24:	e5951030 	ldr	r1, [r5, #48]
  55db28:	e241100c 	sub	r1, r1, #12	; 0xc
  55db2c:	e1a03001 	mov	r3, r1
  55db30:	e3a02000 	mov	r2, #0	; 0x0
  55db34:	e796600a 	ldr	r6, [r6, sl]
  55db38:	e248700c 	sub	r7, r8, #12	; 0xc
  55db3c:	e5812008 	str	r2, [r1, #8]
  55db40:	e6834004 	str	r4, [r3], r4
  55db44:	e5c3200c 	strb	r2, [r3, #12]
  55db48:	eaffffae 	b	55da08 <_ZN16TrackingLogEntry4loadER10FileStream+0x4b4>
  55db4c:	e3540001 	cmp	r4, #1	; 0x1
  55db50:	0a000005 	beq	55db6c <_ZN16TrackingLogEntry4loadER10FileStream+0x618>
  55db54:	e1a01008 	mov	r1, r8
  55db58:	e1a02004 	mov	r2, r4
  55db5c:	ebf84d14 	bl	370fb4 <_ZN3glf11GlobalsBaseD1Ev-0x594>
  55db60:	e5951030 	ldr	r1, [r5, #48]
  55db64:	e241100c 	sub	r1, r1, #12	; 0xc
  55db68:	eaffffef 	b	55db2c <_ZN16TrackingLogEntry4loadER10FileStream+0x5d8>
  55db6c:	e5d83000 	ldrb	r3, [r8]
  55db70:	e5c03000 	strb	r3, [r0]
  55db74:	e5951030 	ldr	r1, [r5, #48]
  55db78:	e241100c 	sub	r1, r1, #12	; 0xc
  55db7c:	eaffffea 	b	55db2c <_ZN16TrackingLogEntry4loadER10FileStream+0x5d8>
  55db80:	e1a0b082 	lsl	fp, r2, #1
  55db84:	e154000b 	cmp	r4, fp
  55db88:	21a0b004 	movcs	fp, r4
  55db8c:	eaffff76 	b	55d96c <_ZN16TrackingLogEntry4loadER10FileStream+0x418>
  55db90:	e3540001 	cmp	r4, #1	; 0x1
  55db94:	e5950030 	ldr	r0, [r5, #48]
  55db98:	0a000032 	beq	55dc68 <_ZN16TrackingLogEntry4loadER10FileStream+0x714>
  55db9c:	e1a02004 	mov	r2, r4
  55dba0:	e1a01008 	mov	r1, r8
  55dba4:	e248700c 	sub	r7, r8, #12	; 0xc
  55dba8:	ebf84d01 	bl	370fb4 <_ZN3glf11GlobalsBaseD1Ev-0x594>
  55dbac:	eaffff95 	b	55da08 <_ZN16TrackingLogEntry4loadER10FileStream+0x4b4>
  55dbb0:	e1a07081 	lsl	r7, r1, #1
  55dbb4:	e1590007 	cmp	r9, r7
  55dbb8:	21a07009 	movcs	r7, r9
  55dbbc:	eaffffa3 	b	55da50 <_ZN16TrackingLogEntry4loadER10FileStream+0x4fc>
  55dbc0:	e1a03082 	lsl	r3, r2, #1
  55dbc4:	e153000b 	cmp	r3, fp
  55dbc8:	31a0300b 	movcc	r3, fp
  55dbcc:	eafffeed 	b	55d788 <_ZN16TrackingLogEntry4loadER10FileStream+0x234>
  55dbd0:	e1a04083 	lsl	r4, r3, #1
  55dbd4:	e1540009 	cmp	r4, r9
  55dbd8:	31a04009 	movcc	r4, r9
  55dbdc:	eaffff28 	b	55d884 <_ZN16TrackingLogEntry4loadER10FileStream+0x330>
  55dbe0:	e35b0001 	cmp	fp, #1	; 0x1
  55dbe4:	e280300c 	add	r3, r0, #12	; 0xc
  55dbe8:	0a000022 	beq	55dc78 <_ZN16TrackingLogEntry4loadER10FileStream+0x724>
  55dbec:	e1a00003 	mov	r0, r3
  55dbf0:	e1a01008 	mov	r1, r8
  55dbf4:	e1a0200b 	mov	r2, fp
  55dbf8:	e58d3004 	str	r3, [sp, #4]
  55dbfc:	ebf84cec 	bl	370fb4 <_ZN3glf11GlobalsBaseD1Ev-0x594>
  55dc00:	e59d3004 	ldr	r3, [sp, #4]
  55dc04:	eafffef9 	b	55d7f0 <_ZN16TrackingLogEntry4loadER10FileStream+0x29c>
  55dc08:	e3590001 	cmp	r9, #1	; 0x1
  55dc0c:	e280400c 	add	r4, r0, #12	; 0xc
  55dc10:	0a00001b 	beq	55dc84 <_ZN16TrackingLogEntry4loadER10FileStream+0x730>
  55dc14:	e1a01008 	mov	r1, r8
  55dc18:	e1a00004 	mov	r0, r4
  55dc1c:	e1a02009 	mov	r2, r9
  55dc20:	ebf84ce3 	bl	370fb4 <_ZN3glf11GlobalsBaseD1Ev-0x594>
  55dc24:	eaffff2f 	b	55d8e8 <_ZN16TrackingLogEntry4loadER10FileStream+0x394>
  55dc28:	e1a00007 	mov	r0, r7
  55dc2c:	e3a01000 	mov	r1, #0	; 0x0
  55dc30:	ebf8b9d2 	bl	38c380 <_Z10CustomFreePvi>
  55dc34:	e59d3004 	ldr	r3, [sp, #4]
  55dc38:	eafffef3 	b	55d80c <_ZN16TrackingLogEntry4loadER10FileStream+0x2b8>
  55dc3c:	e1a00007 	mov	r0, r7
  55dc40:	e3a01000 	mov	r1, #0	; 0x0
  55dc44:	ebf8b9cd 	bl	38c380 <_Z10CustomFreePvi>
  55dc48:	eaffff2b 	b	55d8fc <_ZN16TrackingLogEntry4loadER10FileStream+0x3a8>
  55dc4c:	e3520001 	cmp	r2, #1	; 0x1
  55dc50:	e280700c 	add	r7, r0, #12	; 0xc
  55dc54:	0a00000d 	beq	55dc90 <_ZN16TrackingLogEntry4loadER10FileStream+0x73c>
  55dc58:	e1a01008 	mov	r1, r8
  55dc5c:	e1a00007 	mov	r0, r7
  55dc60:	ebf84cd3 	bl	370fb4 <_ZN3glf11GlobalsBaseD1Ev-0x594>
  55dc64:	eaffff94 	b	55dabc <_ZN16TrackingLogEntry4loadER10FileStream+0x568>
  55dc68:	e1a07008 	mov	r7, r8
  55dc6c:	e457300c 	ldrb	r3, [r7], #-12
  55dc70:	e5c03000 	strb	r3, [r0]
  55dc74:	eaffff63 	b	55da08 <_ZN16TrackingLogEntry4loadER10FileStream+0x4b4>
  55dc78:	e5d82000 	ldrb	r2, [r8]
  55dc7c:	e5c0200c 	strb	r2, [r0, #12]
  55dc80:	eafffeda 	b	55d7f0 <_ZN16TrackingLogEntry4loadER10FileStream+0x29c>
  55dc84:	e5d83000 	ldrb	r3, [r8]
  55dc88:	e5c0300c 	strb	r3, [r0, #12]
  55dc8c:	eaffff15 	b	55d8e8 <_ZN16TrackingLogEntry4loadER10FileStream+0x394>
  55dc90:	e5d83000 	ldrb	r3, [r8]
  55dc94:	e5c0300c 	strb	r3, [r0, #12]
  55dc98:	eaffff87 	b	55dabc <_ZN16TrackingLogEntry4loadER10FileStream+0x568>
  55dc9c:	e28a0008 	add	r0, sl, #8	; 0x8
  55dca0:	e3e01000 	mvn	r1, #0	; 0x0
  55dca4:	eb1c988d 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  55dca8:	e1500009 	cmp	r0, r9
  55dcac:	caffff4a 	bgt	55d9dc <_ZN16TrackingLogEntry4loadER10FileStream+0x488>
  55dcb0:	e1a0000a 	mov	r0, sl
  55dcb4:	e1a01009 	mov	r1, r9
  55dcb8:	ebf8b9b0 	bl	38c380 <_Z10CustomFreePvi>
  55dcbc:	eaffff46 	b	55d9dc <_ZN16TrackingLogEntry4loadER10FileStream+0x488>
  55dcc0:	e59f006c 	ldr	r0, [pc, #108]	; 55dd34 <_ZN16TrackingLogEntry4loadER10FileStream+0x7e0>
  55dcc4:	e08f0000 	add	r0, pc, r0
  55dcc8:	eb1b6e18 	bl	c39530 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x13f4>
  55dccc:	e59f0064 	ldr	r0, [pc, #100]	; 55dd38 <_ZN16TrackingLogEntry4loadER10FileStream+0x7e4>
  55dcd0:	e08f0000 	add	r0, pc, r0
  55dcd4:	eb1b6e15 	bl	c39530 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x13f4>
  55dcd8:	e59f005c 	ldr	r0, [pc, #92]	; 55dd3c <_ZN16TrackingLogEntry4loadER10FileStream+0x7e8>
  55dcdc:	e08f0000 	add	r0, pc, r0
  55dce0:	eb1b6e12 	bl	c39530 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x13f4>
  55dce4:	e2870008 	add	r0, r7, #8	; 0x8
  55dce8:	e3e01000 	mvn	r1, #0	; 0x0
  55dcec:	eb1c987b 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  55dcf0:	e3500000 	cmp	r0, #0	; 0x0
  55dcf4:	caffff45 	bgt	55da10 <_ZN16TrackingLogEntry4loadER10FileStream+0x4bc>
  55dcf8:	e1a00007 	mov	r0, r7
  55dcfc:	e3a01000 	mov	r1, #0	; 0x0
  55dd00:	ebf8b99e 	bl	38c380 <_Z10CustomFreePvi>
  55dd04:	eaffff41 	b	55da10 <_ZN16TrackingLogEntry4loadER10FileStream+0x4bc>
  55dd08:	e59f0030 	ldr	r0, [pc, #48]	; 55dd40 <_ZN16TrackingLogEntry4loadER10FileStream+0x7ec>
  55dd0c:	e08f0000 	add	r0, pc, r0
  55dd10:	eb1b6e06 	bl	c39530 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x13f4>
  55dd14:	e59f0028 	ldr	r0, [pc, #40]	; 55dd44 <_ZN16TrackingLogEntry4loadER10FileStream+0x7f0>
  55dd18:	e08f0000 	add	r0, pc, r0
  55dd1c:	eb1b6e03 	bl	c39530 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x13f4>
  55dd20:	e59f0020 	ldr	r0, [pc, #32]	; 55dd48 <_ZN16TrackingLogEntry4loadER10FileStream+0x7f4>
  55dd24:	e08f0000 	add	r0, pc, r0
  55dd28:	eb1b6e00 	bl	c39530 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x13f4>
  55dd2c:	00927ee0 	.word	0x00927ee0
  55dd30:	000041b8 	.word	0x000041b8
  55dd34:	007d0618 	.word	0x007d0618
  55dd38:	007d060c 	.word	0x007d060c
  55dd3c:	007d07e0 	.word	0x007d07e0
  55dd40:	007d05d0 	.word	0x007d05d0
  55dd44:	007cf098 	.word	0x007cf098
  55dd48:	007d09a8 	.word	0x007d09a8
