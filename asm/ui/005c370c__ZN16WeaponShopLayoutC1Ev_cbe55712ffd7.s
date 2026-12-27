/* _ZN16WeaponShopLayoutC1Ev
 * WeaponShopLayout::WeaponShopLayout()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 8509
 * Address: 0x005c370c  Size: 0x59c
 * Instruction mode: ARM
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:WeaponShopLayout
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 8509
 * Status: analysis listing
 */

005c370c <_ZN16WeaponShopLayoutC1Ev>:
  5c370c:	e92d4ff0 	push	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
  5c3710:	ed2d8b06 	vstmdb	sp!, {d8-d10}
  5c3714:	e59f43a8 	ldr	r4, [pc, #936]	; 5c3ac4 <_ZN16WeaponShopLayoutC1Ev+0x3b8>
  5c3718:	ed9f9ae3 	flds	s18, [pc, #908]
  5c371c:	e59f63a4 	ldr	r6, [pc, #932]	; 5c3ac8 <_ZN16WeaponShopLayoutC1Ev+0x3bc>
  5c3720:	e24dd09c 	sub	sp, sp, #156	; 0x9c
  5c3724:	e08f4004 	add	r4, pc, r4
  5c3728:	e1a05000 	mov	r5, r0
  5c372c:	e3a08000 	mov	r8, #0	; 0x0
  5c3730:	e59fa394 	ldr	sl, [pc, #916]	; 5c3acc <_ZN16WeaponShopLayoutC1Ev+0x3c0>
  5c3734:	e7943006 	ldr	r3, [r4, r6]
  5c3738:	eeb78a08 	fconsts	s16, #120
  5c373c:	e59f738c 	ldr	r7, [pc, #908]	; 5c3ad0 <_ZN16WeaponShopLayoutC1Ev+0x3c4>
  5c3740:	ed9faad9 	flds	s20, [pc, #868]
  5c3744:	e5933000 	ldr	r3, [r3]
  5c3748:	e58d3094 	str	r3, [sp, #148]
  5c374c:	ebf734ae 	bl	390a0c <_ZN7MenuMgr11getInstanceEv>
  5c3750:	eb00088e 	bl	5c5990 <_ZN7MenuMgr13GetShopsFlashEv>
  5c3754:	e59f3378 	ldr	r3, [pc, #888]	; 5c3ad4 <_ZN16WeaponShopLayoutC1Ev+0x3c8>
  5c3758:	e59f1378 	ldr	r1, [pc, #888]	; 5c3ad8 <_ZN16WeaponShopLayoutC1Ev+0x3cc>
  5c375c:	e1a02008 	mov	r2, r8
  5c3760:	e5c58008 	strb	r8, [r5, #8]
  5c3764:	e7943003 	ldr	r3, [r4, r3]
  5c3768:	e08f1001 	add	r1, pc, r1
  5c376c:	eef18a04 	fconsts	s17, #20
  5c3770:	e2833008 	add	r3, r3, #8	; 0x8
  5c3774:	e5853000 	str	r3, [r5]
  5c3778:	e59f335c 	ldr	r3, [pc, #860]	; 5c3adc <_ZN16WeaponShopLayoutC1Ev+0x3d0>
  5c377c:	eef29a04 	fconsts	s19, #36
  5c3780:	e5850004 	str	r0, [r5, #4]
  5c3784:	e7940003 	ldr	r0, [r4, r3]
  5c3788:	eb0067e5 	bl	5dd724 <_ZNK17GameObjectManager19GetGameObjectByNameEPKcb>
  5c378c:	e585000c 	str	r0, [r5, #12]
  5c3790:	ebf73522 	bl	390c20 <_ZN13ScriptManager11getInstanceEv>
  5c3794:	e59f1344 	ldr	r1, [pc, #836]	; 5c3ae0 <_ZN16WeaponShopLayoutC1Ev+0x3d4>
  5c3798:	e1a02008 	mov	r2, r8
  5c379c:	e08f1001 	add	r1, pc, r1
  5c37a0:	ebfe4be3 	bl	556734 <_ZNK13ScriptManager17getScriptFromNameEPKcN6Script5eTypeE>
  5c37a4:	e1a09000 	mov	r9, r0
  5c37a8:	ebfaffb7 	bl	48368c <_ZN6Script3runEv>
  5c37ac:	e1a01008 	mov	r1, r8
  5c37b0:	e1a00009 	mov	r0, r9
  5c37b4:	ebfafe9e 	bl	483234 <_ZN6Script6updateEi>
  5c37b8:	ebfcf779 	bl	5015a4 <_ZN13CameraManager11getInstanceEv>
  5c37bc:	ebfd01fd 	bl	503fb8 <_ZNK13CameraManager9getCameraEv>
  5c37c0:	e794900a 	ldr	r9, [r4, sl]
  5c37c4:	e5993000 	ldr	r3, [r9]
  5c37c8:	e5931000 	ldr	r1, [r3]
  5c37cc:	e591b154 	ldr	fp, [r1, #340]
  5c37d0:	e5902000 	ldr	r2, [r0]
  5c37d4:	e1a08000 	mov	r8, r0
  5c37d8:	e58d3004 	str	r3, [sp, #4]
  5c37dc:	e1a0e00f 	mov	lr, pc
  5c37e0:	e592f150 	ldr	pc, [r2, #336]
  5c37e4:	e59d3004 	ldr	r3, [sp, #4]
  5c37e8:	e1a01000 	mov	r1, r0
  5c37ec:	e1a00003 	mov	r0, r3
  5c37f0:	e12fff3b 	blx	fp
  5c37f4:	e5993000 	ldr	r3, [r9]
  5c37f8:	e5982000 	ldr	r2, [r8]
  5c37fc:	e1a00008 	mov	r0, r8
  5c3800:	e5931000 	ldr	r1, [r3]
  5c3804:	e591b134 	ldr	fp, [r1, #308]
  5c3808:	e58d3004 	str	r3, [sp, #4]
  5c380c:	e1a0e00f 	mov	lr, pc
  5c3810:	e592f120 	ldr	pc, [r2, #288]
  5c3814:	e59d3004 	ldr	r3, [sp, #4]
  5c3818:	e1a01000 	mov	r1, r0
  5c381c:	e1a00003 	mov	r0, r3
  5c3820:	e12fff3b 	blx	fp
  5c3824:	e5993000 	ldr	r3, [r9]
  5c3828:	e5982000 	ldr	r2, [r8]
  5c382c:	e1a00008 	mov	r0, r8
  5c3830:	e5931000 	ldr	r1, [r3]
  5c3834:	e591b12c 	ldr	fp, [r1, #300]
  5c3838:	e58d3004 	str	r3, [sp, #4]
  5c383c:	e1a0e00f 	mov	lr, pc
  5c3840:	e592f118 	ldr	pc, [r2, #280]
  5c3844:	e59d3004 	ldr	r3, [sp, #4]
  5c3848:	e1a01000 	mov	r1, r0
  5c384c:	e1a00003 	mov	r0, r3
  5c3850:	e12fff3b 	blx	fp
  5c3854:	e5993000 	ldr	r3, [r9]
  5c3858:	e5982000 	ldr	r2, [r8]
  5c385c:	e1a00008 	mov	r0, r8
  5c3860:	e5931000 	ldr	r1, [r3]
  5c3864:	e591b128 	ldr	fp, [r1, #296]
  5c3868:	e58d3004 	str	r3, [sp, #4]
  5c386c:	e1a0e00f 	mov	lr, pc
  5c3870:	e592f114 	ldr	pc, [r2, #276]
  5c3874:	e59d3004 	ldr	r3, [sp, #4]
  5c3878:	e1a01000 	mov	r1, r0
  5c387c:	e1a00003 	mov	r0, r3
  5c3880:	e12fff3b 	blx	fp
  5c3884:	e5993000 	ldr	r3, [r9]
  5c3888:	e5982000 	ldr	r2, [r8]
  5c388c:	e1a00008 	mov	r0, r8
  5c3890:	e5931000 	ldr	r1, [r3]
  5c3894:	e591b130 	ldr	fp, [r1, #304]
  5c3898:	e58d3004 	str	r3, [sp, #4]
  5c389c:	e1a0e00f 	mov	lr, pc
  5c38a0:	e592f11c 	ldr	pc, [r2, #284]
  5c38a4:	e59d3004 	ldr	r3, [sp, #4]
  5c38a8:	e1a01000 	mov	r1, r0
  5c38ac:	e1a00003 	mov	r0, r3
  5c38b0:	e12fff3b 	blx	fp
  5c38b4:	eef77a00 	fconsts	s15, #112
  5c38b8:	e5993000 	ldr	r3, [r9]
  5c38bc:	e28d103c 	add	r1, sp, #60	; 0x3c
  5c38c0:	e1a00003 	mov	r0, r3
  5c38c4:	e5933000 	ldr	r3, [r3]
  5c38c8:	e593310c 	ldr	r3, [r3, #268]
  5c38cc:	ed8d9a0f 	fsts	s18, [sp, #60]
  5c38d0:	ed8d9a10 	fsts	s18, [sp, #64]
  5c38d4:	edcd7a11 	fsts	s15, [sp, #68]
  5c38d8:	e12fff33 	blx	r3
  5c38dc:	e5983000 	ldr	r3, [r8]
  5c38e0:	e1a00008 	mov	r0, r8
  5c38e4:	e5999000 	ldr	r9, [r9]
  5c38e8:	e1a0e00f 	mov	lr, pc
  5c38ec:	e593f050 	ldr	pc, [r3, #80]
  5c38f0:	e1a01000 	mov	r1, r0
  5c38f4:	e1a00009 	mov	r0, r9
  5c38f8:	eb035061 	bl	697a84 <_ZN6glitch5scene10ISceneNode25setAbsoluteTransformationERKNS_4core8CMatrix4IfEE>
  5c38fc:	e5983000 	ldr	r3, [r8]
  5c3900:	e1a00008 	mov	r0, r8
  5c3904:	e1a0e00f 	mov	lr, pc
  5c3908:	e593f11c 	ldr	pc, [r3, #284]
  5c390c:	e794800a 	ldr	r8, [r4, sl]
  5c3910:	e7943007 	ldr	r3, [r4, r7]
  5c3914:	e5989000 	ldr	r9, [r8]
  5c3918:	e5d33000 	ldrb	r3, [r3]
  5c391c:	ee070a90 	fmsr	s15, r0
  5c3920:	ee378ac8 	fsubs	s16, s15, s16
  5c3924:	eddf7a61 	flds	s15, [pc, #388]
  5c3928:	eeb48a49 	fcmps	s16, s18
  5c392c:	eef1fa10 	fmstat
  5c3930:	4eb08a49 	fcpysmi	s16, s18
  5c3934:	e3530000 	cmp	r3, #0	; 0x0
  5c3938:	e5993000 	ldr	r3, [r9]
  5c393c:	ee488a27 	fmacs	s17, s16, s15
  5c3940:	e593a0a8 	ldr	sl, [r3, #168]
  5c3944:	eddf7a5a 	flds	s15, [pc, #360]
  5c3948:	ee289a27 	fmuls	s18, s16, s15
  5c394c:	0ddf7a59 	fldseq	s15, [pc, #356]
  5c3950:	0e488a27 	fmacseq	s17, s16, s15
  5c3954:	ebfcf712 	bl	5015a4 <_ZN13CameraManager11getInstanceEv>
  5c3958:	e28d1030 	add	r1, sp, #48	; 0x30
  5c395c:	edd06a14 	flds	s13, [r0, #80]
  5c3960:	edd07a15 	flds	s15, [r0, #84]
  5c3964:	ed907a16 	flds	s14, [r0, #88]
  5c3968:	ee768aa8 	fadds	s17, s13, s17
  5c396c:	e1a00009 	mov	r0, r9
  5c3970:	ee377a0a 	fadds	s14, s14, s20
  5c3974:	edcd8a0c 	fsts	s17, [sp, #48]
  5c3978:	ee399a27 	fadds	s18, s18, s15
  5c397c:	ed8d7a0e 	fsts	s14, [sp, #56]
  5c3980:	ed8d9a0d 	fsts	s18, [sp, #52]
  5c3984:	e12fff3a 	blx	sl
  5c3988:	e5989000 	ldr	r9, [r8]
  5c398c:	eddf7a4a 	flds	s15, [pc, #296]
  5c3990:	ee489a27 	fmacs	s19, s16, s15
  5c3994:	eddf7a49 	flds	s15, [pc, #292]
  5c3998:	e5993000 	ldr	r3, [r9]
  5c399c:	e593a100 	ldr	sl, [r3, #256]
  5c39a0:	ee688a27 	fmuls	s17, s16, s15
  5c39a4:	ebfcf6fe 	bl	5015a4 <_ZN13CameraManager11getInstanceEv>
  5c39a8:	e28d1024 	add	r1, sp, #36	; 0x24
  5c39ac:	edd07a23 	flds	s15, [r0, #140]
  5c39b0:	edd06a21 	flds	s13, [r0, #132]
  5c39b4:	ed907a22 	flds	s14, [r0, #136]
  5c39b8:	ee788aa6 	fadds	s17, s17, s13
  5c39bc:	e1a00009 	mov	r0, r9
  5c39c0:	ee799a87 	fadds	s19, s19, s14
  5c39c4:	edcd8a09 	fsts	s17, [sp, #36]
  5c39c8:	ee37aa8a 	fadds	s20, s15, s20
  5c39cc:	edcd9a0a 	fsts	s19, [sp, #40]
  5c39d0:	ed8daa0b 	fsts	s20, [sp, #44]
  5c39d4:	e12fff3a 	blx	sl
  5c39d8:	e5980000 	ldr	r0, [r8]
  5c39dc:	eb02f6db 	bl	681550 <_ZN6glitch5scene16CCameraSceneNode19recalculateMatricesEv>
  5c39e0:	e59f30fc 	ldr	r3, [pc, #252]	; 5c3ae4 <_ZN16WeaponShopLayoutC1Ev+0x3d8>
  5c39e4:	e7943003 	ldr	r3, [r4, r3]
  5c39e8:	e5938000 	ldr	r8, [r3]
  5c39ec:	e598a004 	ldr	sl, [r8, #4]
  5c39f0:	e35a0000 	cmp	sl, #0	; 0x0
  5c39f4:	0a0000a0 	beq	5c3c7c <_ZN16WeaponShopLayoutC1Ev+0x570>
  5c39f8:	e595300c 	ldr	r3, [r5, #12]
  5c39fc:	e59a2000 	ldr	r2, [sl]
  5c3a00:	e5933024 	ldr	r3, [r3, #36]
  5c3a04:	e5928070 	ldr	r8, [r2, #112]
  5c3a08:	e3530000 	cmp	r3, #0	; 0x0
  5c3a0c:	e58d3048 	str	r3, [sp, #72]
  5c3a10:	0a000005 	beq	5c3a2c <_ZN16WeaponShopLayoutC1Ev+0x320>
  5c3a14:	e5932000 	ldr	r2, [r3]
  5c3a18:	e3a01001 	mov	r1, #1	; 0x1
  5c3a1c:	e512000c 	ldr	r0, [r2, #-12]
  5c3a20:	e2800004 	add	r0, r0, #4	; 0x4
  5c3a24:	e0830000 	add	r0, r3, r0
  5c3a28:	ebf70c84 	bl	386c40 <__aeabi_uwrite8+0x610>
  5c3a2c:	e1a0000a 	mov	r0, sl
  5c3a30:	e28d1048 	add	r1, sp, #72	; 0x48
  5c3a34:	e12fff38 	blx	r8
  5c3a38:	e59d3048 	ldr	r3, [sp, #72]
  5c3a3c:	e3530000 	cmp	r3, #0	; 0x0
  5c3a40:	0a000003 	beq	5c3a54 <_ZN16WeaponShopLayoutC1Ev+0x348>
  5c3a44:	e5932000 	ldr	r2, [r3]
  5c3a48:	e512000c 	ldr	r0, [r2, #-12]
  5c3a4c:	e0830000 	add	r0, r3, r0
  5c3a50:	ebf716e1 	bl	3895dc <_ZN6glitch21intrusive_ptr_releaseEPKNS_17IReferenceCountedE>
  5c3a54:	e7943007 	ldr	r3, [r4, r7]
  5c3a58:	e5d37000 	ldrb	r7, [r3]
  5c3a5c:	e3570000 	cmp	r7, #0	; 0x0
  5c3a60:	0a00002b 	beq	5c3b14 <_ZN16WeaponShopLayoutC1Ev+0x408>
  5c3a64:	e59f307c 	ldr	r3, [pc, #124]	; 5c3ae8 <_ZN16WeaponShopLayoutC1Ev+0x3dc>
  5c3a68:	e08f3003 	add	r3, pc, r3
  5c3a6c:	e5d33000 	ldrb	r3, [r3]
  5c3a70:	e3530000 	cmp	r3, #0	; 0x0
  5c3a74:	0a000078 	beq	5c3c5c <_ZN16WeaponShopLayoutC1Ev+0x550>
  5c3a78:	e7942006 	ldr	r2, [r4, r6]
  5c3a7c:	e1a00005 	mov	r0, r5
  5c3a80:	e59d1094 	ldr	r1, [sp, #148]
  5c3a84:	e59f3060 	ldr	r3, [pc, #96]	; 5c3aec <_ZN16WeaponShopLayoutC1Ev+0x3e0>
  5c3a88:	e5922000 	ldr	r2, [r2]
  5c3a8c:	e08f3003 	add	r3, pc, r3
  5c3a90:	e1510002 	cmp	r1, r2
  5c3a94:	e3a02001 	mov	r2, #1	; 0x1
  5c3a98:	e5c32000 	strb	r2, [r3]
  5c3a9c:	1a000080 	bne	5c3ca4 <_ZN16WeaponShopLayoutC1Ev+0x598>
  5c3aa0:	e28dd09c 	add	sp, sp, #156	; 0x9c
  5c3aa4:	ecbd8b06 	vldmia	sp!, {d8-d10}
  5c3aa8:	e8bd8ff0 	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
  5c3aac:	00000000 	.word	0x00000000
  5c3ab0:	42f00000 	.word	0x42f00000
  5c3ab4:	43c80000 	.word	0x43c80000
  5c3ab8:	42200000 	.word	0x42200000
  5c3abc:	43af0000 	.word	0x43af0000
  5c3ac0:	c2700000 	.word	0xc2700000
  5c3ac4:	008c1d80 	.word	0x008c1d80
  5c3ac8:	00004038 	.word	0x00004038
  5c3acc:	00001f5c 	.word	0x00001f5c
  5c3ad0:	00003d30 	.word	0x00003d30
  5c3ad4:	00000fe0 	.word	0x00000fe0
  5c3ad8:	007779bc 	.word	0x007779bc
  5c3adc:	00003600 	.word	0x00003600
  5c3ae0:	0078c904 	.word	0x0078c904
  5c3ae4:	00000618 	.word	0x00000618
  5c3ae8:	00a6ccd4 	.word	0x00a6ccd4
  5c3aec:	00a6ccb0 	.word	0x00a6ccb0
  5c3af0:	0078e178 	.word	0x0078e178
  5c3af4:	00004528 	.word	0x00004528
  5c3af8:	00003748 	.word	0x00003748
  5c3afc:	000047e0 	.word	0x000047e0
  5c3b00:	00766108 	.word	0x00766108
  5c3b04:	0078e308 	.word	0x0078e308
  5c3b08:	0076613c 	.word	0x0076613c
  5c3b0c:	c2200000 	.word	0xc2200000
  5c3b10:	00000000 	.word	0x00000000
  5c3b14:	e28da070 	add	sl, sp, #112	; 0x70
  5c3b18:	e1a01007 	mov	r1, r7
  5c3b1c:	e1a0000a 	mov	r0, sl
  5c3b20:	e5959004 	ldr	r9, [r5, #4]
  5c3b24:	eb0f5787 	bl	999948 <_ZN7gameswf15CharacterHandleC1EPNS_9CharacterE>
  5c3b28:	e51f2040 	ldr	r2, [pc, #-64]	; 5c3af0 <_ZN16WeaponShopLayoutC1Ev+0x3e4>
  5c3b2c:	e28d804c 	add	r8, sp, #76	; 0x4c
  5c3b30:	e1a01009 	mov	r1, r9
  5c3b34:	e1a0300a 	mov	r3, sl
  5c3b38:	e1a00008 	mov	r0, r8
  5c3b3c:	e08f2002 	add	r2, pc, r2
  5c3b40:	eb116bd2 	bl	a1ea90 <_ZN7gameswf8RenderFX4findEPKcNS_15CharacterHandleE>
  5c3b44:	e51f3058 	ldr	r3, [pc, #-88]	; 5c3af4 <_ZN16WeaponShopLayoutC1Ev+0x3e8>
  5c3b48:	e1a02005 	mov	r2, r5
  5c3b4c:	e1a00008 	mov	r0, r8
  5c3b50:	e7941003 	ldr	r1, [r4, r3]
  5c3b54:	eb0f5c00 	bl	99ab5c <_ZN7gameswf15CharacterHandle23registerDisplayCallbackEPFvRNS_11RenderStateEPvES3_>
  5c3b58:	e1a00008 	mov	r0, r8
  5c3b5c:	eb0f57a1 	bl	9999e8 <_ZN7gameswf15CharacterHandleD1Ev>
  5c3b60:	e1a0000a 	mov	r0, sl
  5c3b64:	eb0f579f 	bl	9999e8 <_ZN7gameswf15CharacterHandleD1Ev>
  5c3b68:	ed5f7a19 	flds	s15, [pc, #-100]
  5c3b6c:	ee688a27 	fmuls	s17, s16, s15
  5c3b70:	e595800c 	ldr	r8, [r5, #12]
  5c3b74:	e28d0018 	add	r0, sp, #24	; 0x18
  5c3b78:	e1a01008 	mov	r1, r8
  5c3b7c:	e5983000 	ldr	r3, [r8]
  5c3b80:	e593a07c 	ldr	sl, [r3, #124]
  5c3b84:	eefb7a0e 	fconsts	s15, #190
  5c3b88:	ee288a27 	fmuls	s16, s16, s15
  5c3b8c:	e1a0e00f 	mov	lr, pc
  5c3b90:	e593f06c 	ldr	pc, [r3, #108]
  5c3b94:	ed9d7a08 	flds	s14, [sp, #32]
  5c3b98:	eddd7a06 	flds	s15, [sp, #24]
  5c3b9c:	e28d100c 	add	r1, sp, #12	; 0xc
  5c3ba0:	e1a00008 	mov	r0, r8
  5c3ba4:	ee388a27 	fadds	s16, s16, s15
  5c3ba8:	eddd7a07 	flds	s15, [sp, #28]
  5c3bac:	ee788aa7 	fadds	s17, s17, s15
  5c3bb0:	ed5f7a2a 	flds	s15, [pc, #-168]
  5c3bb4:	ed8d8a03 	fsts	s16, [sp, #12]
  5c3bb8:	ee777a27 	fadds	s15, s14, s15
  5c3bbc:	edcd8a04 	fsts	s17, [sp, #16]
  5c3bc0:	edcd7a05 	fsts	s15, [sp, #20]
  5c3bc4:	e12fff3a 	blx	sl
  5c3bc8:	e595800c 	ldr	r8, [r5, #12]
  5c3bcc:	ebf73494 	bl	390e24 <_ZN13WeaponManager11getInstanceEv>
  5c3bd0:	ebfa2412 	bl	44cc20 <_ZN13WeaponManager15grabWeaponInfosEv>
  5c3bd4:	e5880700 	str	r0, [r8, #1792]
  5c3bd8:	ebf73491 	bl	390e24 <_ZN13WeaponManager11getInstanceEv>
  5c3bdc:	e595100c 	ldr	r1, [r5, #12]
  5c3be0:	e3a02001 	mov	r2, #1	; 0x1
  5c3be4:	e1a03007 	mov	r3, r7
  5c3be8:	e5911700 	ldr	r1, [r1, #1792]
  5c3bec:	ebfa2768 	bl	44d994 <_ZN13WeaponManager9addWeaponER11WeaponInfosib>
  5c3bf0:	e595000c 	ldr	r0, [r5, #12]
  5c3bf4:	ebfbcd90 	bl	4b723c <_ZNK6Player10getCustomsEv>
  5c3bf8:	e51f3108 	ldr	r3, [pc, #-264]	; 5c3af8 <_ZN16WeaponShopLayoutC1Ev+0x3ec>
  5c3bfc:	e7947003 	ldr	r7, [r4, r3]
  5c3c00:	e1a08000 	mov	r8, r0
  5c3c04:	e5970000 	ldr	r0, [r7]
  5c3c08:	ebfbcd8b 	bl	4b723c <_ZNK6Player10getCustomsEv>
  5c3c0c:	e5901010 	ldr	r1, [r0, #16]
  5c3c10:	e1a00008 	mov	r0, r8
  5c3c14:	ebfb0f54 	bl	48796c <_ZN13PlayerCustoms5EquipEP10CustomItem>
  5c3c18:	e595000c 	ldr	r0, [r5, #12]
  5c3c1c:	ebfbcd86 	bl	4b723c <_ZNK6Player10getCustomsEv>
  5c3c20:	e1a08000 	mov	r8, r0
  5c3c24:	e5970000 	ldr	r0, [r7]
  5c3c28:	ebfbcd83 	bl	4b723c <_ZNK6Player10getCustomsEv>
  5c3c2c:	e5901014 	ldr	r1, [r0, #20]
  5c3c30:	e1a00008 	mov	r0, r8
  5c3c34:	ebfb0f4c 	bl	48796c <_ZN13PlayerCustoms5EquipEP10CustomItem>
  5c3c38:	e595000c 	ldr	r0, [r5, #12]
  5c3c3c:	ebfbcd7e 	bl	4b723c <_ZNK6Player10getCustomsEv>
  5c3c40:	e1a08000 	mov	r8, r0
  5c3c44:	e5970000 	ldr	r0, [r7]
  5c3c48:	ebfbcd7b 	bl	4b723c <_ZNK6Player10getCustomsEv>
  5c3c4c:	e5901018 	ldr	r1, [r0, #24]
  5c3c50:	e1a00008 	mov	r0, r8
  5c3c54:	ebfb0f44 	bl	48796c <_ZN13PlayerCustoms5EquipEP10CustomItem>
  5c3c58:	eaffff81 	b	5c3a64 <_ZN16WeaponShopLayoutC1Ev+0x358>
  5c3c5c:	e51f2168 	ldr	r2, [pc, #-360]	; 5c3afc <_ZN16WeaponShopLayoutC1Ev+0x3f0>
  5c3c60:	e3073aec 	movw	r3, #31468	; 0x7aec
  5c3c64:	e3403001 	movt	r3, #1	; 0x1
  5c3c68:	e7942002 	ldr	r2, [r4, r2]
  5c3c6c:	e5922000 	ldr	r2, [r2]
  5c3c70:	e7920003 	ldr	r0, [r2, r3]
  5c3c74:	ebf89986 	bl	3ea294 <_ZN15ShopItemManager19MarkNewItemsUpdate3Ev>
  5c3c78:	eaffff7e 	b	5c3a78 <_ZN16WeaponShopLayoutC1Ev+0x36c>
  5c3c7c:	e51f0184 	ldr	r0, [pc, #-388]	; 5c3b00 <_ZN16WeaponShopLayoutC1Ev+0x3f4>
  5c3c80:	e3a010a6 	mov	r1, #166	; 0xa6
  5c3c84:	e51f2188 	ldr	r2, [pc, #-392]	; 5c3b04 <_ZN16WeaponShopLayoutC1Ev+0x3f8>
  5c3c88:	e51f3188 	ldr	r3, [pc, #-392]	; 5c3b08 <_ZN16WeaponShopLayoutC1Ev+0x3fc>
  5c3c8c:	e08f0000 	add	r0, pc, r0
  5c3c90:	e08f2002 	add	r2, pc, r2
  5c3c94:	e08f3003 	add	r3, pc, r3
  5c3c98:	ebf6b5b8 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  5c3c9c:	e598a004 	ldr	sl, [r8, #4]
  5c3ca0:	eaffff54 	b	5c39f8 <_ZN16WeaponShopLayoutC1Ev+0x2ec>
  5c3ca4:	ebf6b360 	bl	370a2c <_ZN3glf11GlobalsBaseD1Ev-0xb1c>
