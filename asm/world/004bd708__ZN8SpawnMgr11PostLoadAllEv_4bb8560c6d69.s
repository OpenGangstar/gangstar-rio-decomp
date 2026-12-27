/* _ZN8SpawnMgr11PostLoadAllEv
 * SpawnMgr::PostLoadAll()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 23420
 * Address: 0x004bd708  Size: 0x6d8
 * Instruction mode: ARM
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:SpawnMgr
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 23420
 * Status: analysis listing
 */

004bd708 <_ZN8SpawnMgr11PostLoadAllEv>:
  4bd708:	e92d47f0 	push	{r4, r5, r6, r7, r8, r9, sl, lr}
  4bd70c:	e59f46c0 	ldr	r4, [pc, #1728]	; 4bddd4 <_ZN8SpawnMgr11PostLoadAllEv+0x6cc>
  4bd710:	e59f66c0 	ldr	r6, [pc, #1728]	; 4bddd8 <_ZN8SpawnMgr11PostLoadAllEv+0x6d0>
  4bd714:	e1a05000 	mov	r5, r0
  4bd718:	e08f4004 	add	r4, pc, r4
  4bd71c:	e7943006 	ldr	r3, [r4, r6]
  4bd720:	e5932008 	ldr	r2, [r3, #8]
  4bd724:	edd27a02 	flds	s15, [r2, #8]
  4bd728:	eef87ae7 	fsitos	s15, s15
  4bd72c:	e593003c 	ldr	r0, [r3, #60]
  4bd730:	e5931070 	ldr	r1, [r3, #112]
  4bd734:	eeb75ae7 	fcvtds	d5, s15
  4bd738:	edc37a03 	fsts	s15, [r3, #12]
  4bd73c:	ed927a04 	flds	s14, [r2, #16]
  4bd740:	eeb16bc5 	fsqrtd	d6, d5
  4bd744:	eeb87ac7 	fsitos	s14, s14
  4bd748:	ed837a04 	fsts	s14, [r3, #16]
  4bd74c:	edd04a02 	flds	s9, [r0, #8]
  4bd750:	eef84ae4 	fsitos	s9, s9
  4bd754:	edc34a10 	fsts	s9, [r3, #64]
  4bd758:	edd04a04 	flds	s9, [r0, #16]
  4bd75c:	eef84ae4 	fsitos	s9, s9
  4bd760:	edc34a11 	fsts	s9, [r3, #68]
  4bd764:	edd14a02 	flds	s9, [r1, #8]
  4bd768:	eef84ae4 	fsitos	s9, s9
  4bd76c:	edc34a1d 	fsts	s9, [r3, #116]
  4bd770:	edd14a04 	flds	s9, [r1, #16]
  4bd774:	eef84ae4 	fsitos	s9, s9
  4bd778:	edc34a1e 	fsts	s9, [r3, #120]
  4bd77c:	edd24a02 	flds	s9, [r2, #8]
  4bd780:	eef84ae4 	fsitos	s9, s9
  4bd784:	edc34a44 	fsts	s9, [r3, #272]
  4bd788:	edd24a04 	flds	s9, [r2, #16]
  4bd78c:	edc37a05 	fsts	s15, [r3, #20]
  4bd790:	eef87ae4 	fsitos	s15, s9
  4bd794:	ed837a06 	fsts	s14, [r3, #24]
  4bd798:	eeb46b46 	fcmpd	d6, d6
  4bd79c:	edc37a45 	fsts	s15, [r3, #276]
  4bd7a0:	eef1fa10 	fmstat
  4bd7a4:	0a000003 	beq	4bd7b8 <_ZN8SpawnMgr11PostLoadAllEv+0xb0>
  4bd7a8:	ec510b15 	vmov	r0, r1, d5
  4bd7ac:	ebfacc4d 	bl	3708e8 <_ZN3glf11GlobalsBaseD1Ev-0xc60>
  4bd7b0:	e7943006 	ldr	r3, [r4, r6]
  4bd7b4:	ec410b16 	vmov	d6, r0, r1
  4bd7b8:	ed935a04 	flds	s10, [r3, #16]
  4bd7bc:	eeb75ac5 	fcvtds	d5, s10
  4bd7c0:	eeb17bc5 	fsqrtd	d7, d5
  4bd7c4:	eeb76bc6 	fcvtsd	s12, d6
  4bd7c8:	eeb47b47 	fcmpd	d7, d7
  4bd7cc:	ed836a03 	fsts	s12, [r3, #12]
  4bd7d0:	eef1fa10 	fmstat
  4bd7d4:	0a000003 	beq	4bd7e8 <_ZN8SpawnMgr11PostLoadAllEv+0xe0>
  4bd7d8:	ec510b15 	vmov	r0, r1, d5
  4bd7dc:	ebfacc41 	bl	3708e8 <_ZN3glf11GlobalsBaseD1Ev-0xc60>
  4bd7e0:	e7943006 	ldr	r3, [r4, r6]
  4bd7e4:	ec410b17 	vmov	d7, r0, r1
  4bd7e8:	edd36a10 	flds	s13, [r3, #64]
  4bd7ec:	eeb75ae6 	fcvtds	d5, s13
  4bd7f0:	edc36a12 	fsts	s13, [r3, #72]
  4bd7f4:	edd36a11 	flds	s13, [r3, #68]
  4bd7f8:	edc36a13 	fsts	s13, [r3, #76]
  4bd7fc:	eeb16bc5 	fsqrtd	d6, d5
  4bd800:	eeb77bc7 	fcvtsd	s14, d7
  4bd804:	eeb46b46 	fcmpd	d6, d6
  4bd808:	ed837a04 	fsts	s14, [r3, #16]
  4bd80c:	eef1fa10 	fmstat
  4bd810:	0a000003 	beq	4bd824 <_ZN8SpawnMgr11PostLoadAllEv+0x11c>
  4bd814:	ec510b15 	vmov	r0, r1, d5
  4bd818:	ebfacc32 	bl	3708e8 <_ZN3glf11GlobalsBaseD1Ev-0xc60>
  4bd81c:	e7943006 	ldr	r3, [r4, r6]
  4bd820:	ec410b16 	vmov	d6, r0, r1
  4bd824:	ed935a11 	flds	s10, [r3, #68]
  4bd828:	eeb75ac5 	fcvtds	d5, s10
  4bd82c:	eeb17bc5 	fsqrtd	d7, d5
  4bd830:	eeb76bc6 	fcvtsd	s12, d6
  4bd834:	eeb47b47 	fcmpd	d7, d7
  4bd838:	ed836a10 	fsts	s12, [r3, #64]
  4bd83c:	eef1fa10 	fmstat
  4bd840:	0a000003 	beq	4bd854 <_ZN8SpawnMgr11PostLoadAllEv+0x14c>
  4bd844:	ec510b15 	vmov	r0, r1, d5
  4bd848:	ebfacc26 	bl	3708e8 <_ZN3glf11GlobalsBaseD1Ev-0xc60>
  4bd84c:	e7943006 	ldr	r3, [r4, r6]
  4bd850:	ec410b17 	vmov	d7, r0, r1
  4bd854:	edd36a1d 	flds	s13, [r3, #116]
  4bd858:	eeb75ae6 	fcvtds	d5, s13
  4bd85c:	edc36a1f 	fsts	s13, [r3, #124]
  4bd860:	edd36a1e 	flds	s13, [r3, #120]
  4bd864:	edc36a20 	fsts	s13, [r3, #128]
  4bd868:	eeb16bc5 	fsqrtd	d6, d5
  4bd86c:	eeb77bc7 	fcvtsd	s14, d7
  4bd870:	eeb46b46 	fcmpd	d6, d6
  4bd874:	ed837a11 	fsts	s14, [r3, #68]
  4bd878:	eef1fa10 	fmstat
  4bd87c:	0a000003 	beq	4bd890 <_ZN8SpawnMgr11PostLoadAllEv+0x188>
  4bd880:	ec510b15 	vmov	r0, r1, d5
  4bd884:	ebfacc17 	bl	3708e8 <_ZN3glf11GlobalsBaseD1Ev-0xc60>
  4bd888:	e7943006 	ldr	r3, [r4, r6]
  4bd88c:	ec410b16 	vmov	d6, r0, r1
  4bd890:	ed935a1e 	flds	s10, [r3, #120]
  4bd894:	eeb75ac5 	fcvtds	d5, s10
  4bd898:	eeb17bc5 	fsqrtd	d7, d5
  4bd89c:	eeb76bc6 	fcvtsd	s12, d6
  4bd8a0:	eeb47b47 	fcmpd	d7, d7
  4bd8a4:	ed836a1d 	fsts	s12, [r3, #116]
  4bd8a8:	eef1fa10 	fmstat
  4bd8ac:	0a000003 	beq	4bd8c0 <_ZN8SpawnMgr11PostLoadAllEv+0x1b8>
  4bd8b0:	ec510b15 	vmov	r0, r1, d5
  4bd8b4:	ebfacc0b 	bl	3708e8 <_ZN3glf11GlobalsBaseD1Ev-0xc60>
  4bd8b8:	e7943006 	ldr	r3, [r4, r6]
  4bd8bc:	ec410b17 	vmov	d7, r0, r1
  4bd8c0:	edd36a2a 	flds	s13, [r3, #168]
  4bd8c4:	eeb75ae6 	fcvtds	d5, s13
  4bd8c8:	edc36a2c 	fsts	s13, [r3, #176]
  4bd8cc:	edd36a2b 	flds	s13, [r3, #172]
  4bd8d0:	edc36a2d 	fsts	s13, [r3, #180]
  4bd8d4:	eeb16bc5 	fsqrtd	d6, d5
  4bd8d8:	eeb77bc7 	fcvtsd	s14, d7
  4bd8dc:	eeb46b46 	fcmpd	d6, d6
  4bd8e0:	ed837a1e 	fsts	s14, [r3, #120]
  4bd8e4:	eef1fa10 	fmstat
  4bd8e8:	0a000003 	beq	4bd8fc <_ZN8SpawnMgr11PostLoadAllEv+0x1f4>
  4bd8ec:	ec510b15 	vmov	r0, r1, d5
  4bd8f0:	ebfacbfc 	bl	3708e8 <_ZN3glf11GlobalsBaseD1Ev-0xc60>
  4bd8f4:	e7943006 	ldr	r3, [r4, r6]
  4bd8f8:	ec410b16 	vmov	d6, r0, r1
  4bd8fc:	ed935a2b 	flds	s10, [r3, #172]
  4bd900:	eeb75ac5 	fcvtds	d5, s10
  4bd904:	eeb17bc5 	fsqrtd	d7, d5
  4bd908:	eeb76bc6 	fcvtsd	s12, d6
  4bd90c:	eeb47b47 	fcmpd	d7, d7
  4bd910:	ed836a2a 	fsts	s12, [r3, #168]
  4bd914:	eef1fa10 	fmstat
  4bd918:	0a000003 	beq	4bd92c <_ZN8SpawnMgr11PostLoadAllEv+0x224>
  4bd91c:	ec510b15 	vmov	r0, r1, d5
  4bd920:	ebfacbf0 	bl	3708e8 <_ZN3glf11GlobalsBaseD1Ev-0xc60>
  4bd924:	e7943006 	ldr	r3, [r4, r6]
  4bd928:	ec410b17 	vmov	d7, r0, r1
  4bd92c:	edd36a37 	flds	s13, [r3, #220]
  4bd930:	eeb75ae6 	fcvtds	d5, s13
  4bd934:	edc36a39 	fsts	s13, [r3, #228]
  4bd938:	edd36a38 	flds	s13, [r3, #224]
  4bd93c:	edc36a3a 	fsts	s13, [r3, #232]
  4bd940:	eeb16bc5 	fsqrtd	d6, d5
  4bd944:	eeb77bc7 	fcvtsd	s14, d7
  4bd948:	eeb46b46 	fcmpd	d6, d6
  4bd94c:	ed837a2b 	fsts	s14, [r3, #172]
  4bd950:	eef1fa10 	fmstat
  4bd954:	0a000003 	beq	4bd968 <_ZN8SpawnMgr11PostLoadAllEv+0x260>
  4bd958:	ec510b15 	vmov	r0, r1, d5
  4bd95c:	ebfacbe1 	bl	3708e8 <_ZN3glf11GlobalsBaseD1Ev-0xc60>
  4bd960:	e7943006 	ldr	r3, [r4, r6]
  4bd964:	ec410b16 	vmov	d6, r0, r1
  4bd968:	ed935a38 	flds	s10, [r3, #224]
  4bd96c:	eeb75ac5 	fcvtds	d5, s10
  4bd970:	eeb17bc5 	fsqrtd	d7, d5
  4bd974:	eeb76bc6 	fcvtsd	s12, d6
  4bd978:	eeb47b47 	fcmpd	d7, d7
  4bd97c:	ed836a37 	fsts	s12, [r3, #220]
  4bd980:	eef1fa10 	fmstat
  4bd984:	0a000003 	beq	4bd998 <_ZN8SpawnMgr11PostLoadAllEv+0x290>
  4bd988:	ec510b15 	vmov	r0, r1, d5
  4bd98c:	ebfacbd5 	bl	3708e8 <_ZN3glf11GlobalsBaseD1Ev-0xc60>
  4bd990:	e7943006 	ldr	r3, [r4, r6]
  4bd994:	ec410b17 	vmov	d7, r0, r1
  4bd998:	edd36a44 	flds	s13, [r3, #272]
  4bd99c:	eeb75ae6 	fcvtds	d5, s13
  4bd9a0:	edc36a46 	fsts	s13, [r3, #280]
  4bd9a4:	edd36a45 	flds	s13, [r3, #276]
  4bd9a8:	edc36a47 	fsts	s13, [r3, #284]
  4bd9ac:	eeb16bc5 	fsqrtd	d6, d5
  4bd9b0:	eeb77bc7 	fcvtsd	s14, d7
  4bd9b4:	eeb46b46 	fcmpd	d6, d6
  4bd9b8:	ed837a38 	fsts	s14, [r3, #224]
  4bd9bc:	eef1fa10 	fmstat
  4bd9c0:	0a000003 	beq	4bd9d4 <_ZN8SpawnMgr11PostLoadAllEv+0x2cc>
  4bd9c4:	ec510b15 	vmov	r0, r1, d5
  4bd9c8:	ebfacbc6 	bl	3708e8 <_ZN3glf11GlobalsBaseD1Ev-0xc60>
  4bd9cc:	e7943006 	ldr	r3, [r4, r6]
  4bd9d0:	ec410b16 	vmov	d6, r0, r1
  4bd9d4:	ed935a45 	flds	s10, [r3, #276]
  4bd9d8:	eeb75ac5 	fcvtds	d5, s10
  4bd9dc:	eeb17bc5 	fsqrtd	d7, d5
  4bd9e0:	eeb76bc6 	fcvtsd	s12, d6
  4bd9e4:	eeb47b47 	fcmpd	d7, d7
  4bd9e8:	ed836a44 	fsts	s12, [r3, #272]
  4bd9ec:	eef1fa10 	fmstat
  4bd9f0:	0a000002 	beq	4bda00 <_ZN8SpawnMgr11PostLoadAllEv+0x2f8>
  4bd9f4:	ec510b15 	vmov	r0, r1, d5
  4bd9f8:	ebfacbba 	bl	3708e8 <_ZN3glf11GlobalsBaseD1Ev-0xc60>
  4bd9fc:	ec410b17 	vmov	d7, r0, r1
  4bda00:	eeb77bc7 	fcvtsd	s14, d7
  4bda04:	e59f73d0 	ldr	r7, [pc, #976]	; 4bdddc <_ZN8SpawnMgr11PostLoadAllEv+0x6d4>
  4bda08:	e7942006 	ldr	r2, [r4, r6]
  4bda0c:	e7943007 	ldr	r3, [r4, r7]
  4bda10:	edd37a02 	flds	s15, [r3, #8]
  4bda14:	edd36a04 	flds	s13, [r3, #16]
  4bda18:	ed827a45 	fsts	s14, [r2, #276]
  4bda1c:	eeb87ae7 	fsitos	s14, s15
  4bda20:	eef17ac7 	fsqrts	s15, s14
  4bda24:	ed837a06 	fsts	s14, [r3, #24]
  4bda28:	eef86ae6 	fsitos	s13, s13
  4bda2c:	eef47a67 	fcmps	s15, s15
  4bda30:	edc36a07 	fsts	s13, [r3, #28]
  4bda34:	eef1fa10 	fmstat
  4bda38:	0a000003 	beq	4bda4c <_ZN8SpawnMgr11PostLoadAllEv+0x344>
  4bda3c:	ee170a10 	fmrs	r0, s14
  4bda40:	ebfacb78 	bl	370828 <_ZN3glf11GlobalsBaseD1Ev-0xd20>
  4bda44:	e7943007 	ldr	r3, [r4, r7]
  4bda48:	ee070a90 	fmsr	s15, r0
  4bda4c:	eefd7ae7 	ftosizs	s15, s15
  4bda50:	ed937a04 	flds	s14, [r3, #16]
  4bda54:	eeb87ac7 	fsitos	s14, s14
  4bda58:	edc37a02 	fsts	s15, [r3, #8]
  4bda5c:	eef17ac7 	fsqrts	s15, s14
  4bda60:	eef47a67 	fcmps	s15, s15
  4bda64:	eef1fa10 	fmstat
  4bda68:	0a000003 	beq	4bda7c <_ZN8SpawnMgr11PostLoadAllEv+0x374>
  4bda6c:	ee170a10 	fmrs	r0, s14
  4bda70:	ebfacb6c 	bl	370828 <_ZN3glf11GlobalsBaseD1Ev-0xd20>
  4bda74:	e7943007 	ldr	r3, [r4, r7]
  4bda78:	ee070a90 	fmsr	s15, r0
  4bda7c:	eefd7ae7 	ftosizs	s15, s15
  4bda80:	ed937a0a 	flds	s14, [r3, #40]
  4bda84:	edd36a0c 	flds	s13, [r3, #48]
  4bda88:	eeb87ac7 	fsitos	s14, s14
  4bda8c:	edc37a04 	fsts	s15, [r3, #16]
  4bda90:	eef17ac7 	fsqrts	s15, s14
  4bda94:	ed837a0e 	fsts	s14, [r3, #56]
  4bda98:	eef86ae6 	fsitos	s13, s13
  4bda9c:	eef47a67 	fcmps	s15, s15
  4bdaa0:	edc36a0f 	fsts	s13, [r3, #60]
  4bdaa4:	eef1fa10 	fmstat
  4bdaa8:	0a000003 	beq	4bdabc <_ZN8SpawnMgr11PostLoadAllEv+0x3b4>
  4bdaac:	ee170a10 	fmrs	r0, s14
  4bdab0:	ebfacb5c 	bl	370828 <_ZN3glf11GlobalsBaseD1Ev-0xd20>
  4bdab4:	e7943007 	ldr	r3, [r4, r7]
  4bdab8:	ee070a90 	fmsr	s15, r0
  4bdabc:	eefd7ae7 	ftosizs	s15, s15
  4bdac0:	ed937a0c 	flds	s14, [r3, #48]
  4bdac4:	eeb87ac7 	fsitos	s14, s14
  4bdac8:	edc37a0a 	fsts	s15, [r3, #40]
  4bdacc:	eef17ac7 	fsqrts	s15, s14
  4bdad0:	eef47a67 	fcmps	s15, s15
  4bdad4:	eef1fa10 	fmstat
  4bdad8:	0a000003 	beq	4bdaec <_ZN8SpawnMgr11PostLoadAllEv+0x3e4>
  4bdadc:	ee170a10 	fmrs	r0, s14
  4bdae0:	ebfacb50 	bl	370828 <_ZN3glf11GlobalsBaseD1Ev-0xd20>
  4bdae4:	e7943007 	ldr	r3, [r4, r7]
  4bdae8:	ee070a90 	fmsr	s15, r0
  4bdaec:	eefd7ae7 	ftosizs	s15, s15
  4bdaf0:	ed937a12 	flds	s14, [r3, #72]
  4bdaf4:	edd36a14 	flds	s13, [r3, #80]
  4bdaf8:	eeb87ac7 	fsitos	s14, s14
  4bdafc:	edc37a0c 	fsts	s15, [r3, #48]
  4bdb00:	eef17ac7 	fsqrts	s15, s14
  4bdb04:	ed837a16 	fsts	s14, [r3, #88]
  4bdb08:	eef86ae6 	fsitos	s13, s13
  4bdb0c:	eef47a67 	fcmps	s15, s15
  4bdb10:	edc36a17 	fsts	s13, [r3, #92]
  4bdb14:	eef1fa10 	fmstat
  4bdb18:	0a000003 	beq	4bdb2c <_ZN8SpawnMgr11PostLoadAllEv+0x424>
  4bdb1c:	ee170a10 	fmrs	r0, s14
  4bdb20:	ebfacb40 	bl	370828 <_ZN3glf11GlobalsBaseD1Ev-0xd20>
  4bdb24:	e7943007 	ldr	r3, [r4, r7]
  4bdb28:	ee070a90 	fmsr	s15, r0
  4bdb2c:	eefd7ae7 	ftosizs	s15, s15
  4bdb30:	ed937a14 	flds	s14, [r3, #80]
  4bdb34:	eeb87ac7 	fsitos	s14, s14
  4bdb38:	edc37a12 	fsts	s15, [r3, #72]
  4bdb3c:	eef17ac7 	fsqrts	s15, s14
  4bdb40:	eef47a67 	fcmps	s15, s15
  4bdb44:	eef1fa10 	fmstat
  4bdb48:	0a000003 	beq	4bdb5c <_ZN8SpawnMgr11PostLoadAllEv+0x454>
  4bdb4c:	ee170a10 	fmrs	r0, s14
  4bdb50:	ebfacb34 	bl	370828 <_ZN3glf11GlobalsBaseD1Ev-0xd20>
  4bdb54:	e7943007 	ldr	r3, [r4, r7]
  4bdb58:	ee070a90 	fmsr	s15, r0
  4bdb5c:	eefd7ae7 	ftosizs	s15, s15
  4bdb60:	ed937a1a 	flds	s14, [r3, #104]
  4bdb64:	edd36a1c 	flds	s13, [r3, #112]
  4bdb68:	eeb87ac7 	fsitos	s14, s14
  4bdb6c:	edc37a14 	fsts	s15, [r3, #80]
  4bdb70:	eef17ac7 	fsqrts	s15, s14
  4bdb74:	ed837a1e 	fsts	s14, [r3, #120]
  4bdb78:	eef86ae6 	fsitos	s13, s13
  4bdb7c:	eef47a67 	fcmps	s15, s15
  4bdb80:	edc36a1f 	fsts	s13, [r3, #124]
  4bdb84:	eef1fa10 	fmstat
  4bdb88:	0a000003 	beq	4bdb9c <_ZN8SpawnMgr11PostLoadAllEv+0x494>
  4bdb8c:	ee170a10 	fmrs	r0, s14
  4bdb90:	ebfacb24 	bl	370828 <_ZN3glf11GlobalsBaseD1Ev-0xd20>
  4bdb94:	e7943007 	ldr	r3, [r4, r7]
  4bdb98:	ee070a90 	fmsr	s15, r0
  4bdb9c:	eefd7ae7 	ftosizs	s15, s15
  4bdba0:	ed937a1c 	flds	s14, [r3, #112]
  4bdba4:	eeb87ac7 	fsitos	s14, s14
  4bdba8:	edc37a1a 	fsts	s15, [r3, #104]
  4bdbac:	eef17ac7 	fsqrts	s15, s14
  4bdbb0:	eef47a67 	fcmps	s15, s15
  4bdbb4:	eef1fa10 	fmstat
  4bdbb8:	0a000003 	beq	4bdbcc <_ZN8SpawnMgr11PostLoadAllEv+0x4c4>
  4bdbbc:	ee170a10 	fmrs	r0, s14
  4bdbc0:	ebfacb18 	bl	370828 <_ZN3glf11GlobalsBaseD1Ev-0xd20>
  4bdbc4:	e7943007 	ldr	r3, [r4, r7]
  4bdbc8:	ee070a90 	fmsr	s15, r0
  4bdbcc:	eefd7ae7 	ftosizs	s15, s15
  4bdbd0:	ed937a22 	flds	s14, [r3, #136]
  4bdbd4:	edd36a24 	flds	s13, [r3, #144]
  4bdbd8:	eeb87ac7 	fsitos	s14, s14
  4bdbdc:	edc37a1c 	fsts	s15, [r3, #112]
  4bdbe0:	eef17ac7 	fsqrts	s15, s14
  4bdbe4:	ed837a26 	fsts	s14, [r3, #152]
  4bdbe8:	eef86ae6 	fsitos	s13, s13
  4bdbec:	eef47a67 	fcmps	s15, s15
  4bdbf0:	edc36a27 	fsts	s13, [r3, #156]
  4bdbf4:	eef1fa10 	fmstat
  4bdbf8:	0a000003 	beq	4bdc0c <_ZN8SpawnMgr11PostLoadAllEv+0x504>
  4bdbfc:	ee170a10 	fmrs	r0, s14
  4bdc00:	ebfacb08 	bl	370828 <_ZN3glf11GlobalsBaseD1Ev-0xd20>
  4bdc04:	e7943007 	ldr	r3, [r4, r7]
  4bdc08:	ee070a90 	fmsr	s15, r0
  4bdc0c:	eefd7ae7 	ftosizs	s15, s15
  4bdc10:	ed937a24 	flds	s14, [r3, #144]
  4bdc14:	eeb87ac7 	fsitos	s14, s14
  4bdc18:	edc37a22 	fsts	s15, [r3, #136]
  4bdc1c:	eef17ac7 	fsqrts	s15, s14
  4bdc20:	eef47a67 	fcmps	s15, s15
  4bdc24:	eef1fa10 	fmstat
  4bdc28:	0a000003 	beq	4bdc3c <_ZN8SpawnMgr11PostLoadAllEv+0x534>
  4bdc2c:	ee170a10 	fmrs	r0, s14
  4bdc30:	ebfacafc 	bl	370828 <_ZN3glf11GlobalsBaseD1Ev-0xd20>
  4bdc34:	e7943007 	ldr	r3, [r4, r7]
  4bdc38:	ee070a90 	fmsr	s15, r0
  4bdc3c:	eefd7ae7 	ftosizs	s15, s15
  4bdc40:	ed937a2a 	flds	s14, [r3, #168]
  4bdc44:	edd36a2c 	flds	s13, [r3, #176]
  4bdc48:	eeb87ac7 	fsitos	s14, s14
  4bdc4c:	edc37a24 	fsts	s15, [r3, #144]
  4bdc50:	eef17ac7 	fsqrts	s15, s14
  4bdc54:	ed837a2e 	fsts	s14, [r3, #184]
  4bdc58:	eef86ae6 	fsitos	s13, s13
  4bdc5c:	eef47a67 	fcmps	s15, s15
  4bdc60:	edc36a2f 	fsts	s13, [r3, #188]
  4bdc64:	eef1fa10 	fmstat
  4bdc68:	0a000003 	beq	4bdc7c <_ZN8SpawnMgr11PostLoadAllEv+0x574>
  4bdc6c:	ee170a10 	fmrs	r0, s14
  4bdc70:	ebfacaec 	bl	370828 <_ZN3glf11GlobalsBaseD1Ev-0xd20>
  4bdc74:	e7943007 	ldr	r3, [r4, r7]
  4bdc78:	ee070a90 	fmsr	s15, r0
  4bdc7c:	eefd7ae7 	ftosizs	s15, s15
  4bdc80:	ed937a2c 	flds	s14, [r3, #176]
  4bdc84:	eeb87ac7 	fsitos	s14, s14
  4bdc88:	edc37a2a 	fsts	s15, [r3, #168]
  4bdc8c:	eef17ac7 	fsqrts	s15, s14
  4bdc90:	eef47a67 	fcmps	s15, s15
  4bdc94:	eef1fa10 	fmstat
  4bdc98:	0a000003 	beq	4bdcac <_ZN8SpawnMgr11PostLoadAllEv+0x5a4>
  4bdc9c:	ee170a10 	fmrs	r0, s14
  4bdca0:	ebfacae0 	bl	370828 <_ZN3glf11GlobalsBaseD1Ev-0xd20>
  4bdca4:	e7943007 	ldr	r3, [r4, r7]
  4bdca8:	ee070a90 	fmsr	s15, r0
  4bdcac:	eefd7ae7 	ftosizs	s15, s15
  4bdcb0:	e30e60a4 	movw	r6, #57508	; 0xe0a4
  4bdcb4:	edc37a2c 	fsts	s15, [r3, #176]
  4bdcb8:	e30e30a0 	movw	r3, #57504	; 0xe0a0
  4bdcbc:	e7954003 	ldr	r4, [r5, r3]
  4bdcc0:	ea000001 	b	4bdccc <_ZN8SpawnMgr11PostLoadAllEv+0x5c4>
  4bdcc4:	e4940004 	ldr	r0, [r4], #4
  4bdcc8:	eb001406 	bl	4c2ce8 <_ZN9SpawnZone8PostLoadEv>
  4bdccc:	e7953006 	ldr	r3, [r5, r6]
  4bdcd0:	e1530004 	cmp	r3, r4
  4bdcd4:	1afffffa 	bne	4bdcc4 <_ZN8SpawnMgr11PostLoadAllEv+0x5bc>
  4bdcd8:	e30e30b0 	movw	r3, #57520	; 0xe0b0
  4bdcdc:	e30e20ac 	movw	r2, #57516	; 0xe0ac
  4bdce0:	e2858a0e 	add	r8, r5, #57344	; 0xe000
  4bdce4:	e1a0a003 	mov	sl, r3
  4bdce8:	e7954002 	ldr	r4, [r5, r2]
  4bdcec:	e28870dc 	add	r7, r8, #220	; 0xdc
  4bdcf0:	e7952003 	ldr	r2, [r5, r3]
  4bdcf4:	e30061b5 	movw	r6, #437	; 0x1b5
  4bdcf8:	e1520004 	cmp	r2, r4
  4bdcfc:	e1a01004 	mov	r1, r4
  4bdd00:	0a000009 	beq	4bdd2c <_ZN8SpawnMgr11PostLoadAllEv+0x624>
  4bdd04:	e4943004 	ldr	r3, [r4], #4
  4bdd08:	e5933050 	ldr	r3, [r3, #80]
  4bdd0c:	e1530006 	cmp	r3, r6
  4bdd10:	1afffff8 	bne	4bdcf8 <_ZN8SpawnMgr11PostLoadAllEv+0x5f0>
  4bdd14:	e1a00007 	mov	r0, r7
  4bdd18:	eb0158fd 	bl	514114 <_ZNSt6vectorIP10SpawnPoint13GameAllocatorIS1_EE9push_backERKS1_>
  4bdd1c:	e795200a 	ldr	r2, [r5, sl]
  4bdd20:	e1a01004 	mov	r1, r4
  4bdd24:	e1520004 	cmp	r2, r4
  4bdd28:	1afffff5 	bne	4bdd04 <_ZN8SpawnMgr11PostLoadAllEv+0x5fc>
  4bdd2c:	e30e30ac 	movw	r3, #57516	; 0xe0ac
  4bdd30:	e288a0e8 	add	sl, r8, #232	; 0xe8
  4bdd34:	e30071a9 	movw	r7, #425	; 0x1a9
  4bdd38:	e30e60b0 	movw	r6, #57520	; 0xe0b0
  4bdd3c:	e7954003 	ldr	r4, [r5, r3]
  4bdd40:	e1510004 	cmp	r1, r4
  4bdd44:	e1a03004 	mov	r3, r4
  4bdd48:	0a000007 	beq	4bdd6c <_ZN8SpawnMgr11PostLoadAllEv+0x664>
  4bdd4c:	e4942004 	ldr	r2, [r4], #4
  4bdd50:	e5922050 	ldr	r2, [r2, #80]
  4bdd54:	e1520007 	cmp	r2, r7
  4bdd58:	0a000014 	beq	4bddb0 <_ZN8SpawnMgr11PostLoadAllEv+0x6a8>
  4bdd5c:	e7951006 	ldr	r1, [r5, r6]
  4bdd60:	e1510004 	cmp	r1, r4
  4bdd64:	e1a03004 	mov	r3, r4
  4bdd68:	1afffff7 	bne	4bdd4c <_ZN8SpawnMgr11PostLoadAllEv+0x644>
  4bdd6c:	e30e20ac 	movw	r2, #57516	; 0xe0ac
  4bdd70:	e28880f4 	add	r8, r8, #244	; 0xf4
  4bdd74:	e30071a7 	movw	r7, #423	; 0x1a7
  4bdd78:	e30e60b0 	movw	r6, #57520	; 0xe0b0
  4bdd7c:	e7954002 	ldr	r4, [r5, r2]
  4bdd80:	e1530004 	cmp	r3, r4
  4bdd84:	e1a01004 	mov	r1, r4
  4bdd88:	0a000007 	beq	4bddac <_ZN8SpawnMgr11PostLoadAllEv+0x6a4>
  4bdd8c:	e4943004 	ldr	r3, [r4], #4
  4bdd90:	e5933050 	ldr	r3, [r3, #80]
  4bdd94:	e1530007 	cmp	r3, r7
  4bdd98:	0a000009 	beq	4bddc4 <_ZN8SpawnMgr11PostLoadAllEv+0x6bc>
  4bdd9c:	e7953006 	ldr	r3, [r5, r6]
  4bdda0:	e1530004 	cmp	r3, r4
  4bdda4:	e1a01004 	mov	r1, r4
  4bdda8:	1afffff7 	bne	4bdd8c <_ZN8SpawnMgr11PostLoadAllEv+0x684>
  4bddac:	e8bd87f0 	pop	{r4, r5, r6, r7, r8, r9, sl, pc}
  4bddb0:	e1a01003 	mov	r1, r3
  4bddb4:	e1a0000a 	mov	r0, sl
  4bddb8:	eb0158d5 	bl	514114 <_ZNSt6vectorIP10SpawnPoint13GameAllocatorIS1_EE9push_backERKS1_>
  4bddbc:	e7951006 	ldr	r1, [r5, r6]
  4bddc0:	eaffffe6 	b	4bdd60 <_ZN8SpawnMgr11PostLoadAllEv+0x658>
  4bddc4:	e1a00008 	mov	r0, r8
  4bddc8:	eb0158d1 	bl	514114 <_ZNSt6vectorIP10SpawnPoint13GameAllocatorIS1_EE9push_backERKS1_>
  4bddcc:	e7953006 	ldr	r3, [r5, r6]
  4bddd0:	eafffff2 	b	4bdda0 <_ZN8SpawnMgr11PostLoadAllEv+0x698>
  4bddd4:	009c7d8c 	.word	0x009c7d8c
  4bddd8:	000049e8 	.word	0x000049e8
  4bdddc:	000046a8 	.word	0x000046a8
