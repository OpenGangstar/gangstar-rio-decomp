/* _ZN9Character16checkDestinationEv
 * Character::checkDestination()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 8094
 * Address: 0x00571620  Size: 0x1e24
 * Instruction mode: ARM
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Character; source candidate from embedded path
 * Source file candidate: Character.cpp
 * Section: .text
 * Alias symbol indices: 8094
 * Status: analysis listing
 */

00571620 <_ZN9Character16checkDestinationEv>:
  571620:	e92d4ff0 	push	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
  571624:	ed2d8b10 	vstmdb	sp!, {d8-d15}
  571628:	e1a04000 	mov	r4, r0
  57162c:	e24ddfb5 	sub	sp, sp, #724	; 0x2d4
  571630:	e590b838 	ldr	fp, [r0, #2104]
  571634:	eb001156 	bl	575b94 <_ZN9Character31setDestinationFromAIDestinationEv>
  571638:	e594c02c 	ldr	ip, [r4, #44]
  57163c:	e59f5410 	ldr	r5, [pc, #1040]	; 571a54 <_ZN9Character16checkDestinationEv+0x434>
  571640:	e59c3058 	ldr	r3, [ip, #88]
  571644:	e08f5005 	add	r5, pc, r5
  571648:	e3530000 	cmp	r3, #0	; 0x0
  57164c:	da000107 	ble	571a70 <_ZN9Character16checkDestinationEv+0x450>
  571650:	e30038b8 	movw	r3, #2232	; 0x8b8
  571654:	e3a06c01 	mov	r6, #256	; 0x100
  571658:	e3a07000 	mov	r7, #0	; 0x0
  57165c:	e18320d4 	ldrd	r2, [r3, r4]
  571660:	e0020006 	and	r0, r2, r6
  571664:	e0031007 	and	r1, r3, r7
  571668:	e3500c01 	cmp	r0, #256	; 0x100
  57166c:	0a000141 	beq	571b78 <_ZN9Character16checkDestinationEv+0x558>
  571670:	e3a06064 	mov	r6, #100	; 0x64
  571674:	ed9fcaf5 	flds	s24, [pc, #980]
  571678:	e3a08601 	mov	r8, #1048576	; 0x100000
  57167c:	e3a09000 	mov	r9, #0	; 0x0
  571680:	e0020008 	and	r0, r2, r8
  571684:	e0031009 	and	r1, r3, r9
  571688:	e3500601 	cmp	r0, #1048576	; 0x100000
  57168c:	0a000135 	beq	571b68 <_ZN9Character16checkDestinationEv+0x548>
  571690:	ed9fbaf2 	flds	s22, [pc, #968]
  571694:	eddf8af1 	flds	s17, [pc, #964]
  571698:	edcd8aaf 	fsts	s17, [sp, #700]
  57169c:	edcd8ab0 	fsts	s17, [sp, #704]
  5716a0:	edcd8ab1 	fsts	s17, [sp, #708]
  5716a4:	edcd8aac 	fsts	s17, [sp, #688]
  5716a8:	edcd8aad 	fsts	s17, [sp, #692]
  5716ac:	edcd8aae 	fsts	s17, [sp, #696]
  5716b0:	e59c3058 	ldr	r3, [ip, #88]
  5716b4:	e1a0700c 	mov	r7, ip
  5716b8:	e3530000 	cmp	r3, #0	; 0x0
  5716bc:	da0003b9 	ble	5725a8 <_ZN9Character16checkDestinationEv+0xf88>
  5716c0:	e5dc3085 	ldrb	r3, [ip, #133]
  5716c4:	e3530000 	cmp	r3, #0	; 0x0
  5716c8:	0a0000f8 	beq	571ab0 <_ZN9Character16checkDestinationEv+0x490>
  5716cc:	e597805c 	ldr	r8, [r7, #92]
  5716d0:	e3580000 	cmp	r8, #0	; 0x0
  5716d4:	1a0002fd 	bne	5722d0 <_ZN9Character16checkDestinationEv+0xcb0>
  5716d8:	e5943000 	ldr	r3, [r4]
  5716dc:	e28d0fa6 	add	r0, sp, #664	; 0x298
  5716e0:	e1a01004 	mov	r1, r4
  5716e4:	e1a0e00f 	mov	lr, pc
  5716e8:	e593f06c 	ldr	pc, [r3, #108]
  5716ec:	eddd6aa7 	flds	s13, [sp, #668]
  5716f0:	eddd7aa6 	flds	s15, [sp, #664]
  5716f4:	ed9d6aa8 	flds	s12, [sp, #672]
  5716f8:	ed9f7ad8 	flds	s14, [pc, #864]
  5716fc:	ee777a87 	fadds	s15, s15, s14
  571700:	e594302c 	ldr	r3, [r4, #44]
  571704:	ee367a87 	fadds	s14, s13, s14
  571708:	eddf6ad2 	flds	s13, [pc, #840]
  57170c:	edcd7aaf 	fsts	s15, [sp, #700]
  571710:	ee766a26 	fadds	s13, s12, s13
  571714:	ed8d7ab0 	fsts	s14, [sp, #704]
  571718:	edcd6ab1 	fsts	s13, [sp, #708]
  57171c:	edc37a1e 	fsts	s15, [r3, #120]
  571720:	eddd7ab0 	flds	s15, [sp, #704]
  571724:	edc37a1f 	fsts	s15, [r3, #124]
  571728:	eddd7ab1 	flds	s15, [sp, #708]
  57172c:	edc37a20 	fsts	s15, [r3, #128]
  571730:	e594702c 	ldr	r7, [r4, #44]
  571734:	e5d76085 	ldrb	r6, [r7, #133]
  571738:	e3560000 	cmp	r6, #0	; 0x0
  57173c:	0a000488 	beq	572964 <_ZN9Character16checkDestinationEv+0x1344>
  571740:	e597805c 	ldr	r8, [r7, #92]
  571744:	e28d6f9d 	add	r6, sp, #628	; 0x274
  571748:	e1a00006 	mov	r0, r6
  57174c:	e1a01004 	mov	r1, r4
  571750:	e5943000 	ldr	r3, [r4]
  571754:	e1a0e00f 	mov	lr, pc
  571758:	e593f06c 	ldr	pc, [r3, #108]
  57175c:	e1a01007 	mov	r1, r7
  571760:	e1a03006 	mov	r3, r6
  571764:	e1a02008 	mov	r2, r8
  571768:	e28d0f9a 	add	r0, sp, #616	; 0x268
  57176c:	e3a0c001 	mov	ip, #1	; 0x1
  571770:	e58dc000 	str	ip, [sp]
  571774:	ebf9b42f 	bl	3de838 <_ZN16PhysicAttributes10GetPathPosEiN6glitch4core8vector3dIfEEb>
  571778:	ed9f7ab8 	flds	s14, [pc, #736]
  57177c:	eddd7a9a 	flds	s15, [sp, #616]
  571780:	eddd8a9b 	flds	s17, [sp, #620]
  571784:	ee777a87 	fadds	s15, s15, s14
  571788:	eddf6ab2 	flds	s13, [pc, #712]
  57178c:	ed9d6a9c 	flds	s12, [sp, #624]
  571790:	e30038b8 	movw	r3, #2232	; 0x8b8
  571794:	e3a06c01 	mov	r6, #256	; 0x100
  571798:	e3a07000 	mov	r7, #0	; 0x0
  57179c:	e18400d3 	ldrd	r0, [r4, r3]
  5717a0:	e0002006 	and	r2, r0, r6
  5717a4:	e0013007 	and	r3, r1, r7
  5717a8:	e3520c01 	cmp	r2, #256	; 0x100
  5717ac:	ee387a87 	fadds	s14, s17, s14
  5717b0:	edcd7aac 	fsts	s15, [sp, #688]
  5717b4:	ee766a26 	fadds	s13, s12, s13
  5717b8:	ed8d7aad 	fsts	s14, [sp, #692]
  5717bc:	edcd6aae 	fsts	s13, [sp, #696]
  5717c0:	0a0003fb 	beq	5727b4 <_ZN9Character16checkDestinationEv+0x1194>
  5717c4:	ed9d9aaf 	flds	s18, [sp, #700]
  5717c8:	eddd8ab0 	flds	s17, [sp, #704]
  5717cc:	ee778a68 	fsubs	s17, s14, s17
  5717d0:	ed9f8aa2 	flds	s16, [pc, #648]
  5717d4:	e28d2e22 	add	r2, sp, #544	; 0x220
  5717d8:	ed8d8a8e 	fsts	s16, [sp, #568]
  5717dc:	e58d2028 	str	r2, [sp, #40]
  5717e0:	ed8d8a8f 	fsts	s16, [sp, #572]
  5717e4:	e3a03000 	mov	r3, #0	; 0x0
  5717e8:	ed8d8a90 	fsts	s16, [sp, #576]
  5717ec:	e58d32cc 	str	r3, [sp, #716]
  5717f0:	ed8d8a8b 	fsts	s16, [sp, #556]
  5717f4:	ed8d8a8c 	fsts	s16, [sp, #560]
  5717f8:	ed8d8a8d 	fsts	s16, [sp, #564]
  5717fc:	e1a00002 	mov	r0, r2
  571800:	e5943000 	ldr	r3, [r4]
  571804:	e1a01004 	mov	r1, r4
  571808:	ee28aaa8 	fmuls	s20, s17, s17
  57180c:	ee379ac9 	fsubs	s18, s15, s18
  571810:	e1a0e00f 	mov	lr, pc
  571814:	e593f06c 	ldr	pc, [r3, #108]
  571818:	e594302c 	ldr	r3, [r4, #44]
  57181c:	edd3ba18 	flds	s23, [r3, #96]
  571820:	e593e05c 	ldr	lr, [r3, #92]
  571824:	e58de02c 	str	lr, [sp, #44]
  571828:	ee09aa09 	fmacs	s20, s18, s18
  57182c:	ee3aaa08 	fadds	s20, s20, s16
  571830:	eeb1aaca 	fsqrts	s20, s20
  571834:	eeb4aa48 	fcmps	s20, s16
  571838:	eef1fa10 	fmstat
  57183c:	1a000287 	bne	572260 <_ZN9Character16checkDestinationEv+0xc40>
  571840:	eef77a00 	fconsts	s15, #112
  571844:	edc37a18 	fsts	s15, [r3, #96]
  571848:	e594302c 	ldr	r3, [r4, #44]
  57184c:	ed937a18 	flds	s14, [r3, #96]
  571850:	eef07a47 	fcpys	s15, s14
  571854:	e5932058 	ldr	r2, [r3, #88]
  571858:	e3520000 	cmp	r2, #0	; 0x0
  57185c:	da0002ee 	ble	57241c <_ZN9Character16checkDestinationEv+0xdfc>
  571860:	eeb78a00 	fconsts	s16, #112
  571864:	e28d6f79 	add	r6, sp, #484	; 0x1e4
  571868:	e28d7f76 	add	r7, sp, #472	; 0x1d8
  57186c:	e3a08001 	mov	r8, #1	; 0x1
  571870:	eddf9a7a 	flds	s19, [pc, #488]
  571874:	eddfaa77 	flds	s21, [pc, #476]
  571878:	eef47ac8 	fcmpes	s15, s16
  57187c:	eef1fa10 	fmstat
  571880:	aa0000c9 	bge	571bac <_ZN9Character16checkDestinationEv+0x58c>
  571884:	eef57ac0 	fcmpezs	s15
  571888:	ed9f7a74 	flds	s14, [pc, #464]
  57188c:	e3a00004 	mov	r0, #4	; 0x4
  571890:	e3a01000 	mov	r1, #0	; 0x0
  571894:	eef1fa10 	fmstat
  571898:	4ddf7a70 	fldsmi	s15, [pc, #448]
  57189c:	4dc37a18 	fstsmi	s15, [r3, #96]
  5718a0:	4594302c 	ldrmi	r3, [r4, #44]
  5718a4:	ed9d8ab1 	flds	s16, [sp, #708]
  5718a8:	4dd37a18 	fldsmi	s15, [r3, #96]
  5718ac:	ee078a87 	fmacs	s16, s15, s14
  5718b0:	eddd9aaf 	flds	s19, [sp, #700]
  5718b4:	edddaab0 	flds	s21, [sp, #704]
  5718b8:	ed9d7a8a 	flds	s14, [sp, #552]
  5718bc:	e30038b8 	movw	r3, #2232	; 0x8b8
  5718c0:	e18460d3 	ldrd	r6, [r4, r3]
  5718c4:	e0062000 	and	r2, r6, r0
  5718c8:	e0073001 	and	r3, r7, r1
  5718cc:	ee479a89 	fmacs	s19, s15, s18
  5718d0:	ee47aaa8 	fmacs	s21, s15, s17
  5718d4:	edcd9a6d 	fsts	s19, [sp, #436]
  5718d8:	eeb47ac8 	fcmpes	s14, s16
  5718dc:	edcdaa6e 	fsts	s21, [sp, #440]
  5718e0:	eef1fa10 	fmstat
  5718e4:	deb07a48 	fcpysle	s14, s16
  5718e8:	e3520004 	cmp	r2, #4	; 0x4
  5718ec:	ee3b7a07 	fadds	s14, s22, s14
  5718f0:	ed8d7a8a 	fsts	s14, [sp, #552]
  5718f4:	ed8d7a6f 	fsts	s14, [sp, #444]
  5718f8:	0a000081 	beq	571b04 <_ZN9Character16checkDestinationEv+0x4e4>
  5718fc:	eef07a69 	fcpys	s15, s19
  571900:	e3a08000 	mov	r8, #0	; 0x0
  571904:	ed9d7a88 	flds	s14, [sp, #544]
  571908:	ee777ac7 	fsubs	s15, s15, s14
  57190c:	eddd6a6e 	flds	s13, [sp, #440]
  571910:	ed9d7a89 	flds	s14, [sp, #548]
  571914:	e3a0c000 	mov	ip, #0	; 0x0
  571918:	e1a00004 	mov	r0, r4
  57191c:	e1a0300c 	mov	r3, ip
  571920:	e59d1028 	ldr	r1, [sp, #40]
  571924:	e28d2f6a 	add	r2, sp, #424	; 0x1a8
  571928:	e3a0e001 	mov	lr, #1	; 0x1
  57192c:	e58dc000 	str	ip, [sp]
  571930:	e28d6f8e 	add	r6, sp, #568	; 0x238
  571934:	e58dc004 	str	ip, [sp, #4]
  571938:	e28d7fb3 	add	r7, sp, #716	; 0x2cc
  57193c:	e58de008 	str	lr, [sp, #8]
  571940:	e58dc00c 	str	ip, [sp, #12]
  571944:	e58d6010 	str	r6, [sp, #16]
  571948:	ee367ac7 	fsubs	s14, s13, s14
  57194c:	edcd7a6a 	fsts	s15, [sp, #424]
  571950:	eddd6a6f 	flds	s13, [sp, #444]
  571954:	eddd7a8a 	flds	s15, [sp, #552]
  571958:	e58d7014 	str	r7, [sp, #20]
  57195c:	e58dc018 	str	ip, [sp, #24]
  571960:	ee767ae7 	fsubs	s15, s13, s15
  571964:	ed8d7a6b 	fsts	s14, [sp, #428]
  571968:	edcd7a6c 	fsts	s15, [sp, #432]
  57196c:	ebf96c18 	bl	3cc9d4 <_ZN11LevelObject7TestRayERKN6glitch4core8vector3dIfEES3_bbbbPS3_S6_PP9b2FixturePi>
  571970:	e3500000 	cmp	r0, #0	; 0x0
  571974:	0a0000c7 	beq	571c98 <_ZN9Character16checkDestinationEv+0x678>
  571978:	e59d22cc 	ldr	r2, [sp, #716]
  57197c:	e3520000 	cmp	r2, #0	; 0x0
  571980:	135b0000 	cmpne	fp, #0	; 0x0
  571984:	0a000008 	beq	5719ac <_ZN9Character16checkDestinationEv+0x38c>
  571988:	e3580000 	cmp	r8, #0	; 0x0
  57198c:	0a000402 	beq	57299c <_ZN9Character16checkDestinationEv+0x137c>
  571990:	e1a0000b 	mov	r0, fp
  571994:	e59b3000 	ldr	r3, [fp]
  571998:	e5925020 	ldr	r5, [r2, #32]
  57199c:	e1a0e00f 	mov	lr, pc
  5719a0:	e593f08c 	ldr	pc, [r3, #140]
  5719a4:	e1550000 	cmp	r5, r0
  5719a8:	0a000002 	beq	5719b8 <_ZN9Character16checkDestinationEv+0x398>
  5719ac:	e594302c 	ldr	r3, [r4, #44]
  5719b0:	e3a02000 	mov	r2, #0	; 0x0
  5719b4:	e5c32064 	strb	r2, [r3, #100]
  5719b8:	ee193a90 	fmrs	r3, s19
  5719bc:	ee180a10 	fmrs	r0, s16
  5719c0:	e584385c 	str	r3, [r4, #2140]
  5719c4:	ee1aea90 	fmrs	lr, s21
  5719c8:	e5840864 	str	r0, [r4, #2148]
  5719cc:	e3a06c01 	mov	r6, #256	; 0x100
  5719d0:	e584e860 	str	lr, [r4, #2144]
  5719d4:	e3a07000 	mov	r7, #0	; 0x0
  5719d8:	e594302c 	ldr	r3, [r4, #44]
  5719dc:	eddd7a6d 	flds	s15, [sp, #436]
  5719e0:	edc37a1e 	fsts	s15, [r3, #120]
  5719e4:	eddd7a6e 	flds	s15, [sp, #440]
  5719e8:	edc37a1f 	fsts	s15, [r3, #124]
  5719ec:	eddd7a6f 	flds	s15, [sp, #444]
  5719f0:	edc37a20 	fsts	s15, [r3, #128]
  5719f4:	e30038b8 	movw	r3, #2232	; 0x8b8
  5719f8:	e18320d4 	ldrd	r2, [r3, r4]
  5719fc:	e0020006 	and	r0, r2, r6
  571a00:	e0031007 	and	r1, r3, r7
  571a04:	e3500c01 	cmp	r0, #256	; 0x100
  571a08:	1a00000b 	bne	571a3c <_ZN9Character16checkDestinationEv+0x41c>
  571a0c:	e3510000 	cmp	r1, #0	; 0x0
  571a10:	1a000009 	bne	571a3c <_ZN9Character16checkDestinationEv+0x41c>
  571a14:	e3a06502 	mov	r6, #8388608	; 0x800000
  571a18:	e3a07000 	mov	r7, #0	; 0x0
  571a1c:	e0020006 	and	r0, r2, r6
  571a20:	e0031007 	and	r1, r3, r7
  571a24:	e3500502 	cmp	r0, #8388608	; 0x800000
  571a28:	1a000003 	bne	571a3c <_ZN9Character16checkDestinationEv+0x41c>
  571a2c:	e3510000 	cmp	r1, #0	; 0x0
  571a30:	0594302c 	ldreq	r3, [r4, #44]
  571a34:	03a02001 	moveq	r2, #1	; 0x1
  571a38:	05c32084 	strbeq	r2, [r3, #132]
  571a3c:	e1a00004 	mov	r0, r4
  571a40:	eb0086e0 	bl	5935c8 <_ZNK9Character21hasReachedDestinationEv>
  571a44:	e3500000 	cmp	r0, #0	; 0x0
  571a48:	1a00000c 	bne	571a80 <_ZN9Character16checkDestinationEv+0x460>
  571a4c:	ea000004 	b	571a64 <_ZN9Character16checkDestinationEv+0x444>
  571a50:	42c80000 	.word	0x42c80000
  571a54:	00913e60 	.word	0x00913e60
  571a58:	42480000 	.word	0x42480000
  571a5c:	43fa0000 	.word	0x43fa0000
  571a60:	00000000 	.word	0x00000000
  571a64:	e28ddfb5 	add	sp, sp, #724	; 0x2d4
  571a68:	ecbd8b10 	vldmia	sp!, {d8-d15}
  571a6c:	e8bd8ff0 	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
  571a70:	e5943914 	ldr	r3, [r4, #2324]
  571a74:	e3530000 	cmp	r3, #0	; 0x0
  571a78:	1afffef4 	bne	571650 <_ZN9Character16checkDestinationEv+0x30>
  571a7c:	eaffffee 	b	571a3c <_ZN9Character16checkDestinationEv+0x41c>
  571a80:	e30038b8 	movw	r3, #2232	; 0x8b8
  571a84:	e3a06c01 	mov	r6, #256	; 0x100
  571a88:	e3a07000 	mov	r7, #0	; 0x0
  571a8c:	e18320d4 	ldrd	r2, [r3, r4]
  571a90:	e0020006 	and	r0, r2, r6
  571a94:	e0031007 	and	r1, r3, r7
  571a98:	e3500c01 	cmp	r0, #256	; 0x100
  571a9c:	0a00024c 	beq	5723d4 <_ZN9Character16checkDestinationEv+0xdb4>
  571aa0:	e1a00004 	mov	r0, r4
  571aa4:	e3a01000 	mov	r1, #0	; 0x0
  571aa8:	eb0088b7 	bl	593d8c <_ZN9Character14hasDestinationEb>
  571aac:	eaffffec 	b	571a64 <_ZN9Character16checkDestinationEv+0x444>
  571ab0:	e59c805c 	ldr	r8, [ip, #92]
  571ab4:	e358002d 	cmp	r8, #45	; 0x2d
  571ab8:	daffff04 	ble	5716d0 <_ZN9Character16checkDestinationEv+0xb0>
  571abc:	e1a00004 	mov	r0, r4
  571ac0:	ebffbaac 	bl	560578 <_ZNK9Character9isDrivingEv>
  571ac4:	e3500000 	cmp	r0, #0	; 0x0
  571ac8:	1a00056d 	bne	573084 <_ZN9Character16checkDestinationEv+0x1a64>
  571acc:	e3a0c001 	mov	ip, #1	; 0x1
  571ad0:	e1a02006 	mov	r2, r6
  571ad4:	e1a0300c 	mov	r3, ip
  571ad8:	e1a00004 	mov	r0, r4
  571adc:	e28d1fa9 	add	r1, sp, #676	; 0x2a4
  571ae0:	ed5f7a22 	flds	s15, [pc, #-136]
  571ae4:	e58dc000 	str	ip, [sp]
  571ae8:	edcd7aab 	fsts	s15, [sp, #684]
  571aec:	e58dc004 	str	ip, [sp, #4]
  571af0:	edcd7aa9 	fsts	s15, [sp, #676]
  571af4:	edcd7aaa 	fsts	s15, [sp, #680]
  571af8:	ebfffdfd 	bl	5712f4 <_ZN9Character14setDestinationERKN6glitch4core8vector3dIfEEibbb>
  571afc:	e594702c 	ldr	r7, [r4, #44]
  571b00:	eafffef1 	b	5716cc <_ZN9Character16checkDestinationEv+0xac>
  571b04:	e3530000 	cmp	r3, #0	; 0x0
  571b08:	1affff7b 	bne	5718fc <_ZN9Character16checkDestinationEv+0x2dc>
  571b0c:	e1a00004 	mov	r0, r4
  571b10:	ebffba98 	bl	560578 <_ZNK9Character9isDrivingEv>
  571b14:	e3500000 	cmp	r0, #0	; 0x0
  571b18:	0a0004a7 	beq	572dbc <_ZN9Character16checkDestinationEv+0x179c>
  571b1c:	e5943960 	ldr	r3, [r4, #2400]
  571b20:	e3530000 	cmp	r3, #0	; 0x0
  571b24:	0a0004a4 	beq	572dbc <_ZN9Character16checkDestinationEv+0x179c>
  571b28:	e593204c 	ldr	r2, [r3, #76]
  571b2c:	e3a06002 	mov	r6, #2	; 0x2
  571b30:	e3a07000 	mov	r7, #0	; 0x0
  571b34:	e1c281d8 	ldrd	r8, [r2, #24]
  571b38:	e0080006 	and	r0, r8, r6
  571b3c:	e0091007 	and	r1, r9, r7
  571b40:	e1902001 	orrs	r2, r0, r1
  571b44:	0a000004 	beq	571b5c <_ZN9Character16checkDestinationEv+0x53c>
  571b48:	e1a00003 	mov	r0, r3
  571b4c:	e5933000 	ldr	r3, [r3]
  571b50:	e1a0e00f 	mov	lr, pc
  571b54:	e593f140 	ldr	pc, [r3, #320]
  571b58:	e1a0b000 	mov	fp, r0
  571b5c:	eddd7a6d 	flds	s15, [sp, #436]
  571b60:	e3a08001 	mov	r8, #1	; 0x1
  571b64:	eaffff66 	b	571904 <_ZN9Character16checkDestinationEv+0x2e4>
  571b68:	e3510000 	cmp	r1, #0	; 0x0
  571b6c:	1afffec7 	bne	571690 <_ZN9Character16checkDestinationEv+0x70>
  571b70:	ed1fba48 	flds	s22, [pc, #-288]
  571b74:	eafffec6 	b	571694 <_ZN9Character16checkDestinationEv+0x74>
  571b78:	e3510000 	cmp	r1, #0	; 0x0
  571b7c:	1afffebb 	bne	571670 <_ZN9Character16checkDestinationEv+0x50>
  571b80:	e3a06502 	mov	r6, #8388608	; 0x800000
  571b84:	e3a07000 	mov	r7, #0	; 0x0
  571b88:	e0020006 	and	r0, r2, r6
  571b8c:	e0031007 	and	r1, r3, r7
  571b90:	e3500502 	cmp	r0, #8388608	; 0x800000
  571b94:	1afffeb5 	bne	571670 <_ZN9Character16checkDestinationEv+0x50>
  571b98:	e3510000 	cmp	r1, #0	; 0x0
  571b9c:	1afffeb3 	bne	571670 <_ZN9Character16checkDestinationEv+0x50>
  571ba0:	e3a06f7d 	mov	r6, #500	; 0x1f4
  571ba4:	ed1fca54 	flds	s24, [pc, #-336]
  571ba8:	eafffeb2 	b	571678 <_ZN9Character16checkDestinationEv+0x58>
  571bac:	e593c058 	ldr	ip, [r3, #88]
  571bb0:	e1a00006 	mov	r0, r6
  571bb4:	e593205c 	ldr	r2, [r3, #92]
  571bb8:	e1a01004 	mov	r1, r4
  571bbc:	e24cc001 	sub	ip, ip, #1	; 0x1
  571bc0:	e152000c 	cmp	r2, ip
  571bc4:	e282e001 	add	lr, r2, #1	; 0x1
  571bc8:	aa00002d 	bge	571c84 <_ZN9Character16checkDestinationEv+0x664>
  571bcc:	e583e05c 	str	lr, [r3, #92]
  571bd0:	e594a02c 	ldr	sl, [r4, #44]
  571bd4:	e5943000 	ldr	r3, [r4]
  571bd8:	e59a905c 	ldr	r9, [sl, #92]
  571bdc:	e1a0e00f 	mov	lr, pc
  571be0:	e593f06c 	ldr	pc, [r3, #108]
  571be4:	e1a0100a 	mov	r1, sl
  571be8:	e1a00007 	mov	r0, r7
  571bec:	e1a02009 	mov	r2, r9
  571bf0:	e1a03006 	mov	r3, r6
  571bf4:	e58d8000 	str	r8, [sp]
  571bf8:	ebf9b30e 	bl	3de838 <_ZN16PhysicAttributes10GetPathPosEiN6glitch4core8vector3dIfEEb>
  571bfc:	eddd7a77 	flds	s15, [sp, #476]
  571c00:	ee777aa9 	fadds	s15, s15, s19
  571c04:	eddd8aad 	flds	s17, [sp, #692]
  571c08:	edcd8ab0 	fsts	s17, [sp, #704]
  571c0c:	ed9d9a76 	flds	s18, [sp, #472]
  571c10:	ed9d7aac 	flds	s14, [sp, #688]
  571c14:	ed8d7aaf 	fsts	s14, [sp, #700]
  571c18:	eddd6aae 	flds	s13, [sp, #696]
  571c1c:	edcd6ab1 	fsts	s13, [sp, #708]
  571c20:	ee778ae8 	fsubs	s17, s15, s17
  571c24:	edcd7aad 	fsts	s15, [sp, #692]
  571c28:	ee399a29 	fadds	s18, s18, s19
  571c2c:	ee687aa8 	fmuls	s15, s17, s17
  571c30:	ed8d9aac 	fsts	s18, [sp, #688]
  571c34:	ee399a47 	fsubs	s18, s18, s14
  571c38:	ed9d7a78 	flds	s14, [sp, #480]
  571c3c:	ee497a09 	fmacs	s15, s18, s18
  571c40:	ee777aa9 	fadds	s15, s15, s19
  571c44:	eef17ae7 	fsqrts	s15, s15
  571c48:	ee377a2a 	fadds	s14, s14, s21
  571c4c:	eef57a40 	fcmpzs	s15
  571c50:	ed8d7aae 	fsts	s14, [sp, #696]
  571c54:	eef1fa10 	fmstat
  571c58:	0a000006 	beq	571c78 <_ZN9Character16checkDestinationEv+0x658>
  571c5c:	e594302c 	ldr	r3, [r4, #44]
  571c60:	ed937a18 	flds	s14, [r3, #96]
  571c64:	ee377a48 	fsubs	s14, s14, s16
  571c68:	ee277a0a 	fmuls	s14, s14, s20
  571c6c:	eeb0aa67 	fcpys	s20, s15
  571c70:	eec77a27 	fdivs	s15, s14, s15
  571c74:	edc37a18 	fsts	s15, [r3, #96]
  571c78:	e594302c 	ldr	r3, [r4, #44]
  571c7c:	edd37a18 	flds	s15, [r3, #96]
  571c80:	eafffefc 	b	571878 <_ZN9Character16checkDestinationEv+0x258>
  571c84:	eef77a00 	fconsts	s15, #112
  571c88:	edc37a18 	fsts	s15, [r3, #96]
  571c8c:	e594302c 	ldr	r3, [r4, #44]
  571c90:	edd37a18 	flds	s15, [r3, #96]
  571c94:	eafffefa 	b	571884 <_ZN9Character16checkDestinationEv+0x264>
  571c98:	e59d22cc 	ldr	r2, [sp, #716]
  571c9c:	e35b0000 	cmp	fp, #0	; 0x0
  571ca0:	13520000 	cmpne	r2, #0	; 0x0
  571ca4:	0a000005 	beq	571cc0 <_ZN9Character16checkDestinationEv+0x6a0>
  571ca8:	e3580000 	cmp	r8, #0	; 0x0
  571cac:	1a000332 	bne	57297c <_ZN9Character16checkDestinationEv+0x135c>
  571cb0:	e59b304c 	ldr	r3, [fp, #76]
  571cb4:	e5d33020 	ldrb	r3, [r3, #32]
  571cb8:	e3530000 	cmp	r3, #0	; 0x0
  571cbc:	0a00032e 	beq	57297c <_ZN9Character16checkDestinationEv+0x135c>
  571cc0:	e594302c 	ldr	r3, [r4, #44]
  571cc4:	eddd5a0b 	flds	s11, [sp, #44]
  571cc8:	eef87ae5 	fsitos	s15, s11
  571ccc:	e5932058 	ldr	r2, [r3, #88]
  571cd0:	e3520000 	cmp	r2, #0	; 0x0
  571cd4:	1a0001cd 	bne	572410 <_ZN9Character16checkDestinationEv+0xdf0>
  571cd8:	e5942914 	ldr	r2, [r4, #2324]
  571cdc:	e3520000 	cmp	r2, #0	; 0x0
  571ce0:	0a0001ca 	beq	572410 <_ZN9Character16checkDestinationEv+0xdf0>
  571ce4:	eefd7ae7 	ftosizs	s15, s15
  571ce8:	ee172a90 	fmrs	r2, s15
  571cec:	e5842924 	str	r2, [r4, #2340]
  571cf0:	e583205c 	str	r2, [r3, #92]
  571cf4:	ed5f7aa7 	flds	s15, [pc, #-668]
  571cf8:	e594302c 	ldr	r3, [r4, #44]
  571cfc:	edc3ba18 	fsts	s23, [r3, #96]
  571d00:	e594302c 	ldr	r3, [r4, #44]
  571d04:	e3a02000 	mov	r2, #0	; 0x0
  571d08:	edcd7a66 	fsts	s15, [sp, #408]
  571d0c:	edcd7a67 	fsts	s15, [sp, #412]
  571d10:	edcd7a68 	fsts	s15, [sp, #416]
  571d14:	edcd7a69 	fsts	s15, [sp, #420]
  571d18:	edcd7a64 	fsts	s15, [sp, #400]
  571d1c:	edcd7a65 	fsts	s15, [sp, #404]
  571d20:	e58d22cc 	str	r2, [sp, #716]
  571d24:	e284ee86 	add	lr, r4, #2144	; 0x860
  571d28:	e5d31064 	ldrb	r1, [r3, #100]
  571d2c:	e2840e85 	add	r0, r4, #2128	; 0x850
  571d30:	e28ee004 	add	lr, lr, #4	; 0x4
  571d34:	e280000c 	add	r0, r0, #12	; 0xc
  571d38:	e1510002 	cmp	r1, r2
  571d3c:	edde7a00 	flds	s15, [lr]
  571d40:	e2841e86 	add	r1, r4, #2144	; 0x860
  571d44:	eef0ba67 	fcpys	s23, s15
  571d48:	edd0aa00 	flds	s21, [r0]
  571d4c:	ed91ba00 	flds	s22, [r1]
  571d50:	1a00024b 	bne	572684 <_ZN9Character16checkDestinationEv+0x1064>
  571d54:	e2838078 	add	r8, r3, #120	; 0x78
  571d58:	e28d9f5b 	add	r9, sp, #364	; 0x16c
  571d5c:	e1a00009 	mov	r0, r9
  571d60:	e28d1f6d 	add	r1, sp, #436	; 0x1b4
  571d64:	e1a02008 	mov	r2, r8
  571d68:	e28daf8b 	add	sl, sp, #556	; 0x22c
  571d6c:	ebfa0abf 	bl	3f4870 <_ZNK6glitch4core8vector3dIfEmiERKS2_>
  571d70:	e3a0c000 	mov	ip, #0	; 0x0
  571d74:	e1a01008 	mov	r1, r8
  571d78:	e1a02009 	mov	r2, r9
  571d7c:	e1a0300c 	mov	r3, ip
  571d80:	e1a00004 	mov	r0, r4
  571d84:	e3a0e001 	mov	lr, #1	; 0x1
  571d88:	e58dc000 	str	ip, [sp]
  571d8c:	e98d5000 	stmib	sp, {ip, lr}
  571d90:	e58da00c 	str	sl, [sp, #12]
  571d94:	e58d6010 	str	r6, [sp, #16]
  571d98:	e58d7014 	str	r7, [sp, #20]
  571d9c:	e58dc018 	str	ip, [sp, #24]
  571da0:	ebf96b0b 	bl	3cc9d4 <_ZN11LevelObject7TestRayERKN6glitch4core8vector3dIfEES3_bbbbPS3_S6_PP9b2FixturePi>
  571da4:	e3500000 	cmp	r0, #0	; 0x0
  571da8:	1a000140 	bne	5722b0 <_ZN9Character16checkDestinationEv+0xc90>
  571dac:	e59d32cc 	ldr	r3, [sp, #716]
  571db0:	e3530000 	cmp	r3, #0	; 0x0
  571db4:	0affff20 	beq	571a3c <_ZN9Character16checkDestinationEv+0x41c>
  571db8:	eddd7a8f 	flds	s15, [sp, #572]
  571dbc:	eef17a67 	fnegs	s15, s15
  571dc0:	ed9d7a8e 	flds	s14, [sp, #568]
  571dc4:	ed8d7a65 	fsts	s14, [sp, #404]
  571dc8:	edcd7a64 	fsts	s15, [sp, #400]
  571dcc:	e5932024 	ldr	r2, [r3, #36]
  571dd0:	e5921004 	ldr	r1, [r2, #4]
  571dd4:	e3510001 	cmp	r1, #1	; 0x1
  571dd8:	0a00044e 	beq	572f18 <_ZN9Character16checkDestinationEv+0x18f8>
  571ddc:	ed1f7ae1 	flds	s14, [pc, #-900]
  571de0:	eef06a47 	fcpys	s13, s14
  571de4:	eef67a00 	fconsts	s15, #96
  571de8:	ed934a00 	flds	s8, [r3]
  571dec:	edd34a02 	flds	s9, [r3, #8]
  571df0:	edd35a03 	flds	s11, [r3, #12]
  571df4:	ed935a01 	flds	s10, [r3, #4]
  571df8:	e594302c 	ldr	r3, [r4, #44]
  571dfc:	ed936a1a 	flds	s12, [r3, #104]
  571e00:	ee268aa7 	fmuls	s16, s13, s15
  571e04:	ee746a24 	fadds	s13, s8, s9
  571e08:	ee168aa7 	fmscs	s16, s13, s15
  571e0c:	eefe6a00 	fconsts	s13, #224
  571e10:	ee679a26 	fmuls	s19, s14, s13
  571e14:	ee357a25 	fadds	s14, s10, s11
  571e18:	eeb48a46 	fcmps	s16, s12
  571e1c:	ee579a27 	fmscs	s19, s14, s15
  571e20:	eef1fa10 	fmstat
  571e24:	1a000003 	bne	571e38 <_ZN9Character16checkDestinationEv+0x818>
  571e28:	edd37a1b 	flds	s15, [r3, #108]
  571e2c:	eef49a67 	fcmps	s19, s15
  571e30:	eef1fa10 	fmstat
  571e34:	0a00000e 	beq	571e74 <_ZN9Character16checkDestinationEv+0x854>
  571e38:	ed838a1a 	fsts	s16, [r3, #104]
  571e3c:	edc39a1b 	fsts	s19, [r3, #108]
  571e40:	e59d32cc 	ldr	r3, [sp, #716]
  571e44:	edd37a03 	flds	s15, [r3, #12]
  571e48:	ed937a02 	flds	s14, [r3, #8]
  571e4c:	edd36a00 	flds	s13, [r3]
  571e50:	ee766a87 	fadds	s13, s13, s14
  571e54:	ed937a01 	flds	s14, [r3, #4]
  571e58:	e594302c 	ldr	r3, [r4, #44]
  571e5c:	ee377a27 	fadds	s14, s14, s15
  571e60:	eef67a00 	fconsts	s15, #96
  571e64:	ee277a27 	fmuls	s14, s14, s15
  571e68:	ee667aa7 	fmuls	s15, s13, s15
  571e6c:	ed837a1d 	fsts	s14, [r3, #116]
  571e70:	edc37a1c 	fsts	s15, [r3, #112]
  571e74:	e28d7f67 	add	r7, sp, #412	; 0x19c
  571e78:	e1a00007 	mov	r0, r7
  571e7c:	ebfa0a55 	bl	3f47d8 <_ZN6glitch4core8vector3dIfE9normalizeEv>
  571e80:	e594302c 	ldr	r3, [r4, #44]
  571e84:	e5d32064 	ldrb	r2, [r3, #100]
  571e88:	e3520000 	cmp	r2, #0	; 0x0
  571e8c:	1a000018 	bne	571ef4 <_ZN9Character16checkDestinationEv+0x8d4>
  571e90:	e3a01001 	mov	r1, #1	; 0x1
  571e94:	e5c31064 	strb	r1, [r3, #100]
  571e98:	ed9d7a88 	flds	s14, [sp, #544]
  571e9c:	eeb05a47 	fcpys	s10, s14
  571ea0:	eddd7a89 	flds	s15, [sp, #548]
  571ea4:	eddf6aea 	flds	s13, [pc, #936]
  571ea8:	e2843e86 	add	r3, r4, #2144	; 0x860
  571eac:	edd35a00 	flds	s11, [r3]
  571eb0:	e2840e85 	add	r0, r4, #2128	; 0x850
  571eb4:	e594302c 	ldr	r3, [r4, #44]
  571eb8:	ee185a26 	fmscs	s10, s16, s13
  571ebc:	e280000c 	add	r0, r0, #12	; 0xc
  571ec0:	ed906a00 	flds	s12, [r0]
  571ec4:	ee755ae7 	fsubs	s11, s11, s15
  571ec8:	ee597aa6 	fmscs	s15, s19, s13
  571ecc:	eef06a67 	fcpys	s13, s15
  571ed0:	ee657a85 	fmuls	s15, s11, s10
  571ed4:	ee367a47 	fsubs	s14, s12, s14
  571ed8:	ee577a26 	fmscs	s15, s14, s13
  571edc:	eef57ac0 	fcmpezs	s15
  571ee0:	eeb08a45 	fcpys	s16, s10
  571ee4:	eef1fa10 	fmstat
  571ee8:	45c31065 	strbmi	r1, [r3, #101]
  571eec:	55c32065 	strbpl	r2, [r3, #101]
  571ef0:	e594302c 	ldr	r3, [r4, #44]
  571ef4:	e5d33065 	ldrb	r3, [r3, #101]
  571ef8:	e3530000 	cmp	r3, #0	; 0x0
  571efc:	028d9e19 	addeq	r9, sp, #400	; 0x190
  571f00:	1a0003f9 	bne	572eec <_ZN9Character16checkDestinationEv+0x18cc>
  571f04:	e1a00004 	mov	r0, r4
  571f08:	ebffb99a 	bl	560578 <_ZNK9Character9isDrivingEv>
  571f0c:	e3500000 	cmp	r0, #0	; 0x0
  571f10:	0a00034f 	beq	572c54 <_ZN9Character16checkDestinationEv+0x1634>
  571f14:	e28d8f52 	add	r8, sp, #328	; 0x148
  571f18:	e3002000 	movw	r2, #0	; 0x0
  571f1c:	e1a00008 	mov	r0, r8
  571f20:	e1a01006 	mov	r1, r6
  571f24:	e3442248 	movt	r2, #16968	; 0x4248
  571f28:	e28dbf4f 	add	fp, sp, #316	; 0x13c
  571f2c:	ebfa0a42 	bl	3f483c <_ZNK6glitch4core8vector3dIfEmlEf>
  571f30:	e1a02008 	mov	r2, r8
  571f34:	e1a0100a 	mov	r1, sl
  571f38:	e1a0000b 	mov	r0, fp
  571f3c:	ebfa0a15 	bl	3f4798 <_ZNK6glitch4core8vector3dIfEplERKS2_>
  571f40:	e28d8e13 	add	r8, sp, #304	; 0x130
  571f44:	e3002000 	movw	r2, #0	; 0x0
  571f48:	e1a01007 	mov	r1, r7
  571f4c:	e1a00008 	mov	r0, r8
  571f50:	e3442348 	movt	r2, #17224	; 0x4348
  571f54:	e28d7f49 	add	r7, sp, #292	; 0x124
  571f58:	ebfa0a37 	bl	3f483c <_ZNK6glitch4core8vector3dIfEmlEf>
  571f5c:	e1a02008 	mov	r2, r8
  571f60:	e1a0100b 	mov	r1, fp
  571f64:	e1a00007 	mov	r0, r7
  571f68:	e28d8f46 	add	r8, sp, #280	; 0x118
  571f6c:	ebfa0a3f 	bl	3f4870 <_ZNK6glitch4core8vector3dIfEmiERKS2_>
  571f70:	e3002000 	movw	r2, #0	; 0x0
  571f74:	e1a01009 	mov	r1, r9
  571f78:	e1a00008 	mov	r0, r8
  571f7c:	e3442316 	movt	r2, #17174	; 0x4316
  571f80:	ebfa0a2d 	bl	3f483c <_ZNK6glitch4core8vector3dIfEmlEf>
  571f84:	e1a01007 	mov	r1, r7
  571f88:	e1a02008 	mov	r2, r8
  571f8c:	e28d0f43 	add	r0, sp, #268	; 0x10c
  571f90:	ebfa0a00 	bl	3f4798 <_ZNK6glitch4core8vector3dIfEplERKS2_>
  571f94:	ed9d7a44 	flds	s14, [sp, #272]
  571f98:	eddd7a45 	flds	s15, [sp, #276]
  571f9c:	eddd6a43 	flds	s13, [sp, #268]
  571fa0:	ee172a10 	fmrs	r2, s14
  571fa4:	ee161a90 	fmrs	r1, s13
  571fa8:	ee173a90 	fmrs	r3, s15
  571fac:	e584185c 	str	r1, [r4, #2140]
  571fb0:	e5842860 	str	r2, [r4, #2144]
  571fb4:	e5843864 	str	r3, [r4, #2148]
  571fb8:	e284ae85 	add	sl, r4, #2128	; 0x850
  571fbc:	e28d80b8 	add	r8, sp, #184	; 0xb8
  571fc0:	e28aa00c 	add	sl, sl, #12	; 0xc
  571fc4:	e59d2028 	ldr	r2, [sp, #40]
  571fc8:	e1a0100a 	mov	r1, sl
  571fcc:	e1a00008 	mov	r0, r8
  571fd0:	e3a07000 	mov	r7, #0	; 0x0
  571fd4:	e58d72c8 	str	r7, [sp, #712]
  571fd8:	ebfa0a24 	bl	3f4870 <_ZNK6glitch4core8vector3dIfEmiERKS2_>
  571fdc:	eebf7a00 	fconsts	s14, #240
  571fe0:	e594c02c 	ldr	ip, [r4, #44]
  571fe4:	eddd5a2f 	flds	s11, [sp, #188]
  571fe8:	eddd6a2e 	flds	s13, [sp, #184]
  571fec:	e28d2088 	add	r2, sp, #136	; 0x88
  571ff0:	e1a00008 	mov	r0, r8
  571ff4:	e28db0a0 	add	fp, sp, #160	; 0xa0
  571ff8:	e5dc3065 	ldrb	r3, [ip, #101]
  571ffc:	e28d9094 	add	r9, sp, #148	; 0x94
  572000:	e58d202c 	str	r2, [sp, #44]
  572004:	e1530007 	cmp	r3, r7
  572008:	eef77a00 	fconsts	s15, #112
  57200c:	0eb06a47 	fcpyseq	s12, s14
  572010:	1eb06a67 	fcpysne	s12, s15
  572014:	ee256a86 	fmuls	s12, s11, s12
  572018:	ed8d6a2e 	fsts	s12, [sp, #184]
  57201c:	e5dc3065 	ldrb	r3, [ip, #101]
  572020:	e1530007 	cmp	r3, r7
  572024:	1ef07a47 	fcpysne	s15, s14
  572028:	ee677aa6 	fmuls	s15, s15, s13
  57202c:	edcd7a2f 	fsts	s15, [sp, #188]
  572030:	ebfa09e8 	bl	3f47d8 <_ZN6glitch4core8vector3dIfE9normalizeEv>
  572034:	e1a01000 	mov	r1, r0
  572038:	e1a00004 	mov	r0, r4
  57203c:	e58d1024 	str	r1, [sp, #36]
  572040:	ebffb94c 	bl	560578 <_ZNK9Character9isDrivingEv>
  572044:	eef37a0e 	fconsts	s15, #62
  572048:	ed9f7a81 	flds	s14, [pc, #516]
  57204c:	e59d1024 	ldr	r1, [sp, #36]
  572050:	e1500007 	cmp	r0, r7
  572054:	e28d00ac 	add	r0, sp, #172	; 0xac
  572058:	0e172a90 	fmrseq	r2, s15
  57205c:	1e172a10 	fmrsne	r2, s14
  572060:	ebfa09f5 	bl	3f483c <_ZNK6glitch4core8vector3dIfEmlEf>
  572064:	e1a0000b 	mov	r0, fp
  572068:	e59d1028 	ldr	r1, [sp, #40]
  57206c:	e1a02008 	mov	r2, r8
  572070:	eddd7a2b 	flds	s15, [sp, #172]
  572074:	edcd7a2e 	fsts	s15, [sp, #184]
  572078:	eddd7a2c 	flds	s15, [sp, #176]
  57207c:	edcd7a2f 	fsts	s15, [sp, #188]
  572080:	eddd7a2d 	flds	s15, [sp, #180]
  572084:	edcd7a30 	fsts	s15, [sp, #192]
  572088:	ebfa09c2 	bl	3f4798 <_ZNK6glitch4core8vector3dIfEplERKS2_>
  57208c:	e59d1028 	ldr	r1, [sp, #40]
  572090:	e1a02008 	mov	r2, r8
  572094:	e1a00009 	mov	r0, r9
  572098:	ebfa09be 	bl	3f4798 <_ZNK6glitch4core8vector3dIfEplERKS2_>
  57209c:	e1a0100a 	mov	r1, sl
  5720a0:	e1a02009 	mov	r2, r9
  5720a4:	e59d002c 	ldr	r0, [sp, #44]
  5720a8:	ebfa09f0 	bl	3f4870 <_ZNK6glitch4core8vector3dIfEmiERKS2_>
  5720ac:	e1a0100b 	mov	r1, fp
  5720b0:	e59d202c 	ldr	r2, [sp, #44]
  5720b4:	e1a03007 	mov	r3, r7
  5720b8:	e1a00004 	mov	r0, r4
  5720bc:	e3a0c001 	mov	ip, #1	; 0x1
  5720c0:	e58d6010 	str	r6, [sp, #16]
  5720c4:	e58dc008 	str	ip, [sp, #8]
  5720c8:	e28dcfb2 	add	ip, sp, #712	; 0x2c8
  5720cc:	e58d7000 	str	r7, [sp]
  5720d0:	e58dc014 	str	ip, [sp, #20]
  5720d4:	e58d7004 	str	r7, [sp, #4]
  5720d8:	e58d700c 	str	r7, [sp, #12]
  5720dc:	e58d7018 	str	r7, [sp, #24]
  5720e0:	ebf96a3b 	bl	3cc9d4 <_ZN11LevelObject7TestRayERKN6glitch4core8vector3dIfEES3_bbbbPS3_S6_PP9b2FixturePi>
  5720e4:	e1500007 	cmp	r0, r7
  5720e8:	1a00003e 	bne	5721e8 <_ZN9Character16checkDestinationEv+0xbc8>
  5720ec:	e59d32c8 	ldr	r3, [sp, #712]
  5720f0:	e1530007 	cmp	r3, r7
  5720f4:	0a00003b 	beq	5721e8 <_ZN9Character16checkDestinationEv+0xbc8>
  5720f8:	e5932024 	ldr	r2, [r3, #36]
  5720fc:	e5921004 	ldr	r1, [r2, #4]
  572100:	e3510001 	cmp	r1, #1	; 0x1
  572104:	0a0003fd 	beq	573100 <_ZN9Character16checkDestinationEv+0x1ae0>
  572108:	eddf6a52 	flds	s13, [pc, #328]
  57210c:	eef07a66 	fcpys	s15, s13
  572110:	eeb67a00 	fconsts	s14, #96
  572114:	ed934a00 	flds	s8, [r3]
  572118:	edd34a02 	flds	s9, [r3, #8]
  57211c:	ed936a03 	flds	s12, [r3, #12]
  572120:	ed935a01 	flds	s10, [r3, #4]
  572124:	e594c02c 	ldr	ip, [r4, #44]
  572128:	eddc5a1a 	flds	s11, [ip, #104]
  57212c:	e1a0300c 	mov	r3, ip
  572130:	ee677a87 	fmuls	s15, s15, s14
  572134:	ee744a24 	fadds	s9, s8, s9
  572138:	ee547a87 	fmscs	s15, s9, s14
  57213c:	eefe4a00 	fconsts	s9, #224
  572140:	ee666aa4 	fmuls	s13, s13, s9
  572144:	ee356a06 	fadds	s12, s10, s12
  572148:	eef47a65 	fcmps	s15, s11
  57214c:	ee566a07 	fmscs	s13, s12, s14
  572150:	eef1fa10 	fmstat
  572154:	1a000003 	bne	572168 <_ZN9Character16checkDestinationEv+0xb48>
  572158:	ed9c7a1b 	flds	s14, [ip, #108]
  57215c:	eef46a47 	fcmps	s13, s14
  572160:	eef1fa10 	fmstat
  572164:	0a000017 	beq	5721c8 <_ZN9Character16checkDestinationEv+0xba8>
  572168:	e59d02cc 	ldr	r0, [sp, #716]
  57216c:	e5900020 	ldr	r0, [r0, #32]
  572170:	e59000a4 	ldr	r0, [r0, #164]
  572174:	e5900000 	ldr	r0, [r0]
  572178:	e3500000 	cmp	r0, #0	; 0x0
  57217c:	0a000001 	beq	572188 <_ZN9Character16checkDestinationEv+0xb68>
  572180:	e3510001 	cmp	r1, #1	; 0x1
  572184:	0a000498 	beq	5733ec <_ZN9Character16checkDestinationEv+0x1dcc>
  572188:	edc37a1a 	fsts	s15, [r3, #104]
  57218c:	edc36a1b 	fsts	s13, [r3, #108]
  572190:	e59d32c8 	ldr	r3, [sp, #712]
  572194:	edd37a03 	flds	s15, [r3, #12]
  572198:	ed937a02 	flds	s14, [r3, #8]
  57219c:	edd36a00 	flds	s13, [r3]
  5721a0:	ee766a87 	fadds	s13, s13, s14
  5721a4:	ed937a01 	flds	s14, [r3, #4]
  5721a8:	e594302c 	ldr	r3, [r4, #44]
  5721ac:	ee377a27 	fadds	s14, s14, s15
  5721b0:	eef67a00 	fconsts	s15, #96
  5721b4:	ee277a27 	fmuls	s14, s14, s15
  5721b8:	ee667aa7 	fmuls	s15, s13, s15
  5721bc:	ed837a1d 	fsts	s14, [r3, #116]
  5721c0:	edc37a1c 	fsts	s15, [r3, #112]
  5721c4:	e594c02c 	ldr	ip, [r4, #44]
  5721c8:	ee1a3a90 	fmrs	r3, s21
  5721cc:	ee1bea10 	fmrs	lr, s22
  5721d0:	e584385c 	str	r3, [r4, #2140]
  5721d4:	ee1b0a90 	fmrs	r0, s23
  5721d8:	e584e860 	str	lr, [r4, #2144]
  5721dc:	e3a03001 	mov	r3, #1	; 0x1
  5721e0:	e5840864 	str	r0, [r4, #2148]
  5721e4:	e5cc3084 	strb	r3, [ip, #132]
  5721e8:	eeb5aa40 	fcmpzs	s20
  5721ec:	eef1fa10 	fmstat
  5721f0:	1a0002c1 	bne	572cfc <_ZN9Character16checkDestinationEv+0x16dc>
  5721f4:	eef77a00 	fconsts	s15, #112
  5721f8:	e594302c 	ldr	r3, [r4, #44]
  5721fc:	edc37a18 	fsts	s15, [r3, #96]
  572200:	e594c02c 	ldr	ip, [r4, #44]
  572204:	ed9c7a18 	flds	s14, [ip, #96]
  572208:	eef07a47 	fcpys	s15, s14
  57220c:	e1a0300c 	mov	r3, ip
  572210:	e59c2058 	ldr	r2, [ip, #88]
  572214:	e3520000 	cmp	r2, #0	; 0x0
  572218:	da000351 	ble	572f64 <_ZN9Character16checkDestinationEv+0x1944>
  57221c:	eeb78a00 	fconsts	s16, #112
  572220:	e28d504c 	add	r5, sp, #76	; 0x4c
  572224:	e28d7040 	add	r7, sp, #64	; 0x40
  572228:	e3a06001 	mov	r6, #1	; 0x1
  57222c:	eddf8a09 	flds	s17, [pc, #36]
  572230:	ed9f9a09 	flds	s18, [pc, #36]
  572234:	eef47ac8 	fcmpes	s15, s16
  572238:	eef1fa10 	fmstat
  57223c:	aa000249 	bge	572b68 <_ZN9Character16checkDestinationEv+0x1548>
  572240:	eef57ac0 	fcmpezs	s15
  572244:	eef1fa10 	fmstat
  572248:	4ddf7a02 	fldsmi	s15, [pc, #8]
  57224c:	4dc37a18 	fstsmi	s15, [r3, #96]
  572250:	eafffdf9 	b	571a3c <_ZN9Character16checkDestinationEv+0x41c>
  572254:	42c80000 	.word	0x42c80000
  572258:	00000000 	.word	0x00000000
  57225c:	42480000 	.word	0x42480000
  572260:	e5d32085 	ldrb	r2, [r3, #133]
  572264:	e3520000 	cmp	r2, #0	; 0x0
  572268:	0a000031 	beq	572334 <_ZN9Character16checkDestinationEv+0xd14>
  57226c:	e5933058 	ldr	r3, [r3, #88]
  572270:	e3530000 	cmp	r3, #0	; 0x0
  572274:	da00002e 	ble	572334 <_ZN9Character16checkDestinationEv+0xd14>
  572278:	e1a00004 	mov	r0, r4
  57227c:	ebffb8bd 	bl	560578 <_ZNK9Character9isDrivingEv>
  572280:	e3500000 	cmp	r0, #0	; 0x0
  572284:	1a00021e 	bne	572b04 <_ZN9Character16checkDestinationEv+0x14e4>
  572288:	ed5f7a0f 	flds	s15, [pc, #-60]
  57228c:	eec77a8a 	fdivs	s15, s15, s20
  572290:	e594302c 	ldr	r3, [r4, #44]
  572294:	ed937a18 	flds	s14, [r3, #96]
  572298:	ee777a27 	fadds	s15, s14, s15
  57229c:	edc37a18 	fsts	s15, [r3, #96]
  5722a0:	e594302c 	ldr	r3, [r4, #44]
  5722a4:	ed937a18 	flds	s14, [r3, #96]
  5722a8:	eef07a47 	fcpys	s15, s14
  5722ac:	eafffd68 	b	571854 <_ZN9Character16checkDestinationEv+0x234>
  5722b0:	e594302c 	ldr	r3, [r4, #44]
  5722b4:	e5d33064 	ldrb	r3, [r3, #100]
  5722b8:	e3530000 	cmp	r3, #0	; 0x0
  5722bc:	0afffdde 	beq	571a3c <_ZN9Character16checkDestinationEv+0x41c>
  5722c0:	e2848e85 	add	r8, r4, #2128	; 0x850
  5722c4:	eddd7a67 	flds	s15, [sp, #412]
  5722c8:	e288800c 	add	r8, r8, #12	; 0xc
  5722cc:	ea000113 	b	572720 <_ZN9Character16checkDestinationEv+0x1100>
  5722d0:	e28d6fa3 	add	r6, sp, #652	; 0x28c
  5722d4:	e1a01004 	mov	r1, r4
  5722d8:	e1a00006 	mov	r0, r6
  5722dc:	e5943000 	ldr	r3, [r4]
  5722e0:	e1a0e00f 	mov	lr, pc
  5722e4:	e593f06c 	ldr	pc, [r3, #108]
  5722e8:	e1a01007 	mov	r1, r7
  5722ec:	e2482001 	sub	r2, r8, #1	; 0x1
  5722f0:	e1a03006 	mov	r3, r6
  5722f4:	e28d0d0a 	add	r0, sp, #640	; 0x280
  5722f8:	e3a0c001 	mov	ip, #1	; 0x1
  5722fc:	e58dc000 	str	ip, [sp]
  572300:	ebf9b14c 	bl	3de838 <_ZN16PhysicAttributes10GetPathPosEiN6glitch4core8vector3dIfEEb>
  572304:	ed5f7a2d 	flds	s15, [pc, #-180]
  572308:	ed9d7aa0 	flds	s14, [sp, #640]
  57230c:	ee377a27 	fadds	s14, s14, s15
  572310:	eddd6aa1 	flds	s13, [sp, #644]
  572314:	ed8d7aaf 	fsts	s14, [sp, #700]
  572318:	ee767aa7 	fadds	s15, s13, s15
  57231c:	ed1f7a32 	flds	s14, [pc, #-200]
  572320:	eddd6aa2 	flds	s13, [sp, #648]
  572324:	ee367a87 	fadds	s14, s13, s14
  572328:	edcd7ab0 	fsts	s15, [sp, #704]
  57232c:	ed8d7ab1 	fsts	s14, [sp, #708]
  572330:	eafffcfe 	b	571730 <_ZN9Character16checkDestinationEv+0x110>
  572334:	e28d7f85 	add	r7, sp, #532	; 0x214
  572338:	e5943000 	ldr	r3, [r4]
  57233c:	e1a01004 	mov	r1, r4
  572340:	e1a00007 	mov	r0, r7
  572344:	e28d6f7f 	add	r6, sp, #508	; 0x1fc
  572348:	e1a0e00f 	mov	lr, pc
  57234c:	e593f06c 	ldr	pc, [r3, #108]
  572350:	e1a01007 	mov	r1, r7
  572354:	e1a00006 	mov	r0, r6
  572358:	e28d2f82 	add	r2, sp, #520	; 0x208
  57235c:	ed5f7a42 	flds	s15, [pc, #-264]
  572360:	ed1f8a44 	flds	s16, [pc, #-272]
  572364:	edcd7a84 	fsts	s15, [sp, #528]
  572368:	ed8d8a82 	fsts	s16, [sp, #520]
  57236c:	ed8d8a83 	fsts	s16, [sp, #524]
  572370:	ebfa0908 	bl	3f4798 <_ZNK6glitch4core8vector3dIfEplERKS2_>
  572374:	e1a01006 	mov	r1, r6
  572378:	e28d0e1f 	add	r0, sp, #496	; 0x1f0
  57237c:	e28d2faf 	add	r2, sp, #700	; 0x2bc
  572380:	ebfa093a 	bl	3f4870 <_ZNK6glitch4core8vector3dIfEmiERKS2_>
  572384:	eddd6a7d 	flds	s13, [sp, #500]
  572388:	ee686aa6 	fmuls	s13, s17, s13
  57238c:	eddd5a7c 	flds	s11, [sp, #496]
  572390:	e594302c 	ldr	r3, [r4, #44]
  572394:	ed937a18 	flds	s14, [r3, #96]
  572398:	ee496a25 	fmacs	s13, s18, s11
  57239c:	eddd5a7e 	flds	s11, [sp, #504]
  5723a0:	ee456a88 	fmacs	s13, s11, s16
  5723a4:	ee2a6a0a 	fmuls	s12, s20, s20
  5723a8:	ee866a86 	fdivs	s12, s13, s12
  5723ac:	eecc6a0a 	fdivs	s13, s24, s20
  5723b0:	ee766a26 	fadds	s13, s12, s13
  5723b4:	eeb47ae6 	fcmpes	s14, s13
  5723b8:	eef07a47 	fcpys	s15, s14
  5723bc:	eef1fa10 	fmstat
  5723c0:	4dc36a18 	fstsmi	s13, [r3, #96]
  5723c4:	4594302c 	ldrmi	r3, [r4, #44]
  5723c8:	4d937a18 	fldsmi	s14, [r3, #96]
  5723cc:	4ef07a47 	fcpysmi	s15, s14
  5723d0:	eafffd1f 	b	571854 <_ZN9Character16checkDestinationEv+0x234>
  5723d4:	e3510000 	cmp	r1, #0	; 0x0
  5723d8:	1afffdb0 	bne	571aa0 <_ZN9Character16checkDestinationEv+0x480>
  5723dc:	e3a06502 	mov	r6, #8388608	; 0x800000
  5723e0:	e3a07000 	mov	r7, #0	; 0x0
  5723e4:	e0020006 	and	r0, r2, r6
  5723e8:	e0031007 	and	r1, r3, r7
  5723ec:	e3500502 	cmp	r0, #8388608	; 0x800000
  5723f0:	1afffdaa 	bne	571aa0 <_ZN9Character16checkDestinationEv+0x480>
  5723f4:	e3510000 	cmp	r1, #0	; 0x0
  5723f8:	1afffda8 	bne	571aa0 <_ZN9Character16checkDestinationEv+0x480>
  5723fc:	e1a00004 	mov	r0, r4
  572400:	eb008490 	bl	593648 <_ZNK9Character18getDrivingManeuverEv>
  572404:	e3500000 	cmp	r0, #0	; 0x0
  572408:	1afffd95 	bne	571a64 <_ZN9Character16checkDestinationEv+0x444>
  57240c:	eafffda3 	b	571aa0 <_ZN9Character16checkDestinationEv+0x480>
  572410:	eefd7ae7 	ftosizs	s15, s15
  572414:	ee172a90 	fmrs	r2, s15
  572418:	eafffe34 	b	571cf0 <_ZN9Character16checkDestinationEv+0x6d0>
  57241c:	e5942914 	ldr	r2, [r4, #2324]
  572420:	e3520000 	cmp	r2, #0	; 0x0
  572424:	0ef07a47 	fcpyseq	s15, s14
  572428:	0afffd15 	beq	571884 <_ZN9Character16checkDestinationEv+0x264>
  57242c:	eeb78a00 	fconsts	s16, #112
  572430:	e28d6f67 	add	r6, sp, #412	; 0x19c
  572434:	ed5f9a79 	flds	s19, [pc, #-484]
  572438:	ed5faa79 	flds	s21, [pc, #-484]
  57243c:	eef47ac8 	fcmpes	s15, s16
  572440:	e1a00004 	mov	r0, r4
  572444:	e1a01006 	mov	r1, r6
  572448:	eef1fa10 	fmstat
  57244c:	aa000017 	bge	5724b0 <_ZN9Character16checkDestinationEv+0xe90>
  572450:	e1a00004 	mov	r0, r4
  572454:	ebffb847 	bl	560578 <_ZNK9Character9isDrivingEv>
  572458:	e3500000 	cmp	r0, #0	; 0x0
  57245c:	0afffe0a 	beq	571c8c <_ZN9Character16checkDestinationEv+0x66c>
  572460:	e594302c 	ldr	r3, [r4, #44]
  572464:	e1a0c003 	mov	ip, r3
  572468:	e5932094 	ldr	r2, [r3, #148]
  57246c:	e5d2205c 	ldrb	r2, [r2, #92]
  572470:	e3520000 	cmp	r2, #0	; 0x0
  572474:	1a00029a 	bne	572ee4 <_ZN9Character16checkDestinationEv+0x18c4>
  572478:	e30038b8 	movw	r3, #2232	; 0x8b8
  57247c:	e3a00004 	mov	r0, #4	; 0x4
  572480:	e3a01000 	mov	r1, #0	; 0x0
  572484:	e18460d3 	ldrd	r6, [r4, r3]
  572488:	e0062000 	and	r2, r6, r0
  57248c:	e0073001 	and	r3, r7, r1
  572490:	e3520004 	cmp	r2, #4	; 0x4
  572494:	0a000339 	beq	573180 <_ZN9Character16checkDestinationEv+0x1b60>
  572498:	e5d4691c 	ldrb	r6, [r4, #2332]
  57249c:	e3560000 	cmp	r6, #0	; 0x0
  5724a0:	0a000274 	beq	572e78 <_ZN9Character16checkDestinationEv+0x1858>
  5724a4:	e1a0300c 	mov	r3, ip
  5724a8:	eddc7a18 	flds	s15, [ip, #96]
  5724ac:	eafffcf4 	b	571884 <_ZN9Character16checkDestinationEv+0x264>
  5724b0:	e5d4291c 	ldrb	r2, [r4, #2332]
  5724b4:	e3520000 	cmp	r2, #0	; 0x0
  5724b8:	0a00002b 	beq	57256c <_ZN9Character16checkDestinationEv+0xf4c>
  5724bc:	edcd9a67 	fsts	s19, [sp, #412]
  5724c0:	edcd9a68 	fsts	s19, [sp, #416]
  5724c4:	edcd9a69 	fsts	s19, [sp, #420]
  5724c8:	ebffddb1 	bl	569b94 <_ZN9Character12nextWaypointERN6glitch4core8vector3dIfEE>
  5724cc:	e594302c 	ldr	r3, [r4, #44]
  5724d0:	e5942924 	ldr	r2, [r4, #2340]
  5724d4:	e583205c 	str	r2, [r3, #92]
  5724d8:	eddd7a68 	flds	s15, [sp, #416]
  5724dc:	ee777aa9 	fadds	s15, s15, s19
  5724e0:	eddd8aad 	flds	s17, [sp, #692]
  5724e4:	edcd8ab0 	fsts	s17, [sp, #704]
  5724e8:	ed9d7aae 	flds	s14, [sp, #696]
  5724ec:	ed8d7ab1 	fsts	s14, [sp, #708]
  5724f0:	ed9d7a67 	flds	s14, [sp, #412]
  5724f4:	ed9d9aac 	flds	s18, [sp, #688]
  5724f8:	ed8d9aaf 	fsts	s18, [sp, #700]
  5724fc:	ee778ae8 	fsubs	s17, s15, s17
  572500:	edcd7aad 	fsts	s15, [sp, #692]
  572504:	edcd7a68 	fsts	s15, [sp, #416]
  572508:	ee377a29 	fadds	s14, s14, s19
  57250c:	ee687aa8 	fmuls	s15, s17, s17
  572510:	ed8d7aac 	fsts	s14, [sp, #688]
  572514:	ed8d7a67 	fsts	s14, [sp, #412]
  572518:	ee379a49 	fsubs	s18, s14, s18
  57251c:	ed9d7a69 	flds	s14, [sp, #420]
  572520:	ee497a09 	fmacs	s15, s18, s18
  572524:	ee777aa9 	fadds	s15, s15, s19
  572528:	eef17ae7 	fsqrts	s15, s15
  57252c:	ee377a2a 	fadds	s14, s14, s21
  572530:	eef57a40 	fcmpzs	s15
  572534:	ed8d7aae 	fsts	s14, [sp, #696]
  572538:	ed8d7a69 	fsts	s14, [sp, #420]
  57253c:	eef1fa10 	fmstat
  572540:	0a000006 	beq	572560 <_ZN9Character16checkDestinationEv+0xf40>
  572544:	e594302c 	ldr	r3, [r4, #44]
  572548:	ed937a18 	flds	s14, [r3, #96]
  57254c:	ee377a48 	fsubs	s14, s14, s16
  572550:	ee277a0a 	fmuls	s14, s14, s20
  572554:	eeb0aa67 	fcpys	s20, s15
  572558:	eec77a27 	fdivs	s15, s14, s15
  57255c:	edc37a18 	fsts	s15, [r3, #96]
  572560:	e594302c 	ldr	r3, [r4, #44]
  572564:	edd37a18 	flds	s15, [r3, #96]
  572568:	eaffffb3 	b	57243c <_ZN9Character16checkDestinationEv+0xe1c>
  57256c:	e5942914 	ldr	r2, [r4, #2324]
  572570:	e593c05c 	ldr	ip, [r3, #92]
  572574:	e59230a4 	ldr	r3, [r2, #164]
  572578:	e59220a8 	ldr	r2, [r2, #168]
  57257c:	e0633002 	rsb	r3, r3, r2
  572580:	e1a03143 	asr	r3, r3, #2
  572584:	e0832103 	add	r2, r3, r3, lsl #2
  572588:	e0822202 	add	r2, r2, r2, lsl #4
  57258c:	e0822402 	add	r2, r2, r2, lsl #8
  572590:	e0822802 	add	r2, r2, r2, lsl #16
  572594:	e0833082 	add	r3, r3, r2, lsl #1
  572598:	e2433001 	sub	r3, r3, #1	; 0x1
  57259c:	e15c0003 	cmp	ip, r3
  5725a0:	aaffffaa 	bge	572450 <_ZN9Character16checkDestinationEv+0xe30>
  5725a4:	eaffffc4 	b	5724bc <_ZN9Character16checkDestinationEv+0xe9c>
  5725a8:	e5940914 	ldr	r0, [r4, #2324]
  5725ac:	e3500000 	cmp	r0, #0	; 0x0
  5725b0:	0eb09a68 	fcpyseq	s18, s17
  5725b4:	0eb07a68 	fcpyseq	s14, s17
  5725b8:	0ef07a68 	fcpyseq	s15, s17
  5725bc:	0afffc82 	beq	5717cc <_ZN9Character16checkDestinationEv+0x1ac>
  5725c0:	e59c305c 	ldr	r3, [ip, #92]
  5725c4:	e3530000 	cmp	r3, #0	; 0x0
  5725c8:	1a0000f8 	bne	5729b0 <_ZN9Character16checkDestinationEv+0x1390>
  5725cc:	e5d4291f 	ldrb	r2, [r4, #2335]
  5725d0:	e3520000 	cmp	r2, #0	; 0x0
  5725d4:	1a0001fa 	bne	572dc4 <_ZN9Character16checkDestinationEv+0x17a4>
  5725d8:	e5943000 	ldr	r3, [r4]
  5725dc:	e28d0f91 	add	r0, sp, #580	; 0x244
  5725e0:	e1a01004 	mov	r1, r4
  5725e4:	e1a0e00f 	mov	lr, pc
  5725e8:	e593f06c 	ldr	pc, [r3, #108]
  5725ec:	eddd7a91 	flds	s15, [sp, #580]
  5725f0:	ed9d7a92 	flds	s14, [sp, #584]
  5725f4:	edcd7aaf 	fsts	s15, [sp, #700]
  5725f8:	ed8d7ab0 	fsts	s14, [sp, #704]
  5725fc:	ed9d7a93 	flds	s14, [sp, #588]
  572600:	ed8d7ab1 	fsts	s14, [sp, #708]
  572604:	e594302c 	ldr	r3, [r4, #44]
  572608:	edc37a1e 	fsts	s15, [r3, #120]
  57260c:	eddd7ab0 	flds	s15, [sp, #704]
  572610:	edc37a1f 	fsts	s15, [r3, #124]
  572614:	eddd7ab1 	flds	s15, [sp, #708]
  572618:	edc37a20 	fsts	s15, [r3, #128]
  57261c:	e594302c 	ldr	r3, [r4, #44]
  572620:	e28d2e2b 	add	r2, sp, #688	; 0x2b0
  572624:	e5940914 	ldr	r0, [r4, #2324]
  572628:	e593105c 	ldr	r1, [r3, #92]
  57262c:	ebfcf21e 	bl	4aeeac <_ZNK4Path11getWaypointEiRN6glitch4core8vector3dIfEE>
  572630:	ed5f6af7 	flds	s13, [pc, #-988]
  572634:	ed9d6aae 	flds	s12, [sp, #696]
  572638:	ee366a26 	fadds	s12, s12, s13
  57263c:	eddf7ae3 	flds	s15, [pc, #908]
  572640:	ed9d9aaf 	flds	s18, [sp, #700]
  572644:	ed9d7aad 	flds	s14, [sp, #692]
  572648:	eddd8ab0 	flds	s17, [sp, #704]
  57264c:	ee399a27 	fadds	s18, s18, s15
  572650:	ed8d6aae 	fsts	s12, [sp, #696]
  572654:	ed9d6ab1 	flds	s12, [sp, #708]
  572658:	ee377a27 	fadds	s14, s14, s15
  57265c:	ed8d9aaf 	fsts	s18, [sp, #700]
  572660:	ee788aa7 	fadds	s17, s17, s15
  572664:	ed8d7aad 	fsts	s14, [sp, #692]
  572668:	ee766a26 	fadds	s13, s12, s13
  57266c:	ed9d6aac 	flds	s12, [sp, #688]
  572670:	edcd8ab0 	fsts	s17, [sp, #704]
  572674:	ee767a27 	fadds	s15, s12, s15
  572678:	edcd6ab1 	fsts	s13, [sp, #708]
  57267c:	edcd7aac 	fsts	s15, [sp, #688]
  572680:	eafffc51 	b	5717cc <_ZN9Character16checkDestinationEv+0x1ac>
  572684:	ed937a1a 	flds	s14, [r3, #104]
  572688:	eeb57a40 	fcmpzs	s14
  57268c:	eef1fa10 	fmstat
  572690:	1a00000a 	bne	5726c0 <_ZN9Character16checkDestinationEv+0x10a0>
  572694:	ed936a1b 	flds	s12, [r3, #108]
  572698:	eeb56a40 	fcmpzs	s12
  57269c:	eef1fa10 	fmstat
  5726a0:	1a000007 	bne	5726c4 <_ZN9Character16checkDestinationEv+0x10a4>
  5726a4:	e5c32064 	strb	r2, [r3, #100]
  5726a8:	e594302c 	ldr	r3, [r4, #44]
  5726ac:	e5d32064 	ldrb	r2, [r3, #100]
  5726b0:	e3520000 	cmp	r2, #0	; 0x0
  5726b4:	0afffda6 	beq	571d54 <_ZN9Character16checkDestinationEv+0x734>
  5726b8:	edde7a00 	flds	s15, [lr]
  5726bc:	ed937a1a 	flds	s14, [r3, #104]
  5726c0:	ed936a1b 	flds	s12, [r3, #108]
  5726c4:	eddf6ac5 	flds	s13, [pc, #788]
  5726c8:	edcd7a63 	fsts	s15, [sp, #396]
  5726cc:	ee266a26 	fmuls	s12, s12, s13
  5726d0:	e2848e85 	add	r8, r4, #2128	; 0x850
  5726d4:	e288800c 	add	r8, r8, #12	; 0xc
  5726d8:	e28d0f5e 	add	r0, sp, #376	; 0x178
  5726dc:	e1a02008 	mov	r2, r8
  5726e0:	e28d1f61 	add	r1, sp, #388	; 0x184
  5726e4:	ee677a26 	fmuls	s15, s14, s13
  5726e8:	ed8d6a62 	fsts	s12, [sp, #392]
  5726ec:	edcd7a61 	fsts	s15, [sp, #388]
  5726f0:	ebfa085e 	bl	3f4870 <_ZNK6glitch4core8vector3dIfEmiERKS2_>
  5726f4:	e594302c 	ldr	r3, [r4, #44]
  5726f8:	ed9d7a5f 	flds	s14, [sp, #380]
  5726fc:	eddd7a5e 	flds	s15, [sp, #376]
  572700:	ed8d7a68 	fsts	s14, [sp, #416]
  572704:	edcd7a67 	fsts	s15, [sp, #412]
  572708:	ed9d7a60 	flds	s14, [sp, #384]
  57270c:	ed8d7a69 	fsts	s14, [sp, #420]
  572710:	e5d32064 	ldrb	r2, [r3, #100]
  572714:	e3520000 	cmp	r2, #0	; 0x0
  572718:	128daf8b 	addne	sl, sp, #556	; 0x22c
  57271c:	0afffd8c 	beq	571d54 <_ZN9Character16checkDestinationEv+0x734>
  572720:	e3a0c000 	mov	ip, #0	; 0x0
  572724:	e1a01008 	mov	r1, r8
  572728:	e1a0300c 	mov	r3, ip
  57272c:	e1a00004 	mov	r0, r4
  572730:	e28d2e16 	add	r2, sp, #352	; 0x160
  572734:	edcd7a58 	fsts	s15, [sp, #352]
  572738:	e3a0e001 	mov	lr, #1	; 0x1
  57273c:	eddd7a68 	flds	s15, [sp, #416]
  572740:	e58de008 	str	lr, [sp, #8]
  572744:	edcd7a59 	fsts	s15, [sp, #356]
  572748:	e58d7014 	str	r7, [sp, #20]
  57274c:	eddd7a69 	flds	s15, [sp, #420]
  572750:	e58dc000 	str	ip, [sp]
  572754:	edcd7a5a 	fsts	s15, [sp, #360]
  572758:	e58dc004 	str	ip, [sp, #4]
  57275c:	e58da00c 	str	sl, [sp, #12]
  572760:	e58d6010 	str	r6, [sp, #16]
  572764:	e58dc018 	str	ip, [sp, #24]
  572768:	ebf96899 	bl	3cc9d4 <_ZN11LevelObject7TestRayERKN6glitch4core8vector3dIfEES3_bbbbPS3_S6_PP9b2FixturePi>
  57276c:	e3500000 	cmp	r0, #0	; 0x0
  572770:	0afffd8d 	beq	571dac <_ZN9Character16checkDestinationEv+0x78c>
  572774:	e594302c 	ldr	r3, [r4, #44]
  572778:	e5d32064 	ldrb	r2, [r3, #100]
  57277c:	e3520000 	cmp	r2, #0	; 0x0
  572780:	0afffcad 	beq	571a3c <_ZN9Character16checkDestinationEv+0x41c>
  572784:	edd37a1a 	flds	s15, [r3, #104]
  572788:	edd36a1b 	flds	s13, [r3, #108]
  57278c:	eeb67a00 	fconsts	s14, #96
  572790:	ed936a1c 	flds	s12, [r3, #112]
  572794:	edd35a1d 	flds	s11, [r3, #116]
  572798:	ee366a67 	fsubs	s12, s12, s15
  57279c:	ee755ae6 	fsubs	s11, s11, s13
  5727a0:	ee467a07 	fmacs	s15, s12, s14
  5727a4:	ee456a87 	fmacs	s13, s11, s14
  5727a8:	edc37a1a 	fsts	s15, [r3, #104]
  5727ac:	edc36a1b 	fsts	s13, [r3, #108]
  5727b0:	eafffca1 	b	571a3c <_ZN9Character16checkDestinationEv+0x41c>
  5727b4:	e3530000 	cmp	r3, #0	; 0x0
  5727b8:	1afffc01 	bne	5717c4 <_ZN9Character16checkDestinationEv+0x1a4>
  5727bc:	e3a06502 	mov	r6, #8388608	; 0x800000
  5727c0:	e3a07000 	mov	r7, #0	; 0x0
  5727c4:	e0002006 	and	r2, r0, r6
  5727c8:	e0013007 	and	r3, r1, r7
  5727cc:	e3520502 	cmp	r2, #8388608	; 0x800000
  5727d0:	1afffbfb 	bne	5717c4 <_ZN9Character16checkDestinationEv+0x1a4>
  5727d4:	e3530000 	cmp	r3, #0	; 0x0
  5727d8:	1afffbf9 	bne	5717c4 <_ZN9Character16checkDestinationEv+0x1a4>
  5727dc:	e594202c 	ldr	r2, [r4, #44]
  5727e0:	e5d23085 	ldrb	r3, [r2, #133]
  5727e4:	e3530000 	cmp	r3, #0	; 0x0
  5727e8:	1afffbf5 	bne	5717c4 <_ZN9Character16checkDestinationEv+0x1a4>
  5727ec:	e5920094 	ldr	r0, [r2, #148]
  5727f0:	e58d0028 	str	r0, [sp, #40]
  5727f4:	e5d0305c 	ldrb	r3, [r0, #92]
  5727f8:	e3530000 	cmp	r3, #0	; 0x0
  5727fc:	1afffbf0 	bne	5717c4 <_ZN9Character16checkDestinationEv+0x1a4>
  572800:	e5d23090 	ldrb	r3, [r2, #144]
  572804:	e3530000 	cmp	r3, #0	; 0x0
  572808:	1afffbed 	bne	5717c4 <_ZN9Character16checkDestinationEv+0x1a4>
  57280c:	e5d4361e 	ldrb	r3, [r4, #1566]
  572810:	e3530000 	cmp	r3, #0	; 0x0
  572814:	1afffbea 	bne	5717c4 <_ZN9Character16checkDestinationEv+0x1a4>
  572818:	e592c058 	ldr	ip, [r2, #88]
  57281c:	e35c0000 	cmp	ip, #0	; 0x0
  572820:	dafffbe7 	ble	5717c4 <_ZN9Character16checkDestinationEv+0x1a4>
  572824:	e592305c 	ldr	r3, [r2, #92]
  572828:	e24cc001 	sub	ip, ip, #1	; 0x1
  57282c:	e153000c 	cmp	r3, ip
  572830:	aafffbe3 	bge	5717c4 <_ZN9Character16checkDestinationEv+0x1a4>
  572834:	e5921030 	ldr	r1, [r2, #48]
  572838:	e283a001 	add	sl, r3, #1	; 0x1
  57283c:	e59f2190 	ldr	r2, [pc, #400]	; 5729d4 <_ZN9Character16checkDestinationEv+0x13b4>
  572840:	e1a03103 	lsl	r3, r3, #2
  572844:	e1a0610a 	lsl	r6, sl, #2
  572848:	e7952002 	ldr	r2, [r5, r2]
  57284c:	e592000c 	ldr	r0, [r2, #12]
  572850:	ea000003 	b	572864 <_ZN9Character16checkDestinationEv+0x1244>
  572854:	e152000c 	cmp	r2, ip
  572858:	e28aa001 	add	sl, sl, #1	; 0x1
  57285c:	e2866004 	add	r6, r6, #4	; 0x4
  572860:	aafffbd7 	bge	5717c4 <_ZN9Character16checkDestinationEv+0x1a4>
  572864:	e0817003 	add	r7, r1, r3
  572868:	e1a0200a 	mov	r2, sl
  57286c:	e2833004 	add	r3, r3, #4	; 0x4
  572870:	e1d7e0b2 	ldrh	lr, [r7, #2]
  572874:	e5d77002 	ldrb	r7, [r7, #2]
  572878:	e1a0e1ae 	lsr	lr, lr, #3
  57287c:	e2077007 	and	r7, r7, #7	; 0x7
  572880:	e08ee18e 	add	lr, lr, lr, lsl #3
  572884:	e7d0e10e 	ldrb	lr, [r0, lr, lsl #2]
  572888:	e157000e 	cmp	r7, lr
  57288c:	1afffff0 	bne	572854 <_ZN9Character16checkDestinationEv+0x1234>
  572890:	e7917006 	ldr	r7, [r1, r6]
  572894:	e081e006 	add	lr, r1, r6
  572898:	e3770001 	cmn	r7, #1	; 0x1
  57289c:	0affffec 	beq	572854 <_ZN9Character16checkDestinationEv+0x1234>
  5728a0:	e1de70b2 	ldrh	r7, [lr, #2]
  5728a4:	e5dee002 	ldrb	lr, [lr, #2]
  5728a8:	e1a071a7 	lsr	r7, r7, #3
  5728ac:	e20ee007 	and	lr, lr, #7	; 0x7
  5728b0:	e0877187 	add	r7, r7, r7, lsl #3
  5728b4:	e1a0828e 	lsl	r8, lr, #5
  5728b8:	e0809107 	add	r9, r0, r7, lsl #2
  5728bc:	e048810e 	sub	r8, r8, lr, lsl #2
  5728c0:	e5999008 	ldr	r9, [r9, #8]
  5728c4:	e0898008 	add	r8, r9, r8
  5728c8:	e5d88018 	ldrb	r8, [r8, #24]
  5728cc:	e3580000 	cmp	r8, #0	; 0x0
  5728d0:	0affffdf 	beq	572854 <_ZN9Character16checkDestinationEv+0x1234>
  5728d4:	e7d07107 	ldrb	r7, [r0, r7, lsl #2]
  5728d8:	e15e0007 	cmp	lr, r7
  5728dc:	0affffdc 	beq	572854 <_ZN9Character16checkDestinationEv+0x1234>
  5728e0:	e59d1028 	ldr	r1, [sp, #40]
  5728e4:	e3a0c001 	mov	ip, #1	; 0x1
  5728e8:	e28d8f97 	add	r8, sp, #604	; 0x25c
  5728ec:	e1a00008 	mov	r0, r8
  5728f0:	e5c1c05c 	strb	ip, [r1, #92]
  5728f4:	e1a01004 	mov	r1, r4
  5728f8:	e594902c 	ldr	r9, [r4, #44]
  5728fc:	e5943000 	ldr	r3, [r4]
  572900:	e5997094 	ldr	r7, [r9, #148]
  572904:	e58dc024 	str	ip, [sp, #36]
  572908:	e1a0e00f 	mov	lr, pc
  57290c:	e593f06c 	ldr	pc, [r3, #108]
  572910:	e59dc024 	ldr	ip, [sp, #36]
  572914:	e24a2001 	sub	r2, sl, #1	; 0x1
  572918:	e1a03008 	mov	r3, r8
  57291c:	e1a01009 	mov	r1, r9
  572920:	e28d0e25 	add	r0, sp, #592	; 0x250
  572924:	e58dc000 	str	ip, [sp]
  572928:	ebf9afc2 	bl	3de838 <_ZN16PhysicAttributes10GetPathPosEiN6glitch4core8vector3dIfEEb>
  57292c:	eddd7a94 	flds	s15, [sp, #592]
  572930:	edc77a18 	fsts	s15, [r7, #96]
  572934:	eddd7a95 	flds	s15, [sp, #596]
  572938:	edc77a19 	fsts	s15, [r7, #100]
  57293c:	eddd7a96 	flds	s15, [sp, #600]
  572940:	edc77a1a 	fsts	s15, [r7, #104]
  572944:	e594302c 	ldr	r3, [r4, #44]
  572948:	e5932030 	ldr	r2, [r3, #48]
  57294c:	e5933094 	ldr	r3, [r3, #148]
  572950:	e7922006 	ldr	r2, [r2, r6]
  572954:	e583206c 	str	r2, [r3, #108]
  572958:	eddd7aac 	flds	s15, [sp, #688]
  57295c:	ed9d7aad 	flds	s14, [sp, #692]
  572960:	eafffb97 	b	5717c4 <_ZN9Character16checkDestinationEv+0x1a4>
  572964:	e1a00004 	mov	r0, r4
  572968:	ebffb702 	bl	560578 <_ZNK9Character9isDrivingEv>
  57296c:	e3500000 	cmp	r0, #0	; 0x0
  572970:	1a00001b 	bne	5729e4 <_ZN9Character16checkDestinationEv+0x13c4>
  572974:	e594702c 	ldr	r7, [r4, #44]
  572978:	eafffb70 	b	571740 <_ZN9Character16checkDestinationEv+0x120>
  57297c:	e59b3000 	ldr	r3, [fp]
  572980:	e1a0000b 	mov	r0, fp
  572984:	e592a020 	ldr	sl, [r2, #32]
  572988:	e1a0e00f 	mov	lr, pc
  57298c:	e593f08c 	ldr	pc, [r3, #140]
  572990:	e15a0000 	cmp	sl, r0
  572994:	1afffcc9 	bne	571cc0 <_ZN9Character16checkDestinationEv+0x6a0>
  572998:	eafffbf6 	b	571978 <_ZN9Character16checkDestinationEv+0x358>
  57299c:	e59b304c 	ldr	r3, [fp, #76]
  5729a0:	e5d33020 	ldrb	r3, [r3, #32]
  5729a4:	e3530000 	cmp	r3, #0	; 0x0
  5729a8:	1afffbff 	bne	5719ac <_ZN9Character16checkDestinationEv+0x38c>
  5729ac:	eafffbf7 	b	571990 <_ZN9Character16checkDestinationEv+0x370>
  5729b0:	e5d4291f 	ldrb	r2, [r4, #2335]
  5729b4:	e3520000 	cmp	r2, #0	; 0x0
  5729b8:	03e01000 	mvneq	r1, #0	; 0x0
  5729bc:	1a000100 	bne	572dc4 <_ZN9Character16checkDestinationEv+0x17a4>
  5729c0:	e0811003 	add	r1, r1, r3
  5729c4:	e28d2faf 	add	r2, sp, #700	; 0x2bc
  5729c8:	ebfcf137 	bl	4aeeac <_ZNK4Path11getWaypointEiRN6glitch4core8vector3dIfEE>
  5729cc:	eaffff12 	b	57261c <_ZN9Character16checkDestinationEv+0xffc>
  5729d0:	00000000 	.word	0x00000000
  5729d4:	00004680 	.word	0x00004680
  5729d8:	00004500 	.word	0x00004500
  5729dc:	447a0000 	.word	0x447a0000
  5729e0:	42c80000 	.word	0x42c80000
  5729e4:	e594002c 	ldr	r0, [r4, #44]
  5729e8:	ebf9aefd 	bl	3de5e4 <_ZN16PhysicAttributes17UpdateCurrentLaneEv>
  5729ec:	e3500000 	cmp	r0, #0	; 0x0
  5729f0:	0affffdf 	beq	572974 <_ZN9Character16checkDestinationEv+0x1354>
  5729f4:	e5943000 	ldr	r3, [r4]
  5729f8:	e1a00004 	mov	r0, r4
  5729fc:	e1a0e00f 	mov	lr, pc
  572a00:	e593f140 	ldr	pc, [r3, #320]
  572a04:	e590302c 	ldr	r3, [r0, #44]
  572a08:	e5933094 	ldr	r3, [r3, #148]
  572a0c:	e5933000 	ldr	r3, [r3]
  572a10:	e3730001 	cmn	r3, #1	; 0x1
  572a14:	0a0001cc 	beq	57314c <_ZN9Character16checkDestinationEv+0x1b2c>
  572a18:	e7e22853 	ubfx	r2, r3, #16, #3
  572a1c:	e58d319c 	str	r3, [sp, #412]
  572a20:	e1a0a9a3 	lsr	sl, r3, #19
  572a24:	e51f3058 	ldr	r3, [pc, #-88]	; 5729d4 <_ZN9Character16checkDestinationEv+0x13b4>
  572a28:	e1a08282 	lsl	r8, r2, #5
  572a2c:	e08aa18a 	add	sl, sl, sl, lsl #3
  572a30:	e7959003 	ldr	r9, [r5, r3]
  572a34:	e0488102 	sub	r8, r8, r2, lsl #2
  572a38:	e1a0a10a 	lsl	sl, sl, #2
  572a3c:	e599300c 	ldr	r3, [r9, #12]
  572a40:	e083300a 	add	r3, r3, sl
  572a44:	e5933008 	ldr	r3, [r3, #8]
  572a48:	e0833008 	add	r3, r3, r8
  572a4c:	e5d37018 	ldrb	r7, [r3, #24]
  572a50:	e3570000 	cmp	r7, #0	; 0x0
  572a54:	0a0000b9 	beq	572d40 <_ZN9Character16checkDestinationEv+0x1720>
  572a58:	e5943000 	ldr	r3, [r4]
  572a5c:	e1a00004 	mov	r0, r4
  572a60:	e1a0e00f 	mov	lr, pc
  572a64:	e593f140 	ldr	pc, [r3, #320]
  572a68:	e5943000 	ldr	r3, [r4]
  572a6c:	e1a07000 	mov	r7, r0
  572a70:	e1a00004 	mov	r0, r4
  572a74:	e1a0e00f 	mov	lr, pc
  572a78:	e593f140 	ldr	pc, [r3, #320]
  572a7c:	e599100c 	ldr	r1, [r9, #12]
  572a80:	e30f2ecc 	movw	r2, #65228	; 0xfecc
  572a84:	e28dee2d 	add	lr, sp, #720	; 0x2d0
  572a88:	e081a00a 	add	sl, r1, sl
  572a8c:	e34f2fff 	movt	r2, #65535	; 0xffff
  572a90:	e5943000 	ldr	r3, [r4]
  572a94:	e59ac008 	ldr	ip, [sl, #8]
  572a98:	e19e10b2 	ldrh	r1, [lr, r2]
  572a9c:	e79c2008 	ldr	r2, [ip, r8]
  572aa0:	e1a010a1 	lsr	r1, r1, #1
  572aa4:	e0822281 	add	r2, r2, r1, lsl #5
  572aa8:	e5d2a012 	ldrb	sl, [r2, #18]
  572aac:	e1a0a32a 	lsr	sl, sl, #6
  572ab0:	e590202c 	ldr	r2, [r0, #44]
  572ab4:	e1a00004 	mov	r0, r4
  572ab8:	e5922094 	ldr	r2, [r2, #148]
  572abc:	e1d285b8 	ldrh	r8, [r2, #88]
  572ac0:	e1a0e00f 	mov	lr, pc
  572ac4:	e593f140 	ldr	pc, [r3, #320]
  572ac8:	e5903000 	ldr	r3, [r0]
  572acc:	e1a0e00f 	mov	lr, pc
  572ad0:	e593f1c0 	ldr	pc, [r3, #448]
  572ad4:	e1a0100a 	mov	r1, sl
  572ad8:	ee050a10 	fmsr	s10, r0
  572adc:	eefd7ac5 	ftosizs	s15, s10
  572ae0:	e1a00008 	mov	r0, r8
  572ae4:	ee172a90 	fmrs	r2, s15
  572ae8:	eb02d7cf 	bl	628a2c <_ZN7Vehicle20getSpawnInitialSpeedEiii>
  572aec:	e1a02006 	mov	r2, r6
  572af0:	e1a01000 	mov	r1, r0
  572af4:	e1a00007 	mov	r0, r7
  572af8:	eb02e9c7 	bl	62d21c <_ZN7Vehicle14setTargetSpeedEfb>
  572afc:	e594702c 	ldr	r7, [r4, #44]
  572b00:	eafffb0e 	b	571740 <_ZN9Character16checkDestinationEv+0x120>
  572b04:	e5943000 	ldr	r3, [r4]
  572b08:	e1a00004 	mov	r0, r4
  572b0c:	e594602c 	ldr	r6, [r4, #44]
  572b10:	ed968a18 	flds	s16, [r6, #96]
  572b14:	e1a0e00f 	mov	lr, pc
  572b18:	e593f0a0 	ldr	pc, [r3, #160]
  572b1c:	e51f314c 	ldr	r3, [pc, #-332]	; 5729d8 <_ZN9Character16checkDestinationEv+0x13b8>
  572b20:	ed5f7a52 	flds	s15, [pc, #-328]
  572b24:	ee877a8a 	fdivs	s14, s15, s20
  572b28:	e7953003 	ldr	r3, [r5, r3]
  572b2c:	ed936a00 	flds	s12, [r3]
  572b30:	ee050a10 	fmsr	s10, r0
  572b34:	eebc6ac6 	ftouizs	s12, s12
  572b38:	ee656a27 	fmuls	s13, s10, s15
  572b3c:	eef87a46 	fuitos	s15, s12
  572b40:	ee666aa7 	fmuls	s13, s13, s15
  572b44:	ed5f7a5c 	flds	s15, [pc, #-368]
  572b48:	eec67aa7 	fdivs	s15, s13, s15
  572b4c:	ee777a27 	fadds	s15, s14, s15
  572b50:	ee388a27 	fadds	s16, s16, s15
  572b54:	ed868a18 	fsts	s16, [r6, #96]
  572b58:	e594302c 	ldr	r3, [r4, #44]
  572b5c:	ed937a18 	flds	s14, [r3, #96]
  572b60:	eef07a47 	fcpys	s15, s14
  572b64:	eafffb3a 	b	571854 <_ZN9Character16checkDestinationEv+0x234>
  572b68:	e593c058 	ldr	ip, [r3, #88]
  572b6c:	e1a00005 	mov	r0, r5
  572b70:	e593205c 	ldr	r2, [r3, #92]
  572b74:	e1a01004 	mov	r1, r4
  572b78:	e24cc001 	sub	ip, ip, #1	; 0x1
  572b7c:	e152000c 	cmp	r2, ip
  572b80:	e282e001 	add	lr, r2, #1	; 0x1
  572b84:	aa00002d 	bge	572c40 <_ZN9Character16checkDestinationEv+0x1620>
  572b88:	e583e05c 	str	lr, [r3, #92]
  572b8c:	e594802c 	ldr	r8, [r4, #44]
  572b90:	e5943000 	ldr	r3, [r4]
  572b94:	e598a05c 	ldr	sl, [r8, #92]
  572b98:	e1a0e00f 	mov	lr, pc
  572b9c:	e593f06c 	ldr	pc, [r3, #108]
  572ba0:	e1a01008 	mov	r1, r8
  572ba4:	e1a00007 	mov	r0, r7
  572ba8:	e1a0200a 	mov	r2, sl
  572bac:	e1a03005 	mov	r3, r5
  572bb0:	e58d6000 	str	r6, [sp]
  572bb4:	ebf9af1f 	bl	3de838 <_ZN16PhysicAttributes10GetPathPosEiN6glitch4core8vector3dIfEEb>
  572bb8:	ed9d7a11 	flds	s14, [sp, #68]
  572bbc:	ee377a28 	fadds	s14, s14, s17
  572bc0:	eddd7aad 	flds	s15, [sp, #692]
  572bc4:	edcd7ab0 	fsts	s15, [sp, #704]
  572bc8:	eddd6aac 	flds	s13, [sp, #688]
  572bcc:	ed9d6aae 	flds	s12, [sp, #696]
  572bd0:	edcd6aaf 	fsts	s13, [sp, #700]
  572bd4:	ed8d6ab1 	fsts	s12, [sp, #708]
  572bd8:	ee777a67 	fsubs	s15, s14, s15
  572bdc:	ed8d7aad 	fsts	s14, [sp, #692]
  572be0:	ed9d7a10 	flds	s14, [sp, #64]
  572be4:	ee377a28 	fadds	s14, s14, s17
  572be8:	ee677aa7 	fmuls	s15, s15, s15
  572bec:	ed8d7aac 	fsts	s14, [sp, #688]
  572bf0:	ee377a66 	fsubs	s14, s14, s13
  572bf4:	ee477a07 	fmacs	s15, s14, s14
  572bf8:	ed9d7a12 	flds	s14, [sp, #72]
  572bfc:	ee777aa8 	fadds	s15, s15, s17
  572c00:	eef17ae7 	fsqrts	s15, s15
  572c04:	ee377a09 	fadds	s14, s14, s18
  572c08:	eef57a40 	fcmpzs	s15
  572c0c:	ed8d7aae 	fsts	s14, [sp, #696]
  572c10:	eef1fa10 	fmstat
  572c14:	0a000006 	beq	572c34 <_ZN9Character16checkDestinationEv+0x1614>
  572c18:	e594302c 	ldr	r3, [r4, #44]
  572c1c:	ed937a18 	flds	s14, [r3, #96]
  572c20:	ee377a48 	fsubs	s14, s14, s16
  572c24:	ee277a0a 	fmuls	s14, s14, s20
  572c28:	eeb0aa67 	fcpys	s20, s15
  572c2c:	eec77a27 	fdivs	s15, s14, s15
  572c30:	edc37a18 	fsts	s15, [r3, #96]
  572c34:	e594302c 	ldr	r3, [r4, #44]
  572c38:	edd37a18 	flds	s15, [r3, #96]
  572c3c:	eafffd7c 	b	572234 <_ZN9Character16checkDestinationEv+0xc14>
  572c40:	eef77a00 	fconsts	s15, #112
  572c44:	edc37a18 	fsts	s15, [r3, #96]
  572c48:	e594302c 	ldr	r3, [r4, #44]
  572c4c:	edd37a18 	flds	s15, [r3, #96]
  572c50:	eafffd7a 	b	572240 <_ZN9Character16checkDestinationEv+0xc20>
  572c54:	e28d8c01 	add	r8, sp, #256	; 0x100
  572c58:	e3002000 	movw	r2, #0	; 0x0
  572c5c:	e1a00008 	mov	r0, r8
  572c60:	e1a01006 	mov	r1, r6
  572c64:	e3442120 	movt	r2, #16672	; 0x4120
  572c68:	e28db0f4 	add	fp, sp, #244	; 0xf4
  572c6c:	ebfa06f2 	bl	3f483c <_ZNK6glitch4core8vector3dIfEmlEf>
  572c70:	e1a02008 	mov	r2, r8
  572c74:	e1a0100a 	mov	r1, sl
  572c78:	e1a0000b 	mov	r0, fp
  572c7c:	ebfa06c5 	bl	3f4798 <_ZNK6glitch4core8vector3dIfEplERKS2_>
  572c80:	e28d80e8 	add	r8, sp, #232	; 0xe8
  572c84:	e3002000 	movw	r2, #0	; 0x0
  572c88:	e1a01007 	mov	r1, r7
  572c8c:	e1a00008 	mov	r0, r8
  572c90:	e3442270 	movt	r2, #17008	; 0x4270
  572c94:	e28d70dc 	add	r7, sp, #220	; 0xdc
  572c98:	ebfa06e7 	bl	3f483c <_ZNK6glitch4core8vector3dIfEmlEf>
  572c9c:	e1a02008 	mov	r2, r8
  572ca0:	e1a0100b 	mov	r1, fp
  572ca4:	e1a00007 	mov	r0, r7
  572ca8:	e28d80d0 	add	r8, sp, #208	; 0xd0
  572cac:	ebfa06ef 	bl	3f4870 <_ZNK6glitch4core8vector3dIfEmiERKS2_>
  572cb0:	e3002000 	movw	r2, #0	; 0x0
  572cb4:	e1a01009 	mov	r1, r9
  572cb8:	e1a00008 	mov	r0, r8
  572cbc:	e34421f0 	movt	r2, #16880	; 0x41f0
  572cc0:	ebfa06dd 	bl	3f483c <_ZNK6glitch4core8vector3dIfEmlEf>
  572cc4:	e1a01007 	mov	r1, r7
  572cc8:	e28d00c4 	add	r0, sp, #196	; 0xc4
  572ccc:	e1a02008 	mov	r2, r8
  572cd0:	ebfa06b0 	bl	3f4798 <_ZNK6glitch4core8vector3dIfEplERKS2_>
  572cd4:	ed9d7a32 	flds	s14, [sp, #200]
  572cd8:	eddd7a33 	flds	s15, [sp, #204]
  572cdc:	eddd6a31 	flds	s13, [sp, #196]
  572ce0:	ee170a10 	fmrs	r0, s14
  572ce4:	ee16ea90 	fmrs	lr, s13
  572ce8:	ee171a90 	fmrs	r1, s15
  572cec:	e584e85c 	str	lr, [r4, #2140]
  572cf0:	e5840860 	str	r0, [r4, #2144]
  572cf4:	e5841864 	str	r1, [r4, #2148]
  572cf8:	eafffcae 	b	571fb8 <_ZN9Character16checkDestinationEv+0x998>
  572cfc:	e594302c 	ldr	r3, [r4, #44]
  572d00:	e5d32085 	ldrb	r2, [r3, #133]
  572d04:	e3520000 	cmp	r2, #0	; 0x0
  572d08:	0a00002f 	beq	572dcc <_ZN9Character16checkDestinationEv+0x17ac>
  572d0c:	e5933058 	ldr	r3, [r3, #88]
  572d10:	e3530000 	cmp	r3, #0	; 0x0
  572d14:	da00002c 	ble	572dcc <_ZN9Character16checkDestinationEv+0x17ac>
  572d18:	e1a00004 	mov	r0, r4
  572d1c:	ebffb615 	bl	560578 <_ZNK9Character9isDrivingEv>
  572d20:	e3500000 	cmp	r0, #0	; 0x0
  572d24:	1a000196 	bne	573384 <_ZN9Character16checkDestinationEv+0x1d64>
  572d28:	ed5f7ad4 	flds	s15, [pc, #-848]
  572d2c:	eec77a8a 	fdivs	s15, s15, s20
  572d30:	e594302c 	ldr	r3, [r4, #44]
  572d34:	ed937a18 	flds	s14, [r3, #96]
  572d38:	ee777a27 	fadds	s15, s14, s15
  572d3c:	eafffd2e 	b	5721fc <_ZN9Character16checkDestinationEv+0xbdc>
  572d40:	e5943000 	ldr	r3, [r4]
  572d44:	e1a00004 	mov	r0, r4
  572d48:	e1a0e00f 	mov	lr, pc
  572d4c:	e593f140 	ldr	pc, [r3, #320]
  572d50:	e5943000 	ldr	r3, [r4]
  572d54:	e1a06000 	mov	r6, r0
  572d58:	e1a00004 	mov	r0, r4
  572d5c:	e1a0e00f 	mov	lr, pc
  572d60:	e593f140 	ldr	pc, [r3, #320]
  572d64:	e5943000 	ldr	r3, [r4]
  572d68:	e590202c 	ldr	r2, [r0, #44]
  572d6c:	e1a00004 	mov	r0, r4
  572d70:	e5922094 	ldr	r2, [r2, #148]
  572d74:	e1d285b8 	ldrh	r8, [r2, #88]
  572d78:	e1a0e00f 	mov	lr, pc
  572d7c:	e593f140 	ldr	pc, [r3, #320]
  572d80:	e5903000 	ldr	r3, [r0]
  572d84:	e1a0e00f 	mov	lr, pc
  572d88:	e593f1c0 	ldr	pc, [r3, #448]
  572d8c:	e3a01001 	mov	r1, #1	; 0x1
  572d90:	ee050a90 	fmsr	s11, r0
  572d94:	eefd7ae5 	ftosizs	s15, s11
  572d98:	e1a00008 	mov	r0, r8
  572d9c:	ee172a90 	fmrs	r2, s15
  572da0:	eb02d721 	bl	628a2c <_ZN7Vehicle20getSpawnInitialSpeedEiii>
  572da4:	e1a02007 	mov	r2, r7
  572da8:	e1a01000 	mov	r1, r0
  572dac:	e1a00006 	mov	r0, r6
  572db0:	eb02e919 	bl	62d21c <_ZN7Vehicle14setTargetSpeedEfb>
  572db4:	e594702c 	ldr	r7, [r4, #44]
  572db8:	eafffa60 	b	571740 <_ZN9Character16checkDestinationEv+0x120>
  572dbc:	eddd7a6d 	flds	s15, [sp, #436]
  572dc0:	eaffface 	b	571900 <_ZN9Character16checkDestinationEv+0x2e0>
  572dc4:	e3a01001 	mov	r1, #1	; 0x1
  572dc8:	eafffefc 	b	5729c0 <_ZN9Character16checkDestinationEv+0x13a0>
  572dcc:	e28d607c 	add	r6, sp, #124	; 0x7c
  572dd0:	e5943000 	ldr	r3, [r4]
  572dd4:	e1a01004 	mov	r1, r4
  572dd8:	e1a00006 	mov	r0, r6
  572ddc:	e28d5064 	add	r5, sp, #100	; 0x64
  572de0:	e1a0e00f 	mov	lr, pc
  572de4:	e593f06c 	ldr	pc, [r3, #108]
  572de8:	e1a01006 	mov	r1, r6
  572dec:	e1a00005 	mov	r0, r5
  572df0:	e28d2070 	add	r2, sp, #112	; 0x70
  572df4:	eddf7ad9 	flds	s15, [pc, #868]
  572df8:	ed9f8add 	flds	s16, [pc, #884]
  572dfc:	edcd7a1e 	fsts	s15, [sp, #120]
  572e00:	ed8d8a1c 	fsts	s16, [sp, #112]
  572e04:	ed8d8a1d 	fsts	s16, [sp, #116]
  572e08:	ebfa0662 	bl	3f4798 <_ZNK6glitch4core8vector3dIfEplERKS2_>
  572e0c:	e1a01005 	mov	r1, r5
  572e10:	e28d0058 	add	r0, sp, #88	; 0x58
  572e14:	e28d2faf 	add	r2, sp, #700	; 0x2bc
  572e18:	ebfa0694 	bl	3f4870 <_ZNK6glitch4core8vector3dIfEmiERKS2_>
  572e1c:	eddd6a17 	flds	s13, [sp, #92]
  572e20:	ee686aa6 	fmuls	s13, s17, s13
  572e24:	eddd5a16 	flds	s11, [sp, #88]
  572e28:	e594c02c 	ldr	ip, [r4, #44]
  572e2c:	ed9c7a18 	flds	s14, [ip, #96]
  572e30:	e1a0300c 	mov	r3, ip
  572e34:	ee496a25 	fmacs	s13, s18, s11
  572e38:	eddd5a18 	flds	s11, [sp, #96]
  572e3c:	ee456a88 	fmacs	s13, s11, s16
  572e40:	ee2a6a0a 	fmuls	s12, s20, s20
  572e44:	ee866a86 	fdivs	s12, s13, s12
  572e48:	eecc6a0a 	fdivs	s13, s24, s20
  572e4c:	ee766a26 	fadds	s13, s12, s13
  572e50:	eeb47ae6 	fcmpes	s14, s13
  572e54:	eef07a47 	fcpys	s15, s14
  572e58:	eef1fa10 	fmstat
  572e5c:	5afffceb 	bpl	572210 <_ZN9Character16checkDestinationEv+0xbf0>
  572e60:	edcc6a18 	fsts	s13, [ip, #96]
  572e64:	e594c02c 	ldr	ip, [r4, #44]
  572e68:	ed9c7a18 	flds	s14, [ip, #96]
  572e6c:	eef07a47 	fcpys	s15, s14
  572e70:	e1a0300c 	mov	r3, ip
  572e74:	eafffce5 	b	572210 <_ZN9Character16checkDestinationEv+0xbf0>
  572e78:	e5940914 	ldr	r0, [r4, #2324]
  572e7c:	e59c705c 	ldr	r7, [ip, #92]
  572e80:	e28000a4 	add	r0, r0, #164	; 0xa4
  572e84:	ebfe8410 	bl	513ecc <_ZNKSt6vectorIN6glitch4core8vector3dIfEE13GameAllocatorIS3_EE4sizeEv>
  572e88:	e2400001 	sub	r0, r0, #1	; 0x1
  572e8c:	e1570000 	cmp	r7, r0
  572e90:	1594c02c 	ldrne	ip, [r4, #44]
  572e94:	1afffd82 	bne	5724a4 <_ZN9Character16checkDestinationEv+0xe84>
  572e98:	e594c02c 	ldr	ip, [r4, #44]
  572e9c:	e3a0e001 	mov	lr, #1	; 0x1
  572ea0:	e1a01006 	mov	r1, r6
  572ea4:	e1a00004 	mov	r0, r4
  572ea8:	e1a02006 	mov	r2, r6
  572eac:	e1a03006 	mov	r3, r6
  572eb0:	e59cc094 	ldr	ip, [ip, #148]
  572eb4:	e5cce05c 	strb	lr, [ip, #92]
  572eb8:	e594c02c 	ldr	ip, [r4, #44]
  572ebc:	e5cce091 	strb	lr, [ip, #145]
  572ec0:	e58d6000 	str	r6, [sp]
  572ec4:	eb00811d 	bl	593340 <_ZN9Character11initCatchUpEP11LevelObjectiii>
  572ec8:	e594302c 	ldr	r3, [r4, #44]
  572ecc:	e5940914 	ldr	r0, [r4, #2324]
  572ed0:	e5932094 	ldr	r2, [r3, #148]
  572ed4:	e593105c 	ldr	r1, [r3, #92]
  572ed8:	e2822060 	add	r2, r2, #96	; 0x60
  572edc:	ebfceff2 	bl	4aeeac <_ZNK4Path11getWaypointEiRN6glitch4core8vector3dIfEE>
  572ee0:	e594302c 	ldr	r3, [r4, #44]
  572ee4:	edd37a18 	flds	s15, [r3, #96]
  572ee8:	eafffa65 	b	571884 <_ZN9Character16checkDestinationEv+0x264>
  572eec:	e28d9e19 	add	r9, sp, #400	; 0x190
  572ef0:	e28d0f55 	add	r0, sp, #340	; 0x154
  572ef4:	e1a01009 	mov	r1, r9
  572ef8:	ebfe8397 	bl	513d5c <_ZNK6glitch4core8vector3dIfEngEv>
  572efc:	eddd7a55 	flds	s15, [sp, #340]
  572f00:	edcd7a64 	fsts	s15, [sp, #400]
  572f04:	eddd7a56 	flds	s15, [sp, #344]
  572f08:	edcd7a65 	fsts	s15, [sp, #404]
  572f0c:	eddd7a57 	flds	s15, [sp, #348]
  572f10:	edcd7a66 	fsts	s15, [sp, #408]
  572f14:	eafffbfa 	b	571f04 <_ZN9Character16checkDestinationEv+0x8e4>
  572f18:	e5921074 	ldr	r1, [r2, #116]
  572f1c:	e3510002 	cmp	r1, #2	; 0x2
  572f20:	1afffbad 	bne	571ddc <_ZN9Character16checkDestinationEv+0x7bc>
  572f24:	edd27a06 	flds	s15, [r2, #24]
  572f28:	ed927a08 	flds	s14, [r2, #32]
  572f2c:	ee377a67 	fsubs	s14, s14, s15
  572f30:	e5931020 	ldr	r1, [r3, #32]
  572f34:	edd16a08 	flds	s13, [r1, #32]
  572f38:	edd14a07 	flds	s9, [r1, #28]
  572f3c:	ed925a07 	flds	s10, [r2, #28]
  572f40:	edd27a05 	flds	s15, [r2, #20]
  572f44:	ed916a05 	flds	s12, [r1, #20]
  572f48:	edd15a06 	flds	s11, [r1, #24]
  572f4c:	ee676a26 	fmuls	s13, s14, s13
  572f50:	ee277a24 	fmuls	s14, s14, s9
  572f54:	ee757a67 	fsubs	s15, s10, s15
  572f58:	ee476aa5 	fmacs	s13, s15, s11
  572f5c:	ee077a86 	fmacs	s14, s15, s12
  572f60:	eafffb9f 	b	571de4 <_ZN9Character16checkDestinationEv+0x7c4>
  572f64:	e5942914 	ldr	r2, [r4, #2324]
  572f68:	e3520000 	cmp	r2, #0	; 0x0
  572f6c:	0ef07a47 	fcpyseq	s15, s14
  572f70:	0afffcb2 	beq	572240 <_ZN9Character16checkDestinationEv+0xc20>
  572f74:	eeb78a00 	fconsts	s16, #112
  572f78:	e28d5034 	add	r5, sp, #52	; 0x34
  572f7c:	eddf8a7c 	flds	s17, [pc, #496]
  572f80:	ed9f9a76 	flds	s18, [pc, #472]
  572f84:	ea00002f 	b	573048 <_ZN9Character16checkDestinationEv+0x1a28>
  572f88:	e5d4391c 	ldrb	r3, [r4, #2332]
  572f8c:	e3530000 	cmp	r3, #0	; 0x0
  572f90:	0a000032 	beq	573060 <_ZN9Character16checkDestinationEv+0x1a40>
  572f94:	e1a00004 	mov	r0, r4
  572f98:	e1a01005 	mov	r1, r5
  572f9c:	edcd8a0d 	fsts	s17, [sp, #52]
  572fa0:	edcd8a0e 	fsts	s17, [sp, #56]
  572fa4:	edcd8a0f 	fsts	s17, [sp, #60]
  572fa8:	ebffdaf9 	bl	569b94 <_ZN9Character12nextWaypointERN6glitch4core8vector3dIfEE>
  572fac:	e594302c 	ldr	r3, [r4, #44]
  572fb0:	e5942924 	ldr	r2, [r4, #2340]
  572fb4:	e583205c 	str	r2, [r3, #92]
  572fb8:	eddd7a0e 	flds	s15, [sp, #56]
  572fbc:	ee777aa8 	fadds	s15, s15, s17
  572fc0:	ed9d6aad 	flds	s12, [sp, #692]
  572fc4:	ed8d6ab0 	fsts	s12, [sp, #704]
  572fc8:	ed9d7aae 	flds	s14, [sp, #696]
  572fcc:	ed8d7ab1 	fsts	s14, [sp, #708]
  572fd0:	ed9d7a0d 	flds	s14, [sp, #52]
  572fd4:	eddd6aac 	flds	s13, [sp, #688]
  572fd8:	edcd6aaf 	fsts	s13, [sp, #700]
  572fdc:	ee376ac6 	fsubs	s12, s15, s12
  572fe0:	edcd7aad 	fsts	s15, [sp, #692]
  572fe4:	edcd7a0e 	fsts	s15, [sp, #56]
  572fe8:	ee377a28 	fadds	s14, s14, s17
  572fec:	ee667a06 	fmuls	s15, s12, s12
  572ff0:	ed8d7aac 	fsts	s14, [sp, #688]
  572ff4:	ed8d7a0d 	fsts	s14, [sp, #52]
  572ff8:	ee377a66 	fsubs	s14, s14, s13
  572ffc:	ee477a07 	fmacs	s15, s14, s14
  573000:	ed9d7a0f 	flds	s14, [sp, #60]
  573004:	ee777aa8 	fadds	s15, s15, s17
  573008:	eef17ae7 	fsqrts	s15, s15
  57300c:	ee377a09 	fadds	s14, s14, s18
  573010:	eef57a40 	fcmpzs	s15
  573014:	ed8d7aae 	fsts	s14, [sp, #696]
  573018:	ed8d7a0f 	fsts	s14, [sp, #60]
  57301c:	eef1fa10 	fmstat
  573020:	0a000006 	beq	573040 <_ZN9Character16checkDestinationEv+0x1a20>
  573024:	e594302c 	ldr	r3, [r4, #44]
  573028:	ed937a18 	flds	s14, [r3, #96]
  57302c:	ee377a48 	fsubs	s14, s14, s16
  573030:	ee2a7a07 	fmuls	s14, s20, s14
  573034:	eeb0aa67 	fcpys	s20, s15
  573038:	eec77a27 	fdivs	s15, s14, s15
  57303c:	edc37a18 	fsts	s15, [r3, #96]
  573040:	e594c02c 	ldr	ip, [r4, #44]
  573044:	eddc7a18 	flds	s15, [ip, #96]
  573048:	eef47ac8 	fcmpes	s15, s16
  57304c:	eef1fa10 	fmstat
  573050:	aaffffcc 	bge	572f88 <_ZN9Character16checkDestinationEv+0x1968>
  573054:	e1a0300c 	mov	r3, ip
  573058:	eddc7a18 	flds	s15, [ip, #96]
  57305c:	eafffc77 	b	572240 <_ZN9Character16checkDestinationEv+0xc20>
  573060:	e5940914 	ldr	r0, [r4, #2324]
  573064:	e59c605c 	ldr	r6, [ip, #92]
  573068:	e28000a4 	add	r0, r0, #164	; 0xa4
  57306c:	ebfe8396 	bl	513ecc <_ZNKSt6vectorIN6glitch4core8vector3dIfEE13GameAllocatorIS3_EE4sizeEv>
  573070:	e2400001 	sub	r0, r0, #1	; 0x1
  573074:	e1560000 	cmp	r6, r0
  573078:	baffffc5 	blt	572f94 <_ZN9Character16checkDestinationEv+0x1974>
  57307c:	e594c02c 	ldr	ip, [r4, #44]
  573080:	eafffff3 	b	573054 <_ZN9Character16checkDestinationEv+0x1a34>
  573084:	e1a00004 	mov	r0, r4
  573088:	ebffb53a 	bl	560578 <_ZNK9Character9isDrivingEv>
  57308c:	e3500000 	cmp	r0, #0	; 0x0
  573090:	0afffa99 	beq	571afc <_ZN9Character16checkDestinationEv+0x4dc>
  573094:	e594702c 	ldr	r7, [r4, #44]
  573098:	e597805c 	ldr	r8, [r7, #92]
  57309c:	e5972030 	ldr	r2, [r7, #48]
  5730a0:	e0823108 	add	r3, r2, r8, lsl #2
  5730a4:	e7922108 	ldr	r2, [r2, r8, lsl #2]
  5730a8:	e3720001 	cmn	r2, #1	; 0x1
  5730ac:	0afffa86 	beq	571acc <_ZN9Character16checkDestinationEv+0x4ac>
  5730b0:	e1d320b2 	ldrh	r2, [r3, #2]
  5730b4:	e3a00024 	mov	r0, #36	; 0x24
  5730b8:	e59f10a4 	ldr	r1, [pc, #164]	; 573164 <_ZN9Character16checkDestinationEv+0x1b44>
  5730bc:	e3a0c01c 	mov	ip, #28	; 0x1c
  5730c0:	e5d33002 	ldrb	r3, [r3, #2]
  5730c4:	e1a021a2 	lsr	r2, r2, #3
  5730c8:	e7951001 	ldr	r1, [r5, r1]
  5730cc:	e2033007 	and	r3, r3, #7	; 0x7
  5730d0:	e0020290 	mul	r2, r0, r2
  5730d4:	e591100c 	ldr	r1, [r1, #12]
  5730d8:	e0810002 	add	r0, r1, r2
  5730dc:	e5900008 	ldr	r0, [r0, #8]
  5730e0:	e020039c 	mla	r0, ip, r3, r0
  5730e4:	e5d00018 	ldrb	r0, [r0, #24]
  5730e8:	e3500000 	cmp	r0, #0	; 0x0
  5730ec:	0afffa76 	beq	571acc <_ZN9Character16checkDestinationEv+0x4ac>
  5730f0:	e7d12002 	ldrb	r2, [r1, r2]
  5730f4:	e1530002 	cmp	r3, r2
  5730f8:	1afff974 	bne	5716d0 <_ZN9Character16checkDestinationEv+0xb0>
  5730fc:	eafffa72 	b	571acc <_ZN9Character16checkDestinationEv+0x4ac>
  573100:	e5920074 	ldr	r0, [r2, #116]
  573104:	e3500002 	cmp	r0, #2	; 0x2
  573108:	1afffbfe 	bne	572108 <_ZN9Character16checkDestinationEv+0xae8>
  57310c:	edd27a06 	flds	s15, [r2, #24]
  573110:	edd26a08 	flds	s13, [r2, #32]
  573114:	ee766ae7 	fsubs	s13, s13, s15
  573118:	e5930020 	ldr	r0, [r3, #32]
  57311c:	edd07a08 	flds	s15, [r0, #32]
  573120:	edd04a07 	flds	s9, [r0, #28]
  573124:	ed925a07 	flds	s10, [r2, #28]
  573128:	ed927a05 	flds	s14, [r2, #20]
  57312c:	ed906a05 	flds	s12, [r0, #20]
  573130:	edd05a06 	flds	s11, [r0, #24]
  573134:	ee667aa7 	fmuls	s15, s13, s15
  573138:	ee666aa4 	fmuls	s13, s13, s9
  57313c:	ee357a47 	fsubs	s14, s10, s14
  573140:	ee477a25 	fmacs	s15, s14, s11
  573144:	ee476a06 	fmacs	s13, s14, s12
  573148:	eafffbf0 	b	572110 <_ZN9Character16checkDestinationEv+0xaf0>
  57314c:	e59f0014 	ldr	r0, [pc, #20]	; 573168 <_ZN9Character16checkDestinationEv+0x1b48>
  573150:	e08f0000 	add	r0, pc, r0
  573154:	eb0e476b 	bl	904f08 <_ZN3glf7Console7PrintlnEPKcz>
  573158:	e594702c 	ldr	r7, [r4, #44]
  57315c:	eafff977 	b	571740 <_ZN9Character16checkDestinationEv+0x120>
  573160:	42480000 	.word	0x42480000
  573164:	00004680 	.word	0x00004680
  573168:	007db538 	.word	0x007db538
  57316c:	00003600 	.word	0x00003600
  573170:	00004500 	.word	0x00004500
  573174:	00000000 	.word	0x00000000
  573178:	447a0000 	.word	0x447a0000
  57317c:	42c80000 	.word	0x42c80000
  573180:	e3530000 	cmp	r3, #0	; 0x0
  573184:	1afffcc3 	bne	572498 <_ZN9Character16checkDestinationEv+0xe78>
  573188:	e5943000 	ldr	r3, [r4]
  57318c:	e1a00004 	mov	r0, r4
  573190:	e1a0e00f 	mov	lr, pc
  573194:	e593f140 	ldr	pc, [r3, #320]
  573198:	e3500000 	cmp	r0, #0	; 0x0
  57319c:	0a000076 	beq	57337c <_ZN9Character16checkDestinationEv+0x1d5c>
  5731a0:	e5943000 	ldr	r3, [r4]
  5731a4:	e1a00004 	mov	r0, r4
  5731a8:	e1a0e00f 	mov	lr, pc
  5731ac:	e593f140 	ldr	pc, [r3, #320]
  5731b0:	e51f304c 	ldr	r3, [pc, #-76]	; 57316c <_ZN9Character16checkDestinationEv+0x1b4c>
  5731b4:	e3a01038 	mov	r1, #56	; 0x38
  5731b8:	e7953003 	ldr	r3, [r5, r3]
  5731bc:	e5933010 	ldr	r3, [r3, #16]
  5731c0:	e5902050 	ldr	r2, [r0, #80]
  5731c4:	e0233291 	mla	r3, r1, r2, r3
  5731c8:	e5933010 	ldr	r3, [r3, #16]
  5731cc:	e3530006 	cmp	r3, #6	; 0x6
  5731d0:	0a000069 	beq	57337c <_ZN9Character16checkDestinationEv+0x1d5c>
  5731d4:	e28d6f73 	add	r6, sp, #460	; 0x1cc
  5731d8:	e28d2faf 	add	r2, sp, #700	; 0x2bc
  5731dc:	e1a00006 	mov	r0, r6
  5731e0:	e28d1e2b 	add	r1, sp, #688	; 0x2b0
  5731e4:	ebfa05a1 	bl	3f4870 <_ZNK6glitch4core8vector3dIfEmiERKS2_>
  5731e8:	e1a00006 	mov	r0, r6
  5731ec:	ebfa0579 	bl	3f47d8 <_ZN6glitch4core8vector3dIfE9normalizeEv>
  5731f0:	eeb7fa00 	fconsts	s30, #112
  5731f4:	e594202c 	ldr	r2, [r4, #44]
  5731f8:	ed5f7a23 	flds	s15, [pc, #-140]
  5731fc:	e5d4391f 	ldrb	r3, [r4, #2335]
  573200:	e28d7f67 	add	r7, sp, #412	; 0x19c
  573204:	e28d8d07 	add	r8, sp, #448	; 0x1c0
  573208:	ed9ddaac 	flds	s26, [sp, #688]
  57320c:	e3530000 	cmp	r3, #0	; 0x0
  573210:	eddddaad 	flds	s27, [sp, #692]
  573214:	03a06001 	moveq	r6, #1	; 0x1
  573218:	13e06000 	mvnne	r6, #0	; 0x0
  57321c:	edddcaae 	flds	s25, [sp, #696]
  573220:	eefffa00 	fconsts	s31, #240
  573224:	ed90ea02 	flds	s28, [r0, #8]
  573228:	edd0ea00 	flds	s29, [r0]
  57322c:	ed908a01 	flds	s16, [r0, #4]
  573230:	edcd7a69 	fsts	s15, [sp, #420]
  573234:	edcd7a67 	fsts	s15, [sp, #412]
  573238:	edcd7a68 	fsts	s15, [sp, #416]
  57323c:	e592205c 	ldr	r2, [r2, #92]
  573240:	e0866002 	add	r6, r6, r2
  573244:	e3530000 	cmp	r3, #0	; 0x0
  573248:	0a000044 	beq	573360 <_ZN9Character16checkDestinationEv+0x1d40>
  57324c:	e1e00006 	mvn	r0, r6
  573250:	e1a00fa0 	lsr	r0, r0, #31
  573254:	e3500000 	cmp	r0, #0	; 0x0
  573258:	0a000047 	beq	57337c <_ZN9Character16checkDestinationEv+0x1d5c>
  57325c:	e1a01006 	mov	r1, r6
  573260:	e1a02007 	mov	r2, r7
  573264:	e5940914 	ldr	r0, [r4, #2324]
  573268:	ebfcef0f 	bl	4aeeac <_ZNK4Path11getWaypointEiRN6glitch4core8vector3dIfEE>
  57326c:	eddd7a67 	flds	s15, [sp, #412]
  573270:	ee777acd 	fsubs	s15, s15, s26
  573274:	ed9d7a68 	flds	s14, [sp, #416]
  573278:	e1a00008 	mov	r0, r8
  57327c:	ee377a6d 	fsubs	s14, s14, s27
  573280:	edcd7a70 	fsts	s15, [sp, #448]
  573284:	eddd7a69 	flds	s15, [sp, #420]
  573288:	ee777aec 	fsubs	s15, s15, s25
  57328c:	ed8d7a71 	fsts	s14, [sp, #452]
  573290:	edcd7a72 	fsts	s15, [sp, #456]
  573294:	ebfa054f 	bl	3f47d8 <_ZN6glitch4core8vector3dIfE9normalizeEv>
  573298:	edd09a01 	flds	s19, [r0, #4]
  57329c:	ee687a29 	fmuls	s15, s16, s19
  5732a0:	ed908a00 	flds	s16, [r0]
  5732a4:	edd0aa02 	flds	s21, [r0, #8]
  5732a8:	ee4e7a88 	fmacs	s15, s29, s16
  5732ac:	ee4e7a2a 	fmacs	s15, s28, s21
  5732b0:	eef47acf 	fcmpes	s15, s30
  5732b4:	eef1fa10 	fmstat
  5732b8:	ca00001d 	bgt	573334 <_ZN9Character16checkDestinationEv+0x1d14>
  5732bc:	eef47aef 	fcmpes	s15, s31
  5732c0:	eef1fa10 	fmstat
  5732c4:	5a00000a 	bpl	5732f4 <_ZN9Character16checkDestinationEv+0x1cd4>
  5732c8:	e594302c 	ldr	r3, [r4, #44]
  5732cc:	e3a02001 	mov	r2, #1	; 0x1
  5732d0:	e5933094 	ldr	r3, [r3, #148]
  5732d4:	e5c3205c 	strb	r2, [r3, #92]
  5732d8:	e594302c 	ldr	r3, [r4, #44]
  5732dc:	e5933094 	ldr	r3, [r3, #148]
  5732e0:	edc3ca1a 	fsts	s25, [r3, #104]
  5732e4:	ed83da18 	fsts	s26, [r3, #96]
  5732e8:	edc3da19 	fsts	s27, [r3, #100]
  5732ec:	e594c02c 	ldr	ip, [r4, #44]
  5732f0:	eafffc68 	b	572498 <_ZN9Character16checkDestinationEv+0xe78>
  5732f4:	eeb76ae7 	fcvtds	d6, s15
  5732f8:	ec510b16 	vmov	r0, r1, d6
  5732fc:	ebf7f714 	bl	370f54 <_ZN3glf11GlobalsBaseD1Ev-0x5f4>
  573300:	e30a35dc 	movw	r3, #42460	; 0xa5dc
  573304:	e3a02000 	mov	r2, #0	; 0x0
  573308:	e344304c 	movt	r3, #16460	; 0x404c
  57330c:	ec432b16 	vmov	d6, r2, r3
  573310:	ec410b15 	vmov	d5, r0, r1
  573314:	ee257b06 	fmuld	d7, d5, d6
  573318:	e3001000 	movw	r1, #0	; 0x0
  57331c:	e3a00000 	mov	r0, #0	; 0x0
  573320:	e344103e 	movt	r1, #16446	; 0x403e
  573324:	ec410b15 	vmov	d5, r0, r1
  573328:	eeb47bc5 	fcmped	d7, d5
  57332c:	eef1fa10 	fmstat
  573330:	caffffe4 	bgt	5732c8 <_ZN9Character16checkDestinationEv+0x1ca8>
  573334:	e5d4391f 	ldrb	r3, [r4, #2335]
  573338:	eef0ea48 	fcpys	s29, s16
  57333c:	ed9dda67 	flds	s26, [sp, #412]
  573340:	edddda68 	flds	s27, [sp, #416]
  573344:	e3530000 	cmp	r3, #0	; 0x0
  573348:	edddca69 	flds	s25, [sp, #420]
  57334c:	12466001 	subne	r6, r6, #1	; 0x1
  573350:	02866001 	addeq	r6, r6, #1	; 0x1
  573354:	eeb08a69 	fcpys	s16, s19
  573358:	eeb0ea6a 	fcpys	s28, s21
  57335c:	eaffffb8 	b	573244 <_ZN9Character16checkDestinationEv+0x1c24>
  573360:	e5940914 	ldr	r0, [r4, #2324]
  573364:	e28000a4 	add	r0, r0, #164	; 0xa4
  573368:	ebfe82d7 	bl	513ecc <_ZNKSt6vectorIN6glitch4core8vector3dIfEE13GameAllocatorIS3_EE4sizeEv>
  57336c:	e1560000 	cmp	r6, r0
  573370:	a3a00000 	movge	r0, #0	; 0x0
  573374:	b3a00001 	movlt	r0, #1	; 0x1
  573378:	eaffffb5 	b	573254 <_ZN9Character16checkDestinationEv+0x1c34>
  57337c:	e594c02c 	ldr	ip, [r4, #44]
  573380:	eafffc44 	b	572498 <_ZN9Character16checkDestinationEv+0xe78>
  573384:	e5943000 	ldr	r3, [r4]
  573388:	e1a00004 	mov	r0, r4
  57338c:	e594602c 	ldr	r6, [r4, #44]
  573390:	ed968a18 	flds	s16, [r6, #96]
  573394:	e1a0e00f 	mov	lr, pc
  573398:	e593f0a0 	ldr	pc, [r3, #160]
  57339c:	e51f3234 	ldr	r3, [pc, #-564]	; 573170 <_ZN9Character16checkDestinationEv+0x1b50>
  5733a0:	ed5f7a8b 	flds	s15, [pc, #-556]
  5733a4:	ee877a8a 	fdivs	s14, s15, s20
  5733a8:	e7953003 	ldr	r3, [r5, r3]
  5733ac:	ed936a00 	flds	s12, [r3]
  5733b0:	ee050a10 	fmsr	s10, r0
  5733b4:	eebc6ac6 	ftouizs	s12, s12
  5733b8:	ee656a27 	fmuls	s13, s10, s15
  5733bc:	eef87a46 	fuitos	s15, s12
  5733c0:	ee666aa7 	fmuls	s13, s13, s15
  5733c4:	ed5f7a95 	flds	s15, [pc, #-596]
  5733c8:	eec67aa7 	fdivs	s15, s13, s15
  5733cc:	ee777a27 	fadds	s15, s14, s15
  5733d0:	ee388a27 	fadds	s16, s16, s15
  5733d4:	ed868a18 	fsts	s16, [r6, #96]
  5733d8:	e594c02c 	ldr	ip, [r4, #44]
  5733dc:	ed9c7a18 	flds	s14, [ip, #96]
  5733e0:	eef07a47 	fcpys	s15, s14
  5733e4:	e1a0300c 	mov	r3, ip
  5733e8:	eafffb88 	b	572210 <_ZN9Character16checkDestinationEv+0xbf0>
  5733ec:	e5920074 	ldr	r0, [r2, #116]
  5733f0:	e3500002 	cmp	r0, #2	; 0x2
  5733f4:	1afffb63 	bne	572188 <_ZN9Character16checkDestinationEv+0xb68>
  5733f8:	ed926a06 	flds	s12, [r2, #24]
  5733fc:	ed927a08 	flds	s14, [r2, #32]
  573400:	ee367a47 	fsubs	s14, s12, s14
  573404:	edd25a05 	flds	s11, [r2, #20]
  573408:	ed926a07 	flds	s12, [r2, #28]
  57340c:	ee277a07 	fmuls	s14, s14, s14
  573410:	ee356ac6 	fsubs	s12, s11, s12
  573414:	ee067a06 	fmacs	s14, s12, s12
  573418:	ed1f6aa9 	flds	s12, [pc, #-676]
  57341c:	eeb47ac6 	fcmpes	s14, s12
  573420:	eef1fa10 	fmstat
  573424:	dafffb57 	ble	572188 <_ZN9Character16checkDestinationEv+0xb68>
  573428:	e5dc3065 	ldrb	r3, [ip, #101]
  57342c:	e2233001 	eor	r3, r3, #1	; 0x1
  573430:	e5cc3065 	strb	r3, [ip, #101]
  573434:	e594302c 	ldr	r3, [r4, #44]
  573438:	e5c31066 	strb	r1, [r3, #102]
  57343c:	e594302c 	ldr	r3, [r4, #44]
  573440:	eafffb50 	b	572188 <_ZN9Character16checkDestinationEv+0xb68>
