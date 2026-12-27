/* _ZN11Application5_DrawEv
 * Application::_Draw()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 8418
 * Address: 0x0039653c  Size: 0x1098
 * Instruction mode: ARM
 * Gameplay area: app
 * Component: unassigned
 * Attribution evidence: symbol scope:Application; source candidate from embedded path
 * Source file candidate: Application.cpp
 * Section: .text
 * Alias symbol indices: 8418
 * Status: analysis listing
 */

0039653c <_ZN11Application5_DrawEv>:
  39653c:	e92d4ff0 	push	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
  396540:	e59f4e84 	ldr	r4, [pc, #3716]	; 3973cc <_ZN11Application5_DrawEv+0xe90>
  396544:	e59f8e84 	ldr	r8, [pc, #3716]	; 3973d0 <_ZN11Application5_DrawEv+0xe94>
  396548:	e24dd0b4 	sub	sp, sp, #180	; 0xb4
  39654c:	e08f4004 	add	r4, pc, r4
  396550:	e1a05000 	mov	r5, r0
  396554:	e7943008 	ldr	r3, [r4, r8]
  396558:	e5933000 	ldr	r3, [r3]
  39655c:	e58d30ac 	str	r3, [sp, #172]
  396560:	eb1213f8 	bl	81b548 <_ZN6glitch2os5Timer15getMicroSecondsEv>
  396564:	e3073ae4 	movw	r3, #31460	; 0x7ae4
  396568:	e3403001 	movt	r3, #1	; 0x1
  39656c:	e1a09000 	mov	r9, r0
  396570:	e7950003 	ldr	r0, [r5, r3]
  396574:	eb003fe4 	bl	3a650c <_ZN12StateMachine10isDrawableEv>
  396578:	e3500000 	cmp	r0, #0	; 0x0
  39657c:	0a000006 	beq	39659c <_ZN11Application5_DrawEv+0x60>
  396580:	e59f3e4c 	ldr	r3, [pc, #3660]	; 3973d4 <_ZN11Application5_DrawEv+0xe98>
  396584:	e7943003 	ldr	r3, [r4, r3]
  396588:	e5932000 	ldr	r2, [r3]
  39658c:	e3520000 	cmp	r2, #0	; 0x0
  396590:	c2422001 	subgt	r2, r2, #1	; 0x1
  396594:	c5832000 	strgt	r2, [r3]
  396598:	da000006 	ble	3965b8 <_ZN11Application5_DrawEv+0x7c>
  39659c:	e7943008 	ldr	r3, [r4, r8]
  3965a0:	e59d20ac 	ldr	r2, [sp, #172]
  3965a4:	e5933000 	ldr	r3, [r3]
  3965a8:	e1520003 	cmp	r2, r3
  3965ac:	1a000407 	bne	3975d0 <_ZN11Application5_DrawEv+0x1094>
  3965b0:	e28dd0b4 	add	sp, sp, #180	; 0xb4
  3965b4:	e8bd8ff0 	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
  3965b8:	e3073abc 	movw	r3, #31420	; 0x7abc
  3965bc:	e3072b16 	movw	r2, #31510	; 0x7b16
  3965c0:	e3403001 	movt	r3, #1	; 0x1
  3965c4:	e3402001 	movt	r2, #1	; 0x1
  3965c8:	e7953003 	ldr	r3, [r5, r3]
  3965cc:	e7d57002 	ldrb	r7, [r5, r2]
  3965d0:	e5931018 	ldr	r1, [r3, #24]
  3965d4:	e3570000 	cmp	r7, #0	; 0x0
  3965d8:	e58d1020 	str	r1, [sp, #32]
  3965dc:	e5936008 	ldr	r6, [r3, #8]
  3965e0:	0a000132 	beq	396ab0 <_ZN11Application5_DrawEv+0x574>
  3965e4:	e3073b28 	movw	r3, #31528	; 0x7b28
  3965e8:	e3403001 	movt	r3, #1	; 0x1
  3965ec:	e7953003 	ldr	r3, [r5, r3]
  3965f0:	e3530000 	cmp	r3, #0	; 0x0
  3965f4:	12857b5e 	addne	r7, r5, #96256	; 0x17800
  3965f8:	12877fca 	addne	r7, r7, #808	; 0x328
  3965fc:	0a0003d2 	beq	39754c <_ZN11Application5_DrawEv+0x1010>
  396600:	e3a01001 	mov	r1, #1	; 0x1
  396604:	e1a00005 	mov	r0, r5
  396608:	ebff7a79 	bl	374ff4 <_ZN3glf3App7PrepareEi>
  39660c:	e3a01000 	mov	r1, #0	; 0x0
  396610:	e7c7101f 	bfc	r1, #0, #8
  396614:	e3073b3c 	movw	r3, #31548	; 0x7b3c
  396618:	e3403001 	movt	r3, #1	; 0x1
  39661c:	e7cf141f 	bfc	r1, #8, #8
  396620:	e7d7181f 	bfc	r1, #16, #8
  396624:	e3a02001 	mov	r2, #1	; 0x1
  396628:	e3c114ff 	bic	r1, r1, #-16777216	; 0xff000000
  39662c:	e7c52003 	strb	r2, [r5, r3]
  396630:	e1a00006 	mov	r0, r6
  396634:	e5963000 	ldr	r3, [r6]
  396638:	e1a0e00f 	mov	lr, pc
  39663c:	e593f0c0 	ldr	pc, [r3, #192]
  396640:	e28d1058 	add	r1, sp, #88	; 0x58
  396644:	e28d205c 	add	r2, sp, #92	; 0x5c
  396648:	e1a00005 	mov	r0, r5
  39664c:	eb000a05 	bl	398e68 <_ZNK11Application19GetScreenDimensionsERiS0_>
  396650:	ebffd128 	bl	38aaf8 <_ZN11CHudManager11getInstanceEv>
  396654:	e3072b2c 	movw	r2, #31532	; 0x7b2c
  396658:	e3073b30 	movw	r3, #31536	; 0x7b30
  39665c:	e3402001 	movt	r2, #1	; 0x1
  396660:	e3403001 	movt	r3, #1	; 0x1
  396664:	eddd6a16 	flds	s13, [sp, #88]
  396668:	e7952002 	ldr	r2, [r5, r2]
  39666c:	eef86ae6 	fsitos	s13, s13
  396670:	e7953003 	ldr	r3, [r5, r3]
  396674:	ee062a10 	fmsr	s12, r2
  396678:	ee073a10 	fmsr	s14, r3
  39667c:	eddd7a17 	flds	s15, [sp, #92]
  396680:	eeb86ac6 	fsitos	s12, s12
  396684:	eeb87ac7 	fsitos	s14, s14
  396688:	eef87ae7 	fsitos	s15, s15
  39668c:	ee865a26 	fdivs	s10, s12, s13
  396690:	eec75a27 	fdivs	s11, s14, s15
  396694:	ee151a10 	fmrs	r1, s10
  396698:	ee152a90 	fmrs	r2, s11
  39669c:	eb023a1e 	bl	424f1c <_ZN11CHudManager7ScaleMeEff>
  3966a0:	e1a01007 	mov	r1, r7
  3966a4:	e5963000 	ldr	r3, [r6]
  3966a8:	e1a00006 	mov	r0, r6
  3966ac:	e1a0e00f 	mov	lr, pc
  3966b0:	e593f070 	ldr	pc, [r3, #112]
  3966b4:	e3a01000 	mov	r1, #0	; 0x0
  3966b8:	e59f2d18 	ldr	r2, [pc, #3352]	; 3973d8 <_ZN11Application5_DrawEv+0xe9c>
  3966bc:	e7c7101f 	bfc	r1, #0, #8
  3966c0:	e3a03080 	mov	r3, #128	; 0x80
  3966c4:	e7cf141f 	bfc	r1, #8, #8
  3966c8:	e1a00006 	mov	r0, r6
  3966cc:	e7d7181f 	bfc	r1, #16, #8
  3966d0:	e58d2018 	str	r2, [sp, #24]
  3966d4:	e38114ff 	orr	r1, r1, #-16777216	; 0xff000000
  3966d8:	e58630f8 	str	r3, [r6, #248]
  3966dc:	e5963000 	ldr	r3, [r6]
  3966e0:	e1a0e00f 	mov	lr, pc
  3966e4:	e593f0c0 	ldr	pc, [r3, #192]
  3966e8:	e59dc018 	ldr	ip, [sp, #24]
  3966ec:	e794300c 	ldr	r3, [r4, ip]
  3966f0:	e5933000 	ldr	r3, [r3]
  3966f4:	e3530000 	cmp	r3, #0	; 0x0
  3966f8:	0a00011b 	beq	396b6c <_ZN11Application5_DrawEv+0x630>
  3966fc:	e5d3310e 	ldrb	r3, [r3, #270]
  396700:	e3530000 	cmp	r3, #0	; 0x0
  396704:	0a000118 	beq	396b6c <_ZN11Application5_DrawEv+0x630>
  396708:	e59f7ccc 	ldr	r7, [pc, #3276]	; 3973dc <_ZN11Application5_DrawEv+0xea0>
  39670c:	e7943007 	ldr	r3, [r4, r7]
  396710:	e5d3a000 	ldrb	sl, [r3]
  396714:	e35a0000 	cmp	sl, #0	; 0x0
  396718:	0a00024f 	beq	39705c <_ZN11Application5_DrawEv+0xb20>
  39671c:	e3a0b000 	mov	fp, #0	; 0x0
  396720:	e59fccb8 	ldr	ip, [pc, #3256]	; 3973e0 <_ZN11Application5_DrawEv+0xea4>
  396724:	e1a00006 	mov	r0, r6
  396728:	e58dc01c 	str	ip, [sp, #28]
  39672c:	e5963000 	ldr	r3, [r6]
  396730:	e1a0e00f 	mov	lr, pc
  396734:	e593f00c 	ldr	pc, [r3, #12]
  396738:	e59d101c 	ldr	r1, [sp, #28]
  39673c:	e7943001 	ldr	r3, [r4, r1]
  396740:	e5d33000 	ldrb	r3, [r3]
  396744:	e3530000 	cmp	r3, #0	; 0x0
  396748:	1a000105 	bne	396b64 <_ZN11Application5_DrawEv+0x628>
  39674c:	e7943007 	ldr	r3, [r4, r7]
  396750:	e5d33000 	ldrb	r3, [r3]
  396754:	e3530000 	cmp	r3, #0	; 0x0
  396758:	1a000101 	bne	396b64 <_ZN11Application5_DrawEv+0x628>
  39675c:	e59fac80 	ldr	sl, [pc, #3200]	; 3973e4 <_ZN11Application5_DrawEv+0xea8>
  396760:	e794300a 	ldr	r3, [r4, sl]
  396764:	e5d33000 	ldrb	r3, [r3]
  396768:	e3530000 	cmp	r3, #0	; 0x0
  39676c:	0a000272 	beq	39713c <_ZN11Application5_DrawEv+0xc00>
  396770:	e5963000 	ldr	r3, [r6]
  396774:	e1a00006 	mov	r0, r6
  396778:	e3a01003 	mov	r1, #3	; 0x3
  39677c:	e1a0e00f 	mov	lr, pc
  396780:	e593f08c 	ldr	pc, [r3, #140]
  396784:	e7943007 	ldr	r3, [r4, r7]
  396788:	e5d33000 	ldrb	r3, [r3]
  39678c:	e3530000 	cmp	r3, #0	; 0x0
  396790:	1a000004 	bne	3967a8 <_ZN11Application5_DrawEv+0x26c>
  396794:	e59d201c 	ldr	r2, [sp, #28]
  396798:	e7943002 	ldr	r3, [r4, r2]
  39679c:	e5d33000 	ldrb	r3, [r3]
  3967a0:	e3530000 	cmp	r3, #0	; 0x0
  3967a4:	0a000264 	beq	39713c <_ZN11Application5_DrawEv+0xc00>
  3967a8:	e59f3c38 	ldr	r3, [pc, #3128]	; 3973e8 <_ZN11Application5_DrawEv+0xeac>
  3967ac:	e3021000 	movw	r1, #8192	; 0x2000
  3967b0:	e3a02000 	mov	r2, #0	; 0x0
  3967b4:	e34c17f1 	movt	r1, #51185	; 0xc7f1
  3967b8:	e7943003 	ldr	r3, [r4, r3]
  3967bc:	e5933000 	ldr	r3, [r3]
  3967c0:	e1a00003 	mov	r0, r3
  3967c4:	e5933000 	ldr	r3, [r3]
  3967c8:	e1a0e00f 	mov	lr, pc
  3967cc:	e593f058 	ldr	pc, [r3, #88]
  3967d0:	e794300a 	ldr	r3, [r4, sl]
  3967d4:	e5d33000 	ldrb	r3, [r3]
  3967d8:	e3530000 	cmp	r3, #0	; 0x0
  3967dc:	1a0000d7 	bne	396b40 <_ZN11Application5_DrawEv+0x604>
  3967e0:	e3a07000 	mov	r7, #0	; 0x0
  3967e4:	e59f3c00 	ldr	r3, [pc, #3072]	; 3973ec <_ZN11Application5_DrawEv+0xeb0>
  3967e8:	e7943003 	ldr	r3, [r4, r3]
  3967ec:	e5d33000 	ldrb	r3, [r3]
  3967f0:	e3530000 	cmp	r3, #0	; 0x0
  3967f4:	0a0001db 	beq	396f68 <_ZN11Application5_DrawEv+0xa2c>
  3967f8:	e59fabf0 	ldr	sl, [pc, #3056]	; 3973f0 <_ZN11Application5_DrawEv+0xeb4>
  3967fc:	e3a01000 	mov	r1, #0	; 0x0
  396800:	e58d1018 	str	r1, [sp, #24]
  396804:	eb0649b3 	bl	528ed8 <_ZN12DebugConsole11getInstanceEv>
  396808:	eb064ab6 	bl	5292e8 <_ZN12DebugConsole4drawEv>
  39680c:	e794300a 	ldr	r3, [r4, sl]
  396810:	e5d33000 	ldrb	r3, [r3]
  396814:	e3530000 	cmp	r3, #0	; 0x0
  396818:	0a000001 	beq	396824 <_ZN11Application5_DrawEv+0x2e8>
  39681c:	e35b0000 	cmp	fp, #0	; 0x0
  396820:	1a000285 	bne	39723c <_ZN11Application5_DrawEv+0xd00>
  396824:	e59dc018 	ldr	ip, [sp, #24]
  396828:	e35c0000 	cmp	ip, #0	; 0x0
  39682c:	1a0001fe 	bne	39702c <_ZN11Application5_DrawEv+0xaf0>
  396830:	e35b0000 	cmp	fp, #0	; 0x0
  396834:	1a000203 	bne	397048 <_ZN11Application5_DrawEv+0xb0c>
  396838:	e3073b28 	movw	r3, #31528	; 0x7b28
  39683c:	e3403001 	movt	r3, #1	; 0x1
  396840:	e7953003 	ldr	r3, [r5, r3]
  396844:	e3530000 	cmp	r3, #0	; 0x0
  396848:	0a000279 	beq	397234 <_ZN11Application5_DrawEv+0xcf8>
  39684c:	e59f7ba0 	ldr	r7, [pc, #2976]	; 3973f4 <_ZN11Application5_DrawEv+0xeb8>
  396850:	e7943007 	ldr	r3, [r4, r7]
  396854:	e5d33000 	ldrb	r3, [r3]
  396858:	e3530000 	cmp	r3, #0	; 0x0
  39685c:	0a000002 	beq	39686c <_ZN11Application5_DrawEv+0x330>
  396860:	e59d1018 	ldr	r1, [sp, #24]
  396864:	e3510000 	cmp	r1, #0	; 0x0
  396868:	1a0002ae 	bne	397328 <_ZN11Application5_DrawEv+0xdec>
  39686c:	e5963000 	ldr	r3, [r6]
  396870:	e3a01000 	mov	r1, #0	; 0x0
  396874:	e1a00006 	mov	r0, r6
  396878:	e1a0e00f 	mov	lr, pc
  39687c:	e593f088 	ldr	pc, [r3, #136]
  396880:	e1a00005 	mov	r0, r5
  396884:	e3a01001 	mov	r1, #1	; 0x1
  396888:	ebff79dc 	bl	375000 <_ZN3glf3App7PresentEi>
  39688c:	e28d006c 	add	r0, sp, #108	; 0x6c
  396890:	e5963000 	ldr	r3, [r6]
  396894:	e1a01006 	mov	r1, r6
  396898:	e1a0e00f 	mov	lr, pc
  39689c:	e593f074 	ldr	pc, [r3, #116]
  3968a0:	e59d006c 	ldr	r0, [sp, #108]
  3968a4:	e3500000 	cmp	r0, #0	; 0x0
  3968a8:	0a000000 	beq	3968b0 <_ZN11Application5_DrawEv+0x374>
  3968ac:	ebffcb4a 	bl	3895dc <_ZN6glitch21intrusive_ptr_releaseEPKNS_17IReferenceCountedE>
  3968b0:	e3e0207f 	mvn	r2, #127	; 0x7f
  3968b4:	e3a01000 	mov	r1, #0	; 0x0
  3968b8:	e7c71012 	bfi	r1, r2, #0, #8
  3968bc:	e5963000 	ldr	r3, [r6]
  3968c0:	e7cf1412 	bfi	r1, r2, #8, #8
  3968c4:	e1a00006 	mov	r0, r6
  3968c8:	e7d71812 	bfi	r1, r2, #16, #8
  3968cc:	e7df1c12 	bfi	r1, r2, #24, #8
  3968d0:	e1a0e00f 	mov	lr, pc
  3968d4:	e593f0c0 	ldr	pc, [r3, #192]
  3968d8:	e3a01000 	mov	r1, #0	; 0x0
  3968dc:	e1a00005 	mov	r0, r5
  3968e0:	ebff79c3 	bl	374ff4 <_ZN3glf3App7PrepareEi>
  3968e4:	e3073b3c 	movw	r3, #31548	; 0x7b3c
  3968e8:	e3403001 	movt	r3, #1	; 0x1
  3968ec:	e3a02000 	mov	r2, #0	; 0x0
  3968f0:	e7c52003 	strb	r2, [r5, r3]
  3968f4:	ebffd07f 	bl	38aaf8 <_ZN11CHudManager11getInstanceEv>
  3968f8:	e3a015fe 	mov	r1, #1065353216	; 0x3f800000
  3968fc:	e1a02001 	mov	r2, r1
  396900:	eb023985 	bl	424f1c <_ZN11CHudManager7ScaleMeEff>
  396904:	e5963000 	ldr	r3, [r6]
  396908:	e1a00006 	mov	r0, r6
  39690c:	e3a01007 	mov	r1, #7	; 0x7
  396910:	e1a0e00f 	mov	lr, pc
  396914:	e593f08c 	ldr	pc, [r3, #140]
  396918:	e7943007 	ldr	r3, [r4, r7]
  39691c:	e5d33000 	ldrb	r3, [r3]
  396920:	e3530000 	cmp	r3, #0	; 0x0
  396924:	1a0000c4 	bne	396c3c <_ZN11Application5_DrawEv+0x700>
  396928:	e3073b14 	movw	r3, #31508	; 0x7b14
  39692c:	e3403001 	movt	r3, #1	; 0x1
  396930:	e7d53003 	ldrb	r3, [r5, r3]
  396934:	e3530000 	cmp	r3, #0	; 0x0
  396938:	1a000004 	bne	396950 <_ZN11Application5_DrawEv+0x414>
  39693c:	e59f3ab4 	ldr	r3, [pc, #2740]	; 3973f8 <_ZN11Application5_DrawEv+0xebc>
  396940:	e7943003 	ldr	r3, [r4, r3]
  396944:	e5d33000 	ldrb	r3, [r3]
  396948:	e3530000 	cmp	r3, #0	; 0x0
  39694c:	0a00003e 	beq	396a4c <_ZN11Application5_DrawEv+0x510>
  396950:	e59d201c 	ldr	r2, [sp, #28]
  396954:	e7943002 	ldr	r3, [r4, r2]
  396958:	e5d33000 	ldrb	r3, [r3]
  39695c:	e3530000 	cmp	r3, #0	; 0x0
  396960:	0a000039 	beq	396a4c <_ZN11Application5_DrawEv+0x510>
  396964:	e59f3a90 	ldr	r3, [pc, #2704]	; 3973fc <_ZN11Application5_DrawEv+0xec0>
  396968:	e7943003 	ldr	r3, [r4, r3]
  39696c:	e5d33000 	ldrb	r3, [r3]
  396970:	e3530000 	cmp	r3, #0	; 0x0
  396974:	1a000034 	bne	396a4c <_ZN11Application5_DrawEv+0x510>
  396978:	e59f3a80 	ldr	r3, [pc, #2688]	; 397400 <_ZN11Application5_DrawEv+0xec4>
  39697c:	e7943003 	ldr	r3, [r4, r3]
  396980:	e5d33000 	ldrb	r3, [r3]
  396984:	e3530000 	cmp	r3, #0	; 0x0
  396988:	0a00002f 	beq	396a4c <_ZN11Application5_DrawEv+0x510>
  39698c:	ebffe952 	bl	390edc <_ZN12StateMachine11getInstanceEv>
  396990:	ebffe94b 	bl	390ec4 <_ZN12StateMachine8getStateEv>
  396994:	e2507000 	subs	r7, r0, #0	; 0x0
  396998:	0a00000f 	beq	3969dc <_ZN11Application5_DrawEv+0x4a0>
  39699c:	e5973000 	ldr	r3, [r7]
  3969a0:	e1a0e00f 	mov	lr, pc
  3969a4:	e593f008 	ldr	pc, [r3, #8]
  3969a8:	e3500000 	cmp	r0, #0	; 0x0
  3969ac:	0a00000a 	beq	3969dc <_ZN11Application5_DrawEv+0x4a0>
  3969b0:	e59f2a4c 	ldr	r2, [pc, #2636]	; 397404 <_ZN11Application5_DrawEv+0xec8>
  3969b4:	e7943002 	ldr	r3, [r4, r2]
  3969b8:	e1500003 	cmp	r0, r3
  3969bc:	1a000003 	bne	3969d0 <_ZN11Application5_DrawEv+0x494>
  3969c0:	ea000006 	b	3969e0 <_ZN11Application5_DrawEv+0x4a4>
  3969c4:	e7943002 	ldr	r3, [r4, r2]
  3969c8:	e1500003 	cmp	r0, r3
  3969cc:	0a000003 	beq	3969e0 <_ZN11Application5_DrawEv+0x4a4>
  3969d0:	e5900004 	ldr	r0, [r0, #4]
  3969d4:	e3500000 	cmp	r0, #0	; 0x0
  3969d8:	1afffff9 	bne	3969c4 <_ZN11Application5_DrawEv+0x488>
  3969dc:	e3a07000 	mov	r7, #0	; 0x0
  3969e0:	e5977004 	ldr	r7, [r7, #4]
  3969e4:	e3570000 	cmp	r7, #0	; 0x0
  3969e8:	0a000017 	beq	396a4c <_ZN11Application5_DrawEv+0x510>
  3969ec:	e5973024 	ldr	r3, [r7, #36]
  3969f0:	e3530000 	cmp	r3, #0	; 0x0
  3969f4:	0a000014 	beq	396a4c <_ZN11Application5_DrawEv+0x510>
  3969f8:	e1a00006 	mov	r0, r6
  3969fc:	e3a01002 	mov	r1, #2	; 0x2
  396a00:	e5963000 	ldr	r3, [r6]
  396a04:	e28da064 	add	sl, sp, #100	; 0x64
  396a08:	e1a0e00f 	mov	lr, pc
  396a0c:	e593f08c 	ldr	pc, [r3, #140]
  396a10:	e59f39d0 	ldr	r3, [pc, #2512]	; 3973e8 <_ZN11Application5_DrawEv+0xeac>
  396a14:	e5971024 	ldr	r1, [r7, #36]
  396a18:	e1a0000a 	mov	r0, sl
  396a1c:	e7943003 	ldr	r3, [r4, r3]
  396a20:	e593b000 	ldr	fp, [r3]
  396a24:	e59b3000 	ldr	r3, [fp]
  396a28:	e5937040 	ldr	r7, [r3, #64]
  396a2c:	eb020cdd 	bl	419da8 <_ZSt22__uninitialized_move_aIPN6glitch5scene15SLodSegmentInfoES3_NS0_4core10SAllocatorIS2_LNS0_6memory13E_MEMORY_HINTE0EEEET0_T_SA_S9_RT1_+0x1590>
  396a30:	e1a0000b 	mov	r0, fp
  396a34:	e1a0100a 	mov	r1, sl
  396a38:	e3a02000 	mov	r2, #0	; 0x0
  396a3c:	e3a03001 	mov	r3, #1	; 0x1
  396a40:	e12fff37 	blx	r7
  396a44:	e1a0000a 	mov	r0, sl
  396a48:	eb01789c 	bl	3f4cc0 <_ZN5boost13intrusive_ptrIN6glitch5scene10ISceneNodeEED1Ev>
  396a4c:	e59f39b4 	ldr	r3, [pc, #2484]	; 397408 <_ZN11Application5_DrawEv+0xecc>
  396a50:	e7943003 	ldr	r3, [r4, r3]
  396a54:	e5d33000 	ldrb	r3, [r3]
  396a58:	e3530000 	cmp	r3, #0	; 0x0
  396a5c:	1a000044 	bne	396b74 <_ZN11Application5_DrawEv+0x638>
  396a60:	e5963000 	ldr	r3, [r6]
  396a64:	e1a00006 	mov	r0, r6
  396a68:	e1a0e00f 	mov	lr, pc
  396a6c:	e593f010 	ldr	pc, [r3, #16]
  396a70:	e5963000 	ldr	r3, [r6]
  396a74:	e3a01000 	mov	r1, #0	; 0x0
  396a78:	e1a00006 	mov	r0, r6
  396a7c:	e1a0e00f 	mov	lr, pc
  396a80:	e593f088 	ldr	pc, [r3, #136]
  396a84:	e1a00005 	mov	r0, r5
  396a88:	e3a01000 	mov	r1, #0	; 0x0
  396a8c:	ebff795b 	bl	375000 <_ZN3glf3App7PresentEi>
  396a90:	eb1212ac 	bl	81b548 <_ZN6glitch2os5Timer15getMicroSecondsEv>
  396a94:	e59f3970 	ldr	r3, [pc, #2416]	; 39740c <_ZN11Application5_DrawEv+0xed0>
  396a98:	e7943003 	ldr	r3, [r4, r3]
  396a9c:	e5932000 	ldr	r2, [r3]
  396aa0:	e0699000 	rsb	r9, r9, r0
  396aa4:	e0892002 	add	r2, r9, r2
  396aa8:	e5832000 	str	r2, [r3]
  396aac:	eafffeba 	b	39659c <_ZN11Application5_DrawEv+0x60>
  396ab0:	e1a01007 	mov	r1, r7
  396ab4:	e1a00005 	mov	r0, r5
  396ab8:	ebff794d 	bl	374ff4 <_ZN3glf3App7PrepareEi>
  396abc:	e3073b3c 	movw	r3, #31548	; 0x7b3c
  396ac0:	e3403001 	movt	r3, #1	; 0x1
  396ac4:	e7c57003 	strb	r7, [r5, r3]
  396ac8:	ebffd00a 	bl	38aaf8 <_ZN11CHudManager11getInstanceEv>
  396acc:	e3a015fe 	mov	r1, #1065353216	; 0x3f800000
  396ad0:	e1a02001 	mov	r2, r1
  396ad4:	eb023910 	bl	424f1c <_ZN11CHudManager7ScaleMeEff>
  396ad8:	e3073b28 	movw	r3, #31528	; 0x7b28
  396adc:	e3403001 	movt	r3, #1	; 0x1
  396ae0:	e7953003 	ldr	r3, [r5, r3]
  396ae4:	e3530000 	cmp	r3, #0	; 0x0
  396ae8:	0a00000a 	beq	396b18 <_ZN11Application5_DrawEv+0x5dc>
  396aec:	e2850b5e 	add	r0, r5, #96256	; 0x17800
  396af0:	e1a01007 	mov	r1, r7
  396af4:	e2800fca 	add	r0, r0, #808	; 0x328
  396af8:	eb017cea 	bl	3f5ea8 <_ZN5boost13intrusive_ptrIN6glitch5video13IRenderTargetEEaSEPS3_>
  396afc:	e59670b4 	ldr	r7, [r6, #180]
  396b00:	e5171004 	ldr	r1, [r7, #-4]
  396b04:	e3510000 	cmp	r1, #0	; 0x0
  396b08:	0a0001b9 	beq	3971f4 <_ZN11Application5_DrawEv+0xcb8>
  396b0c:	e281100c 	add	r1, r1, #12	; 0xc
  396b10:	e1a00005 	mov	r0, r5
  396b14:	eb002363 	bl	39f8a8 <_ZN11Application18ReInitRenderTargetERKN6glitch4core11dimension2dIiEE>
  396b18:	e3a01000 	mov	r1, #0	; 0x0
  396b1c:	e5963000 	ldr	r3, [r6]
  396b20:	e7c7101f 	bfc	r1, #0, #8
  396b24:	e1a00006 	mov	r0, r6
  396b28:	e7cf141f 	bfc	r1, #8, #8
  396b2c:	e7d7181f 	bfc	r1, #16, #8
  396b30:	e3c114ff 	bic	r1, r1, #-16777216	; 0xff000000
  396b34:	e1a0e00f 	mov	lr, pc
  396b38:	e593f0c0 	ldr	pc, [r3, #192]
  396b3c:	eafffedc 	b	3966b4 <_ZN11Application5_DrawEv+0x178>
  396b40:	ebffe836 	bl	390c20 <_ZN13ScriptManager11getInstanceEv>
  396b44:	eb071193 	bl	55b198 <_ZNK13ScriptManager17isInBdaeCinematicEv>
  396b48:	e3500000 	cmp	r0, #0	; 0x0
  396b4c:	0affff23 	beq	3967e0 <_ZN11Application5_DrawEv+0x2a4>
  396b50:	eb0083df 	bl	3b7ad4 <_ZN9GS3DStuff11isStreamingEv>
  396b54:	e3500000 	cmp	r0, #0	; 0x0
  396b58:	13a07001 	movne	r7, #1	; 0x1
  396b5c:	1affff20 	bne	3967e4 <_ZN11Application5_DrawEv+0x2a8>
  396b60:	eaffff1e 	b	3967e0 <_ZN11Application5_DrawEv+0x2a4>
  396b64:	e59fa878 	ldr	sl, [pc, #2168]	; 3973e4 <_ZN11Application5_DrawEv+0xea8>
  396b68:	eaffff00 	b	396770 <_ZN11Application5_DrawEv+0x234>
  396b6c:	e59f7868 	ldr	r7, [pc, #2152]	; 3973dc <_ZN11Application5_DrawEv+0xea0>
  396b70:	eafffee9 	b	39671c <_ZN11Application5_DrawEv+0x1e0>
  396b74:	ebffe8d8 	bl	390edc <_ZN12StateMachine11getInstanceEv>
  396b78:	e5902010 	ldr	r2, [r0, #16]
  396b7c:	e5903014 	ldr	r3, [r0, #20]
  396b80:	e0622003 	rsb	r2, r2, r3
  396b84:	e1b02122 	lsrs	r2, r2, #2
  396b88:	0a000013 	beq	396bdc <_ZN11Application5_DrawEv+0x6a0>
  396b8c:	e5137004 	ldr	r7, [r3, #-4]
  396b90:	e3570000 	cmp	r7, #0	; 0x0
  396b94:	0a000010 	beq	396bdc <_ZN11Application5_DrawEv+0x6a0>
  396b98:	e5973000 	ldr	r3, [r7]
  396b9c:	e1a00007 	mov	r0, r7
  396ba0:	e1a0e00f 	mov	lr, pc
  396ba4:	e593f008 	ldr	pc, [r3, #8]
  396ba8:	e3500000 	cmp	r0, #0	; 0x0
  396bac:	0a00000a 	beq	396bdc <_ZN11Application5_DrawEv+0x6a0>
  396bb0:	e59f2858 	ldr	r2, [pc, #2136]	; 397410 <_ZN11Application5_DrawEv+0xed4>
  396bb4:	e7943002 	ldr	r3, [r4, r2]
  396bb8:	e1500003 	cmp	r0, r3
  396bbc:	1a000003 	bne	396bd0 <_ZN11Application5_DrawEv+0x694>
  396bc0:	ea000006 	b	396be0 <_ZN11Application5_DrawEv+0x6a4>
  396bc4:	e7943002 	ldr	r3, [r4, r2]
  396bc8:	e1500003 	cmp	r0, r3
  396bcc:	0a000003 	beq	396be0 <_ZN11Application5_DrawEv+0x6a4>
  396bd0:	e5900004 	ldr	r0, [r0, #4]
  396bd4:	e3500000 	cmp	r0, #0	; 0x0
  396bd8:	1afffff9 	bne	396bc4 <_ZN11Application5_DrawEv+0x688>
  396bdc:	e3a07000 	mov	r7, #0	; 0x0
  396be0:	e5973004 	ldr	r3, [r7, #4]
  396be4:	e5933018 	ldr	r3, [r3, #24]
  396be8:	e3530000 	cmp	r3, #0	; 0x0
  396bec:	0affff9b 	beq	396a60 <_ZN11Application5_DrawEv+0x524>
  396bf0:	e5931024 	ldr	r1, [r3, #36]
  396bf4:	e3510000 	cmp	r1, #0	; 0x0
  396bf8:	0affff98 	beq	396a60 <_ZN11Application5_DrawEv+0x524>
  396bfc:	e59f37e4 	ldr	r3, [pc, #2020]	; 3973e8 <_ZN11Application5_DrawEv+0xeac>
  396c00:	e28da060 	add	sl, sp, #96	; 0x60
  396c04:	e1a0000a 	mov	r0, sl
  396c08:	e7943003 	ldr	r3, [r4, r3]
  396c0c:	e593b000 	ldr	fp, [r3]
  396c10:	e59b3000 	ldr	r3, [fp]
  396c14:	e5937040 	ldr	r7, [r3, #64]
  396c18:	eb020c62 	bl	419da8 <_ZSt22__uninitialized_move_aIPN6glitch5scene15SLodSegmentInfoES3_NS0_4core10SAllocatorIS2_LNS0_6memory13E_MEMORY_HINTE0EEEET0_T_SA_S9_RT1_+0x1590>
  396c1c:	e1a0000b 	mov	r0, fp
  396c20:	e1a0100a 	mov	r1, sl
  396c24:	e3a02000 	mov	r2, #0	; 0x0
  396c28:	e3a03001 	mov	r3, #1	; 0x1
  396c2c:	e12fff37 	blx	r7
  396c30:	e1a0000a 	mov	r0, sl
  396c34:	eb017821 	bl	3f4cc0 <_ZN5boost13intrusive_ptrIN6glitch5scene10ISceneNodeEED1Ev>
  396c38:	eaffff88 	b	396a60 <_ZN11Application5_DrawEv+0x524>
  396c3c:	ebffe772 	bl	390a0c <_ZN7MenuMgr11getInstanceEv>
  396c40:	e590300c 	ldr	r3, [r0, #12]
  396c44:	e3530000 	cmp	r3, #0	; 0x0
  396c48:	0a000005 	beq	396c64 <_ZN11Application5_DrawEv+0x728>
  396c4c:	ebffe76e 	bl	390a0c <_ZN7MenuMgr11getInstanceEv>
  396c50:	e590300c 	ldr	r3, [r0, #12]
  396c54:	e1a00003 	mov	r0, r3
  396c58:	e5933000 	ldr	r3, [r3]
  396c5c:	e1a0e00f 	mov	lr, pc
  396c60:	e593f00c 	ldr	pc, [r3, #12]
  396c64:	e59f17a8 	ldr	r1, [pc, #1960]	; 397414 <_ZN11Application5_DrawEv+0xed8>
  396c68:	e59f27a8 	ldr	r2, [pc, #1960]	; 397418 <_ZN11Application5_DrawEv+0xedc>
  396c6c:	e7943001 	ldr	r3, [r4, r1]
  396c70:	e58d1018 	str	r1, [sp, #24]
  396c74:	e58d2020 	str	r2, [sp, #32]
  396c78:	e5930000 	ldr	r0, [r3]
  396c7c:	eb0947ce 	bl	5e8bbc <_ZN7ASprite8Renderer5BeginEv>
  396c80:	e5963000 	ldr	r3, [r6]
  396c84:	e1a00006 	mov	r0, r6
  396c88:	e1a0e00f 	mov	lr, pc
  396c8c:	e593f014 	ldr	pc, [r3, #20]
  396c90:	eb064890 	bl	528ed8 <_ZN12DebugConsole11getInstanceEv>
  396c94:	eb0649c0 	bl	52939c <_ZN12DebugConsole6draw2DEv>
  396c98:	e59dc020 	ldr	ip, [sp, #32]
  396c9c:	e794300c 	ldr	r3, [r4, ip]
  396ca0:	e5d33000 	ldrb	r3, [r3]
  396ca4:	e3530000 	cmp	r3, #0	; 0x0
  396ca8:	0a000130 	beq	397170 <_ZN11Application5_DrawEv+0xc34>
  396cac:	e3a01000 	mov	r1, #0	; 0x0
  396cb0:	e1a00006 	mov	r0, r6
  396cb4:	e7c7101f 	bfc	r1, #0, #8
  396cb8:	e5963000 	ldr	r3, [r6]
  396cbc:	e7cf141f 	bfc	r1, #8, #8
  396cc0:	e7d7181f 	bfc	r1, #16, #8
  396cc4:	e38114ff 	orr	r1, r1, #-16777216	; 0xff000000
  396cc8:	e1a0e00f 	mov	lr, pc
  396ccc:	e593f0c0 	ldr	pc, [r3, #192]
  396cd0:	e5963000 	ldr	r3, [r6]
  396cd4:	e1a00006 	mov	r0, r6
  396cd8:	e3a01001 	mov	r1, #1	; 0x1
  396cdc:	e1a0e00f 	mov	lr, pc
  396ce0:	e593f08c 	ldr	pc, [r3, #140]
  396ce4:	e59f3730 	ldr	r3, [pc, #1840]	; 39741c <_ZN11Application5_DrawEv+0xee0>
  396ce8:	e7943003 	ldr	r3, [r4, r3]
  396cec:	e5d33000 	ldrb	r3, [r3]
  396cf0:	e3530000 	cmp	r3, #0	; 0x0
  396cf4:	0a000083 	beq	396f08 <_ZN11Application5_DrawEv+0x9cc>
  396cf8:	e59f3760 	ldr	r3, [pc, #1888]	; 397460 <_ZN11Application5_DrawEv+0xf24>
  396cfc:	e7943003 	ldr	r3, [r4, r3]
  396d00:	e5937000 	ldr	r7, [r3]
  396d04:	e3570000 	cmp	r7, #0	; 0x0
  396d08:	0a00000a 	beq	396d38 <_ZN11Application5_DrawEv+0x7fc>
  396d0c:	e5973000 	ldr	r3, [r7]
  396d10:	e1a00007 	mov	r0, r7
  396d14:	e1a0e00f 	mov	lr, pc
  396d18:	e593f140 	ldr	pc, [r3, #320]
  396d1c:	e3500000 	cmp	r0, #0	; 0x0
  396d20:	11a07000 	movne	r7, r0
  396d24:	e28d004c 	add	r0, sp, #76	; 0x4c
  396d28:	e1a01007 	mov	r1, r7
  396d2c:	e5973000 	ldr	r3, [r7]
  396d30:	e1a0e00f 	mov	lr, pc
  396d34:	e593f06c 	ldr	pc, [r3, #108]
  396d38:	e1a00006 	mov	r0, r6
  396d3c:	eb0f8c69 	bl	779ee8 <_ZNK6glitch5video12IVideoDriver6getFPSEv>
  396d40:	e1a0b000 	mov	fp, r0
  396d44:	ebffcf6b 	bl	38aaf8 <_ZN11CHudManager11getInstanceEv>
  396d48:	e5907034 	ldr	r7, [r0, #52]
  396d4c:	e3570000 	cmp	r7, #0	; 0x0
  396d50:	0a00006c 	beq	396f08 <_ZN11Application5_DrawEv+0x9cc>
  396d54:	e59f36c4 	ldr	r3, [pc, #1732]	; 397420 <_ZN11Application5_DrawEv+0xee4>
  396d58:	e28da078 	add	sl, sp, #120	; 0x78
  396d5c:	e59f16c0 	ldr	r1, [pc, #1728]	; 397424 <_ZN11Application5_DrawEv+0xee8>
  396d60:	e1a0200b 	mov	r2, fp
  396d64:	e1a0000a 	mov	r0, sl
  396d68:	e08f1001 	add	r1, pc, r1
  396d6c:	e58d3020 	str	r3, [sp, #32]
  396d70:	ebff6925 	bl	37120c <_ZN3glf11GlobalsBaseD1Ev-0x33c>
  396d74:	e59f36ac 	ldr	r3, [pc, #1708]	; 397428 <_ZN11Application5_DrawEv+0xeec>
  396d78:	e28d2058 	add	r2, sp, #88	; 0x58
  396d7c:	e28d105c 	add	r1, sp, #92	; 0x5c
  396d80:	e7943003 	ldr	r3, [r4, r3]
  396d84:	e5930000 	ldr	r0, [r3]
  396d88:	eb000836 	bl	398e68 <_ZNK11Application19GetScreenDimensionsERiS0_>
  396d8c:	e59dc020 	ldr	ip, [sp, #32]
  396d90:	e59d3058 	ldr	r3, [sp, #88]
  396d94:	e1a00007 	mov	r0, r7
  396d98:	e794200c 	ldr	r2, [r4, ip]
  396d9c:	e58d3014 	str	r3, [sp, #20]
  396da0:	e592b000 	ldr	fp, [r2]
  396da4:	e1a0100b 	mov	r1, fp
  396da8:	eb0951c5 	bl	5eb4c4 <_ZNK7ASprite20GetFrameBoundingRectEi>
  396dac:	e1a0100b 	mov	r1, fp
  396db0:	e590b00c 	ldr	fp, [r0, #12]
  396db4:	e1a00007 	mov	r0, r7
  396db8:	eb0951c1 	bl	5eb4c4 <_ZNK7ASprite20GetFrameBoundingRectEi>
  396dbc:	e59d3014 	ldr	r3, [sp, #20]
  396dc0:	e5dd1078 	ldrb	r1, [sp, #120]
  396dc4:	e5902008 	ldr	r2, [r0, #8]
  396dc8:	e062b00b 	rsb	fp, r2, fp
  396dcc:	e06b3003 	rsb	r3, fp, r3
  396dd0:	e3530000 	cmp	r3, #0	; 0x0
  396dd4:	e2832003 	add	r2, r3, #3	; 0x3
  396dd8:	b1a03002 	movlt	r3, r2
  396ddc:	e3510000 	cmp	r1, #0	; 0x0
  396de0:	e1a03143 	asr	r3, r3, #2
  396de4:	e58d3058 	str	r3, [sp, #88]
  396de8:	0a0001f4 	beq	3975c0 <_ZN11Application5_DrawEv+0x1084>
  396dec:	e3a0b000 	mov	fp, #0	; 0x0
  396df0:	e58da024 	str	sl, [sp, #36]
  396df4:	e58d6028 	str	r6, [sp, #40]
  396df8:	e2413030 	sub	r3, r1, #48	; 0x30
  396dfc:	e1a00007 	mov	r0, r7
  396e00:	e6ef3073 	uxtb	r3, r3
  396e04:	e3530009 	cmp	r3, #9	; 0x9
  396e08:	96af1071 	sxtbls	r1, r1
  396e0c:	83a0604b 	movhi	r6, #75	; 0x4b
  396e10:	959d2020 	ldrls	r2, [sp, #32]
  396e14:	92411030 	subls	r1, r1, #48	; 0x30
  396e18:	97943002 	ldrls	r3, [r4, r2]
  396e1c:	97936101 	ldrls	r6, [r3, r1, lsl #2]
  396e20:	e1a01006 	mov	r1, r6
  396e24:	eb0951a6 	bl	5eb4c4 <_ZNK7ASprite20GetFrameBoundingRectEi>
  396e28:	e1a01006 	mov	r1, r6
  396e2c:	e5906004 	ldr	r6, [r0, #4]
  396e30:	e1a00007 	mov	r0, r7
  396e34:	eb0951a2 	bl	5eb4c4 <_ZNK7ASprite20GetFrameBoundingRectEi>
  396e38:	e5fa1001 	ldrb	r1, [sl, #1]!
  396e3c:	e3510000 	cmp	r1, #0	; 0x0
  396e40:	e5903000 	ldr	r3, [r0]
  396e44:	e0636006 	rsb	r6, r3, r6
  396e48:	e08bb006 	add	fp, fp, r6
  396e4c:	1affffe9 	bne	396df8 <_ZN11Application5_DrawEv+0x8bc>
  396e50:	e5dd3078 	ldrb	r3, [sp, #120]
  396e54:	e59d205c 	ldr	r2, [sp, #92]
  396e58:	e3530000 	cmp	r3, #0	; 0x0
  396e5c:	e59d6028 	ldr	r6, [sp, #40]
  396e60:	e2422004 	sub	r2, r2, #4	; 0x4
  396e64:	e06b2002 	rsb	r2, fp, r2
  396e68:	e58d205c 	str	r2, [sp, #92]
  396e6c:	0a000025 	beq	396f08 <_ZN11Application5_DrawEv+0x9cc>
  396e70:	e58d502c 	str	r5, [sp, #44]
  396e74:	e1a0a008 	mov	sl, r8
  396e78:	e59d5024 	ldr	r5, [sp, #36]
  396e7c:	e1a0b001 	mov	fp, r1
  396e80:	e59d8020 	ldr	r8, [sp, #32]
  396e84:	e1a06004 	mov	r6, r4
  396e88:	e2431030 	sub	r1, r3, #48	; 0x30
  396e8c:	e1a00007 	mov	r0, r7
  396e90:	e58db000 	str	fp, [sp]
  396e94:	e6ef1071 	uxtb	r1, r1
  396e98:	e3510009 	cmp	r1, #9	; 0x9
  396e9c:	96af3073 	sxtbls	r3, r3
  396ea0:	83a0404b 	movhi	r4, #75	; 0x4b
  396ea4:	97961008 	ldrls	r1, [r6, r8]
  396ea8:	92433030 	subls	r3, r3, #48	; 0x30
  396eac:	97914103 	ldrls	r4, [r1, r3, lsl #2]
  396eb0:	e59d3058 	ldr	r3, [sp, #88]
  396eb4:	e1a01004 	mov	r1, r4
  396eb8:	eb0952d1 	bl	5eba04 <_ZNK7ASprite10PaintFrameEiiii>
  396ebc:	e1a01004 	mov	r1, r4
  396ec0:	e1a00007 	mov	r0, r7
  396ec4:	eb09517e 	bl	5eb4c4 <_ZNK7ASprite20GetFrameBoundingRectEi>
  396ec8:	e1a01004 	mov	r1, r4
  396ecc:	e5904004 	ldr	r4, [r0, #4]
  396ed0:	e1a00007 	mov	r0, r7
  396ed4:	eb09517a 	bl	5eb4c4 <_ZNK7ASprite20GetFrameBoundingRectEi>
  396ed8:	e59d205c 	ldr	r2, [sp, #92]
  396edc:	e5f53001 	ldrb	r3, [r5, #1]!
  396ee0:	e0844002 	add	r4, r4, r2
  396ee4:	e3530000 	cmp	r3, #0	; 0x0
  396ee8:	e5902000 	ldr	r2, [r0]
  396eec:	e0622004 	rsb	r2, r2, r4
  396ef0:	e58d205c 	str	r2, [sp, #92]
  396ef4:	1affffe3 	bne	396e88 <_ZN11Application5_DrawEv+0x94c>
  396ef8:	e1a04006 	mov	r4, r6
  396efc:	e59d502c 	ldr	r5, [sp, #44]
  396f00:	e59d6028 	ldr	r6, [sp, #40]
  396f04:	e1a0800a 	mov	r8, sl
  396f08:	e59f351c 	ldr	r3, [pc, #1308]	; 39742c <_ZN11Application5_DrawEv+0xef0>
  396f0c:	e7943003 	ldr	r3, [r4, r3]
  396f10:	e5d33000 	ldrb	r3, [r3]
  396f14:	e3530000 	cmp	r3, #0	; 0x0
  396f18:	1a000155 	bne	397474 <_ZN11Application5_DrawEv+0xf38>
  396f1c:	e59d1018 	ldr	r1, [sp, #24]
  396f20:	e7943001 	ldr	r3, [r4, r1]
  396f24:	e5930000 	ldr	r0, [r3]
  396f28:	eb09480c 	bl	5e8f60 <_ZN7ASprite8Renderer3EndEv>
  396f2c:	e5963000 	ldr	r3, [r6]
  396f30:	e1a00006 	mov	r0, r6
  396f34:	e1a0e00f 	mov	lr, pc
  396f38:	e593f018 	ldr	pc, [r3, #24]
  396f3c:	ebffe6b2 	bl	390a0c <_ZN7MenuMgr11getInstanceEv>
  396f40:	e5903004 	ldr	r3, [r0, #4]
  396f44:	e3530000 	cmp	r3, #0	; 0x0
  396f48:	0afffe76 	beq	396928 <_ZN11Application5_DrawEv+0x3ec>
  396f4c:	ebffe6ae 	bl	390a0c <_ZN7MenuMgr11getInstanceEv>
  396f50:	e5903004 	ldr	r3, [r0, #4]
  396f54:	e1a00003 	mov	r0, r3
  396f58:	e5933000 	ldr	r3, [r3]
  396f5c:	e1a0e00f 	mov	lr, pc
  396f60:	e593f00c 	ldr	pc, [r3, #12]
  396f64:	eafffe6f 	b	396928 <_ZN11Application5_DrawEv+0x3ec>
  396f68:	ebffe72c 	bl	390c20 <_ZN13ScriptManager11getInstanceEv>
  396f6c:	e59f34bc 	ldr	r3, [pc, #1212]	; 397430 <_ZN11Application5_DrawEv+0xef4>
  396f70:	e7943003 	ldr	r3, [r4, r3]
  396f74:	e5933000 	ldr	r3, [r3]
  396f78:	e35300ff 	cmp	r3, #255	; 0xff
  396f7c:	0afffe1d 	beq	3967f8 <_ZN11Application5_DrawEv+0x2bc>
  396f80:	e3570000 	cmp	r7, #0	; 0x0
  396f84:	1afffe1b 	bne	3967f8 <_ZN11Application5_DrawEv+0x2bc>
  396f88:	e59f3488 	ldr	r3, [pc, #1160]	; 397418 <_ZN11Application5_DrawEv+0xedc>
  396f8c:	e7943003 	ldr	r3, [r4, r3]
  396f90:	e5d33000 	ldrb	r3, [r3]
  396f94:	e3530000 	cmp	r3, #0	; 0x0
  396f98:	1afffe16 	bne	3967f8 <_ZN11Application5_DrawEv+0x2bc>
  396f9c:	e59dc018 	ldr	ip, [sp, #24]
  396fa0:	e794300c 	ldr	r3, [r4, ip]
  396fa4:	e5933000 	ldr	r3, [r3]
  396fa8:	e5d3310e 	ldrb	r3, [r3, #270]
  396fac:	e3530000 	cmp	r3, #0	; 0x0
  396fb0:	1a000099 	bne	39721c <_ZN11Application5_DrawEv+0xce0>
  396fb4:	e59fa434 	ldr	sl, [pc, #1076]	; 3973f0 <_ZN11Application5_DrawEv+0xeb4>
  396fb8:	e3073b14 	movw	r3, #31508	; 0x7b14
  396fbc:	e3403001 	movt	r3, #1	; 0x1
  396fc0:	e7d53003 	ldrb	r3, [r5, r3]
  396fc4:	e3530000 	cmp	r3, #0	; 0x0
  396fc8:	1a0000bd 	bne	3972c4 <_ZN11Application5_DrawEv+0xd88>
  396fcc:	e3073aa4 	movw	r3, #31396	; 0x7aa4
  396fd0:	e2852b5e 	add	r2, r5, #96256	; 0x17800
  396fd4:	e3403001 	movt	r3, #1	; 0x1
  396fd8:	e2822fa9 	add	r2, r2, #676	; 0x2a4
  396fdc:	e7957003 	ldr	r7, [r5, r3]
  396fe0:	e58da018 	str	sl, [sp, #24]
  396fe4:	e1a0a008 	mov	sl, r8
  396fe8:	e1a08004 	mov	r8, r4
  396fec:	e1a04002 	mov	r4, r2
  396ff0:	ea000005 	b	39700c <_ZN11Application5_DrawEv+0xad0>
  396ff4:	e5973008 	ldr	r3, [r7, #8]
  396ff8:	e1a00003 	mov	r0, r3
  396ffc:	e5933000 	ldr	r3, [r3]
  397000:	e1a0e00f 	mov	lr, pc
  397004:	e593f008 	ldr	pc, [r3, #8]
  397008:	e5977000 	ldr	r7, [r7]
  39700c:	e1570004 	cmp	r7, r4
  397010:	1afffff7 	bne	396ff4 <_ZN11Application5_DrawEv+0xab8>
  397014:	e1a04008 	mov	r4, r8
  397018:	e3a03001 	mov	r3, #1	; 0x1
  39701c:	e1a0800a 	mov	r8, sl
  397020:	e59da018 	ldr	sl, [sp, #24]
  397024:	e58d3018 	str	r3, [sp, #24]
  397028:	eafffdf5 	b	396804 <_ZN11Application5_DrawEv+0x2c8>
  39702c:	ebffe7aa 	bl	390edc <_ZN12StateMachine11getInstanceEv>
  397030:	eb017baa 	bl	3f5ee0 <_ZN12StateMachine7isStateI9GS3DStuffEEbv>
  397034:	e3500000 	cmp	r0, #0	; 0x0
  397038:	0afffdfc 	beq	396830 <_ZN11Application5_DrawEv+0x2f4>
  39703c:	eb0059d1 	bl	3ad788 <_ZN9GS3DStuff4drawEv>
  397040:	eb0071a5 	bl	3b36dc <_ZN9GS3DStuff18flushBufferedLinesEv>
  397044:	eafffdf9 	b	396830 <_ZN11Application5_DrawEv+0x2f4>
  397048:	e3073b18 	movw	r3, #31512	; 0x7b18
  39704c:	e3403001 	movt	r3, #1	; 0x1
  397050:	e7950003 	ldr	r0, [r5, r3]
  397054:	eb05d4ea 	bl	50c404 <_ZN11PostEffects8PostDrawEv>
  397058:	eafffdf6 	b	396838 <_ZN11Application5_DrawEv+0x2fc>
  39705c:	e3073b18 	movw	r3, #31512	; 0x7b18
  397060:	e3403001 	movt	r3, #1	; 0x1
  397064:	e7950003 	ldr	r0, [r5, r3]
  397068:	eb05d477 	bl	50c24c <_ZN11PostEffects7PreDrawEv>
  39706c:	e59f33c0 	ldr	r3, [pc, #960]	; 397434 <_ZN11Application5_DrawEv+0xef8>
  397070:	e7943003 	ldr	r3, [r4, r3]
  397074:	e5d33000 	ldrb	r3, [r3]
  397078:	e3530000 	cmp	r3, #0	; 0x0
  39707c:	03a0b001 	moveq	fp, #1	; 0x1
  397080:	0afffda6 	beq	396720 <_ZN11Application5_DrawEv+0x1e4>
  397084:	e59f23ac 	ldr	r2, [pc, #940]	; 397438 <_ZN11Application5_DrawEv+0xefc>
  397088:	e59f13ac 	ldr	r1, [pc, #940]	; 39743c <_ZN11Application5_DrawEv+0xf00>
  39708c:	e59fc3ac 	ldr	ip, [pc, #940]	; 397440 <_ZN11Application5_DrawEv+0xf04>
  397090:	e7942002 	ldr	r2, [r4, r2]
  397094:	e59f33a8 	ldr	r3, [pc, #936]	; 397444 <_ZN11Application5_DrawEv+0xf08>
  397098:	e58d101c 	str	r1, [sp, #28]
  39709c:	e5922000 	ldr	r2, [r2]
  3970a0:	e08f3003 	add	r3, pc, r3
  3970a4:	e58dc024 	str	ip, [sp, #36]
  3970a8:	e7940001 	ldr	r0, [r4, r1]
  3970ac:	e794100c 	ldr	r1, [r4, ip]
  3970b0:	e083c182 	add	ip, r3, r2, lsl #3
  3970b4:	e7933182 	ldr	r3, [r3, r2, lsl #3]
  3970b8:	e59c2004 	ldr	r2, [ip, #4]
  3970bc:	e58da034 	str	sl, [sp, #52]
  3970c0:	e58da030 	str	sl, [sp, #48]
  3970c4:	e5803000 	str	r3, [r0]
  3970c8:	e58d3038 	str	r3, [sp, #56]
  3970cc:	e5812000 	str	r2, [r1]
  3970d0:	e58d203c 	str	r2, [sp, #60]
  3970d4:	e596a0b4 	ldr	sl, [r6, #180]
  3970d8:	e51a3004 	ldr	r3, [sl, #-4]
  3970dc:	e3530000 	cmp	r3, #0	; 0x0
  3970e0:	0a00012c 	beq	397598 <_ZN11Application5_DrawEv+0x105c>
  3970e4:	e1a00003 	mov	r0, r3
  3970e8:	e28d1030 	add	r1, sp, #48	; 0x30
  3970ec:	e5933000 	ldr	r3, [r3]
  3970f0:	e3a0b001 	mov	fp, #1	; 0x1
  3970f4:	e1a0e00f 	mov	lr, pc
  3970f8:	e593f00c 	ldr	pc, [r3, #12]
  3970fc:	e59d101c 	ldr	r1, [sp, #28]
  397100:	e59d3024 	ldr	r3, [sp, #36]
  397104:	e3a02000 	mov	r2, #0	; 0x0
  397108:	e7940001 	ldr	r0, [r4, r1]
  39710c:	e7941003 	ldr	r1, [r4, r3]
  397110:	e59f3330 	ldr	r3, [pc, #816]	; 397448 <_ZN11Application5_DrawEv+0xf0c>
  397114:	e5900000 	ldr	r0, [r0]
  397118:	e5911000 	ldr	r1, [r1]
  39711c:	e7943003 	ldr	r3, [r4, r3]
  397120:	e2400001 	sub	r0, r0, #1	; 0x1
  397124:	e2411001 	sub	r1, r1, #1	; 0x1
  397128:	e5832004 	str	r2, [r3, #4]
  39712c:	e5830008 	str	r0, [r3, #8]
  397130:	e583100c 	str	r1, [r3, #12]
  397134:	e5832000 	str	r2, [r3]
  397138:	eafffd78 	b	396720 <_ZN11Application5_DrawEv+0x1e4>
  39713c:	e3071b4c 	movw	r1, #31564	; 0x7b4c
  397140:	e59dc020 	ldr	ip, [sp, #32]
  397144:	e3401001 	movt	r1, #1	; 0x1
  397148:	e3a02000 	mov	r2, #0	; 0x0
  39714c:	e1a0000c 	mov	r0, ip
  397150:	e7951001 	ldr	r1, [r5, r1]
  397154:	ee071a90 	fmsr	s15, r1
  397158:	eef87ae7 	fsitos	s15, s15
  39715c:	e59c3000 	ldr	r3, [ip]
  397160:	ee171a90 	fmrs	r1, s15
  397164:	e1a0e00f 	mov	lr, pc
  397168:	e593f058 	ldr	pc, [r3, #88]
  39716c:	eafffd97 	b	3967d0 <_ZN11Application5_DrawEv+0x294>
  397170:	e3073aac 	movw	r3, #31404	; 0x7aac
  397174:	e285bb5e 	add	fp, r5, #96256	; 0x17800
  397178:	e3403001 	movt	r3, #1	; 0x1
  39717c:	e307ab28 	movw	sl, #31528	; 0x7b28
  397180:	e28bbfab 	add	fp, fp, #684	; 0x2ac
  397184:	e340a001 	movt	sl, #1	; 0x1
  397188:	e7957003 	ldr	r7, [r5, r3]
  39718c:	e157000b 	cmp	r7, fp
  397190:	0a00002c 	beq	397248 <_ZN11Application5_DrawEv+0xd0c>
  397194:	e795300a 	ldr	r3, [r5, sl]
  397198:	e3530000 	cmp	r3, #0	; 0x0
  39719c:	0a000006 	beq	3971bc <_ZN11Application5_DrawEv+0xc80>
  3971a0:	e5973008 	ldr	r3, [r7, #8]
  3971a4:	e5932004 	ldr	r2, [r3, #4]
  3971a8:	e3520000 	cmp	r2, #0	; 0x0
  3971ac:	13520002 	cmpne	r2, #2	; 0x2
  3971b0:	0a000002 	beq	3971c0 <_ZN11Application5_DrawEv+0xc84>
  3971b4:	e5977000 	ldr	r7, [r7]
  3971b8:	eafffff3 	b	39718c <_ZN11Application5_DrawEv+0xc50>
  3971bc:	e5973008 	ldr	r3, [r7, #8]
  3971c0:	e1a00003 	mov	r0, r3
  3971c4:	e5933000 	ldr	r3, [r3]
  3971c8:	e1a0e00f 	mov	lr, pc
  3971cc:	e593f014 	ldr	pc, [r3, #20]
  3971d0:	e3500000 	cmp	r0, #0	; 0x0
  3971d4:	0afffff6 	beq	3971b4 <_ZN11Application5_DrawEv+0xc78>
  3971d8:	e5973008 	ldr	r3, [r7, #8]
  3971dc:	e1a00003 	mov	r0, r3
  3971e0:	e5933000 	ldr	r3, [r3]
  3971e4:	e1a0e00f 	mov	lr, pc
  3971e8:	e593f00c 	ldr	pc, [r3, #12]
  3971ec:	e5977000 	ldr	r7, [r7]
  3971f0:	eaffffe5 	b	39718c <_ZN11Application5_DrawEv+0xc50>
  3971f4:	e59f0250 	ldr	r0, [pc, #592]	; 39744c <_ZN11Application5_DrawEv+0xf10>
  3971f8:	e3a010a6 	mov	r1, #166	; 0xa6
  3971fc:	e59f224c 	ldr	r2, [pc, #588]	; 397450 <_ZN11Application5_DrawEv+0xf14>
  397200:	e59f324c 	ldr	r3, [pc, #588]	; 397454 <_ZN11Application5_DrawEv+0xf18>
  397204:	e08f0000 	add	r0, pc, r0
  397208:	e08f2002 	add	r2, pc, r2
  39720c:	e08f3003 	add	r3, pc, r3
  397210:	ebff685a 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  397214:	e5171004 	ldr	r1, [r7, #-4]
  397218:	eafffe3b 	b	396b0c <_ZN11Application5_DrawEv+0x5d0>
  39721c:	e59fa1cc 	ldr	sl, [pc, #460]	; 3973f0 <_ZN11Application5_DrawEv+0xeb4>
  397220:	e794300a 	ldr	r3, [r4, sl]
  397224:	e5d33000 	ldrb	r3, [r3]
  397228:	e3530000 	cmp	r3, #0	; 0x0
  39722c:	1affff66 	bne	396fcc <_ZN11Application5_DrawEv+0xa90>
  397230:	eaffff60 	b	396fb8 <_ZN11Application5_DrawEv+0xa7c>
  397234:	e59f71b8 	ldr	r7, [pc, #440]	; 3973f4 <_ZN11Application5_DrawEv+0xeb8>
  397238:	eafffdb6 	b	396918 <_ZN11Application5_DrawEv+0x3dc>
  39723c:	ebffe5f2 	bl	390a0c <_ZN7MenuMgr11getInstanceEv>
  397240:	eb08b97c 	bl	5c5838 <_ZN7MenuMgr8DrawBlurEv>
  397244:	eafffd7b 	b	396838 <_ZN11Application5_DrawEv+0x2fc>
  397248:	e59d1020 	ldr	r1, [sp, #32]
  39724c:	e7943001 	ldr	r3, [r4, r1]
  397250:	e5d37000 	ldrb	r7, [r3]
  397254:	e3570000 	cmp	r7, #0	; 0x0
  397258:	1afffe93 	bne	396cac <_ZN11Application5_DrawEv+0x770>
  39725c:	ebffe66f 	bl	390c20 <_ZN13ScriptManager11getInstanceEv>
  397260:	eb06fd57 	bl	5567c4 <_ZN13ScriptManager4drawEv>
  397264:	eb03270c 	bl	460e9c <_ZN12StoryManager11getInstanceEv>
  397268:	eb032c72 	bl	462438 <_ZN12StoryManager4drawEv>
  39726c:	e3073ae4 	movw	r3, #31460	; 0x7ae4
  397270:	e3403001 	movt	r3, #1	; 0x1
  397274:	e7953003 	ldr	r3, [r5, r3]
  397278:	e1a00003 	mov	r0, r3
  39727c:	e5933000 	ldr	r3, [r3]
  397280:	e1a0e00f 	mov	lr, pc
  397284:	e593f014 	ldr	pc, [r3, #20]
  397288:	ebffe5df 	bl	390a0c <_ZN7MenuMgr11getInstanceEv>
  39728c:	e5903010 	ldr	r3, [r0, #16]
  397290:	e3530000 	cmp	r3, #0	; 0x0
  397294:	0afffe92 	beq	396ce4 <_ZN11Application5_DrawEv+0x7a8>
  397298:	e59f31b8 	ldr	r3, [pc, #440]	; 397458 <_ZN11Application5_DrawEv+0xf1c>
  39729c:	e7943003 	ldr	r3, [r4, r3]
  3972a0:	e5d32000 	ldrb	r2, [r3]
  3972a4:	e3520000 	cmp	r2, #0	; 0x0
  3972a8:	0afffe8d 	beq	396ce4 <_ZN11Application5_DrawEv+0x7a8>
  3972ac:	e5c37000 	strb	r7, [r3]
  3972b0:	ebffe5d5 	bl	390a0c <_ZN7MenuMgr11getInstanceEv>
  3972b4:	e3e01000 	mvn	r1, #0	; 0x0
  3972b8:	e5900004 	ldr	r0, [r0, #4]
  3972bc:	eb0899e1 	bl	5bda48 <_ZN16InGameTextLayout19setLoadingCinematicEi>
  3972c0:	eafffe87 	b	396ce4 <_ZN11Application5_DrawEv+0x7a8>
  3972c4:	e59d2020 	ldr	r2, [sp, #32]
  3972c8:	e28dc070 	add	ip, sp, #112	; 0x70
  3972cc:	e1a0000c 	mov	r0, ip
  3972d0:	e3a01000 	mov	r1, #0	; 0x0
  3972d4:	e5923000 	ldr	r3, [r2]
  3972d8:	e5937040 	ldr	r7, [r3, #64]
  3972dc:	e58dc014 	str	ip, [sp, #20]
  3972e0:	eb020ab0 	bl	419da8 <_ZSt22__uninitialized_move_aIPN6glitch5scene15SLodSegmentInfoES3_NS0_4core10SAllocatorIS2_LNS0_6memory13E_MEMORY_HINTE0EEEET0_T_SA_S9_RT1_+0x1590>
  3972e4:	e59dc014 	ldr	ip, [sp, #20]
  3972e8:	e3a03001 	mov	r3, #1	; 0x1
  3972ec:	e59d0020 	ldr	r0, [sp, #32]
  3972f0:	e3a02000 	mov	r2, #0	; 0x0
  3972f4:	e1a0100c 	mov	r1, ip
  3972f8:	e12fff37 	blx	r7
  3972fc:	e59dc014 	ldr	ip, [sp, #20]
  397300:	e1a0000c 	mov	r0, ip
  397304:	eb01766d 	bl	3f4cc0 <_ZN5boost13intrusive_ptrIN6glitch5scene10ISceneNodeEED1Ev>
  397308:	e59f314c 	ldr	r3, [pc, #332]	; 39745c <_ZN11Application5_DrawEv+0xf20>
  39730c:	e7943003 	ldr	r3, [r4, r3]
  397310:	e5d33000 	ldrb	r3, [r3]
  397314:	e3530000 	cmp	r3, #0	; 0x0
  397318:	0affff2b 	beq	396fcc <_ZN11Application5_DrawEv+0xa90>
  39731c:	e3a00005 	mov	r0, #5	; 0x5
  397320:	eb158f55 	bl	8fb07c <_ZN3glf6Thread5SleepEj>
  397324:	eaffff28 	b	396fcc <_ZN11Application5_DrawEv+0xa90>
  397328:	e59f20e4 	ldr	r2, [pc, #228]	; 397414 <_ZN11Application5_DrawEv+0xed8>
  39732c:	e285bb5e 	add	fp, r5, #96256	; 0x17800
  397330:	e28bbfab 	add	fp, fp, #684	; 0x2ac
  397334:	e7943002 	ldr	r3, [r4, r2]
  397338:	e58d2018 	str	r2, [sp, #24]
  39733c:	e5930000 	ldr	r0, [r3]
  397340:	eb09461d 	bl	5e8bbc <_ZN7ASprite8Renderer5BeginEv>
  397344:	e5963000 	ldr	r3, [r6]
  397348:	e1a00006 	mov	r0, r6
  39734c:	e1a0e00f 	mov	lr, pc
  397350:	e593f014 	ldr	pc, [r3, #20]
  397354:	e3073aac 	movw	r3, #31404	; 0x7aac
  397358:	e3403001 	movt	r3, #1	; 0x1
  39735c:	e795a003 	ldr	sl, [r5, r3]
  397360:	e15a000b 	cmp	sl, fp
  397364:	0a00000a 	beq	397394 <_ZN11Application5_DrawEv+0xe58>
  397368:	e59a3008 	ldr	r3, [sl, #8]
  39736c:	e5932004 	ldr	r2, [r3, #4]
  397370:	e3520000 	cmp	r2, #0	; 0x0
  397374:	059aa000 	ldreq	sl, [sl]
  397378:	0afffff8 	beq	397360 <_ZN11Application5_DrawEv+0xe24>
  39737c:	e1a00003 	mov	r0, r3
  397380:	e5933000 	ldr	r3, [r3]
  397384:	e1a0e00f 	mov	lr, pc
  397388:	e593f00c 	ldr	pc, [r3, #12]
  39738c:	e59aa000 	ldr	sl, [sl]
  397390:	eafffff2 	b	397360 <_ZN11Application5_DrawEv+0xe24>
  397394:	e59dc018 	ldr	ip, [sp, #24]
  397398:	e794300c 	ldr	r3, [r4, ip]
  39739c:	e5930000 	ldr	r0, [r3]
  3973a0:	eb0946ee 	bl	5e8f60 <_ZN7ASprite8Renderer3EndEv>
  3973a4:	e5963000 	ldr	r3, [r6]
  3973a8:	e1a00006 	mov	r0, r6
  3973ac:	e1a0e00f 	mov	lr, pc
  3973b0:	e593f018 	ldr	pc, [r3, #24]
  3973b4:	e3073b28 	movw	r3, #31528	; 0x7b28
  3973b8:	e3403001 	movt	r3, #1	; 0x1
  3973bc:	e7953003 	ldr	r3, [r5, r3]
  3973c0:	e3530000 	cmp	r3, #0	; 0x0
  3973c4:	1afffd28 	bne	39686c <_ZN11Application5_DrawEv+0x330>
  3973c8:	eafffd52 	b	396918 <_ZN11Application5_DrawEv+0x3dc>
  3973cc:	00aeef58 	.word	0x00aeef58
  3973d0:	00004038 	.word	0x00004038
  3973d4:	000037ac 	.word	0x000037ac
  3973d8:	000019f8 	.word	0x000019f8
  3973dc:	00003ec8 	.word	0x00003ec8
  3973e0:	00003e4c 	.word	0x00003e4c
  3973e4:	0000469c 	.word	0x0000469c
  3973e8:	00000618 	.word	0x00000618
  3973ec:	00003fd8 	.word	0x00003fd8
  3973f0:	00004b30 	.word	0x00004b30
  3973f4:	00001908 	.word	0x00001908
  3973f8:	00003d30 	.word	0x00003d30
  3973fc:	000006b4 	.word	0x000006b4
  397400:	000040f4 	.word	0x000040f4
  397404:	00000d04 	.word	0x00000d04
  397408:	00001460 	.word	0x00001460
  39740c:	00003184 	.word	0x00003184
  397410:	000025bc 	.word	0x000025bc
  397414:	000034bc 	.word	0x000034bc
  397418:	00001f0c 	.word	0x00001f0c
  39741c:	000005fc 	.word	0x000005fc
  397420:	00002ef0 	.word	0x00002ef0
  397424:	00993890 	.word	0x00993890
  397428:	000047e0 	.word	0x000047e0
  39742c:	0000389c 	.word	0x0000389c
  397430:	000015a4 	.word	0x000015a4
  397434:	00001fac 	.word	0x00001fac
  397438:	00002da8 	.word	0x00002da8
  39743c:	00002ee0 	.word	0x00002ee0
  397440:	00001b5c 	.word	0x00001b5c
  397444:	00997c74 	.word	0x00997c74
  397448:	000043fc 	.word	0x000043fc
  39744c:	00992b90 	.word	0x00992b90
  397450:	0099efc0 	.word	0x0099efc0
  397454:	00992bc4 	.word	0x00992bc4
  397458:	00002848 	.word	0x00002848
  39745c:	00000bdc 	.word	0x00000bdc
  397460:	00003748 	.word	0x00003748
  397464:	00993124 	.word	0x00993124
  397468:	009927ec 	.word	0x009927ec
  39746c:	0099ec1c 	.word	0x0099ec1c
  397470:	00992820 	.word	0x00992820
  397474:	e51f301c 	ldr	r3, [pc, #-28]	; 397460 <_ZN11Application5_DrawEv+0xf24>
  397478:	e28d0040 	add	r0, sp, #64	; 0x40
  39747c:	e28d70b0 	add	r7, sp, #176	; 0xb0
  397480:	e7943003 	ldr	r3, [r4, r3]
  397484:	e5933000 	ldr	r3, [r3]
  397488:	e1a01003 	mov	r1, r3
  39748c:	e5933000 	ldr	r3, [r3]
  397490:	e1a0e00f 	mov	lr, pc
  397494:	e593f06c 	ldr	pc, [r3, #108]
  397498:	ed9d6a11 	flds	s12, [sp, #68]
  39749c:	eeb76ac6 	fcvtds	d6, s12
  3974a0:	e28dc07c 	add	ip, sp, #124	; 0x7c
  3974a4:	e3a0e000 	mov	lr, #0	; 0x0
  3974a8:	e527e038 	str	lr, [r7, #-56]!
  3974ac:	e48ce004 	str	lr, [ip], #4
  3974b0:	ed9d7a12 	flds	s14, [sp, #72]
  3974b4:	e48ce004 	str	lr, [ip], #4
  3974b8:	e1a00007 	mov	r0, r7
  3974bc:	e48ce004 	str	lr, [ip], #4
  3974c0:	e48ce004 	str	lr, [ip], #4
  3974c4:	e48ce004 	str	lr, [ip], #4
  3974c8:	ed8d6b00 	vstr	d6, [sp]
  3974cc:	eddd6a10 	flds	s13, [sp, #64]
  3974d0:	eeb75ae6 	fcvtds	d5, s13
  3974d4:	e51f1078 	ldr	r1, [pc, #-120]	; 397464 <_ZN11Application5_DrawEv+0xf28>
  3974d8:	e48ce004 	str	lr, [ip], #4
  3974dc:	e08f1001 	add	r1, pc, r1
  3974e0:	e48ce004 	str	lr, [ip], #4
  3974e4:	e48ce004 	str	lr, [ip], #4
  3974e8:	e48ce004 	str	lr, [ip], #4
  3974ec:	e48ce004 	str	lr, [ip], #4
  3974f0:	e48ce004 	str	lr, [ip], #4
  3974f4:	eeb77ac7 	fcvtds	d7, s14
  3974f8:	ec532b15 	vmov	r2, r3, d5
  3974fc:	e1cce0b0 	strh	lr, [ip]
  397500:	ed8d7b02 	vstr	d7, [sp, #8]
  397504:	ebff6740 	bl	37120c <_ZN3glf11GlobalsBaseD1Ev-0x33c>
  397508:	ebffe53f 	bl	390a0c <_ZN7MenuMgr11getInstanceEv>
  39750c:	e5903004 	ldr	r3, [r0, #4]
  397510:	e3530000 	cmp	r3, #0	; 0x0
  397514:	0afffe80 	beq	396f1c <_ZN11Application5_DrawEv+0x9e0>
  397518:	ebffe53b 	bl	390a0c <_ZN7MenuMgr11getInstanceEv>
  39751c:	e28da068 	add	sl, sp, #104	; 0x68
  397520:	e1a01007 	mov	r1, r7
  397524:	e28d2074 	add	r2, sp, #116	; 0x74
  397528:	e5907004 	ldr	r7, [r0, #4]
  39752c:	e1a0000a 	mov	r0, sl
  397530:	eb0176c4 	bl	3f5048 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEEC1EPKcRKS2_>
  397534:	e1a0100a 	mov	r1, sl
  397538:	e1a00007 	mov	r0, r7
  39753c:	eb089e31 	bl	5bee08 <_ZN16InGameTextLayout12setDebugTextESbIcSt11char_traitsIcE13GameAllocatorIcEE>
  397540:	e1a0000a 	mov	r0, sl
  397544:	eb0176ee 	bl	3f5104 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEED1Ev>
  397548:	eafffe73 	b	396f1c <_ZN11Application5_DrawEv+0x9e0>
  39754c:	e5963000 	ldr	r3, [r6]
  397550:	e1a00005 	mov	r0, r5
  397554:	e3a01001 	mov	r1, #1	; 0x1
  397558:	e2857b5e 	add	r7, r5, #96256	; 0x17800
  39755c:	e287afcb 	add	sl, r7, #812	; 0x32c
  397560:	e2877fca 	add	r7, r7, #808	; 0x328
  397564:	e593b060 	ldr	fp, [r3, #96]
  397568:	ebff769a 	bl	374fd8 <_ZN3glf3App20GetFrameBufferObjectEi>
  39756c:	e1a0100a 	mov	r1, sl
  397570:	e1a02000 	mov	r2, r0
  397574:	e1a00006 	mov	r0, r6
  397578:	e12fff3b 	blx	fp
  39757c:	e1a01000 	mov	r1, r0
  397580:	e1a00007 	mov	r0, r7
  397584:	eb017a47 	bl	3f5ea8 <_ZN5boost13intrusive_ptrIN6glitch5video13IRenderTargetEEaSEPS3_>
  397588:	e1a00005 	mov	r0, r5
  39758c:	e1a0100a 	mov	r1, sl
  397590:	eb0020c4 	bl	39f8a8 <_ZN11Application18ReInitRenderTargetERKN6glitch4core11dimension2dIiEE>
  397594:	eafffc19 	b	396600 <_ZN11Application5_DrawEv+0xc4>
  397598:	e51f0138 	ldr	r0, [pc, #-312]	; 397468 <_ZN11Application5_DrawEv+0xf2c>
  39759c:	e3a010a6 	mov	r1, #166	; 0xa6
  3975a0:	e51f213c 	ldr	r2, [pc, #-316]	; 39746c <_ZN11Application5_DrawEv+0xf30>
  3975a4:	e51f313c 	ldr	r3, [pc, #-316]	; 397470 <_ZN11Application5_DrawEv+0xf34>
  3975a8:	e08f0000 	add	r0, pc, r0
  3975ac:	e08f2002 	add	r2, pc, r2
  3975b0:	e08f3003 	add	r3, pc, r3
  3975b4:	ebff6771 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  3975b8:	e51a3004 	ldr	r3, [sl, #-4]
  3975bc:	eafffec8 	b	3970e4 <_ZN11Application5_DrawEv+0xba8>
  3975c0:	e59d305c 	ldr	r3, [sp, #92]
  3975c4:	e2433004 	sub	r3, r3, #4	; 0x4
  3975c8:	e58d305c 	str	r3, [sp, #92]
  3975cc:	eafffe4d 	b	396f08 <_ZN11Application5_DrawEv+0x9cc>
  3975d0:	ebff6515 	bl	370a2c <_ZN3glf11GlobalsBaseD1Ev-0xb1c>
