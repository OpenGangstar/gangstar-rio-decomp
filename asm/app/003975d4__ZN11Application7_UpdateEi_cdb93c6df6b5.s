/* _ZN11Application7_UpdateEi
 * Application::_Update(int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 11578
 * Address: 0x003975d4  Size: 0x510
 * Instruction mode: ARM
 * Gameplay area: app
 * Component: unassigned
 * Attribution evidence: symbol scope:Application; source candidate from embedded path
 * Source file candidate: Application.cpp
 * Section: .text
 * Alias symbol indices: 11578
 * Status: analysis listing
 */

003975d4 <_ZN11Application7_UpdateEi>:
  3975d4:	e92d4ff0 	push	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
  3975d8:	ed2d8b02 	vstmdb	sp!, {d8}
  3975dc:	e24dd01c 	sub	sp, sp, #28	; 0x1c
  3975e0:	e1a07001 	mov	r7, r1
  3975e4:	e1a05000 	mov	r5, r0
  3975e8:	eb06be63 	bl	546f7c <_Z21AndroidGetDeviceModelv>
  3975ec:	e59f1494 	ldr	r1, [pc, #1172]	; 397a88 <_ZN11Application7_UpdateEi+0x4b4>
  3975f0:	e59f4494 	ldr	r4, [pc, #1172]	; 397a8c <_ZN11Application7_UpdateEi+0x4b8>
  3975f4:	e08f1001 	add	r1, pc, r1
  3975f8:	e59f6490 	ldr	r6, [pc, #1168]	; 397a90 <_ZN11Application7_UpdateEi+0x4bc>
  3975fc:	ebff673e 	bl	3712fc <_ZN3glf11GlobalsBaseD1Ev-0x24c>
  397600:	e08f4004 	add	r4, pc, r4
  397604:	e3500000 	cmp	r0, #0	; 0x0
  397608:	13a02001 	movne	r2, #1	; 0x1
  39760c:	17943006 	ldrne	r3, [r4, r6]
  397610:	15c32000 	strbne	r2, [r3]
  397614:	eb120fcb 	bl	81b548 <_ZN6glitch2os5Timer15getMicroSecondsEv>
  397618:	e1a01007 	mov	r1, r7
  39761c:	e1a0a000 	mov	sl, r0
  397620:	e1a00005 	mov	r0, r5
  397624:	eb00219e 	bl	39fca4 <_ZN11Application18updateDelayedTasksEi>
  397628:	e59f3464 	ldr	r3, [pc, #1124]	; 397a94 <_ZN11Application7_UpdateEi+0x4c0>
  39762c:	e7943003 	ldr	r3, [r4, r3]
  397630:	e5933000 	ldr	r3, [r3]
  397634:	e3530000 	cmp	r3, #0	; 0x0
  397638:	0a000008 	beq	397660 <_ZN11Application7_UpdateEi+0x8c>
  39763c:	e30028b8 	movw	r2, #2232	; 0x8b8
  397640:	e3a08c01 	mov	r8, #256	; 0x100
  397644:	e3a09000 	mov	r9, #0	; 0x0
  397648:	e18300d2 	ldrd	r0, [r3, r2]
  39764c:	e1cd01f0 	strd	r0, [sp, #16]
  397650:	e0000008 	and	r0, r0, r8
  397654:	e3500c01 	cmp	r0, #256	; 0x100
  397658:	e0011009 	and	r1, r1, r9
  39765c:	0a0000c1 	beq	397968 <_ZN11Application7_UpdateEi+0x394>
  397660:	e3073a9c 	movw	r3, #31388	; 0x7a9c
  397664:	ee067a10 	fmsr	s12, r7
  397668:	e3403001 	movt	r3, #1	; 0x1
  39766c:	e2858b5e 	add	r8, r5, #96256	; 0x17800
  397670:	e2888fa7 	add	r8, r8, #668	; 0x29c
  397674:	eeb88bc6 	fsitod	d8, s12
  397678:	e7957003 	ldr	r7, [r5, r3]
  39767c:	e1570008 	cmp	r7, r8
  397680:	0a000009 	beq	3976ac <_ZN11Application7_UpdateEi+0xd8>
  397684:	e5979008 	ldr	r9, [r7, #8]
  397688:	e1a00009 	mov	r0, r9
  39768c:	e5993000 	ldr	r3, [r9]
  397690:	e1a0e00f 	mov	lr, pc
  397694:	e593f00c 	ldr	pc, [r3, #12]
  397698:	e3500000 	cmp	r0, #0	; 0x0
  39769c:	1a00008e 	bne	3978dc <_ZN11Application7_UpdateEi+0x308>
  3976a0:	e5977000 	ldr	r7, [r7]
  3976a4:	e1570008 	cmp	r7, r8
  3976a8:	1afffff5 	bne	397684 <_ZN11Application7_UpdateEi+0xb0>
  3976ac:	ebffe4d6 	bl	390a0c <_ZN7MenuMgr11getInstanceEv>
  3976b0:	e3077ae4 	movw	r7, #31460	; 0x7ae4
  3976b4:	e3407001 	movt	r7, #1	; 0x1
  3976b8:	e1a08000 	mov	r8, r0
  3976bc:	e7950007 	ldr	r0, [r5, r7]
  3976c0:	eb003b72 	bl	3a6490 <_ZNK12StateMachine12getTimeStampEv>
  3976c4:	ec410b16 	vmov	d6, r0, r1
  3976c8:	eefd7bc6 	ftosizd	s15, d6
  3976cc:	e1a00008 	mov	r0, r8
  3976d0:	ee171a90 	fmrs	r1, s15
  3976d4:	eb088e29 	bl	5baf80 <_ZN7MenuMgr6UpdateEi>
  3976d8:	ebffe4cb 	bl	390a0c <_ZN7MenuMgr11getInstanceEv>
  3976dc:	e590300c 	ldr	r3, [r0, #12]
  3976e0:	e3530000 	cmp	r3, #0	; 0x0
  3976e4:	0a00000a 	beq	397714 <_ZN11Application7_UpdateEi+0x140>
  3976e8:	ebffe4c7 	bl	390a0c <_ZN7MenuMgr11getInstanceEv>
  3976ec:	e590800c 	ldr	r8, [r0, #12]
  3976f0:	e7950007 	ldr	r0, [r5, r7]
  3976f4:	e5983000 	ldr	r3, [r8]
  3976f8:	e5937008 	ldr	r7, [r3, #8]
  3976fc:	eb003b63 	bl	3a6490 <_ZNK12StateMachine12getTimeStampEv>
  397700:	ec410b16 	vmov	d6, r0, r1
  397704:	eefd7bc6 	ftosizd	s15, d6
  397708:	e1a00008 	mov	r0, r8
  39770c:	ee171a90 	fmrs	r1, s15
  397710:	e12fff37 	blx	r7
  397714:	ebffe4bc 	bl	390a0c <_ZN7MenuMgr11getInstanceEv>
  397718:	e5903004 	ldr	r3, [r0, #4]
  39771c:	e3530000 	cmp	r3, #0	; 0x0
  397720:	0a00000c 	beq	397758 <_ZN11Application7_UpdateEi+0x184>
  397724:	ebffe4b8 	bl	390a0c <_ZN7MenuMgr11getInstanceEv>
  397728:	e3073ae4 	movw	r3, #31460	; 0x7ae4
  39772c:	e3403001 	movt	r3, #1	; 0x1
  397730:	e5907004 	ldr	r7, [r0, #4]
  397734:	e7950003 	ldr	r0, [r5, r3]
  397738:	e5973000 	ldr	r3, [r7]
  39773c:	e5938008 	ldr	r8, [r3, #8]
  397740:	eb003b52 	bl	3a6490 <_ZNK12StateMachine12getTimeStampEv>
  397744:	ec410b16 	vmov	d6, r0, r1
  397748:	eefd7bc6 	ftosizd	s15, d6
  39774c:	e1a00007 	mov	r0, r7
  397750:	ee171a90 	fmrs	r1, s15
  397754:	e12fff38 	blx	r8
  397758:	e3071ae4 	movw	r1, #31460	; 0x7ae4
  39775c:	ec532b18 	vmov	r2, r3, d8
  397760:	e3401001 	movt	r1, #1	; 0x1
  397764:	e59f732c 	ldr	r7, [pc, #812]	; 397a98 <_ZN11Application7_UpdateEi+0x4c4>
  397768:	e3078abc 	movw	r8, #31420	; 0x7abc
  39776c:	e7951001 	ldr	r1, [r5, r1]
  397770:	e08f7007 	add	r7, pc, r7
  397774:	e3408001 	movt	r8, #1	; 0x1
  397778:	e1a00001 	mov	r0, r1
  39777c:	e5911000 	ldr	r1, [r1]
  397780:	e1a0e00f 	mov	lr, pc
  397784:	e591f008 	ldr	pc, [r1, #8]
  397788:	e59f330c 	ldr	r3, [pc, #780]	; 397a9c <_ZN11Application7_UpdateEi+0x4c8>
  39778c:	e5972000 	ldr	r2, [r7]
  397790:	e7943003 	ldr	r3, [r4, r3]
  397794:	e3120001 	tst	r2, #1	; 0x1
  397798:	e3a02001 	mov	r2, #1	; 0x1
  39779c:	e5c32000 	strb	r2, [r3]
  3977a0:	e7953008 	ldr	r3, [r5, r8]
  3977a4:	e5939008 	ldr	r9, [r3, #8]
  3977a8:	0a000068 	beq	397950 <_ZN11Application7_UpdateEi+0x37c>
  3977ac:	e593301c 	ldr	r3, [r3, #28]
  3977b0:	e1a00003 	mov	r0, r3
  3977b4:	e5933000 	ldr	r3, [r3]
  3977b8:	e1a0e00f 	mov	lr, pc
  3977bc:	e593f00c 	ldr	pc, [r3, #12]
  3977c0:	e59f32d8 	ldr	r3, [pc, #728]	; 397aa0 <_ZN11Application7_UpdateEi+0x4cc>
  3977c4:	e08f3003 	add	r3, pc, r3
  3977c8:	e5932000 	ldr	r2, [r3]
  3977cc:	e0622000 	rsb	r2, r2, r0
  3977d0:	e3520e7d 	cmp	r2, #2000	; 0x7d0
  3977d4:	da000005 	ble	3977f0 <_ZN11Application7_UpdateEi+0x21c>
  3977d8:	e5830000 	str	r0, [r3]
  3977dc:	e59f32c0 	ldr	r3, [pc, #704]	; 397aa4 <_ZN11Application7_UpdateEi+0x4d0>
  3977e0:	e7943003 	ldr	r3, [r4, r3]
  3977e4:	e5d33000 	ldrb	r3, [r3]
  3977e8:	e3530000 	cmp	r3, #0	; 0x0
  3977ec:	1a000074 	bne	3979c4 <_ZN11Application7_UpdateEi+0x3f0>
  3977f0:	e59f72b0 	ldr	r7, [pc, #688]	; 397aa8 <_ZN11Application7_UpdateEi+0x4d4>
  3977f4:	e08f7007 	add	r7, pc, r7
  3977f8:	e5973000 	ldr	r3, [r7]
  3977fc:	e3130001 	tst	r3, #1	; 0x1
  397800:	0a000040 	beq	397908 <_ZN11Application7_UpdateEi+0x334>
  397804:	e3073abc 	movw	r3, #31420	; 0x7abc
  397808:	e3403001 	movt	r3, #1	; 0x1
  39780c:	e7953003 	ldr	r3, [r5, r3]
  397810:	e593301c 	ldr	r3, [r3, #28]
  397814:	e1a00003 	mov	r0, r3
  397818:	e5933000 	ldr	r3, [r3]
  39781c:	e1a0e00f 	mov	lr, pc
  397820:	e593f00c 	ldr	pc, [r3, #12]
  397824:	e59f3280 	ldr	r3, [pc, #640]	; 397aac <_ZN11Application7_UpdateEi+0x4d8>
  397828:	e08f3003 	add	r3, pc, r3
  39782c:	e5932000 	ldr	r2, [r3]
  397830:	e0622000 	rsb	r2, r2, r0
  397834:	e3520efa 	cmp	r2, #4000	; 0xfa0
  397838:	da00000a 	ble	397868 <_ZN11Application7_UpdateEi+0x294>
  39783c:	e5830000 	str	r0, [r3]
  397840:	e59f3268 	ldr	r3, [pc, #616]	; 397ab0 <_ZN11Application7_UpdateEi+0x4dc>
  397844:	e7943003 	ldr	r3, [r4, r3]
  397848:	e5d33000 	ldrb	r3, [r3]
  39784c:	e3530000 	cmp	r3, #0	; 0x0
  397850:	1a000077 	bne	397a34 <_ZN11Application7_UpdateEi+0x460>
  397854:	e59f3258 	ldr	r3, [pc, #600]	; 397ab4 <_ZN11Application7_UpdateEi+0x4e0>
  397858:	e7943003 	ldr	r3, [r4, r3]
  39785c:	e5d33000 	ldrb	r3, [r3]
  397860:	e3530000 	cmp	r3, #0	; 0x0
  397864:	1a000052 	bne	3979b4 <_ZN11Application7_UpdateEi+0x3e0>
  397868:	eb120f36 	bl	81b548 <_ZN6glitch2os5Timer15getMicroSecondsEv>
  39786c:	e59f3244 	ldr	r3, [pc, #580]	; 397ab8 <_ZN11Application7_UpdateEi+0x4e4>
  397870:	e7942003 	ldr	r2, [r4, r3]
  397874:	e59f3240 	ldr	r3, [pc, #576]	; 397abc <_ZN11Application7_UpdateEi+0x4e8>
  397878:	e5d21000 	ldrb	r1, [r2]
  39787c:	e7943003 	ldr	r3, [r4, r3]
  397880:	e3510000 	cmp	r1, #0	; 0x0
  397884:	e5932000 	ldr	r2, [r3]
  397888:	e06aa002 	rsb	sl, sl, r2
  39788c:	e08aa000 	add	sl, sl, r0
  397890:	e583a000 	str	sl, [r3]
  397894:	0a000009 	beq	3978c0 <_ZN11Application7_UpdateEi+0x2ec>
  397898:	e59f3220 	ldr	r3, [pc, #544]	; 397ac0 <_ZN11Application7_UpdateEi+0x4ec>
  39789c:	e7942003 	ldr	r2, [r4, r3]
  3978a0:	e59f321c 	ldr	r3, [pc, #540]	; 397ac4 <_ZN11Application7_UpdateEi+0x4f0>
  3978a4:	e5d22000 	ldrb	r2, [r2]
  3978a8:	e7941003 	ldr	r1, [r4, r3]
  3978ac:	e59f3214 	ldr	r3, [pc, #532]	; 397ac8 <_ZN11Application7_UpdateEi+0x4f4>
  3978b0:	e5911000 	ldr	r1, [r1]
  3978b4:	e7943003 	ldr	r3, [r4, r3]
  3978b8:	e0020291 	mul	r2, r1, r2
  3978bc:	e5832000 	str	r2, [r3]
  3978c0:	e7943006 	ldr	r3, [r4, r6]
  3978c4:	e5d33000 	ldrb	r3, [r3]
  3978c8:	e3530000 	cmp	r3, #0	; 0x0
  3978cc:	1a000009 	bne	3978f8 <_ZN11Application7_UpdateEi+0x324>
  3978d0:	e28dd01c 	add	sp, sp, #28	; 0x1c
  3978d4:	ecbd8b02 	vldmia	sp!, {d8}
  3978d8:	e8bd8ff0 	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
  3978dc:	e1a00009 	mov	r0, r9
  3978e0:	e5991000 	ldr	r1, [r9]
  3978e4:	ec532b18 	vmov	r2, r3, d8
  3978e8:	e1a0e00f 	mov	lr, pc
  3978ec:	e591f008 	ldr	pc, [r1, #8]
  3978f0:	e5977000 	ldr	r7, [r7]
  3978f4:	eaffff6a 	b	3976a4 <_ZN11Application7_UpdateEi+0xd0>
  3978f8:	e28dd01c 	add	sp, sp, #28	; 0x1c
  3978fc:	ecbd8b02 	vldmia	sp!, {d8}
  397900:	e8bd4ff0 	pop	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
  397904:	eaff6706 	b	371524 <_ZN3glf11GlobalsBaseD1Ev-0x24>
  397908:	e1a00007 	mov	r0, r7
  39790c:	ebff6569 	bl	370eb8 <_ZN3glf11GlobalsBaseD1Ev-0x690>
  397910:	e3500000 	cmp	r0, #0	; 0x0
  397914:	0affffba 	beq	397804 <_ZN11Application7_UpdateEi+0x230>
  397918:	e3073abc 	movw	r3, #31420	; 0x7abc
  39791c:	e3403001 	movt	r3, #1	; 0x1
  397920:	e7953003 	ldr	r3, [r5, r3]
  397924:	e593301c 	ldr	r3, [r3, #28]
  397928:	e1a00003 	mov	r0, r3
  39792c:	e5933000 	ldr	r3, [r3]
  397930:	e1a0e00f 	mov	lr, pc
  397934:	e593f00c 	ldr	pc, [r3, #12]
  397938:	e59f318c 	ldr	r3, [pc, #396]	; 397acc <_ZN11Application7_UpdateEi+0x4f8>
  39793c:	e08f3003 	add	r3, pc, r3
  397940:	e5830000 	str	r0, [r3]
  397944:	e1a00007 	mov	r0, r7
  397948:	ebff6608 	bl	371170 <_ZN3glf11GlobalsBaseD1Ev-0x3d8>
  39794c:	eaffffac 	b	397804 <_ZN11Application7_UpdateEi+0x230>
  397950:	e1a00007 	mov	r0, r7
  397954:	ebff6557 	bl	370eb8 <_ZN3glf11GlobalsBaseD1Ev-0x690>
  397958:	e3500000 	cmp	r0, #0	; 0x0
  39795c:	1a00003b 	bne	397a50 <_ZN11Application7_UpdateEi+0x47c>
  397960:	e7953008 	ldr	r3, [r5, r8]
  397964:	eaffff90 	b	3977ac <_ZN11Application7_UpdateEi+0x1d8>
  397968:	e3510000 	cmp	r1, #0	; 0x0
  39796c:	1affff3b 	bne	397660 <_ZN11Application7_UpdateEi+0x8c>
  397970:	e1cd01d0 	ldrd	r0, [sp, #16]
  397974:	e3a08502 	mov	r8, #8388608	; 0x800000
  397978:	e3a09000 	mov	r9, #0	; 0x0
  39797c:	e0000008 	and	r0, r0, r8
  397980:	e0011009 	and	r1, r1, r9
  397984:	e3500502 	cmp	r0, #8388608	; 0x800000
  397988:	1affff34 	bne	397660 <_ZN11Application7_UpdateEi+0x8c>
  39798c:	e3510000 	cmp	r1, #0	; 0x0
  397990:	1affff32 	bne	397660 <_ZN11Application7_UpdateEi+0x8c>
  397994:	e1a00003 	mov	r0, r3
  397998:	e5933000 	ldr	r3, [r3]
  39799c:	e1a0e00f 	mov	lr, pc
  3979a0:	e593f140 	ldr	pc, [r3, #320]
  3979a4:	eddf7a36 	flds	s15, [pc, #216]
  3979a8:	ee179a90 	fmrs	r9, s15
  3979ac:	e58094f8 	str	r9, [r0, #1272]
  3979b0:	eaffff2a 	b	397660 <_ZN11Application7_UpdateEi+0x8c>
  3979b4:	e59f3114 	ldr	r3, [pc, #276]	; 397ad0 <_ZN11Application7_UpdateEi+0x4fc>
  3979b8:	e7940003 	ldr	r0, [r4, r3]
  3979bc:	eb091fcf 	bl	5df900 <_ZN17GameObjectManager5PrintEv>
  3979c0:	eaffffa8 	b	397868 <_ZN11Application7_UpdateEi+0x294>
  3979c4:	e1a00009 	mov	r0, r9
  3979c8:	eb0f8946 	bl	779ee8 <_ZNK6glitch5video12IVideoDriver6getFPSEv>
  3979cc:	e59f3100 	ldr	r3, [pc, #256]	; 397ad4 <_ZN11Application7_UpdateEi+0x500>
  3979d0:	e3a01000 	mov	r1, #0	; 0x0
  3979d4:	e08f3003 	add	r3, pc, r3
  3979d8:	ed938a00 	flds	s16, [r3]
  3979dc:	eeb78ac8 	fcvtds	d8, s16
  3979e0:	e1a0b000 	mov	fp, r0
  3979e4:	e1a00009 	mov	r0, r9
  3979e8:	eb0f8940 	bl	779ef0 <_ZNK6glitch5video12IVideoDriver22getPrimitiveCountDrawnEj>
  3979ec:	e1a08000 	mov	r8, r0
  3979f0:	e1a00009 	mov	r0, r9
  3979f4:	eb0f8944 	bl	779f0c <_ZNK6glitch5video12IVideoDriver16getDrawCallCountEv>
  3979f8:	e1a07000 	mov	r7, r0
  3979fc:	e1a00009 	mov	r0, r9
  397a00:	eb0f8943 	bl	779f14 <_ZNK6glitch5video12IVideoDriver18getDrawCall2DCountEv>
  397a04:	e1a0100b 	mov	r1, fp
  397a08:	ec532b18 	vmov	r2, r3, d8
  397a0c:	e58d8000 	str	r8, [sp]
  397a10:	e58d7004 	str	r7, [sp, #4]
  397a14:	e58d0008 	str	r0, [sp, #8]
  397a18:	e59f00b8 	ldr	r0, [pc, #184]	; 397ad8 <_ZN11Application7_UpdateEi+0x504>
  397a1c:	e08f0000 	add	r0, pc, r0
  397a20:	eb15b538 	bl	904f08 <_ZN3glf7Console7PrintlnEPKcz>
  397a24:	e59f00b0 	ldr	r0, [pc, #176]	; 397adc <_ZN11Application7_UpdateEi+0x508>
  397a28:	e08f0000 	add	r0, pc, r0
  397a2c:	eb15b535 	bl	904f08 <_ZN3glf7Console7PrintlnEPKcz>
  397a30:	eaffff6e 	b	3977f0 <_ZN11Application7_UpdateEi+0x21c>
  397a34:	ebffd213 	bl	38c288 <_Z13PrintMemStatsv>
  397a38:	e59f3074 	ldr	r3, [pc, #116]	; 397ab4 <_ZN11Application7_UpdateEi+0x4e0>
  397a3c:	e7943003 	ldr	r3, [r4, r3]
  397a40:	e5d33000 	ldrb	r3, [r3]
  397a44:	e3530000 	cmp	r3, #0	; 0x0
  397a48:	0affff86 	beq	397868 <_ZN11Application7_UpdateEi+0x294>
  397a4c:	eaffffd8 	b	3979b4 <_ZN11Application7_UpdateEi+0x3e0>
  397a50:	e7953008 	ldr	r3, [r5, r8]
  397a54:	e593301c 	ldr	r3, [r3, #28]
  397a58:	e1a00003 	mov	r0, r3
  397a5c:	e5933000 	ldr	r3, [r3]
  397a60:	e1a0e00f 	mov	lr, pc
  397a64:	e593f00c 	ldr	pc, [r3, #12]
  397a68:	e59f3070 	ldr	r3, [pc, #112]	; 397ae0 <_ZN11Application7_UpdateEi+0x50c>
  397a6c:	e08f3003 	add	r3, pc, r3
  397a70:	e5830000 	str	r0, [r3]
  397a74:	e1a00007 	mov	r0, r7
  397a78:	ebff65bc 	bl	371170 <_ZN3glf11GlobalsBaseD1Ev-0x3d8>
  397a7c:	e7953008 	ldr	r3, [r5, r8]
  397a80:	eaffff49 	b	3977ac <_ZN11Application7_UpdateEi+0x1d8>
  397a84:	00000000 	.word	0x00000000
  397a88:	00993028 	.word	0x00993028
  397a8c:	00aedea4 	.word	0x00aedea4
  397a90:	00003524 	.word	0x00003524
  397a94:	00003748 	.word	0x00003748
  397a98:	00b06a74 	.word	0x00b06a74
  397a9c:	00001bd4 	.word	0x00001bd4
  397aa0:	00c86ecc 	.word	0x00c86ecc
  397aa4:	00002994 	.word	0x00002994
  397aa8:	00b069f4 	.word	0x00b069f4
  397aac:	00c86e6c 	.word	0x00c86e6c
  397ab0:	0000149c 	.word	0x0000149c
  397ab4:	000035cc 	.word	0x000035cc
  397ab8:	000009c0 	.word	0x000009c0
  397abc:	000038c8 	.word	0x000038c8
  397ac0:	00003c28 	.word	0x00003c28
  397ac4:	000035d8 	.word	0x000035d8
  397ac8:	00001dc0 	.word	0x00001dc0
  397acc:	00c86d58 	.word	0x00c86d58
  397ad0:	00003600 	.word	0x00003600
  397ad4:	00b06800 	.word	0x00b06800
  397ad8:	00992c08 	.word	0x00992c08
  397adc:	009fe2dc 	.word	0x009fe2dc
  397ae0:	00c86c24 	.word	0x00c86c24
