/* _ZN4Lock6updateEj
 * Lock::update(unsigned int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 6196
 * Address: 0x004a6660  Size: 0x420
 * Instruction mode: ARM
 * Gameplay area: core
 * Component: unassigned
 * Attribution evidence: symbol scope:Lock; source candidate from embedded path
 * Source file candidate: Lock.cpp
 * Section: .text
 * Alias symbol indices: 6196
 * Status: analysis listing
 */

004a6660 <_ZN4Lock6updateEj>:
  4a6660:	e92d4ff0 	push	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
  4a6664:	ed2d8b02 	vstmdb	sp!, {d8}
  4a6668:	e24dd044 	sub	sp, sp, #68	; 0x44
  4a666c:	e1a04000 	mov	r4, r0
  4a6670:	ebfba96a 	bl	390c20 <_ZN13ScriptManager11getInstanceEv>
  4a6674:	eb02c0a4 	bl	55690c <_ZNK13ScriptManager13isInCinematicEv>
  4a6678:	e59f53b8 	ldr	r5, [pc, #952]	; 4a6a38 <_ZN4Lock6updateEj+0x3d8>
  4a667c:	e08f5005 	add	r5, pc, r5
  4a6680:	e3500000 	cmp	r0, #0	; 0x0
  4a6684:	1a0000a0 	bne	4a690c <_ZN4Lock6updateEj+0x2ac>
  4a6688:	e5943004 	ldr	r3, [r4, #4]
  4a668c:	e3530000 	cmp	r3, #0	; 0x0
  4a6690:	0a000087 	beq	4a68b4 <_ZN4Lock6updateEj+0x254>
  4a6694:	e1a00003 	mov	r0, r3
  4a6698:	e5933000 	ldr	r3, [r3]
  4a669c:	e1a0e00f 	mov	lr, pc
  4a66a0:	e593f094 	ldr	pc, [r3, #148]
  4a66a4:	e3500000 	cmp	r0, #0	; 0x0
  4a66a8:	da00009c 	ble	4a6920 <_ZN4Lock6updateEj+0x2c0>
  4a66ac:	e5943004 	ldr	r3, [r4, #4]
  4a66b0:	e28d0034 	add	r0, sp, #52	; 0x34
  4a66b4:	e59f6380 	ldr	r6, [pc, #896]	; 4a6a3c <_ZN4Lock6updateEj+0x3dc>
  4a66b8:	e1a01003 	mov	r1, r3
  4a66bc:	e5933000 	ldr	r3, [r3]
  4a66c0:	e1a0e00f 	mov	lr, pc
  4a66c4:	e593f06c 	ldr	pc, [r3, #108]
  4a66c8:	e7953006 	ldr	r3, [r5, r6]
  4a66cc:	e28d0028 	add	r0, sp, #40	; 0x28
  4a66d0:	e5933000 	ldr	r3, [r3]
  4a66d4:	e1a01003 	mov	r1, r3
  4a66d8:	e5933000 	ldr	r3, [r3]
  4a66dc:	e1a0e00f 	mov	lr, pc
  4a66e0:	e593f06c 	ldr	pc, [r3, #108]
  4a66e4:	ed9d7a0e 	flds	s14, [sp, #56]
  4a66e8:	eddd7a0b 	flds	s15, [sp, #44]
  4a66ec:	ee777a67 	fsubs	s15, s14, s15
  4a66f0:	ed9d6a0d 	flds	s12, [sp, #52]
  4a66f4:	ed9d7a0a 	flds	s14, [sp, #40]
  4a66f8:	eddf6acc 	flds	s13, [pc, #816]
  4a66fc:	ee677aa7 	fmuls	s15, s15, s15
  4a6700:	ee367a47 	fsubs	s14, s12, s14
  4a6704:	ed9d6a0f 	flds	s12, [sp, #60]
  4a6708:	ee477a07 	fmacs	s15, s14, s14
  4a670c:	ed9d7a0c 	flds	s14, [sp, #48]
  4a6710:	ee367a47 	fsubs	s14, s12, s14
  4a6714:	ee477a07 	fmacs	s15, s14, s14
  4a6718:	eef17ae7 	fsqrts	s15, s15
  4a671c:	eef47ae6 	fcmpes	s15, s13
  4a6720:	eef1fa10 	fmstat
  4a6724:	ceb18a00 	fconstsgt	s16, #16
  4a6728:	da00006f 	ble	4a68ec <_ZN4Lock6updateEj+0x28c>
  4a672c:	e5940008 	ldr	r0, [r4, #8]
  4a6730:	e3500000 	cmp	r0, #0	; 0x0
  4a6734:	0a000094 	beq	4a698c <_ZN4Lock6updateEj+0x32c>
  4a6738:	e5903000 	ldr	r3, [r0]
  4a673c:	e28d101c 	add	r1, sp, #28	; 0x1c
  4a6740:	e5933098 	ldr	r3, [r3, #152]
  4a6744:	ed8d8a09 	fsts	s16, [sp, #36]
  4a6748:	ed8d8a07 	fsts	s16, [sp, #28]
  4a674c:	ed8d8a08 	fsts	s16, [sp, #32]
  4a6750:	e12fff33 	blx	r3
  4a6754:	e7953006 	ldr	r3, [r5, r6]
  4a6758:	edd48a08 	flds	s17, [r4, #32]
  4a675c:	ed948a09 	flds	s16, [r4, #36]
  4a6760:	e5933000 	ldr	r3, [r3]
  4a6764:	e1a00003 	mov	r0, r3
  4a6768:	e5933000 	ldr	r3, [r3]
  4a676c:	e1a0e00f 	mov	lr, pc
  4a6770:	e593f164 	ldr	pc, [r3, #356]
  4a6774:	e5942014 	ldr	r2, [r4, #20]
  4a6778:	e3520000 	cmp	r2, #0	; 0x0
  4a677c:	edd07a2a 	flds	s15, [r0, #168]
  4a6780:	ee488a27 	fmacs	s17, s16, s15
  4a6784:	edc48a07 	fsts	s17, [r4, #28]
  4a6788:	0a000089 	beq	4a69b4 <_ZN4Lock6updateEj+0x354>
  4a678c:	e5923000 	ldr	r3, [r2]
  4a6790:	e1a00002 	mov	r0, r2
  4a6794:	e28d1010 	add	r1, sp, #16	; 0x10
  4a6798:	e3a08002 	mov	r8, #2	; 0x2
  4a679c:	e3a09000 	mov	r9, #0	; 0x0
  4a67a0:	e5933098 	ldr	r3, [r3, #152]
  4a67a4:	edcd8a06 	fsts	s17, [sp, #24]
  4a67a8:	edcd8a04 	fsts	s17, [sp, #16]
  4a67ac:	edcd8a05 	fsts	s17, [sp, #20]
  4a67b0:	e12fff33 	blx	r3
  4a67b4:	e5941004 	ldr	r1, [r4, #4]
  4a67b8:	e591304c 	ldr	r3, [r1, #76]
  4a67bc:	e1c3a1d8 	ldrd	sl, [r3, #24]
  4a67c0:	e00a2008 	and	r2, sl, r8
  4a67c4:	e00b3009 	and	r3, fp, r9
  4a67c8:	e1920003 	orrs	r0, r2, r3
  4a67cc:	0a000013 	beq	4a6820 <_ZN4Lock6updateEj+0x1c0>
  4a67d0:	e5d13554 	ldrb	r3, [r1, #1364]
  4a67d4:	e3530000 	cmp	r3, #0	; 0x0
  4a67d8:	1591343c 	ldrne	r3, [r1, #1084]
  4a67dc:	05913444 	ldreq	r3, [r1, #1092]
  4a67e0:	e2841008 	add	r1, r4, #8	; 0x8
  4a67e4:	e1a00003 	mov	r0, r3
  4a67e8:	e5933000 	ldr	r3, [r3]
  4a67ec:	e1a0e00f 	mov	lr, pc
  4a67f0:	e593f070 	ldr	pc, [r3, #112]
  4a67f4:	e5940008 	ldr	r0, [r4, #8]
  4a67f8:	e3500000 	cmp	r0, #0	; 0x0
  4a67fc:	0a000077 	beq	4a69e0 <_ZN4Lock6updateEj+0x380>
  4a6800:	e5903000 	ldr	r3, [r0]
  4a6804:	eddf7a8a 	flds	s15, [pc, #552]
  4a6808:	e28d1004 	add	r1, sp, #4	; 0x4
  4a680c:	e59330a8 	ldr	r3, [r3, #168]
  4a6810:	edcd7a03 	fsts	s15, [sp, #12]
  4a6814:	edcd7a01 	fsts	s15, [sp, #4]
  4a6818:	edcd7a02 	fsts	s15, [sp, #8]
  4a681c:	e12fff33 	blx	r3
  4a6820:	e59f2218 	ldr	r2, [pc, #536]	; 4a6a40 <_ZN4Lock6updateEj+0x3e0>
  4a6824:	e3073abc 	movw	r3, #31420	; 0x7abc
  4a6828:	e3403001 	movt	r3, #1	; 0x1
  4a682c:	e7952002 	ldr	r2, [r5, r2]
  4a6830:	e5922000 	ldr	r2, [r2]
  4a6834:	e7927003 	ldr	r7, [r2, r3]
  4a6838:	e597301c 	ldr	r3, [r7, #28]
  4a683c:	e1a00003 	mov	r0, r3
  4a6840:	e5933000 	ldr	r3, [r3]
  4a6844:	e1a0e00f 	mov	lr, pc
  4a6848:	e593f00c 	ldr	pc, [r3, #12]
  4a684c:	e5943000 	ldr	r3, [r4]
  4a6850:	e28320fa 	add	r2, r3, #250	; 0xfa
  4a6854:	e1500002 	cmp	r0, r2
  4a6858:	2a000018 	bcs	4a68c0 <_ZN4Lock6updateEj+0x260>
  4a685c:	e2833f5d 	add	r3, r3, #372	; 0x174
  4a6860:	e2833003 	add	r3, r3, #3	; 0x3
  4a6864:	e1500003 	cmp	r0, r3
  4a6868:	2a000018 	bcs	4a68d0 <_ZN4Lock6updateEj+0x270>
  4a686c:	e1a00004 	mov	r0, r4
  4a6870:	e3a01000 	mov	r1, #0	; 0x0
  4a6874:	ebfffebd 	bl	4a6370 <_ZN4Lock8setColorEb>
  4a6878:	e5947008 	ldr	r7, [r4, #8]
  4a687c:	e3570000 	cmp	r7, #0	; 0x0
  4a6880:	0a000037 	beq	4a6964 <_ZN4Lock6updateEj+0x304>
  4a6884:	e7953006 	ldr	r3, [r5, r6]
  4a6888:	e5972000 	ldr	r2, [r7]
  4a688c:	e5933000 	ldr	r3, [r3]
  4a6890:	e5924054 	ldr	r4, [r2, #84]
  4a6894:	e1a00003 	mov	r0, r3
  4a6898:	e5933000 	ldr	r3, [r3]
  4a689c:	e1a0e00f 	mov	lr, pc
  4a68a0:	e593f184 	ldr	pc, [r3, #388]
  4a68a4:	e2201001 	eor	r1, r0, #1	; 0x1
  4a68a8:	e1a00007 	mov	r0, r7
  4a68ac:	e6ef1071 	uxtb	r1, r1
  4a68b0:	e12fff34 	blx	r4
  4a68b4:	e28dd044 	add	sp, sp, #68	; 0x44
  4a68b8:	ecbd8b02 	vldmia	sp!, {d8}
  4a68bc:	e8bd8ff0 	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
  4a68c0:	e2833f5d 	add	r3, r3, #372	; 0x174
  4a68c4:	e2833003 	add	r3, r3, #3	; 0x3
  4a68c8:	e1500003 	cmp	r0, r3
  4a68cc:	3a000020 	bcc	4a6954 <_ZN4Lock6updateEj+0x2f4>
  4a68d0:	e597301c 	ldr	r3, [r7, #28]
  4a68d4:	e1a00003 	mov	r0, r3
  4a68d8:	e5933000 	ldr	r3, [r3]
  4a68dc:	e1a0e00f 	mov	lr, pc
  4a68e0:	e593f00c 	ldr	pc, [r3, #12]
  4a68e4:	e5840000 	str	r0, [r4]
  4a68e8:	eaffffe2 	b	4a6878 <_ZN4Lock6updateEj+0x218>
  4a68ec:	eef57ac0 	fcmpezs	s15
  4a68f0:	eef1fa10 	fmstat
  4a68f4:	5e877aa6 	fdivspl	s14, s15, s13
  4a68f8:	5eb78a00 	fconstspl	s16, #112
  4a68fc:	5ef07a08 	fconstspl	s15, #8
  4a6900:	4eb78a00 	fconstsmi	s16, #112
  4a6904:	5e078a27 	fmacspl	s16, s14, s15
  4a6908:	eaffff87 	b	4a672c <_ZN4Lock6updateEj+0xcc>
  4a690c:	e1a00004 	mov	r0, r4
  4a6910:	e3a01000 	mov	r1, #0	; 0x0
  4a6914:	e3a02001 	mov	r2, #1	; 0x1
  4a6918:	ebfffd62 	bl	4a5ea8 <_ZN4Lock9setTargetEP11LevelObjectb>
  4a691c:	eaffff59 	b	4a6688 <_ZN4Lock6updateEj+0x28>
  4a6920:	e1a00004 	mov	r0, r4
  4a6924:	e3a01000 	mov	r1, #0	; 0x0
  4a6928:	e3a02001 	mov	r2, #1	; 0x1
  4a692c:	ebfffd5d 	bl	4a5ea8 <_ZN4Lock9setTargetEP11LevelObjectb>
  4a6930:	e5943008 	ldr	r3, [r4, #8]
  4a6934:	e3530000 	cmp	r3, #0	; 0x0
  4a6938:	0a000032 	beq	4a6a08 <_ZN4Lock6updateEj+0x3a8>
  4a693c:	e1a00003 	mov	r0, r3
  4a6940:	e3a01000 	mov	r1, #0	; 0x0
  4a6944:	e5933000 	ldr	r3, [r3]
  4a6948:	e1a0e00f 	mov	lr, pc
  4a694c:	e593f054 	ldr	pc, [r3, #84]
  4a6950:	eaffffd7 	b	4a68b4 <_ZN4Lock6updateEj+0x254>
  4a6954:	e1a00004 	mov	r0, r4
  4a6958:	e3a01001 	mov	r1, #1	; 0x1
  4a695c:	ebfffe83 	bl	4a6370 <_ZN4Lock8setColorEb>
  4a6960:	eaffffc4 	b	4a6878 <_ZN4Lock6updateEj+0x218>
  4a6964:	e59f00d8 	ldr	r0, [pc, #216]	; 4a6a44 <_ZN4Lock6updateEj+0x3e4>
  4a6968:	e3a010a6 	mov	r1, #166	; 0xa6
  4a696c:	e59f20d4 	ldr	r2, [pc, #212]	; 4a6a48 <_ZN4Lock6updateEj+0x3e8>
  4a6970:	e59f30d4 	ldr	r3, [pc, #212]	; 4a6a4c <_ZN4Lock6updateEj+0x3ec>
  4a6974:	e08f0000 	add	r0, pc, r0
  4a6978:	e08f2002 	add	r2, pc, r2
  4a697c:	e08f3003 	add	r3, pc, r3
  4a6980:	ebfb2a7e 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  4a6984:	e5947008 	ldr	r7, [r4, #8]
  4a6988:	eaffffbd 	b	4a6884 <_ZN4Lock6updateEj+0x224>
  4a698c:	e59f00bc 	ldr	r0, [pc, #188]	; 4a6a50 <_ZN4Lock6updateEj+0x3f0>
  4a6990:	e3a010a6 	mov	r1, #166	; 0xa6
  4a6994:	e59f20b8 	ldr	r2, [pc, #184]	; 4a6a54 <_ZN4Lock6updateEj+0x3f4>
  4a6998:	e59f30b8 	ldr	r3, [pc, #184]	; 4a6a58 <_ZN4Lock6updateEj+0x3f8>
  4a699c:	e08f0000 	add	r0, pc, r0
  4a69a0:	e08f2002 	add	r2, pc, r2
  4a69a4:	e08f3003 	add	r3, pc, r3
  4a69a8:	ebfb2a74 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  4a69ac:	e5940008 	ldr	r0, [r4, #8]
  4a69b0:	eaffff60 	b	4a6738 <_ZN4Lock6updateEj+0xd8>
  4a69b4:	e59f00a0 	ldr	r0, [pc, #160]	; 4a6a5c <_ZN4Lock6updateEj+0x3fc>
  4a69b8:	e3a010a6 	mov	r1, #166	; 0xa6
  4a69bc:	e59f209c 	ldr	r2, [pc, #156]	; 4a6a60 <_ZN4Lock6updateEj+0x400>
  4a69c0:	e59f309c 	ldr	r3, [pc, #156]	; 4a6a64 <_ZN4Lock6updateEj+0x404>
  4a69c4:	e08f0000 	add	r0, pc, r0
  4a69c8:	e08f2002 	add	r2, pc, r2
  4a69cc:	e08f3003 	add	r3, pc, r3
  4a69d0:	ebfb2a6a 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  4a69d4:	e5942014 	ldr	r2, [r4, #20]
  4a69d8:	edd48a07 	flds	s17, [r4, #28]
  4a69dc:	eaffff6a 	b	4a678c <_ZN4Lock6updateEj+0x12c>
  4a69e0:	e59f0080 	ldr	r0, [pc, #128]	; 4a6a68 <_ZN4Lock6updateEj+0x408>
  4a69e4:	e3a010a6 	mov	r1, #166	; 0xa6
  4a69e8:	e59f207c 	ldr	r2, [pc, #124]	; 4a6a6c <_ZN4Lock6updateEj+0x40c>
  4a69ec:	e59f307c 	ldr	r3, [pc, #124]	; 4a6a70 <_ZN4Lock6updateEj+0x410>
  4a69f0:	e08f0000 	add	r0, pc, r0
  4a69f4:	e08f2002 	add	r2, pc, r2
  4a69f8:	e08f3003 	add	r3, pc, r3
  4a69fc:	ebfb2a5f 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  4a6a00:	e5940008 	ldr	r0, [r4, #8]
  4a6a04:	eaffff7d 	b	4a6800 <_ZN4Lock6updateEj+0x1a0>
  4a6a08:	e59f0064 	ldr	r0, [pc, #100]	; 4a6a74 <_ZN4Lock6updateEj+0x414>
  4a6a0c:	e3a010a6 	mov	r1, #166	; 0xa6
  4a6a10:	e59f2060 	ldr	r2, [pc, #96]	; 4a6a78 <_ZN4Lock6updateEj+0x418>
  4a6a14:	e59f3060 	ldr	r3, [pc, #96]	; 4a6a7c <_ZN4Lock6updateEj+0x41c>
  4a6a18:	e08f0000 	add	r0, pc, r0
  4a6a1c:	e08f2002 	add	r2, pc, r2
  4a6a20:	e08f3003 	add	r3, pc, r3
  4a6a24:	ebfb2a55 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  4a6a28:	e5943008 	ldr	r3, [r4, #8]
  4a6a2c:	eaffffc2 	b	4a693c <_ZN4Lock6updateEj+0x2dc>
  4a6a30:	466a6000 	.word	0x466a6000
  4a6a34:	00000000 	.word	0x00000000
  4a6a38:	009dee28 	.word	0x009dee28
  4a6a3c:	00003748 	.word	0x00003748
  4a6a40:	000047e0 	.word	0x000047e0
  4a6a44:	00883420 	.word	0x00883420
  4a6a48:	0089e108 	.word	0x0089e108
  4a6a4c:	00883454 	.word	0x00883454
  4a6a50:	008833f8 	.word	0x008833f8
  4a6a54:	0089e0e0 	.word	0x0089e0e0
  4a6a58:	0088342c 	.word	0x0088342c
  4a6a5c:	008833d0 	.word	0x008833d0
  4a6a60:	0089e0b8 	.word	0x0089e0b8
  4a6a64:	00883404 	.word	0x00883404
  4a6a68:	008833a4 	.word	0x008833a4
  4a6a6c:	0089e08c 	.word	0x0089e08c
  4a6a70:	008833d8 	.word	0x008833d8
  4a6a74:	0088337c 	.word	0x0088337c
  4a6a78:	0089e064 	.word	0x0089e064
  4a6a7c:	008833b0 	.word	0x008833b0
