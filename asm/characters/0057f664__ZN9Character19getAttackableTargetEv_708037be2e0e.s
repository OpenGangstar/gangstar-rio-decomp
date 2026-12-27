/* _ZN9Character19getAttackableTargetEv
 * Character::getAttackableTarget()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 110
 * Address: 0x0057f664  Size: 0x91c
 * Instruction mode: ARM
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Character; source candidate from embedded path
 * Source file candidate: Character.cpp
 * Section: .text
 * Alias symbol indices: 110
 * Status: analysis listing
 */

0057f664 <_ZN9Character19getAttackableTargetEv>:
  57f664:	e92d4ff0 	push	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
  57f668:	ed2d8b10 	vstmdb	sp!, {d8-d15}
  57f66c:	e24ddf41 	sub	sp, sp, #260	; 0x104
  57f670:	e1a04000 	mov	r4, r0
  57f674:	ebffada2 	bl	56ad04 <_ZNK9Character15isCurrentPlayerEv>
  57f678:	e59f7840 	ldr	r7, [pc, #2112]	; 57fec0 <_ZN9Character19getAttackableTargetEv+0x85c>
  57f67c:	e08f7007 	add	r7, pc, r7
  57f680:	e3500000 	cmp	r0, #0	; 0x0
  57f684:	0a00020f 	beq	57fec8 <_ZN9Character19getAttackableTargetEv+0x864>
  57f688:	ebfe07c5 	bl	5015a4 <_ZN13CameraManager11getInstanceEv>
  57f68c:	ebfe1249 	bl	503fb8 <_ZNK13CameraManager9getCameraEv>
  57f690:	e5903000 	ldr	r3, [r0]
  57f694:	e1a0e00f 	mov	lr, pc
  57f698:	e593f104 	ldr	pc, [r3, #260]
  57f69c:	e1a05000 	mov	r5, r0
  57f6a0:	ebfe07bf 	bl	5015a4 <_ZN13CameraManager11getInstanceEv>
  57f6a4:	ebfe1243 	bl	503fb8 <_ZNK13CameraManager9getCameraEv>
  57f6a8:	e5903000 	ldr	r3, [r0]
  57f6ac:	e1a0e00f 	mov	lr, pc
  57f6b0:	e593f0a4 	ldr	pc, [r3, #164]
  57f6b4:	edd5ca01 	flds	s25, [r5, #4]
  57f6b8:	ed95da00 	flds	s26, [r5]
  57f6bc:	ed95ca02 	flds	s24, [r5, #8]
  57f6c0:	edd07a01 	flds	s15, [r0, #4]
  57f6c4:	ee7ccae7 	fsubs	s25, s25, s15
  57f6c8:	edd06a00 	flds	s13, [r0]
  57f6cc:	ed907a02 	flds	s14, [r0, #8]
  57f6d0:	ee6c7aac 	fmuls	s15, s25, s25
  57f6d4:	ee3dda66 	fsubs	s26, s26, s13
  57f6d8:	ee4d7a0d 	fmacs	s15, s26, s26
  57f6dc:	ee3cca47 	fsubs	s24, s24, s14
  57f6e0:	ee4c7a0c 	fmacs	s15, s24, s24
  57f6e4:	eef57a40 	fcmpzs	s15
  57f6e8:	eef1fa10 	fmstat
  57f6ec:	1a000216 	bne	57ff4c <_ZN9Character19getAttackableTargetEv+0x8e8>
  57f6f0:	ebfe07ab 	bl	5015a4 <_ZN13CameraManager11getInstanceEv>
  57f6f4:	ebfe122f 	bl	503fb8 <_ZNK13CameraManager9getCameraEv>
  57f6f8:	e5903000 	ldr	r3, [r0]
  57f6fc:	e1a0e00f 	mov	lr, pc
  57f700:	e593f0a4 	ldr	pc, [r3, #164]
  57f704:	edd0da02 	flds	s27, [r0, #8]
  57f708:	edd0ea00 	flds	s29, [r0]
  57f70c:	ed90ea01 	flds	s28, [r0, #4]
  57f710:	e28d00dc 	add	r0, sp, #220	; 0xdc
  57f714:	e1a01004 	mov	r1, r4
  57f718:	e5943000 	ldr	r3, [r4]
  57f71c:	e1a0e00f 	mov	lr, pc
  57f720:	e593f06c 	ldr	pc, [r3, #108]
  57f724:	e3a03000 	mov	r3, #0	; 0x0
  57f728:	e594000c 	ldr	r0, [r4, #12]
  57f72c:	e1a01003 	mov	r1, r3
  57f730:	ed9d7a37 	flds	s14, [sp, #220]
  57f734:	eddd7a38 	flds	s15, [sp, #224]
  57f738:	ed8d7a08 	fsts	s14, [sp, #32]
  57f73c:	e58d30d0 	str	r3, [sp, #208]
  57f740:	ed9d7a39 	flds	s14, [sp, #228]
  57f744:	e58d30d4 	str	r3, [sp, #212]
  57f748:	e58d30d8 	str	r3, [sp, #216]
  57f74c:	edcd7a07 	fsts	s15, [sp, #28]
  57f750:	ed8d7a06 	fsts	s14, [sp, #24]
  57f754:	eb017961 	bl	5ddce0 <_ZNK17GameObjectManager8GetFirstEi>
  57f758:	e5946960 	ldr	r6, [r4, #2400]
  57f75c:	e3560000 	cmp	r6, #0	; 0x0
  57f760:	e1a05000 	mov	r5, r0
  57f764:	0a000156 	beq	57fcc4 <_ZN9Character19getAttackableTargetEv+0x660>
  57f768:	e596104c 	ldr	r1, [r6, #76]
  57f76c:	e3a0800a 	mov	r8, #10	; 0xa
  57f770:	e3a09000 	mov	r9, #0	; 0x0
  57f774:	e1c1a1d8 	ldrd	sl, [r1, #24]
  57f778:	e00a2008 	and	r2, sl, r8
  57f77c:	e00b3009 	and	r3, fp, r9
  57f780:	e1920003 	orrs	r0, r2, r3
  57f784:	0a00014b 	beq	57fcb8 <_ZN9Character19getAttackableTargetEv+0x654>
  57f788:	e28d00c4 	add	r0, sp, #196	; 0xc4
  57f78c:	e1a01006 	mov	r1, r6
  57f790:	e5963000 	ldr	r3, [r6]
  57f794:	e1a0e00f 	mov	lr, pc
  57f798:	e593f06c 	ldr	pc, [r3, #108]
  57f79c:	eddd7a32 	flds	s15, [sp, #200]
  57f7a0:	ee7e7a67 	fsubs	s15, s28, s15
  57f7a4:	e28d00b8 	add	r0, sp, #184	; 0xb8
  57f7a8:	e1a01006 	mov	r1, r6
  57f7ac:	e5963000 	ldr	r3, [r6]
  57f7b0:	ee27baa7 	fmuls	s22, s15, s15
  57f7b4:	eddd7a31 	flds	s15, [sp, #196]
  57f7b8:	ee7e7ae7 	fsubs	s15, s29, s15
  57f7bc:	ee07baa7 	fmacs	s22, s15, s15
  57f7c0:	eddd7a33 	flds	s15, [sp, #204]
  57f7c4:	ee7d7ae7 	fsubs	s15, s27, s15
  57f7c8:	ee07baa7 	fmacs	s22, s15, s15
  57f7cc:	e1a0e00f 	mov	lr, pc
  57f7d0:	e593f06c 	ldr	pc, [r3, #108]
  57f7d4:	ed9d7a07 	flds	s14, [sp, #28]
  57f7d8:	eddd7a2f 	flds	s15, [sp, #188]
  57f7dc:	e28d00ac 	add	r0, sp, #172	; 0xac
  57f7e0:	e1a01006 	mov	r1, r6
  57f7e4:	e5963000 	ldr	r3, [r6]
  57f7e8:	ee777a67 	fsubs	s15, s14, s15
  57f7ec:	ed9d7a08 	flds	s14, [sp, #32]
  57f7f0:	ee27aaa7 	fmuls	s20, s15, s15
  57f7f4:	eddd7a2e 	flds	s15, [sp, #184]
  57f7f8:	ee777a67 	fsubs	s15, s14, s15
  57f7fc:	ed9d7a06 	flds	s14, [sp, #24]
  57f800:	ee07aaa7 	fmacs	s20, s15, s15
  57f804:	eddd7a30 	flds	s15, [sp, #192]
  57f808:	ee777a67 	fsubs	s15, s14, s15
  57f80c:	ee07aaa7 	fmacs	s20, s15, s15
  57f810:	e1a0e00f 	mov	lr, pc
  57f814:	e593f06c 	ldr	pc, [r3, #108]
  57f818:	eddd7a2b 	flds	s15, [sp, #172]
  57f81c:	ed9d7a2c 	flds	s14, [sp, #176]
  57f820:	e28d00a0 	add	r0, sp, #160	; 0xa0
  57f824:	ee777aee 	fsubs	s15, s15, s29
  57f828:	ee377a4e 	fsubs	s14, s14, s28
  57f82c:	edcd7a28 	fsts	s15, [sp, #160]
  57f830:	eddd7a2d 	flds	s15, [sp, #180]
  57f834:	ee777aed 	fsubs	s15, s15, s27
  57f838:	ed8d7a29 	fsts	s14, [sp, #164]
  57f83c:	edcd7a2a 	fsts	s15, [sp, #168]
  57f840:	ebf9d3e4 	bl	3f47d8 <_ZN6glitch4core8vector3dIfE9normalizeEv>
  57f844:	edd07a01 	flds	s15, [r0, #4]
  57f848:	ee6c7aa7 	fmuls	s15, s25, s15
  57f84c:	edd06a00 	flds	s13, [r0]
  57f850:	ed907a02 	flds	s14, [r0, #8]
  57f854:	ee4d7a26 	fmacs	s15, s26, s13
  57f858:	ee4c7a07 	fmacs	s15, s24, s14
  57f85c:	eeb77a00 	fconsts	s14, #112
  57f860:	eef47ac7 	fcmpes	s15, s14
  57f864:	eef1fa10 	fmstat
  57f868:	cef07a47 	fcpysgt	s15, s14
  57f86c:	ca000003 	bgt	57f880 <_ZN9Character19getAttackableTargetEv+0x21c>
  57f870:	eebf7a00 	fconsts	s14, #240
  57f874:	eef47a47 	fcmps	s15, s14
  57f878:	eef1fa10 	fmstat
  57f87c:	4ef07a47 	fcpysmi	s15, s14
  57f880:	eef7aa00 	fconsts	s21, #112
  57f884:	e28d00d0 	add	r0, sp, #208	; 0xd0
  57f888:	e28d1048 	add	r1, sp, #72	; 0x48
  57f88c:	e58d6048 	str	r6, [sp, #72]
  57f890:	ed8daa13 	fsts	s20, [sp, #76]
  57f894:	ed8dba14 	fsts	s22, [sp, #80]
  57f898:	ee7aaae7 	fsubs	s21, s21, s15
  57f89c:	edcdaa15 	fsts	s21, [sp, #84]
  57f8a0:	eb0058fc 	bl	595c98 <_ZNSt6vectorI8MyTarget13GameAllocatorIS0_EE9push_backERKS0_>
  57f8a4:	e1a00004 	mov	r0, r4
  57f8a8:	ebffad0f 	bl	56acec <_ZNK9Character8isPlayerEv>
  57f8ac:	e3500000 	cmp	r0, #0	; 0x0
  57f8b0:	0a00010a 	beq	57fce0 <_ZN9Character19getAttackableTargetEv+0x67c>
  57f8b4:	e3550000 	cmp	r5, #0	; 0x0
  57f8b8:	0a000098 	beq	57fb20 <_ZN9Character19getAttackableTargetEv+0x4bc>
  57f8bc:	e28d0070 	add	r0, sp, #112	; 0x70
  57f8c0:	e28d1028 	add	r1, sp, #40	; 0x28
  57f8c4:	eeb7fa00 	fconsts	s30, #112
  57f8c8:	e3a08002 	mov	r8, #2	; 0x2
  57f8cc:	e3a09000 	mov	r9, #0	; 0x0
  57f8d0:	e58d0024 	str	r0, [sp, #36]
  57f8d4:	e28da064 	add	sl, sp, #100	; 0x64
  57f8d8:	e28d7058 	add	r7, sp, #88	; 0x58
  57f8dc:	e28db0d0 	add	fp, sp, #208	; 0xd0
  57f8e0:	e58d1010 	str	r1, [sp, #16]
  57f8e4:	eefffa00 	fconsts	s31, #240
  57f8e8:	ea000008 	b	57f910 <_ZN9Character19getAttackableTargetEv+0x2ac>
  57f8ec:	e5953000 	ldr	r3, [r5]
  57f8f0:	e1a00005 	mov	r0, r5
  57f8f4:	e1a0e00f 	mov	lr, pc
  57f8f8:	e593f190 	ldr	pc, [r3, #400]
  57f8fc:	e3500000 	cmp	r0, #0	; 0x0
  57f900:	1a000027 	bne	57f9a4 <_ZN9Character19getAttackableTargetEv+0x340>
  57f904:	e5955014 	ldr	r5, [r5, #20]
  57f908:	e3550000 	cmp	r5, #0	; 0x0
  57f90c:	0a000083 	beq	57fb20 <_ZN9Character19getAttackableTargetEv+0x4bc>
  57f910:	e1550006 	cmp	r5, r6
  57f914:	11540005 	cmpne	r4, r5
  57f918:	0afffff9 	beq	57f904 <_ZN9Character19getAttackableTargetEv+0x2a0>
  57f91c:	e595304c 	ldr	r3, [r5, #76]
  57f920:	e1c301d8 	ldrd	r0, [r3, #24]
  57f924:	e0002008 	and	r2, r0, r8
  57f928:	e0013009 	and	r3, r1, r9
  57f92c:	e1920003 	orrs	r0, r2, r3
  57f930:	1affffed 	bne	57f8ec <_ZN9Character19getAttackableTargetEv+0x288>
  57f934:	e1a00004 	mov	r0, r4
  57f938:	ebffacf1 	bl	56ad04 <_ZNK9Character15isCurrentPlayerEv>
  57f93c:	e3500000 	cmp	r0, #0	; 0x0
  57f940:	0a00012c 	beq	57fdf8 <_ZN9Character19getAttackableTargetEv+0x794>
  57f944:	e595304c 	ldr	r3, [r5, #76]
  57f948:	e1c301d8 	ldrd	r0, [r3, #24]
  57f94c:	e1a02000 	mov	r2, r0
  57f950:	e1a03001 	mov	r3, r1
  57f954:	e3a00008 	mov	r0, #8	; 0x8
  57f958:	e3a01000 	mov	r1, #0	; 0x0
  57f95c:	e0022000 	and	r2, r2, r0
  57f960:	e0033001 	and	r3, r3, r1
  57f964:	e1921003 	orrs	r1, r2, r3
  57f968:	0a000122 	beq	57fdf8 <_ZN9Character19getAttackableTargetEv+0x794>
  57f96c:	e5953000 	ldr	r3, [r5]
  57f970:	e1a00005 	mov	r0, r5
  57f974:	e1a0e00f 	mov	lr, pc
  57f978:	e593f14c 	ldr	pc, [r3, #332]
  57f97c:	e3500000 	cmp	r0, #0	; 0x0
  57f980:	0affffdf 	beq	57f904 <_ZN9Character19getAttackableTargetEv+0x2a0>
  57f984:	e5953000 	ldr	r3, [r5]
  57f988:	e1a00005 	mov	r0, r5
  57f98c:	e1a0e00f 	mov	lr, pc
  57f990:	e593f118 	ldr	pc, [r3, #280]
  57f994:	ee070a10 	fmsr	s14, r0
  57f998:	eeb57a40 	fcmpzs	s14
  57f99c:	eef1fa10 	fmstat
  57f9a0:	1affffd7 	bne	57f904 <_ZN9Character19getAttackableTargetEv+0x2a0>
  57f9a4:	e5943000 	ldr	r3, [r4]
  57f9a8:	e1a00004 	mov	r0, r4
  57f9ac:	e1a01005 	mov	r1, r5
  57f9b0:	e1a0e00f 	mov	lr, pc
  57f9b4:	e593f194 	ldr	pc, [r3, #404]
  57f9b8:	e3500000 	cmp	r0, #0	; 0x0
  57f9bc:	0affffd0 	beq	57f904 <_ZN9Character19getAttackableTargetEv+0x2a0>
  57f9c0:	e5953000 	ldr	r3, [r5]
  57f9c4:	e1a01005 	mov	r1, r5
  57f9c8:	e59d0024 	ldr	r0, [sp, #36]
  57f9cc:	e1a0e00f 	mov	lr, pc
  57f9d0:	e593f06c 	ldr	pc, [r3, #108]
  57f9d4:	ed9d7a07 	flds	s14, [sp, #28]
  57f9d8:	eddd7a1d 	flds	s15, [sp, #116]
  57f9dc:	ee777a67 	fsubs	s15, s14, s15
  57f9e0:	ed9d7a08 	flds	s14, [sp, #32]
  57f9e4:	ee67baa7 	fmuls	s23, s15, s15
  57f9e8:	eddd7a1c 	flds	s15, [sp, #112]
  57f9ec:	ee777a67 	fsubs	s15, s14, s15
  57f9f0:	ed9d7a06 	flds	s14, [sp, #24]
  57f9f4:	ee47baa7 	fmacs	s23, s15, s15
  57f9f8:	eddd7a1e 	flds	s15, [sp, #120]
  57f9fc:	ee777a67 	fsubs	s15, s14, s15
  57fa00:	eeb5aa40 	fcmpzs	s20
  57fa04:	ee47baa7 	fmacs	s23, s15, s15
  57fa08:	eef1fa10 	fmstat
  57fa0c:	0a000140 	beq	57ff14 <_ZN9Character19getAttackableTargetEv+0x8b0>
  57fa10:	eeb4aaeb 	fcmpes	s20, s23
  57fa14:	eef1fa10 	fmstat
  57fa18:	ca00013d 	bgt	57ff14 <_ZN9Character19getAttackableTargetEv+0x8b0>
  57fa1c:	e5953000 	ldr	r3, [r5]
  57fa20:	e1a0000a 	mov	r0, sl
  57fa24:	e1a01005 	mov	r1, r5
  57fa28:	e1a0e00f 	mov	lr, pc
  57fa2c:	e593f06c 	ldr	pc, [r3, #108]
  57fa30:	eddd7a1a 	flds	s15, [sp, #104]
  57fa34:	ee7e7a67 	fsubs	s15, s28, s15
  57fa38:	ee278aa7 	fmuls	s16, s15, s15
  57fa3c:	eddd7a19 	flds	s15, [sp, #100]
  57fa40:	ee7e7ae7 	fsubs	s15, s29, s15
  57fa44:	ee078aa7 	fmacs	s16, s15, s15
  57fa48:	eddd7a1b 	flds	s15, [sp, #108]
  57fa4c:	ee7d7ae7 	fsubs	s15, s27, s15
  57fa50:	eeb5ba40 	fcmpzs	s22
  57fa54:	ee078aa7 	fmacs	s16, s15, s15
  57fa58:	eef1fa10 	fmstat
  57fa5c:	0a00012a 	beq	57ff0c <_ZN9Character19getAttackableTargetEv+0x8a8>
  57fa60:	eeb4bac8 	fcmpes	s22, s16
  57fa64:	eef1fa10 	fmstat
  57fa68:	ca000127 	bgt	57ff0c <_ZN9Character19getAttackableTargetEv+0x8a8>
  57fa6c:	e5953000 	ldr	r3, [r5]
  57fa70:	e1a00007 	mov	r0, r7
  57fa74:	e1a01005 	mov	r1, r5
  57fa78:	e1a0e00f 	mov	lr, pc
  57fa7c:	e593f06c 	ldr	pc, [r3, #108]
  57fa80:	eddd8a17 	flds	s17, [sp, #92]
  57fa84:	ee788ace 	fsubs	s17, s17, s28
  57fa88:	ed9d9a16 	flds	s18, [sp, #88]
  57fa8c:	eddd9a18 	flds	s19, [sp, #96]
  57fa90:	ee687aa8 	fmuls	s15, s17, s17
  57fa94:	ee399a6e 	fsubs	s18, s18, s29
  57fa98:	ee497a09 	fmacs	s15, s18, s18
  57fa9c:	ee799aed 	fsubs	s19, s19, s27
  57faa0:	ee497aa9 	fmacs	s15, s19, s19
  57faa4:	eef57a40 	fcmpzs	s15
  57faa8:	eef1fa10 	fmstat
  57faac:	1a00011a 	bne	57ff1c <_ZN9Character19getAttackableTargetEv+0x8b8>
  57fab0:	ee6c7aa8 	fmuls	s15, s25, s17
  57fab4:	ee497a0d 	fmacs	s15, s18, s26
  57fab8:	ee4c7a29 	fmacs	s15, s24, s19
  57fabc:	eef47acf 	fcmpes	s15, s30
  57fac0:	eef1fa10 	fmstat
  57fac4:	cef77a00 	fconstsgt	s15, #112
  57fac8:	ca000002 	bgt	57fad8 <_ZN9Character19getAttackableTargetEv+0x474>
  57facc:	eef47a6f 	fcmps	s15, s31
  57fad0:	eef1fa10 	fmstat
  57fad4:	4ef07a6f 	fcpysmi	s15, s31
  57fad8:	eef5aa40 	fcmpzs	s21
  57fadc:	ee7f7a67 	fsubs	s15, s30, s15
  57fae0:	eef1fa10 	fmstat
  57fae4:	0a000002 	beq	57faf4 <_ZN9Character19getAttackableTargetEv+0x490>
  57fae8:	eef47aea 	fcmpes	s15, s21
  57faec:	eef1fa10 	fmstat
  57faf0:	5a000000 	bpl	57faf8 <_ZN9Character19getAttackableTargetEv+0x494>
  57faf4:	eef0aa67 	fcpys	s21, s15
  57faf8:	e1a0000b 	mov	r0, fp
  57fafc:	e59d1010 	ldr	r1, [sp, #16]
  57fb00:	e58d5028 	str	r5, [sp, #40]
  57fb04:	edcdba0b 	fsts	s23, [sp, #44]
  57fb08:	ed8d8a0c 	fsts	s16, [sp, #48]
  57fb0c:	edcd7a0d 	fsts	s15, [sp, #52]
  57fb10:	eb005860 	bl	595c98 <_ZNSt6vectorI8MyTarget13GameAllocatorIS0_EE9push_backERKS0_>
  57fb14:	e5955014 	ldr	r5, [r5, #20]
  57fb18:	e3550000 	cmp	r5, #0	; 0x0
  57fb1c:	1affff7b 	bne	57f910 <_ZN9Character19getAttackableTargetEv+0x2ac>
  57fb20:	e59d00d0 	ldr	r0, [sp, #208]
  57fb24:	e59d70d4 	ldr	r7, [sp, #212]
  57fb28:	e0607007 	rsb	r7, r0, r7
  57fb2c:	e1b07247 	asrs	r7, r7, #4
  57fb30:	0a000058 	beq	57fc98 <_ZN9Character19getAttackableTargetEv+0x634>
  57fb34:	e3a06000 	mov	r6, #0	; 0x0
  57fb38:	e3a08002 	mov	r8, #2	; 0x2
  57fb3c:	e3a09000 	mov	r9, #0	; 0x0
  57fb40:	e1a07006 	mov	r7, r6
  57fb44:	e1a05006 	mov	r5, r6
  57fb48:	eddf9adb 	flds	s19, [pc, #876]
  57fb4c:	e1a06206 	lsl	r6, r6, #4
  57fb50:	e5943000 	ldr	r3, [r4]
  57fb54:	e0800006 	add	r0, r0, r6
  57fb58:	edd07a01 	flds	s15, [r0, #4]
  57fb5c:	eef57ac0 	fcmpezs	s15
  57fb60:	e284ae75 	add	sl, r4, #1872	; 0x750
  57fb64:	e5901000 	ldr	r1, [r0]
  57fb68:	eef1fa10 	fmstat
  57fb6c:	ceca8a27 	fdivsgt	s17, s20, s15
  57fb70:	edd07a02 	flds	s15, [r0, #8]
  57fb74:	dddf8ad0 	fldsle	s17, [pc, #832]
  57fb78:	eef57ac0 	fcmpezs	s15
  57fb7c:	eef1fa10 	fmstat
  57fb80:	ce8b8a27 	fdivsgt	s16, s22, s15
  57fb84:	edd07a03 	flds	s15, [r0, #12]
  57fb88:	dd9f8acb 	fldsle	s16, [pc, #812]
  57fb8c:	e1a00004 	mov	r0, r4
  57fb90:	eef57a40 	fcmpzs	s15
  57fb94:	eef1fa10 	fmstat
  57fb98:	1e8a9aa7 	fdivsne	s18, s21, s15
  57fb9c:	0d9f9ac6 	fldseq	s18, [pc, #792]
  57fba0:	e1a0e00f 	mov	lr, pc
  57fba4:	e593f198 	ldr	pc, [r3, #408]
  57fba8:	e2841d1d 	add	r1, r4, #1856	; 0x740
  57fbac:	e2842d1d 	add	r2, r4, #1856	; 0x740
  57fbb0:	e2811008 	add	r1, r1, #8	; 0x8
  57fbb4:	edd17a00 	flds	s15, [r1]
  57fbb8:	e2822004 	add	r2, r2, #4	; 0x4
  57fbbc:	edd26a00 	flds	s13, [r2]
  57fbc0:	e2843d1d 	add	r3, r4, #1856	; 0x740
  57fbc4:	e283300c 	add	r3, r3, #12	; 0xc
  57fbc8:	ed937a00 	flds	s14, [r3]
  57fbcc:	ee288a27 	fmuls	s16, s16, s15
  57fbd0:	edda7a00 	flds	s15, [sl]
  57fbd4:	ee088aa6 	fmacs	s16, s17, s13
  57fbd8:	ee098a07 	fmacs	s16, s18, s14
  57fbdc:	ee070a10 	fmsr	s14, r0
  57fbe0:	e1a00004 	mov	r0, r4
  57fbe4:	ee078a27 	fmacs	s16, s14, s15
  57fbe8:	ebffac45 	bl	56ad04 <_ZNK9Character15isCurrentPlayerEv>
  57fbec:	e3500000 	cmp	r0, #0	; 0x0
  57fbf0:	0a00001a 	beq	57fc60 <_ZN9Character19getAttackableTargetEv+0x5fc>
  57fbf4:	e59d00d0 	ldr	r0, [sp, #208]
  57fbf8:	e7903006 	ldr	r3, [r0, r6]
  57fbfc:	e593304c 	ldr	r3, [r3, #76]
  57fc00:	e1c3a1d8 	ldrd	sl, [r3, #24]
  57fc04:	e00a2008 	and	r2, sl, r8
  57fc08:	e00b3009 	and	r3, fp, r9
  57fc0c:	e192b003 	orrs	fp, r2, r3
  57fc10:	0a000013 	beq	57fc64 <_ZN9Character19getAttackableTargetEv+0x600>
  57fc14:	e5943884 	ldr	r3, [r4, #2180]
  57fc18:	e3530000 	cmp	r3, #0	; 0x0
  57fc1c:	0a000008 	beq	57fc44 <_ZN9Character19getAttackableTargetEv+0x5e0>
  57fc20:	e30038b8 	movw	r3, #2232	; 0x8b8
  57fc24:	e3a0ac01 	mov	sl, #256	; 0x100
  57fc28:	e3a0b000 	mov	fp, #0	; 0x0
  57fc2c:	e18320d4 	ldrd	r2, [r3, r4]
  57fc30:	e1cd20f0 	strd	r2, [sp]
  57fc34:	e002200a 	and	r2, r2, sl
  57fc38:	e3520c01 	cmp	r2, #256	; 0x100
  57fc3c:	e003300b 	and	r3, r3, fp
  57fc40:	0a00008d 	beq	57fe7c <_ZN9Character19getAttackableTargetEv+0x818>
  57fc44:	e5943000 	ldr	r3, [r4]
  57fc48:	e1a00004 	mov	r0, r4
  57fc4c:	e1a0e00f 	mov	lr, pc
  57fc50:	e593f164 	ldr	pc, [r3, #356]
  57fc54:	ebfb28a1 	bl	449ee0 <_ZNK6Weapon7isMeleeEv>
  57fc58:	e3500000 	cmp	r0, #0	; 0x0
  57fc5c:	1a00008f 	bne	57fea0 <_ZN9Character19getAttackableTargetEv+0x83c>
  57fc60:	e59d00d0 	ldr	r0, [sp, #208]
  57fc64:	e3570000 	cmp	r7, #0	; 0x0
  57fc68:	0a000002 	beq	57fc78 <_ZN9Character19getAttackableTargetEv+0x614>
  57fc6c:	eeb48ae9 	fcmpes	s16, s19
  57fc70:	eef1fa10 	fmstat
  57fc74:	da000001 	ble	57fc80 <_ZN9Character19getAttackableTargetEv+0x61c>
  57fc78:	eef09a48 	fcpys	s19, s16
  57fc7c:	e7907006 	ldr	r7, [r0, r6]
  57fc80:	e59d30d4 	ldr	r3, [sp, #212]
  57fc84:	e2855001 	add	r5, r5, #1	; 0x1
  57fc88:	e1a06005 	mov	r6, r5
  57fc8c:	e0603003 	rsb	r3, r0, r3
  57fc90:	e1550243 	cmp	r5, r3, asr #4
  57fc94:	3affffac 	bcc	57fb4c <_ZN9Character19getAttackableTargetEv+0x4e8>
  57fc98:	e3500000 	cmp	r0, #0	; 0x0
  57fc9c:	0a000001 	beq	57fca8 <_ZN9Character19getAttackableTargetEv+0x644>
  57fca0:	e3a01000 	mov	r1, #0	; 0x0
  57fca4:	ebf831b5 	bl	38c380 <_Z10CustomFreePvi>
  57fca8:	e1a00007 	mov	r0, r7
  57fcac:	e28ddf41 	add	sp, sp, #260	; 0x104
  57fcb0:	ecbd8b10 	vldmia	sp!, {d8-d15}
  57fcb4:	e8bd8ff0 	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
  57fcb8:	e5d13020 	ldrb	r3, [r1, #32]
  57fcbc:	e3530000 	cmp	r3, #0	; 0x0
  57fcc0:	1afffeb0 	bne	57f788 <_ZN9Character19getAttackableTargetEv+0x124>
  57fcc4:	e1a00004 	mov	r0, r4
  57fcc8:	eddfaa7b 	flds	s21, [pc, #492]
  57fccc:	ebffac06 	bl	56acec <_ZNK9Character8isPlayerEv>
  57fcd0:	eeb0aa6a 	fcpys	s20, s21
  57fcd4:	eeb0ba6a 	fcpys	s22, s21
  57fcd8:	e3500000 	cmp	r0, #0	; 0x0
  57fcdc:	1afffef4 	bne	57f8b4 <_ZN9Character19getAttackableTargetEv+0x250>
  57fce0:	e59fa1dc 	ldr	sl, [pc, #476]	; 57fec4 <_ZN9Character19getAttackableTargetEv+0x860>
  57fce4:	e797800a 	ldr	r8, [r7, sl]
  57fce8:	e5981000 	ldr	r1, [r8]
  57fcec:	e1510006 	cmp	r1, r6
  57fcf0:	0afffeef 	beq	57f8b4 <_ZN9Character19getAttackableTargetEv+0x250>
  57fcf4:	e5943000 	ldr	r3, [r4]
  57fcf8:	e1a00004 	mov	r0, r4
  57fcfc:	e1a0e00f 	mov	lr, pc
  57fd00:	e593f194 	ldr	pc, [r3, #404]
  57fd04:	e3500000 	cmp	r0, #0	; 0x0
  57fd08:	0afffee9 	beq	57f8b4 <_ZN9Character19getAttackableTargetEv+0x250>
  57fd0c:	e5983000 	ldr	r3, [r8]
  57fd10:	e28d0094 	add	r0, sp, #148	; 0x94
  57fd14:	e1a01003 	mov	r1, r3
  57fd18:	e5933000 	ldr	r3, [r3]
  57fd1c:	e1a0e00f 	mov	lr, pc
  57fd20:	e593f06c 	ldr	pc, [r3, #108]
  57fd24:	eddd7a26 	flds	s15, [sp, #152]
  57fd28:	ee7e7a67 	fsubs	s15, s28, s15
  57fd2c:	e5983000 	ldr	r3, [r8]
  57fd30:	e28d0088 	add	r0, sp, #136	; 0x88
  57fd34:	e1a01003 	mov	r1, r3
  57fd38:	e5933000 	ldr	r3, [r3]
  57fd3c:	ee27aaa7 	fmuls	s20, s15, s15
  57fd40:	eddd7a25 	flds	s15, [sp, #148]
  57fd44:	ee7e7ae7 	fsubs	s15, s29, s15
  57fd48:	ee07aaa7 	fmacs	s20, s15, s15
  57fd4c:	eddd7a27 	flds	s15, [sp, #156]
  57fd50:	ee7d7ae7 	fsubs	s15, s27, s15
  57fd54:	ee07aaa7 	fmacs	s20, s15, s15
  57fd58:	e1a0e00f 	mov	lr, pc
  57fd5c:	e593f06c 	ldr	pc, [r3, #108]
  57fd60:	eddd7a22 	flds	s15, [sp, #136]
  57fd64:	ed9d7a23 	flds	s14, [sp, #140]
  57fd68:	e28d007c 	add	r0, sp, #124	; 0x7c
  57fd6c:	ee777aee 	fsubs	s15, s15, s29
  57fd70:	ee377a4e 	fsubs	s14, s14, s28
  57fd74:	edcd7a1f 	fsts	s15, [sp, #124]
  57fd78:	eddd7a24 	flds	s15, [sp, #144]
  57fd7c:	ee777aed 	fsubs	s15, s15, s27
  57fd80:	ed8d7a20 	fsts	s14, [sp, #128]
  57fd84:	edcd7a21 	fsts	s15, [sp, #132]
  57fd88:	ebf9d292 	bl	3f47d8 <_ZN6glitch4core8vector3dIfE9normalizeEv>
  57fd8c:	edd07a01 	flds	s15, [r0, #4]
  57fd90:	ee6c7aa7 	fmuls	s15, s25, s15
  57fd94:	edd06a00 	flds	s13, [r0]
  57fd98:	ed907a02 	flds	s14, [r0, #8]
  57fd9c:	ee4d7a26 	fmacs	s15, s26, s13
  57fda0:	ee4c7a07 	fmacs	s15, s24, s14
  57fda4:	eeb77a00 	fconsts	s14, #112
  57fda8:	eef47ac7 	fcmpes	s15, s14
  57fdac:	eef1fa10 	fmstat
  57fdb0:	cef07a47 	fcpysgt	s15, s14
  57fdb4:	ca000003 	bgt	57fdc8 <_ZN9Character19getAttackableTargetEv+0x764>
  57fdb8:	eebf7a00 	fconsts	s14, #240
  57fdbc:	eef47a47 	fcmps	s15, s14
  57fdc0:	eef1fa10 	fmstat
  57fdc4:	4ef07a47 	fcpysmi	s15, s14
  57fdc8:	eef7aa00 	fconsts	s21, #112
  57fdcc:	e797300a 	ldr	r3, [r7, sl]
  57fdd0:	e28d00d0 	add	r0, sp, #208	; 0xd0
  57fdd4:	e28d1038 	add	r1, sp, #56	; 0x38
  57fdd8:	ed8daa0f 	fsts	s20, [sp, #60]
  57fddc:	ed8dba10 	fsts	s22, [sp, #64]
  57fde0:	e5933000 	ldr	r3, [r3]
  57fde4:	e58d3038 	str	r3, [sp, #56]
  57fde8:	ee7aaae7 	fsubs	s21, s21, s15
  57fdec:	edcdaa11 	fsts	s21, [sp, #68]
  57fdf0:	eb0057a8 	bl	595c98 <_ZNSt6vectorI8MyTarget13GameAllocatorIS0_EE9push_backERKS0_>
  57fdf4:	eafffeae 	b	57f8b4 <_ZN9Character19getAttackableTargetEv+0x250>
  57fdf8:	e1a00004 	mov	r0, r4
  57fdfc:	ebffabc0 	bl	56ad04 <_ZNK9Character15isCurrentPlayerEv>
  57fe00:	e3500000 	cmp	r0, #0	; 0x0
  57fe04:	0afffebe 	beq	57f904 <_ZN9Character19getAttackableTargetEv+0x2a0>
  57fe08:	e595304c 	ldr	r3, [r5, #76]
  57fe0c:	e5d33020 	ldrb	r3, [r3, #32]
  57fe10:	e3530000 	cmp	r3, #0	; 0x0
  57fe14:	0afffeba 	beq	57f904 <_ZN9Character19getAttackableTargetEv+0x2a0>
  57fe18:	e1a00004 	mov	r0, r4
  57fe1c:	ebffabb8 	bl	56ad04 <_ZNK9Character15isCurrentPlayerEv>
  57fe20:	e3500000 	cmp	r0, #0	; 0x0
  57fe24:	0a00000a 	beq	57fe54 <_ZN9Character19getAttackableTargetEv+0x7f0>
  57fe28:	e5d43554 	ldrb	r3, [r4, #1364]
  57fe2c:	e3530000 	cmp	r3, #0	; 0x0
  57fe30:	0a000007 	beq	57fe54 <_ZN9Character19getAttackableTargetEv+0x7f0>
  57fe34:	e59435ac 	ldr	r3, [r4, #1452]
  57fe38:	e3530000 	cmp	r3, #0	; 0x0
  57fe3c:	0a000004 	beq	57fe54 <_ZN9Character19getAttackableTargetEv+0x7f0>
  57fe40:	e5933020 	ldr	r3, [r3, #32]
  57fe44:	e59330a4 	ldr	r3, [r3, #164]
  57fe48:	e5933000 	ldr	r3, [r3]
  57fe4c:	e1530005 	cmp	r3, r5
  57fe50:	0afffeab 	beq	57f904 <_ZN9Character19getAttackableTargetEv+0x2a0>
  57fe54:	e5953008 	ldr	r3, [r5, #8]
  57fe58:	e3130004 	tst	r3, #4	; 0x4
  57fe5c:	0afffea8 	beq	57f904 <_ZN9Character19getAttackableTargetEv+0x2a0>
  57fe60:	e5953000 	ldr	r3, [r5]
  57fe64:	e1a00005 	mov	r0, r5
  57fe68:	e1a0e00f 	mov	lr, pc
  57fe6c:	e593f098 	ldr	pc, [r3, #152]
  57fe70:	e3500000 	cmp	r0, #0	; 0x0
  57fe74:	1afffea2 	bne	57f904 <_ZN9Character19getAttackableTargetEv+0x2a0>
  57fe78:	eafffec9 	b	57f9a4 <_ZN9Character19getAttackableTargetEv+0x340>
  57fe7c:	e3530000 	cmp	r3, #0	; 0x0
  57fe80:	0affff77 	beq	57fc64 <_ZN9Character19getAttackableTargetEv+0x600>
  57fe84:	e5943000 	ldr	r3, [r4]
  57fe88:	e1a00004 	mov	r0, r4
  57fe8c:	e1a0e00f 	mov	lr, pc
  57fe90:	e593f164 	ldr	pc, [r3, #356]
  57fe94:	ebfb2811 	bl	449ee0 <_ZNK6Weapon7isMeleeEv>
  57fe98:	e3500000 	cmp	r0, #0	; 0x0
  57fe9c:	0affff6f 	beq	57fc60 <_ZN9Character19getAttackableTargetEv+0x5fc>
  57fea0:	e59d30d0 	ldr	r3, [sp, #208]
  57fea4:	e1a00004 	mov	r0, r4
  57fea8:	e7931006 	ldr	r1, [r3, r6]
  57feac:	eb00007c 	bl	5800a4 <_ZNK9Character8canMeleeEP11LevelObject>
  57feb0:	e3500000 	cmp	r0, #0	; 0x0
  57feb4:	1e388a08 	faddsne	s16, s16, s16
  57feb8:	eaffff68 	b	57fc60 <_ZN9Character19getAttackableTargetEv+0x5fc>
  57febc:	00000000 	.word	0x00000000
  57fec0:	00905e28 	.word	0x00905e28
  57fec4:	00003748 	.word	0x00003748
  57fec8:	e28d00f4 	add	r0, sp, #244	; 0xf4
  57fecc:	e1a01004 	mov	r1, r4
  57fed0:	e5943000 	ldr	r3, [r4]
  57fed4:	e1a0e00f 	mov	lr, pc
  57fed8:	e593f078 	ldr	pc, [r3, #120]
  57fedc:	e5943000 	ldr	r3, [r4]
  57fee0:	e28d00e8 	add	r0, sp, #232	; 0xe8
  57fee4:	e1a01004 	mov	r1, r4
  57fee8:	ed9dda3d 	flds	s26, [sp, #244]
  57feec:	edddca3e 	flds	s25, [sp, #248]
  57fef0:	ed9dca3f 	flds	s24, [sp, #252]
  57fef4:	e1a0e00f 	mov	lr, pc
  57fef8:	e593f06c 	ldr	pc, [r3, #108]
  57fefc:	edddea3a 	flds	s29, [sp, #232]
  57ff00:	ed9dea3b 	flds	s28, [sp, #236]
  57ff04:	edddda3c 	flds	s27, [sp, #240]
  57ff08:	eafffe00 	b	57f710 <_ZN9Character19getAttackableTargetEv+0xac>
  57ff0c:	eeb0ba48 	fcpys	s22, s16
  57ff10:	eafffed5 	b	57fa6c <_ZN9Character19getAttackableTargetEv+0x408>
  57ff14:	eeb0aa6b 	fcpys	s20, s23
  57ff18:	eafffebf 	b	57fa1c <_ZN9Character19getAttackableTargetEv+0x3b8>
  57ff1c:	eeb17ae7 	fsqrts	s14, s15
  57ff20:	eeb47a47 	fcmps	s14, s14
  57ff24:	eef1fa10 	fmstat
  57ff28:	0a000002 	beq	57ff38 <_ZN9Character19getAttackableTargetEv+0x8d4>
  57ff2c:	ee170a90 	fmrs	r0, s15
  57ff30:	ebf7c23c 	bl	370828 <_ZN3glf11GlobalsBaseD1Ev-0xd20>
  57ff34:	ee070a10 	fmsr	s14, r0
  57ff38:	eecf7a07 	fdivs	s15, s30, s14
  57ff3c:	ee699aa7 	fmuls	s19, s19, s15
  57ff40:	ee299a27 	fmuls	s18, s18, s15
  57ff44:	ee688aa7 	fmuls	s17, s17, s15
  57ff48:	eafffed8 	b	57fab0 <_ZN9Character19getAttackableTargetEv+0x44c>
  57ff4c:	eeb17ae7 	fsqrts	s14, s15
  57ff50:	eeb47a47 	fcmps	s14, s14
  57ff54:	eef1fa10 	fmstat
  57ff58:	0a000002 	beq	57ff68 <_ZN9Character19getAttackableTargetEv+0x904>
  57ff5c:	ee170a90 	fmrs	r0, s15
  57ff60:	ebf7c230 	bl	370828 <_ZN3glf11GlobalsBaseD1Ev-0xd20>
  57ff64:	ee070a10 	fmsr	s14, r0
  57ff68:	eef77a00 	fconsts	s15, #112
  57ff6c:	eec77a87 	fdivs	s15, s15, s14
  57ff70:	ee2cca27 	fmuls	s24, s24, s15
  57ff74:	ee2dda27 	fmuls	s26, s26, s15
  57ff78:	ee6ccaa7 	fmuls	s25, s25, s15
  57ff7c:	eafffddb 	b	57f6f0 <_ZN9Character19getAttackableTargetEv+0x8c>
