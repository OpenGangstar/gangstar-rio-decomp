/* _ZN6Weapon4LoadERKN7Structs6WeaponE
 * Weapon::Load(Structs::Weapon const&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 15272
 * Address: 0x004457e4  Size: 0xe38
 * Instruction mode: ARM
 * Gameplay area: combat
 * Component: unassigned
 * Attribution evidence: symbol scope:Weapon
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 15272
 * Status: analysis listing
 */

004457e4 <_ZN6Weapon4LoadERKN7Structs6WeaponE>:
  4457e4:	e92d4ff0 	push	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
  4457e8:	e1a04000 	mov	r4, r0
  4457ec:	e24dd06c 	sub	sp, sp, #108	; 0x6c
  4457f0:	e3a02000 	mov	r2, #0	; 0x0
  4457f4:	e1a05001 	mov	r5, r1
  4457f8:	ebfe1546 	bl	3cad18 <_ZN11LevelObject4LoadERKN7Structs15GameObjectBasicEPN6glitch7collada15CColladaFactoryE>
  4457fc:	e5943024 	ldr	r3, [r4, #36]
  445800:	e59f74f4 	ldr	r7, [pc, #1268]	; 445cfc <_ZN6Weapon4LoadERKN7Structs6WeaponE+0x518>
  445804:	e3530000 	cmp	r3, #0	; 0x0
  445808:	e08f7007 	add	r7, pc, r7
  44580c:	0a00001d 	beq	445888 <_ZN6Weapon4LoadERKN7Structs6WeaponE+0xa4>
  445810:	e59f34e8 	ldr	r3, [pc, #1256]	; 445d00 <_ZN6Weapon4LoadERKN7Structs6WeaponE+0x51c>
  445814:	e7970003 	ldr	r0, [r7, r3]
  445818:	ebfea276 	bl	3ee1f8 <_ZN5World13GetObjectRootEv>
  44581c:	e5943024 	ldr	r3, [r4, #36]
  445820:	e3530000 	cmp	r3, #0	; 0x0
  445824:	e5902000 	ldr	r2, [r0]
  445828:	e1a06000 	mov	r6, r0
  44582c:	e5928074 	ldr	r8, [r2, #116]
  445830:	e58d3050 	str	r3, [sp, #80]
  445834:	0a000005 	beq	445850 <_ZN6Weapon4LoadERKN7Structs6WeaponE+0x6c>
  445838:	e5932000 	ldr	r2, [r3]
  44583c:	e3a01001 	mov	r1, #1	; 0x1
  445840:	e512000c 	ldr	r0, [r2, #-12]
  445844:	e2800004 	add	r0, r0, #4	; 0x4
  445848:	e0830000 	add	r0, r3, r0
  44584c:	ebfd04fb 	bl	386c40 <__aeabi_uwrite8+0x610>
  445850:	e1a00006 	mov	r0, r6
  445854:	e28d1050 	add	r1, sp, #80	; 0x50
  445858:	e12fff38 	blx	r8
  44585c:	e59d6050 	ldr	r6, [sp, #80]
  445860:	e3560000 	cmp	r6, #0	; 0x0
  445864:	0a000007 	beq	445888 <_ZN6Weapon4LoadERKN7Structs6WeaponE+0xa4>
  445868:	e5963000 	ldr	r3, [r6]
  44586c:	e3a01001 	mov	r1, #1	; 0x1
  445870:	e513a00c 	ldr	sl, [r3, #-12]
  445874:	e086800a 	add	r8, r6, sl
  445878:	e2880004 	add	r0, r8, #4	; 0x4
  44587c:	ebfd04fd 	bl	386c78 <__aeabi_uwrite8+0x648>
  445880:	e3500000 	cmp	r0, #0	; 0x0
  445884:	0a000275 	beq	446260 <_ZN6Weapon4LoadERKN7Structs6WeaponE+0xa7c>
  445888:	e5953104 	ldr	r3, [r5, #260]
  44588c:	e5843080 	str	r3, [r4, #128]
  445890:	e59530f8 	ldr	r3, [r5, #248]
  445894:	e5843084 	str	r3, [r4, #132]
  445898:	e59530fc 	ldr	r3, [r5, #252]
  44589c:	e58430d4 	str	r3, [r4, #212]
  4458a0:	e5953088 	ldr	r3, [r5, #136]
  4458a4:	e5843150 	str	r3, [r4, #336]
  4458a8:	e595306c 	ldr	r3, [r5, #108]
  4458ac:	e5843088 	str	r3, [r4, #136]
  4458b0:	e59520a0 	ldr	r2, [r5, #160]
  4458b4:	e584208c 	str	r2, [r4, #140]
  4458b8:	edd57a3d 	flds	s15, [r5, #244]
  4458bc:	eef87ae7 	fsitos	s15, s15
  4458c0:	edc47a25 	fsts	s15, [r4, #148]
  4458c4:	e5952068 	ldr	r2, [r5, #104]
  4458c8:	e584309c 	str	r3, [r4, #156]
  4458cc:	e5842098 	str	r2, [r4, #152]
  4458d0:	e59530d8 	ldr	r3, [r5, #216]
  4458d4:	e58430a0 	str	r3, [r4, #160]
  4458d8:	edd57a2e 	flds	s15, [r5, #184]
  4458dc:	eef87ae7 	fsitos	s15, s15
  4458e0:	edc47a2b 	fsts	s15, [r4, #172]
  4458e4:	edc47a29 	fsts	s15, [r4, #164]
  4458e8:	ed957a29 	flds	s14, [r5, #164]
  4458ec:	eeb87ac7 	fsitos	s14, s14
  4458f0:	eef47ac7 	fcmpes	s15, s14
  4458f4:	ed847a2c 	fsts	s14, [r4, #176]
  4458f8:	eef1fa10 	fmstat
  4458fc:	ceb07a67 	fcpysgt	s14, s15
  445900:	cdc47a2c 	fstsgt	s15, [r4, #176]
  445904:	ee777a67 	fsubs	s15, s14, s15
  445908:	eef57a40 	fcmpzs	s15
  44590c:	eef1fa10 	fmstat
  445910:	1d957a3b 	fldsne	s14, [r5, #236]
  445914:	1eb87ac7 	fsitosne	s14, s14
  445918:	0ddf7af6 	fldseq	s15, [pc, #984]
  44591c:	1ec77a27 	fdivsne	s15, s14, s15
  445920:	edc47a2d 	fsts	s15, [r4, #180]
  445924:	e5953070 	ldr	r3, [r5, #112]
  445928:	e3530000 	cmp	r3, #0	; 0x0
  44592c:	1e073a10 	fmsrne	s14, r3
  445930:	0ddf7af0 	fldseq	s15, [pc, #960]
  445934:	1ef87ac7 	fsitosne	s15, s14
  445938:	1eb77a00 	fconstsne	s14, #112
  44593c:	1ec77a27 	fdivsne	s15, s14, s15
  445940:	edc47a2e 	fsts	s15, [r4, #184]
  445944:	e59530c8 	ldr	r3, [r5, #200]
  445948:	e1a01003 	mov	r1, r3
  44594c:	e58430c0 	str	r3, [r4, #192]
  445950:	e5950080 	ldr	r0, [r5, #128]
  445954:	ebfceef5 	bl	381530 <__aeabi_idiv>
  445958:	e58400c4 	str	r0, [r4, #196]
  44595c:	e59530e8 	ldr	r3, [r5, #232]
  445960:	e58430c8 	str	r3, [r4, #200]
  445964:	e595308c 	ldr	r3, [r5, #140]
  445968:	e58430cc 	str	r3, [r4, #204]
  44596c:	e5953090 	ldr	r3, [r5, #144]
  445970:	e584306c 	str	r3, [r4, #108]
  445974:	e595309c 	ldr	r3, [r5, #156]
  445978:	e5843070 	str	r3, [r4, #112]
  44597c:	e5953078 	ldr	r3, [r5, #120]
  445980:	e5843074 	str	r3, [r4, #116]
  445984:	e595307c 	ldr	r3, [r5, #124]
  445988:	e5843078 	str	r3, [r4, #120]
  44598c:	e5953098 	ldr	r3, [r5, #152]
  445990:	e584307c 	str	r3, [r4, #124]
  445994:	e5953100 	ldr	r3, [r5, #256]
  445998:	e58430f8 	str	r3, [r4, #248]
  44599c:	edd57a42 	flds	s15, [r5, #264]
  4459a0:	eef87ae7 	fsitos	s15, s15
  4459a4:	edc47a63 	fsts	s15, [r4, #396]
  4459a8:	edd57a34 	flds	s15, [r5, #208]
  4459ac:	eef87ae7 	fsitos	s15, s15
  4459b0:	e5949108 	ldr	r9, [r4, #264]
  4459b4:	edc47a64 	fsts	s15, [r4, #400]
  4459b8:	edd57a33 	flds	s15, [r5, #204]
  4459bc:	eef87ae7 	fsitos	s15, s15
  4459c0:	edc47a65 	fsts	s15, [r4, #404]
  4459c4:	edd57a38 	flds	s15, [r5, #224]
  4459c8:	eef87ae7 	fsitos	s15, s15
  4459cc:	edc47a66 	fsts	s15, [r4, #408]
  4459d0:	edd57a35 	flds	s15, [r5, #212]
  4459d4:	eef87ae7 	fsitos	s15, s15
  4459d8:	edc47a67 	fsts	s15, [r4, #412]
  4459dc:	e5953064 	ldr	r3, [r5, #100]
  4459e0:	e58430d0 	str	r3, [r4, #208]
  4459e4:	e5953084 	ldr	r3, [r5, #132]
  4459e8:	e58430d8 	str	r3, [r4, #216]
  4459ec:	e59530ac 	ldr	r3, [r5, #172]
  4459f0:	e58430e0 	str	r3, [r4, #224]
  4459f4:	e59530a8 	ldr	r3, [r5, #168]
  4459f8:	e58430e4 	str	r3, [r4, #228]
  4459fc:	e59530b0 	ldr	r3, [r5, #176]
  445a00:	e58430ec 	str	r3, [r4, #236]
  445a04:	e59530b4 	ldr	r3, [r5, #180]
  445a08:	e58430f0 	str	r3, [r4, #240]
  445a0c:	e595a0e4 	ldr	sl, [r5, #228]
  445a10:	e159000a 	cmp	r9, sl
  445a14:	0a000266 	beq	4463b4 <_ZN6Weapon4LoadERKN7Structs6WeaponE+0xbd0>
  445a18:	e24aa00c 	sub	sl, sl, #12	; 0xc
  445a1c:	e59a3008 	ldr	r3, [sl, #8]
  445a20:	e3530000 	cmp	r3, #0	; 0x0
  445a24:	ba00023d 	blt	446320 <_ZN6Weapon4LoadERKN7Structs6WeaponE+0xb3c>
  445a28:	e59f831c 	ldr	r8, [pc, #796]	; 445d4c <_ZN6Weapon4LoadERKN7Structs6WeaponE+0x568>
  445a2c:	e7976008 	ldr	r6, [r7, r8]
  445a30:	e15a0006 	cmp	sl, r6
  445a34:	1a0002ba 	bne	446524 <_ZN6Weapon4LoadERKN7Structs6WeaponE+0xd40>
  445a38:	e28aa00c 	add	sl, sl, #12	; 0xc
  445a3c:	e249900c 	sub	r9, r9, #12	; 0xc
  445a40:	e1590006 	cmp	r9, r6
  445a44:	1a000295 	bne	4464a0 <_ZN6Weapon4LoadERKN7Structs6WeaponE+0xcbc>
  445a48:	e584a108 	str	sl, [r4, #264]
  445a4c:	e594910c 	ldr	r9, [r4, #268]
  445a50:	e595a0f0 	ldr	sl, [r5, #240]
  445a54:	e159000a 	cmp	r9, sl
  445a58:	0a00000a 	beq	445a88 <_ZN6Weapon4LoadERKN7Structs6WeaponE+0x2a4>
  445a5c:	e24aa00c 	sub	sl, sl, #12	; 0xc
  445a60:	e59a3008 	ldr	r3, [sl, #8]
  445a64:	e3530000 	cmp	r3, #0	; 0x0
  445a68:	ba00024a 	blt	446398 <_ZN6Weapon4LoadERKN7Structs6WeaponE+0xbb4>
  445a6c:	e156000a 	cmp	r6, sl
  445a70:	1a0002a1 	bne	4464fc <_ZN6Weapon4LoadERKN7Structs6WeaponE+0xd18>
  445a74:	e28aa00c 	add	sl, sl, #12	; 0xc
  445a78:	e249900c 	sub	r9, r9, #12	; 0xc
  445a7c:	e1560009 	cmp	r6, r9
  445a80:	1a000274 	bne	446458 <_ZN6Weapon4LoadERKN7Structs6WeaponE+0xc74>
  445a84:	e584a10c 	str	sl, [r4, #268]
  445a88:	e5949110 	ldr	r9, [r4, #272]
  445a8c:	e595a0dc 	ldr	sl, [r5, #220]
  445a90:	e159000a 	cmp	r9, sl
  445a94:	0a00000a 	beq	445ac4 <_ZN6Weapon4LoadERKN7Structs6WeaponE+0x2e0>
  445a98:	e24aa00c 	sub	sl, sl, #12	; 0xc
  445a9c:	e59a3008 	ldr	r3, [sl, #8]
  445aa0:	e3530000 	cmp	r3, #0	; 0x0
  445aa4:	ba00022d 	blt	446360 <_ZN6Weapon4LoadERKN7Structs6WeaponE+0xb7c>
  445aa8:	e156000a 	cmp	r6, sl
  445aac:	1a000297 	bne	446510 <_ZN6Weapon4LoadERKN7Structs6WeaponE+0xd2c>
  445ab0:	e28aa00c 	add	sl, sl, #12	; 0xc
  445ab4:	e249900c 	sub	r9, r9, #12	; 0xc
  445ab8:	e1560009 	cmp	r6, r9
  445abc:	1a00025c 	bne	446434 <_ZN6Weapon4LoadERKN7Structs6WeaponE+0xc50>
  445ac0:	e584a110 	str	sl, [r4, #272]
  445ac4:	e5949114 	ldr	r9, [r4, #276]
  445ac8:	e595a0bc 	ldr	sl, [r5, #188]
  445acc:	e159000a 	cmp	r9, sl
  445ad0:	0a00000a 	beq	445b00 <_ZN6Weapon4LoadERKN7Structs6WeaponE+0x31c>
  445ad4:	e24aa00c 	sub	sl, sl, #12	; 0xc
  445ad8:	e59a3008 	ldr	r3, [sl, #8]
  445adc:	e3530000 	cmp	r3, #0	; 0x0
  445ae0:	ba000225 	blt	44637c <_ZN6Weapon4LoadERKN7Structs6WeaponE+0xb98>
  445ae4:	e156000a 	cmp	r6, sl
  445ae8:	1a000292 	bne	446538 <_ZN6Weapon4LoadERKN7Structs6WeaponE+0xd54>
  445aec:	e28aa00c 	add	sl, sl, #12	; 0xc
  445af0:	e249900c 	sub	r9, r9, #12	; 0xc
  445af4:	e1560009 	cmp	r6, r9
  445af8:	1a000244 	bne	446410 <_ZN6Weapon4LoadERKN7Structs6WeaponE+0xc2c>
  445afc:	e584a114 	str	sl, [r4, #276]
  445b00:	e5949118 	ldr	r9, [r4, #280]
  445b04:	e595a0c0 	ldr	sl, [r5, #192]
  445b08:	e159000a 	cmp	r9, sl
  445b0c:	0a00000a 	beq	445b3c <_ZN6Weapon4LoadERKN7Structs6WeaponE+0x358>
  445b10:	e24aa00c 	sub	sl, sl, #12	; 0xc
  445b14:	e59a3008 	ldr	r3, [sl, #8]
  445b18:	e3530000 	cmp	r3, #0	; 0x0
  445b1c:	ba000208 	blt	446344 <_ZN6Weapon4LoadERKN7Structs6WeaponE+0xb60>
  445b20:	e156000a 	cmp	r6, sl
  445b24:	1a00026f 	bne	4464e8 <_ZN6Weapon4LoadERKN7Structs6WeaponE+0xd04>
  445b28:	e28aa00c 	add	sl, sl, #12	; 0xc
  445b2c:	e249900c 	sub	r9, r9, #12	; 0xc
  445b30:	e1560009 	cmp	r6, r9
  445b34:	1a000250 	bne	44647c <_ZN6Weapon4LoadERKN7Structs6WeaponE+0xc98>
  445b38:	e584a118 	str	sl, [r4, #280]
  445b3c:	e594911c 	ldr	r9, [r4, #284]
  445b40:	e595a0c4 	ldr	sl, [r5, #196]
  445b44:	e159000a 	cmp	r9, sl
  445b48:	0a00000a 	beq	445b78 <_ZN6Weapon4LoadERKN7Structs6WeaponE+0x394>
  445b4c:	e24aa00c 	sub	sl, sl, #12	; 0xc
  445b50:	e59a3008 	ldr	r3, [sl, #8]
  445b54:	e3530000 	cmp	r3, #0	; 0x0
  445b58:	ba0001e9 	blt	446304 <_ZN6Weapon4LoadERKN7Structs6WeaponE+0xb20>
  445b5c:	e156000a 	cmp	r6, sl
  445b60:	1a000279 	bne	44654c <_ZN6Weapon4LoadERKN7Structs6WeaponE+0xd68>
  445b64:	e28aa00c 	add	sl, sl, #12	; 0xc
  445b68:	e249900c 	sub	r9, r9, #12	; 0xc
  445b6c:	e1560009 	cmp	r6, r9
  445b70:	1a000253 	bne	4464c4 <_ZN6Weapon4LoadERKN7Structs6WeaponE+0xce0>
  445b74:	e584a11c 	str	sl, [r4, #284]
  445b78:	e5949024 	ldr	r9, [r4, #36]
  445b7c:	e3a03000 	mov	r3, #0	; 0x0
  445b80:	e5d52074 	ldrb	r2, [r5, #116]
  445b84:	e1590003 	cmp	r9, r3
  445b88:	e584315c 	str	r3, [r4, #348]
  445b8c:	e5843164 	str	r3, [r4, #356]
  445b90:	e5c4214c 	strb	r2, [r4, #332]
  445b94:	0a00004b 	beq	445cc8 <_ZN6Weapon4LoadERKN7Structs6WeaponE+0x4e4>
  445b98:	e28da068 	add	sl, sp, #104	; 0x68
  445b9c:	e3a01001 	mov	r1, #1	; 0x1
  445ba0:	e284bf57 	add	fp, r4, #348	; 0x15c
  445ba4:	e52a901c 	str	r9, [sl, #-28]!
  445ba8:	e5993000 	ldr	r3, [r9]
  445bac:	e513000c 	ldr	r0, [r3, #-12]
  445bb0:	e2800004 	add	r0, r0, #4	; 0x4
  445bb4:	e0890000 	add	r0, r9, r0
  445bb8:	ebfd0420 	bl	386c40 <__aeabi_uwrite8+0x610>
  445bbc:	e1a0300a 	mov	r3, sl
  445bc0:	e1a00004 	mov	r0, r4
  445bc4:	e1a01009 	mov	r1, r9
  445bc8:	e1a0200b 	mov	r2, fp
  445bcc:	eb0003d8 	bl	446b34 <_ZN6Weapon15loadWeaponFlashEPN6glitch5scene10ISceneNodeERPNS1_19ITimelineControllerEN5boost13intrusive_ptrIS2_EE>
  445bd0:	e59d304c 	ldr	r3, [sp, #76]
  445bd4:	e3530000 	cmp	r3, #0	; 0x0
  445bd8:	0a000003 	beq	445bec <_ZN6Weapon4LoadERKN7Structs6WeaponE+0x408>
  445bdc:	e5932000 	ldr	r2, [r3]
  445be0:	e512000c 	ldr	r0, [r2, #-12]
  445be4:	e0830000 	add	r0, r3, r0
  445be8:	ebfd0e7b 	bl	3895dc <_ZN6glitch21intrusive_ptr_releaseEPKNS_17IReferenceCountedE>
  445bec:	e5941024 	ldr	r1, [r4, #36]
  445bf0:	e284af5a 	add	sl, r4, #360	; 0x168
  445bf4:	e3510000 	cmp	r1, #0	; 0x0
  445bf8:	0a0001b7 	beq	4462dc <_ZN6Weapon4LoadERKN7Structs6WeaponE+0xaf8>
  445bfc:	e59f2100 	ldr	r2, [pc, #256]	; 445d04 <_ZN6Weapon4LoadERKN7Structs6WeaponE+0x520>
  445c00:	e28d0048 	add	r0, sp, #72	; 0x48
  445c04:	e08f2002 	add	r2, pc, r2
  445c08:	eb094b6c 	bl	6989c0 <_ZN6glitch5scene10ISceneNode19getSceneNodeFromUIDEPKc>
  445c0c:	e1a0000a 	mov	r0, sl
  445c10:	e59d1048 	ldr	r1, [sp, #72]
  445c14:	ebfec59e 	bl	3f7294 <_ZN5boost13intrusive_ptrIN6glitch5scene10ISceneNodeEEaSEPS3_>
  445c18:	e59d3048 	ldr	r3, [sp, #72]
  445c1c:	e3530000 	cmp	r3, #0	; 0x0
  445c20:	0a000003 	beq	445c34 <_ZN6Weapon4LoadERKN7Structs6WeaponE+0x450>
  445c24:	e5932000 	ldr	r2, [r3]
  445c28:	e512000c 	ldr	r0, [r2, #-12]
  445c2c:	e0830000 	add	r0, r3, r0
  445c30:	ebfd0e69 	bl	3895dc <_ZN6glitch21intrusive_ptr_releaseEPKNS_17IReferenceCountedE>
  445c34:	e59f20cc 	ldr	r2, [pc, #204]	; 445d08 <_ZN6Weapon4LoadERKN7Structs6WeaponE+0x524>
  445c38:	e28d0044 	add	r0, sp, #68	; 0x44
  445c3c:	e5941024 	ldr	r1, [r4, #36]
  445c40:	e08f2002 	add	r2, pc, r2
  445c44:	eb094b5d 	bl	6989c0 <_ZN6glitch5scene10ISceneNode19getSceneNodeFromUIDEPKc>
  445c48:	e2840e17 	add	r0, r4, #368	; 0x170
  445c4c:	e59d1044 	ldr	r1, [sp, #68]
  445c50:	ebfec58f 	bl	3f7294 <_ZN5boost13intrusive_ptrIN6glitch5scene10ISceneNodeEEaSEPS3_>
  445c54:	e59d3044 	ldr	r3, [sp, #68]
  445c58:	e3530000 	cmp	r3, #0	; 0x0
  445c5c:	0a000003 	beq	445c70 <_ZN6Weapon4LoadERKN7Structs6WeaponE+0x48c>
  445c60:	e5932000 	ldr	r2, [r3]
  445c64:	e512000c 	ldr	r0, [r2, #-12]
  445c68:	e0830000 	add	r0, r3, r0
  445c6c:	ebfd0e5a 	bl	3895dc <_ZN6glitch21intrusive_ptr_releaseEPKNS_17IReferenceCountedE>
  445c70:	e1a00004 	mov	r0, r4
  445c74:	eb0010ad 	bl	449f30 <_ZNK6Weapon16isVehicleMountedEv>
  445c78:	e2501000 	subs	r1, r0, #0	; 0x0
  445c7c:	0a0000eb 	beq	446030 <_ZN6Weapon4LoadERKN7Structs6WeaponE+0x84c>
  445c80:	e59f2084 	ldr	r2, [pc, #132]	; 445d0c <_ZN6Weapon4LoadERKN7Structs6WeaponE+0x528>
  445c84:	e28d0040 	add	r0, sp, #64	; 0x40
  445c88:	e5941024 	ldr	r1, [r4, #36]
  445c8c:	e08f2002 	add	r2, pc, r2
  445c90:	eb094b4a 	bl	6989c0 <_ZN6glitch5scene10ISceneNode19getSceneNodeFromUIDEPKc>
  445c94:	e2840f5d 	add	r0, r4, #372	; 0x174
  445c98:	e59d1040 	ldr	r1, [sp, #64]
  445c9c:	ebfec57c 	bl	3f7294 <_ZN5boost13intrusive_ptrIN6glitch5scene10ISceneNodeEEaSEPS3_>
  445ca0:	e59d3040 	ldr	r3, [sp, #64]
  445ca4:	e3530000 	cmp	r3, #0	; 0x0
  445ca8:	0a0000e2 	beq	446038 <_ZN6Weapon4LoadERKN7Structs6WeaponE+0x854>
  445cac:	e5932000 	ldr	r2, [r3]
  445cb0:	e512000c 	ldr	r0, [r2, #-12]
  445cb4:	e0830000 	add	r0, r3, r0
  445cb8:	ebfd0e47 	bl	3895dc <_ZN6glitch21intrusive_ptr_releaseEPKNS_17IReferenceCountedE>
  445cbc:	e5943050 	ldr	r3, [r4, #80]
  445cc0:	e3530050 	cmp	r3, #80	; 0x50
  445cc4:	0a0000de 	beq	446044 <_ZN6Weapon4LoadERKN7Structs6WeaponE+0x860>
  445cc8:	e1a00004 	mov	r0, r4
  445ccc:	eb001040 	bl	449dd4 <_ZNK6Weapon8isDoubleEv>
  445cd0:	e3500000 	cmp	r0, #0	; 0x0
  445cd4:	0a00009e 	beq	445f54 <_ZN6Weapon4LoadERKN7Structs6WeaponE+0x770>
  445cd8:	e59f3030 	ldr	r3, [pc, #48]	; 445d10 <_ZN6Weapon4LoadERKN7Structs6WeaponE+0x52c>
  445cdc:	e595a030 	ldr	sl, [r5, #48]
  445ce0:	e7979003 	ldr	r9, [r7, r3]
  445ce4:	e599b000 	ldr	fp, [r9]
  445ce8:	e21bb001 	ands	fp, fp, #1	; 0x1
  445cec:	0a000168 	beq	446294 <_ZN6Weapon4LoadERKN7Structs6WeaponE+0xab0>
  445cf0:	e59f503c 	ldr	r5, [pc, #60]	; 445d34 <_ZN6Weapon4LoadERKN7Structs6WeaponE+0x550>
  445cf4:	ea000021 	b	445d80 <_ZN6Weapon4LoadERKN7Structs6WeaponE+0x59c>
  445cf8:	00000000 	.word	0x00000000
  445cfc:	00a3fc9c 	.word	0x00a3fc9c
  445d00:	000025b4 	.word	0x000025b4
  445d04:	008f0d14 	.word	0x008f0d14
  445d08:	008f0ce8 	.word	0x008f0ce8
  445d0c:	008f0cb4 	.word	0x008f0cb4
  445d10:	00000f54 	.word	0x00000f54
  445d14:	008f0b04 	.word	0x008f0b04
  445d18:	008f09f4 	.word	0x008f09f4
  445d1c:	008f0a3c 	.word	0x008f0a3c
  445d20:	00004b4c 	.word	0x00004b4c
  445d24:	008f08f0 	.word	0x008f08f0
  445d28:	008f08c4 	.word	0x008f08c4
  445d2c:	008f08a8 	.word	0x008f08a8
  445d30:	008f0878 	.word	0x008f0878
  445d34:	00004470 	.word	0x00004470
  445d38:	000045e4 	.word	0x000045e4
  445d3c:	00001838 	.word	0x00001838
  445d40:	008e3aa8 	.word	0x008e3aa8
  445d44:	008f0c80 	.word	0x008f0c80
  445d48:	008e3adc 	.word	0x008e3adc
  445d4c:	000041b8 	.word	0x000041b8
  445d50:	008e39c4 	.word	0x008e39c4
  445d54:	008f0b9c 	.word	0x008f0b9c
  445d58:	008e39f8 	.word	0x008e39f8
  445d5c:	008e399c 	.word	0x008e399c
  445d60:	008f0b74 	.word	0x008f0b74
  445d64:	008e39d0 	.word	0x008e39d0
  445d68:	008e3824 	.word	0x008e3824
  445d6c:	008f0a6c 	.word	0x008f0a6c
  445d70:	008e3858 	.word	0x008e3858
  445d74:	008e37fc 	.word	0x008e37fc
  445d78:	008f0a44 	.word	0x008f0a44
  445d7c:	008e3830 	.word	0x008e3830
  445d80:	e7972005 	ldr	r2, [r7, r5]
  445d84:	e1a0100a 	mov	r1, sl
  445d88:	e28d0034 	add	r0, sp, #52	; 0x34
  445d8c:	ebfd2d55 	bl	3912e8 <_Z14ConstructScenePKcPN6glitch7collada15CColladaFactoryE>
  445d90:	e59d5034 	ldr	r5, [sp, #52]
  445d94:	e3550000 	cmp	r5, #0	; 0x0
  445d98:	0a000005 	beq	445db4 <_ZN6Weapon4LoadERKN7Structs6WeaponE+0x5d0>
  445d9c:	e5953000 	ldr	r3, [r5]
  445da0:	e3a01001 	mov	r1, #1	; 0x1
  445da4:	e513000c 	ldr	r0, [r3, #-12]
  445da8:	e2800004 	add	r0, r0, #4	; 0x4
  445dac:	e0850000 	add	r0, r5, r0
  445db0:	ebfd03a2 	bl	386c40 <__aeabi_uwrite8+0x610>
  445db4:	e5943160 	ldr	r3, [r4, #352]
  445db8:	e5845160 	str	r5, [r4, #352]
  445dbc:	e3530000 	cmp	r3, #0	; 0x0
  445dc0:	0a000003 	beq	445dd4 <_ZN6Weapon4LoadERKN7Structs6WeaponE+0x5f0>
  445dc4:	e5932000 	ldr	r2, [r3]
  445dc8:	e512000c 	ldr	r0, [r2, #-12]
  445dcc:	e0830000 	add	r0, r3, r0
  445dd0:	ebfd0e01 	bl	3895dc <_ZN6glitch21intrusive_ptr_releaseEPKNS_17IReferenceCountedE>
  445dd4:	e59d3034 	ldr	r3, [sp, #52]
  445dd8:	e3530000 	cmp	r3, #0	; 0x0
  445ddc:	0a000003 	beq	445df0 <_ZN6Weapon4LoadERKN7Structs6WeaponE+0x60c>
  445de0:	e5932000 	ldr	r2, [r3]
  445de4:	e512000c 	ldr	r0, [r2, #-12]
  445de8:	e0830000 	add	r0, r3, r0
  445dec:	ebfd0dfa 	bl	3895dc <_ZN6glitch21intrusive_ptr_releaseEPKNS_17IReferenceCountedE>
  445df0:	e5943024 	ldr	r3, [r4, #36]
  445df4:	e3530000 	cmp	r3, #0	; 0x0
  445df8:	0a000007 	beq	445e1c <_ZN6Weapon4LoadERKN7Structs6WeaponE+0x638>
  445dfc:	e5942008 	ldr	r2, [r4, #8]
  445e00:	e3120002 	tst	r2, #2	; 0x2
  445e04:	0a000004 	beq	445e1c <_ZN6Weapon4LoadERKN7Structs6WeaponE+0x638>
  445e08:	e1a00003 	mov	r0, r3
  445e0c:	e3a01001 	mov	r1, #1	; 0x1
  445e10:	e5933000 	ldr	r3, [r3]
  445e14:	e1a0e00f 	mov	lr, pc
  445e18:	e593f054 	ldr	pc, [r3, #84]
  445e1c:	e5940160 	ldr	r0, [r4, #352]
  445e20:	e3500000 	cmp	r0, #0	; 0x0
  445e24:	0a00016f 	beq	4463e8 <_ZN6Weapon4LoadERKN7Structs6WeaponE+0xc04>
  445e28:	e3a01000 	mov	r1, #0	; 0x0
  445e2c:	e284af59 	add	sl, r4, #356	; 0x164
  445e30:	eb094bb2 	bl	698d00 <_ZN6glitch5scene10ISceneNode22updateAbsolutePositionEb>
  445e34:	e5945160 	ldr	r5, [r4, #352]
  445e38:	e3550000 	cmp	r5, #0	; 0x0
  445e3c:	e58d5030 	str	r5, [sp, #48]
  445e40:	0a000005 	beq	445e5c <_ZN6Weapon4LoadERKN7Structs6WeaponE+0x678>
  445e44:	e5953000 	ldr	r3, [r5]
  445e48:	e3a01001 	mov	r1, #1	; 0x1
  445e4c:	e513000c 	ldr	r0, [r3, #-12]
  445e50:	e2800004 	add	r0, r0, #4	; 0x4
  445e54:	e0850000 	add	r0, r5, r0
  445e58:	ebfd0378 	bl	386c40 <__aeabi_uwrite8+0x610>
  445e5c:	e28d3030 	add	r3, sp, #48	; 0x30
  445e60:	e1a01005 	mov	r1, r5
  445e64:	e1a0200a 	mov	r2, sl
  445e68:	e1a00004 	mov	r0, r4
  445e6c:	eb000330 	bl	446b34 <_ZN6Weapon15loadWeaponFlashEPN6glitch5scene10ISceneNodeERPNS1_19ITimelineControllerEN5boost13intrusive_ptrIS2_EE>
  445e70:	e59d3030 	ldr	r3, [sp, #48]
  445e74:	e3530000 	cmp	r3, #0	; 0x0
  445e78:	0a000003 	beq	445e8c <_ZN6Weapon4LoadERKN7Structs6WeaponE+0x6a8>
  445e7c:	e5932000 	ldr	r2, [r3]
  445e80:	e512000c 	ldr	r0, [r2, #-12]
  445e84:	e0830000 	add	r0, r3, r0
  445e88:	ebfd0dd3 	bl	3895dc <_ZN6glitch21intrusive_ptr_releaseEPKNS_17IReferenceCountedE>
  445e8c:	e5943160 	ldr	r3, [r4, #352]
  445e90:	e3530000 	cmp	r3, #0	; 0x0
  445e94:	e58d302c 	str	r3, [sp, #44]
  445e98:	0a000005 	beq	445eb4 <_ZN6Weapon4LoadERKN7Structs6WeaponE+0x6d0>
  445e9c:	e5932000 	ldr	r2, [r3]
  445ea0:	e3a01001 	mov	r1, #1	; 0x1
  445ea4:	e512000c 	ldr	r0, [r2, #-12]
  445ea8:	e2800004 	add	r0, r0, #4	; 0x4
  445eac:	e0830000 	add	r0, r3, r0
  445eb0:	ebfd0362 	bl	386c40 <__aeabi_uwrite8+0x610>
  445eb4:	e51f11a8 	ldr	r1, [pc, #-424]	; 445d14 <_ZN6Weapon4LoadERKN7Structs6WeaponE+0x530>
  445eb8:	e28d5028 	add	r5, sp, #40	; 0x28
  445ebc:	e28d2064 	add	r2, sp, #100	; 0x64
  445ec0:	e1a00005 	mov	r0, r5
  445ec4:	e08f1001 	add	r1, pc, r1
  445ec8:	eb20a293 	bl	c6e91c <_ZN4glot18TrackingConnection8sendDataEbPKc+0x367e0>
  445ecc:	e1a01005 	mov	r1, r5
  445ed0:	e28d002c 	add	r0, sp, #44	; 0x2c
  445ed4:	ebff66b7 	bl	41f9b8 <_ZN11Application27setDefaultMaterialTechniqueEN5boost13intrusive_ptrIN6glitch5scene10ISceneNodeEEESs>
  445ed8:	e51f31c0 	ldr	r3, [pc, #-448]	; 445d20 <_ZN6Weapon4LoadERKN7Structs6WeaponE+0x53c>
  445edc:	e59d5028 	ldr	r5, [sp, #40]
  445ee0:	e7973003 	ldr	r3, [r7, r3]
  445ee4:	e245500c 	sub	r5, r5, #12	; 0xc
  445ee8:	e1550003 	cmp	r5, r3
  445eec:	1a0001c1 	bne	4465f8 <_ZN6Weapon4LoadERKN7Structs6WeaponE+0xe14>
  445ef0:	e59d302c 	ldr	r3, [sp, #44]
  445ef4:	e3530000 	cmp	r3, #0	; 0x0
  445ef8:	0a000003 	beq	445f0c <_ZN6Weapon4LoadERKN7Structs6WeaponE+0x728>
  445efc:	e5932000 	ldr	r2, [r3]
  445f00:	e512000c 	ldr	r0, [r2, #-12]
  445f04:	e0830000 	add	r0, r3, r0
  445f08:	ebfd0db3 	bl	3895dc <_ZN6glitch21intrusive_ptr_releaseEPKNS_17IReferenceCountedE>
  445f0c:	e5941160 	ldr	r1, [r4, #352]
  445f10:	e2845f5b 	add	r5, r4, #364	; 0x16c
  445f14:	e3510000 	cmp	r1, #0	; 0x0
  445f18:	0a000128 	beq	4463c0 <_ZN6Weapon4LoadERKN7Structs6WeaponE+0xbdc>
  445f1c:	e51f220c 	ldr	r2, [pc, #-524]	; 445d18 <_ZN6Weapon4LoadERKN7Structs6WeaponE+0x534>
  445f20:	e28d0024 	add	r0, sp, #36	; 0x24
  445f24:	e08f2002 	add	r2, pc, r2
  445f28:	eb094aa4 	bl	6989c0 <_ZN6glitch5scene10ISceneNode19getSceneNodeFromUIDEPKc>
  445f2c:	e1a00005 	mov	r0, r5
  445f30:	e59d1024 	ldr	r1, [sp, #36]
  445f34:	ebfec4d6 	bl	3f7294 <_ZN5boost13intrusive_ptrIN6glitch5scene10ISceneNodeEEaSEPS3_>
  445f38:	e59d3024 	ldr	r3, [sp, #36]
  445f3c:	e3530000 	cmp	r3, #0	; 0x0
  445f40:	0a000003 	beq	445f54 <_ZN6Weapon4LoadERKN7Structs6WeaponE+0x770>
  445f44:	e5932000 	ldr	r2, [r3]
  445f48:	e512000c 	ldr	r0, [r2, #-12]
  445f4c:	e0830000 	add	r0, r3, r0
  445f50:	ebfd0da1 	bl	3895dc <_ZN6glitch21intrusive_ptr_releaseEPKNS_17IReferenceCountedE>
  445f54:	e5943024 	ldr	r3, [r4, #36]
  445f58:	e3530000 	cmp	r3, #0	; 0x0
  445f5c:	0a00001c 	beq	445fd4 <_ZN6Weapon4LoadERKN7Structs6WeaponE+0x7f0>
  445f60:	e58d3020 	str	r3, [sp, #32]
  445f64:	e3a01001 	mov	r1, #1	; 0x1
  445f68:	e5932000 	ldr	r2, [r3]
  445f6c:	e28d501c 	add	r5, sp, #28	; 0x1c
  445f70:	e512000c 	ldr	r0, [r2, #-12]
  445f74:	e2800004 	add	r0, r0, #4	; 0x4
  445f78:	e0830000 	add	r0, r3, r0
  445f7c:	ebfd032f 	bl	386c40 <__aeabi_uwrite8+0x610>
  445f80:	e51f126c 	ldr	r1, [pc, #-620]	; 445d1c <_ZN6Weapon4LoadERKN7Structs6WeaponE+0x538>
  445f84:	e28d2060 	add	r2, sp, #96	; 0x60
  445f88:	e1a00005 	mov	r0, r5
  445f8c:	e08f1001 	add	r1, pc, r1
  445f90:	eb20a261 	bl	c6e91c <_ZN4glot18TrackingConnection8sendDataEbPKc+0x367e0>
  445f94:	e1a01005 	mov	r1, r5
  445f98:	e28d0020 	add	r0, sp, #32	; 0x20
  445f9c:	ebff6685 	bl	41f9b8 <_ZN11Application27setDefaultMaterialTechniqueEN5boost13intrusive_ptrIN6glitch5scene10ISceneNodeEEESs>
  445fa0:	e51f3288 	ldr	r3, [pc, #-648]	; 445d20 <_ZN6Weapon4LoadERKN7Structs6WeaponE+0x53c>
  445fa4:	e59d501c 	ldr	r5, [sp, #28]
  445fa8:	e7973003 	ldr	r3, [r7, r3]
  445fac:	e245500c 	sub	r5, r5, #12	; 0xc
  445fb0:	e1550003 	cmp	r5, r3
  445fb4:	1a000186 	bne	4465d4 <_ZN6Weapon4LoadERKN7Structs6WeaponE+0xdf0>
  445fb8:	e59d3020 	ldr	r3, [sp, #32]
  445fbc:	e3530000 	cmp	r3, #0	; 0x0
  445fc0:	0a000003 	beq	445fd4 <_ZN6Weapon4LoadERKN7Structs6WeaponE+0x7f0>
  445fc4:	e5932000 	ldr	r2, [r3]
  445fc8:	e512000c 	ldr	r0, [r2, #-12]
  445fcc:	e0830000 	add	r0, r3, r0
  445fd0:	ebfd0d81 	bl	3895dc <_ZN6glitch21intrusive_ptr_releaseEPKNS_17IReferenceCountedE>
  445fd4:	e1a00004 	mov	r0, r4
  445fd8:	eb000fad 	bl	449e94 <_ZNK6Weapon12isProjectileEv>
  445fdc:	e3500000 	cmp	r0, #0	; 0x0
  445fe0:	1a0000a7 	bne	446284 <_ZN6Weapon4LoadERKN7Structs6WeaponE+0xaa0>
  445fe4:	e7973008 	ldr	r3, [r7, r8]
  445fe8:	e283200c 	add	r2, r3, #12	; 0xc
  445fec:	e5931008 	ldr	r1, [r3, #8]
  445ff0:	e3510000 	cmp	r1, #0	; 0x0
  445ff4:	b3a01000 	movlt	r1, #0	; 0x0
  445ff8:	b5831008 	strlt	r1, [r3, #8]
  445ffc:	e5945030 	ldr	r5, [r4, #48]
  446000:	e245500c 	sub	r5, r5, #12	; 0xc
  446004:	e5953008 	ldr	r3, [r5, #8]
  446008:	e3530000 	cmp	r3, #0	; 0x0
  44600c:	b3a03000 	movlt	r3, #0	; 0x0
  446010:	b5853008 	strlt	r3, [r5, #8]
  446014:	b5945030 	ldrlt	r5, [r4, #48]
  446018:	e5842030 	str	r2, [r4, #48]
  44601c:	b245500c 	sublt	r5, r5, #12	; 0xc
  446020:	e1550006 	cmp	r5, r6
  446024:	1a000161 	bne	4465b0 <_ZN6Weapon4LoadERKN7Structs6WeaponE+0xdcc>
  446028:	e28dd06c 	add	sp, sp, #108	; 0x6c
  44602c:	e8bd8ff0 	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
  446030:	e2840f5d 	add	r0, r4, #372	; 0x174
  446034:	ebfec496 	bl	3f7294 <_ZN5boost13intrusive_ptrIN6glitch5scene10ISceneNodeEEaSEPS3_>
  446038:	e5943050 	ldr	r3, [r4, #80]
  44603c:	e3530050 	cmp	r3, #80	; 0x50
  446040:	1affff20 	bne	445cc8 <_ZN6Weapon4LoadERKN7Structs6WeaponE+0x4e4>
  446044:	ebfe7de7 	bl	3e57e8 <_ZN16SceneNodeManager11getInstanceEv>
  446048:	e284b024 	add	fp, r4, #36	; 0x24
  44604c:	e28da03c 	add	sl, sp, #60	; 0x3c
  446050:	e1a09000 	mov	r9, r0
  446054:	e1a0000b 	mov	r0, fp
  446058:	ebfebb06 	bl	3f4c78 <_ZNK5boost13intrusive_ptrIN6glitch5scene10ISceneNodeEEptEv>
  44605c:	e51f2340 	ldr	r2, [pc, #-832]	; 445d24 <_ZN6Weapon4LoadERKN7Structs6WeaponE+0x540>
  446060:	e2843d06 	add	r3, r4, #384	; 0x180
  446064:	e58d3014 	str	r3, [sp, #20]
  446068:	e08f2002 	add	r2, pc, r2
  44606c:	e1a01000 	mov	r1, r0
  446070:	e1a0000a 	mov	r0, sl
  446074:	eb094a51 	bl	6989c0 <_ZN6glitch5scene10ISceneNode19getSceneNodeFromUIDEPKc>
  446078:	e59d103c 	ldr	r1, [sp, #60]
  44607c:	e59d0014 	ldr	r0, [sp, #20]
  446080:	e28d3038 	add	r3, sp, #56	; 0x38
  446084:	e58d300c 	str	r3, [sp, #12]
  446088:	ebfec481 	bl	3f7294 <_ZN5boost13intrusive_ptrIN6glitch5scene10ISceneNodeEEaSEPS3_>
  44608c:	e1a0000a 	mov	r0, sl
  446090:	e3a0a000 	mov	sl, #0	; 0x0
  446094:	ebfebb09 	bl	3f4cc0 <_ZN5boost13intrusive_ptrIN6glitch5scene10ISceneNodeEED1Ev>
  446098:	e1a0000b 	mov	r0, fp
  44609c:	ebfebaf5 	bl	3f4c78 <_ZNK5boost13intrusive_ptrIN6glitch5scene10ISceneNodeEEptEv>
  4460a0:	e51f2380 	ldr	r2, [pc, #-896]	; 445d28 <_ZN6Weapon4LoadERKN7Structs6WeaponE+0x544>
  4460a4:	e2843f61 	add	r3, r4, #388	; 0x184
  4460a8:	e58d3010 	str	r3, [sp, #16]
  4460ac:	e08f2002 	add	r2, pc, r2
  4460b0:	e284bf5e 	add	fp, r4, #376	; 0x178
  4460b4:	e1a01000 	mov	r1, r0
  4460b8:	e59d000c 	ldr	r0, [sp, #12]
  4460bc:	eb094a3f 	bl	6989c0 <_ZN6glitch5scene10ISceneNode19getSceneNodeFromUIDEPKc>
  4460c0:	e59d1038 	ldr	r1, [sp, #56]
  4460c4:	e59d0010 	ldr	r0, [sp, #16]
  4460c8:	ebfec471 	bl	3f7294 <_ZN5boost13intrusive_ptrIN6glitch5scene10ISceneNodeEEaSEPS3_>
  4460cc:	e59d000c 	ldr	r0, [sp, #12]
  4460d0:	ebfebafa 	bl	3f4cc0 <_ZN5boost13intrusive_ptrIN6glitch5scene10ISceneNodeEED1Ev>
  4460d4:	e51f13b0 	ldr	r1, [pc, #-944]	; 445d2c <_ZN6Weapon4LoadERKN7Structs6WeaponE+0x548>
  4460d8:	e1a0300a 	mov	r3, sl
  4460dc:	e3a02001 	mov	r2, #1	; 0x1
  4460e0:	e08f1001 	add	r1, pc, r1
  4460e4:	e1a00009 	mov	r0, r9
  4460e8:	ebfe7eb3 	bl	3e5bbc <_ZN16SceneNodeManager16findOrCreatePoolEPKciPN6glitch7collada15CColladaFactoryE>
  4460ec:	e1a0200a 	mov	r2, sl
  4460f0:	e1a0300a 	mov	r3, sl
  4460f4:	e3a0c001 	mov	ip, #1	; 0x1
  4460f8:	e88d1400 	stm	sp, {sl, ip}
  4460fc:	e58dc008 	str	ip, [sp, #8]
  446100:	e1a01000 	mov	r1, r0
  446104:	e1a00009 	mov	r0, r9
  446108:	ebfe80bf 	bl	3e640c <_ZN16SceneNodeManager4grabEiP11LevelObjectiPPPvb>
  44610c:	e2843f5f 	add	r3, r4, #380	; 0x17c
  446110:	e58d300c 	str	r3, [sp, #12]
  446114:	e1a01000 	mov	r1, r0
  446118:	e1a0000b 	mov	r0, fp
  44611c:	ebfec45c 	bl	3f7294 <_ZN5boost13intrusive_ptrIN6glitch5scene10ISceneNodeEEaSEPS3_>
  446120:	e59dc008 	ldr	ip, [sp, #8]
  446124:	e51f13fc 	ldr	r1, [pc, #-1020]	; 445d30 <_ZN6Weapon4LoadERKN7Structs6WeaponE+0x54c>
  446128:	e1a0300a 	mov	r3, sl
  44612c:	e1a0200c 	mov	r2, ip
  446130:	e1a00009 	mov	r0, r9
  446134:	e08f1001 	add	r1, pc, r1
  446138:	ebfe7e9f 	bl	3e5bbc <_ZN16SceneNodeManager16findOrCreatePoolEPKciPN6glitch7collada15CColladaFactoryE>
  44613c:	e59dc008 	ldr	ip, [sp, #8]
  446140:	e1a0200a 	mov	r2, sl
  446144:	e1a0300a 	mov	r3, sl
  446148:	e88d1400 	stm	sp, {sl, ip}
  44614c:	e1a01000 	mov	r1, r0
  446150:	e1a00009 	mov	r0, r9
  446154:	ebfe80ac 	bl	3e640c <_ZN16SceneNodeManager4grabEiP11LevelObjectiPPPvb>
  446158:	e1a01000 	mov	r1, r0
  44615c:	e59d000c 	ldr	r0, [sp, #12]
  446160:	ebfec44b 	bl	3f7294 <_ZN5boost13intrusive_ptrIN6glitch5scene10ISceneNodeEEaSEPS3_>
  446164:	e1a0000b 	mov	r0, fp
  446168:	ebfebac2 	bl	3f4c78 <_ZNK5boost13intrusive_ptrIN6glitch5scene10ISceneNodeEEptEv>
  44616c:	e1a0100a 	mov	r1, sl
  446170:	e5903000 	ldr	r3, [r0]
  446174:	e1a0e00f 	mov	lr, pc
  446178:	e593f054 	ldr	pc, [r3, #84]
  44617c:	e1a0000b 	mov	r0, fp
  446180:	ebfebabc 	bl	3f4c78 <_ZNK5boost13intrusive_ptrIN6glitch5scene10ISceneNodeEEptEv>
  446184:	eb094940 	bl	69868c <_ZNK6glitch5scene10ISceneNode12getAnimatorsEv>
  446188:	e590a000 	ldr	sl, [r0]
  44618c:	e59a3008 	ldr	r3, [sl, #8]
  446190:	e3530000 	cmp	r3, #0	; 0x0
  446194:	0a0000fb 	beq	446588 <_ZN6Weapon4LoadERKN7Structs6WeaponE+0xda4>
  446198:	e1a00003 	mov	r0, r3
  44619c:	e5933000 	ldr	r3, [r3]
  4461a0:	e1a0e00f 	mov	lr, pc
  4461a4:	e593f044 	ldr	pc, [r3, #68]
  4461a8:	e5903000 	ldr	r3, [r0]
  4461ac:	e3530000 	cmp	r3, #0	; 0x0
  4461b0:	0a000004 	beq	4461c8 <_ZN6Weapon4LoadERKN7Structs6WeaponE+0x9e4>
  4461b4:	e1a00003 	mov	r0, r3
  4461b8:	e3a01000 	mov	r1, #0	; 0x0
  4461bc:	e5933000 	ldr	r3, [r3]
  4461c0:	e1a0e00f 	mov	lr, pc
  4461c4:	e593f044 	ldr	pc, [r3, #68]
  4461c8:	e59d0014 	ldr	r0, [sp, #20]
  4461cc:	ebfebaa9 	bl	3f4c78 <_ZNK5boost13intrusive_ptrIN6glitch5scene10ISceneNodeEEptEv>
  4461d0:	e1a0100b 	mov	r1, fp
  4461d4:	e5903000 	ldr	r3, [r0]
  4461d8:	e1a0e00f 	mov	lr, pc
  4461dc:	e593f070 	ldr	pc, [r3, #112]
  4461e0:	e59d000c 	ldr	r0, [sp, #12]
  4461e4:	ebfebaa3 	bl	3f4c78 <_ZNK5boost13intrusive_ptrIN6glitch5scene10ISceneNodeEEptEv>
  4461e8:	e3a01000 	mov	r1, #0	; 0x0
  4461ec:	e5903000 	ldr	r3, [r0]
  4461f0:	e1a0e00f 	mov	lr, pc
  4461f4:	e593f054 	ldr	pc, [r3, #84]
  4461f8:	e59d000c 	ldr	r0, [sp, #12]
  4461fc:	ebfeba9d 	bl	3f4c78 <_ZNK5boost13intrusive_ptrIN6glitch5scene10ISceneNodeEEptEv>
  446200:	eb094921 	bl	69868c <_ZNK6glitch5scene10ISceneNode12getAnimatorsEv>
  446204:	e590a000 	ldr	sl, [r0]
  446208:	e59a3008 	ldr	r3, [sl, #8]
  44620c:	e3530000 	cmp	r3, #0	; 0x0
  446210:	0a0000d2 	beq	446560 <_ZN6Weapon4LoadERKN7Structs6WeaponE+0xd7c>
  446214:	e1a00003 	mov	r0, r3
  446218:	e5933000 	ldr	r3, [r3]
  44621c:	e1a0e00f 	mov	lr, pc
  446220:	e593f044 	ldr	pc, [r3, #68]
  446224:	e5903000 	ldr	r3, [r0]
  446228:	e3530000 	cmp	r3, #0	; 0x0
  44622c:	0a000004 	beq	446244 <_ZN6Weapon4LoadERKN7Structs6WeaponE+0xa60>
  446230:	e1a00003 	mov	r0, r3
  446234:	e3a01000 	mov	r1, #0	; 0x0
  446238:	e5933000 	ldr	r3, [r3]
  44623c:	e1a0e00f 	mov	lr, pc
  446240:	e593f044 	ldr	pc, [r3, #68]
  446244:	e59d0010 	ldr	r0, [sp, #16]
  446248:	ebfeba8a 	bl	3f4c78 <_ZNK5boost13intrusive_ptrIN6glitch5scene10ISceneNodeEEptEv>
  44624c:	e59d100c 	ldr	r1, [sp, #12]
  446250:	e5903000 	ldr	r3, [r0]
  446254:	e1a0e00f 	mov	lr, pc
  446258:	e593f070 	ldr	pc, [r3, #112]
  44625c:	eafffe99 	b	445cc8 <_ZN6Weapon4LoadERKN7Structs6WeaponE+0x4e4>
  446260:	e1a00008 	mov	r0, r8
  446264:	e796300a 	ldr	r3, [r6, sl]
  446268:	e1a0e00f 	mov	lr, pc
  44626c:	e593f008 	ldr	pc, [r3, #8]
  446270:	e796300a 	ldr	r3, [r6, sl]
  446274:	e1a00008 	mov	r0, r8
  446278:	e1a0e00f 	mov	lr, pc
  44627c:	e593f004 	ldr	pc, [r3, #4]
  446280:	eafffd80 	b	445888 <_ZN6Weapon4LoadERKN7Structs6WeaponE+0xa4>
  446284:	e1a00004 	mov	r0, r4
  446288:	e3a01000 	mov	r1, #0	; 0x0
  44628c:	eb000df8 	bl	449a74 <_ZN6Weapon16reloadProjectileEP11WeaponInfos>
  446290:	eaffff53 	b	445fe4 <_ZN6Weapon4LoadERKN7Structs6WeaponE+0x800>
  446294:	e1a00009 	mov	r0, r9
  446298:	ebfcab06 	bl	370eb8 <_ZN3glf11GlobalsBaseD1Ev-0x690>
  44629c:	e3500000 	cmp	r0, #0	; 0x0
  4462a0:	0afffe92 	beq	445cf0 <_ZN6Weapon4LoadERKN7Structs6WeaponE+0x50c>
  4462a4:	e51f5578 	ldr	r5, [pc, #-1400]	; 445d34 <_ZN6Weapon4LoadERKN7Structs6WeaponE+0x550>
  4462a8:	e1a0100b 	mov	r1, fp
  4462ac:	e797b005 	ldr	fp, [r7, r5]
  4462b0:	e1a0000b 	mov	r0, fp
  4462b4:	eb00994e 	bl	46c7f4 <_ZN13CLightFactoryC1Eb>
  4462b8:	e1a00009 	mov	r0, r9
  4462bc:	ebfcabab 	bl	371170 <_ZN3glf11GlobalsBaseD1Ev-0x3d8>
  4462c0:	e51f3590 	ldr	r3, [pc, #-1424]	; 445d38 <_ZN6Weapon4LoadERKN7Structs6WeaponE+0x554>
  4462c4:	e1a0000b 	mov	r0, fp
  4462c8:	e7971003 	ldr	r1, [r7, r3]
  4462cc:	e51f3598 	ldr	r3, [pc, #-1432]	; 445d3c <_ZN6Weapon4LoadERKN7Structs6WeaponE+0x558>
  4462d0:	e7972003 	ldr	r2, [r7, r3]
  4462d4:	ebfca9d1 	bl	370a20 <_ZN3glf11GlobalsBaseD1Ev-0xb28>
  4462d8:	eafffea8 	b	445d80 <_ZN6Weapon4LoadERKN7Structs6WeaponE+0x59c>
  4462dc:	e51f05a4 	ldr	r0, [pc, #-1444]	; 445d40 <_ZN6Weapon4LoadERKN7Structs6WeaponE+0x55c>
  4462e0:	e3a010a6 	mov	r1, #166	; 0xa6
  4462e4:	e51f25a8 	ldr	r2, [pc, #-1448]	; 445d44 <_ZN6Weapon4LoadERKN7Structs6WeaponE+0x560>
  4462e8:	e51f35a8 	ldr	r3, [pc, #-1448]	; 445d48 <_ZN6Weapon4LoadERKN7Structs6WeaponE+0x564>
  4462ec:	e08f0000 	add	r0, pc, r0
  4462f0:	e08f2002 	add	r2, pc, r2
  4462f4:	e08f3003 	add	r3, pc, r3
  4462f8:	ebfcac20 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  4462fc:	e5941024 	ldr	r1, [r4, #36]
  446300:	eafffe3d 	b	445bfc <_ZN6Weapon4LoadERKN7Structs6WeaponE+0x418>
  446304:	e1a0000a 	mov	r0, sl
  446308:	e28d105c 	add	r1, sp, #92	; 0x5c
  44630c:	e3a02000 	mov	r2, #0	; 0x0
  446310:	ebff10aa 	bl	40a5c0 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE4_Rep8_M_cloneERKS2_j>
  446314:	e594911c 	ldr	r9, [r4, #284]
  446318:	e1a0a000 	mov	sl, r0
  44631c:	eafffe11 	b	445b68 <_ZN6Weapon4LoadERKN7Structs6WeaponE+0x384>
  446320:	e1a0000a 	mov	r0, sl
  446324:	e28d105c 	add	r1, sp, #92	; 0x5c
  446328:	e3a02000 	mov	r2, #0	; 0x0
  44632c:	e51f85e8 	ldr	r8, [pc, #-1512]	; 445d4c <_ZN6Weapon4LoadERKN7Structs6WeaponE+0x568>
  446330:	ebff10a2 	bl	40a5c0 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE4_Rep8_M_cloneERKS2_j>
  446334:	e5949108 	ldr	r9, [r4, #264]
  446338:	e7976008 	ldr	r6, [r7, r8]
  44633c:	e1a0a000 	mov	sl, r0
  446340:	eafffdbd 	b	445a3c <_ZN6Weapon4LoadERKN7Structs6WeaponE+0x258>
  446344:	e1a0000a 	mov	r0, sl
  446348:	e28d105c 	add	r1, sp, #92	; 0x5c
  44634c:	e3a02000 	mov	r2, #0	; 0x0
  446350:	ebff109a 	bl	40a5c0 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE4_Rep8_M_cloneERKS2_j>
  446354:	e5949118 	ldr	r9, [r4, #280]
  446358:	e1a0a000 	mov	sl, r0
  44635c:	eafffdf2 	b	445b2c <_ZN6Weapon4LoadERKN7Structs6WeaponE+0x348>
  446360:	e1a0000a 	mov	r0, sl
  446364:	e28d105c 	add	r1, sp, #92	; 0x5c
  446368:	e3a02000 	mov	r2, #0	; 0x0
  44636c:	ebff1093 	bl	40a5c0 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE4_Rep8_M_cloneERKS2_j>
  446370:	e5949110 	ldr	r9, [r4, #272]
  446374:	e1a0a000 	mov	sl, r0
  446378:	eafffdcd 	b	445ab4 <_ZN6Weapon4LoadERKN7Structs6WeaponE+0x2d0>
  44637c:	e1a0000a 	mov	r0, sl
  446380:	e28d105c 	add	r1, sp, #92	; 0x5c
  446384:	e3a02000 	mov	r2, #0	; 0x0
  446388:	ebff108c 	bl	40a5c0 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE4_Rep8_M_cloneERKS2_j>
  44638c:	e5949114 	ldr	r9, [r4, #276]
  446390:	e1a0a000 	mov	sl, r0
  446394:	eafffdd5 	b	445af0 <_ZN6Weapon4LoadERKN7Structs6WeaponE+0x30c>
  446398:	e1a0000a 	mov	r0, sl
  44639c:	e28d105c 	add	r1, sp, #92	; 0x5c
  4463a0:	e3a02000 	mov	r2, #0	; 0x0
  4463a4:	ebff1085 	bl	40a5c0 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE4_Rep8_M_cloneERKS2_j>
  4463a8:	e594910c 	ldr	r9, [r4, #268]
  4463ac:	e1a0a000 	mov	sl, r0
  4463b0:	eafffdb0 	b	445a78 <_ZN6Weapon4LoadERKN7Structs6WeaponE+0x294>
  4463b4:	e51f8670 	ldr	r8, [pc, #-1648]	; 445d4c <_ZN6Weapon4LoadERKN7Structs6WeaponE+0x568>
  4463b8:	e7976008 	ldr	r6, [r7, r8]
  4463bc:	eafffda2 	b	445a4c <_ZN6Weapon4LoadERKN7Structs6WeaponE+0x268>
  4463c0:	e51f0678 	ldr	r0, [pc, #-1656]	; 445d50 <_ZN6Weapon4LoadERKN7Structs6WeaponE+0x56c>
  4463c4:	e3a010a6 	mov	r1, #166	; 0xa6
  4463c8:	e51f267c 	ldr	r2, [pc, #-1660]	; 445d54 <_ZN6Weapon4LoadERKN7Structs6WeaponE+0x570>
  4463cc:	e51f367c 	ldr	r3, [pc, #-1660]	; 445d58 <_ZN6Weapon4LoadERKN7Structs6WeaponE+0x574>
  4463d0:	e08f0000 	add	r0, pc, r0
  4463d4:	e08f2002 	add	r2, pc, r2
  4463d8:	e08f3003 	add	r3, pc, r3
  4463dc:	ebfcabe7 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  4463e0:	e5941160 	ldr	r1, [r4, #352]
  4463e4:	eafffecc 	b	445f1c <_ZN6Weapon4LoadERKN7Structs6WeaponE+0x738>
  4463e8:	e51f0694 	ldr	r0, [pc, #-1684]	; 445d5c <_ZN6Weapon4LoadERKN7Structs6WeaponE+0x578>
  4463ec:	e3a010a6 	mov	r1, #166	; 0xa6
  4463f0:	e51f2698 	ldr	r2, [pc, #-1688]	; 445d60 <_ZN6Weapon4LoadERKN7Structs6WeaponE+0x57c>
  4463f4:	e51f3698 	ldr	r3, [pc, #-1688]	; 445d64 <_ZN6Weapon4LoadERKN7Structs6WeaponE+0x580>
  4463f8:	e08f0000 	add	r0, pc, r0
  4463fc:	e08f2002 	add	r2, pc, r2
  446400:	e08f3003 	add	r3, pc, r3
  446404:	ebfcabdd 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  446408:	e5940160 	ldr	r0, [r4, #352]
  44640c:	eafffe85 	b	445e28 <_ZN6Weapon4LoadERKN7Structs6WeaponE+0x644>
  446410:	e2890008 	add	r0, r9, #8	; 0x8
  446414:	e3e01000 	mvn	r1, #0	; 0x0
  446418:	eb20f6b0 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  44641c:	e3500000 	cmp	r0, #0	; 0x0
  446420:	cafffdb5 	bgt	445afc <_ZN6Weapon4LoadERKN7Structs6WeaponE+0x318>
  446424:	e1a00009 	mov	r0, r9
  446428:	e3a01000 	mov	r1, #0	; 0x0
  44642c:	ebfd17d3 	bl	38c380 <_Z10CustomFreePvi>
  446430:	eafffdb1 	b	445afc <_ZN6Weapon4LoadERKN7Structs6WeaponE+0x318>
  446434:	e2890008 	add	r0, r9, #8	; 0x8
  446438:	e3e01000 	mvn	r1, #0	; 0x0
  44643c:	eb20f6a7 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  446440:	e3500000 	cmp	r0, #0	; 0x0
  446444:	cafffd9d 	bgt	445ac0 <_ZN6Weapon4LoadERKN7Structs6WeaponE+0x2dc>
  446448:	e1a00009 	mov	r0, r9
  44644c:	e3a01000 	mov	r1, #0	; 0x0
  446450:	ebfd17ca 	bl	38c380 <_Z10CustomFreePvi>
  446454:	eafffd99 	b	445ac0 <_ZN6Weapon4LoadERKN7Structs6WeaponE+0x2dc>
  446458:	e2890008 	add	r0, r9, #8	; 0x8
  44645c:	e3e01000 	mvn	r1, #0	; 0x0
  446460:	eb20f69e 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  446464:	e3500000 	cmp	r0, #0	; 0x0
  446468:	cafffd85 	bgt	445a84 <_ZN6Weapon4LoadERKN7Structs6WeaponE+0x2a0>
  44646c:	e1a00009 	mov	r0, r9
  446470:	e3a01000 	mov	r1, #0	; 0x0
  446474:	ebfd17c1 	bl	38c380 <_Z10CustomFreePvi>
  446478:	eafffd81 	b	445a84 <_ZN6Weapon4LoadERKN7Structs6WeaponE+0x2a0>
  44647c:	e2890008 	add	r0, r9, #8	; 0x8
  446480:	e3e01000 	mvn	r1, #0	; 0x0
  446484:	eb20f695 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  446488:	e3500000 	cmp	r0, #0	; 0x0
  44648c:	cafffda9 	bgt	445b38 <_ZN6Weapon4LoadERKN7Structs6WeaponE+0x354>
  446490:	e1a00009 	mov	r0, r9
  446494:	e3a01000 	mov	r1, #0	; 0x0
  446498:	ebfd17b8 	bl	38c380 <_Z10CustomFreePvi>
  44649c:	eafffda5 	b	445b38 <_ZN6Weapon4LoadERKN7Structs6WeaponE+0x354>
  4464a0:	e2890008 	add	r0, r9, #8	; 0x8
  4464a4:	e3e01000 	mvn	r1, #0	; 0x0
  4464a8:	eb20f68c 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  4464ac:	e3500000 	cmp	r0, #0	; 0x0
  4464b0:	cafffd64 	bgt	445a48 <_ZN6Weapon4LoadERKN7Structs6WeaponE+0x264>
  4464b4:	e1a00009 	mov	r0, r9
  4464b8:	e3a01000 	mov	r1, #0	; 0x0
  4464bc:	ebfd17af 	bl	38c380 <_Z10CustomFreePvi>
  4464c0:	eafffd60 	b	445a48 <_ZN6Weapon4LoadERKN7Structs6WeaponE+0x264>
  4464c4:	e2890008 	add	r0, r9, #8	; 0x8
  4464c8:	e3e01000 	mvn	r1, #0	; 0x0
  4464cc:	eb20f683 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  4464d0:	e3500000 	cmp	r0, #0	; 0x0
  4464d4:	cafffda6 	bgt	445b74 <_ZN6Weapon4LoadERKN7Structs6WeaponE+0x390>
  4464d8:	e1a00009 	mov	r0, r9
  4464dc:	e3a01000 	mov	r1, #0	; 0x0
  4464e0:	ebfd17a6 	bl	38c380 <_Z10CustomFreePvi>
  4464e4:	eafffda2 	b	445b74 <_ZN6Weapon4LoadERKN7Structs6WeaponE+0x390>
  4464e8:	e28a0008 	add	r0, sl, #8	; 0x8
  4464ec:	e3a01001 	mov	r1, #1	; 0x1
  4464f0:	eb20f6c3 	bl	c84004 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bec8>
  4464f4:	e5949118 	ldr	r9, [r4, #280]
  4464f8:	eafffd8a 	b	445b28 <_ZN6Weapon4LoadERKN7Structs6WeaponE+0x344>
  4464fc:	e28a0008 	add	r0, sl, #8	; 0x8
  446500:	e3a01001 	mov	r1, #1	; 0x1
  446504:	eb20f6be 	bl	c84004 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bec8>
  446508:	e594910c 	ldr	r9, [r4, #268]
  44650c:	eafffd58 	b	445a74 <_ZN6Weapon4LoadERKN7Structs6WeaponE+0x290>
  446510:	e28a0008 	add	r0, sl, #8	; 0x8
  446514:	e3a01001 	mov	r1, #1	; 0x1
  446518:	eb20f6b9 	bl	c84004 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bec8>
  44651c:	e5949110 	ldr	r9, [r4, #272]
  446520:	eafffd62 	b	445ab0 <_ZN6Weapon4LoadERKN7Structs6WeaponE+0x2cc>
  446524:	e28a0008 	add	r0, sl, #8	; 0x8
  446528:	e3a01001 	mov	r1, #1	; 0x1
  44652c:	eb20f6b4 	bl	c84004 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bec8>
  446530:	e5949108 	ldr	r9, [r4, #264]
  446534:	eafffd3f 	b	445a38 <_ZN6Weapon4LoadERKN7Structs6WeaponE+0x254>
  446538:	e28a0008 	add	r0, sl, #8	; 0x8
  44653c:	e3a01001 	mov	r1, #1	; 0x1
  446540:	eb20f6af 	bl	c84004 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bec8>
  446544:	e5949114 	ldr	r9, [r4, #276]
  446548:	eafffd67 	b	445aec <_ZN6Weapon4LoadERKN7Structs6WeaponE+0x308>
  44654c:	e28a0008 	add	r0, sl, #8	; 0x8
  446550:	e3a01001 	mov	r1, #1	; 0x1
  446554:	eb20f6aa 	bl	c84004 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bec8>
  446558:	e594911c 	ldr	r9, [r4, #284]
  44655c:	eafffd80 	b	445b64 <_ZN6Weapon4LoadERKN7Structs6WeaponE+0x380>
  446560:	e51f0800 	ldr	r0, [pc, #-2048]	; 445d68 <_ZN6Weapon4LoadERKN7Structs6WeaponE+0x584>
  446564:	e3a010a6 	mov	r1, #166	; 0xa6
  446568:	e51f2804 	ldr	r2, [pc, #-2052]	; 445d6c <_ZN6Weapon4LoadERKN7Structs6WeaponE+0x588>
  44656c:	e51f3804 	ldr	r3, [pc, #-2052]	; 445d70 <_ZN6Weapon4LoadERKN7Structs6WeaponE+0x58c>
  446570:	e08f0000 	add	r0, pc, r0
  446574:	e08f2002 	add	r2, pc, r2
  446578:	e08f3003 	add	r3, pc, r3
  44657c:	ebfcab7f 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  446580:	e59a3008 	ldr	r3, [sl, #8]
  446584:	eaffff22 	b	446214 <_ZN6Weapon4LoadERKN7Structs6WeaponE+0xa30>
  446588:	e51f081c 	ldr	r0, [pc, #-2076]	; 445d74 <_ZN6Weapon4LoadERKN7Structs6WeaponE+0x590>
  44658c:	e3a010a6 	mov	r1, #166	; 0xa6
  446590:	e51f2820 	ldr	r2, [pc, #-2080]	; 445d78 <_ZN6Weapon4LoadERKN7Structs6WeaponE+0x594>
  446594:	e51f3820 	ldr	r3, [pc, #-2080]	; 445d7c <_ZN6Weapon4LoadERKN7Structs6WeaponE+0x598>
  446598:	e08f0000 	add	r0, pc, r0
  44659c:	e08f2002 	add	r2, pc, r2
  4465a0:	e08f3003 	add	r3, pc, r3
  4465a4:	ebfcab75 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  4465a8:	e59a3008 	ldr	r3, [sl, #8]
  4465ac:	eafffef9 	b	446198 <_ZN6Weapon4LoadERKN7Structs6WeaponE+0x9b4>
  4465b0:	e2850008 	add	r0, r5, #8	; 0x8
  4465b4:	e3e01000 	mvn	r1, #0	; 0x0
  4465b8:	eb20f648 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  4465bc:	e3500000 	cmp	r0, #0	; 0x0
  4465c0:	cafffe98 	bgt	446028 <_ZN6Weapon4LoadERKN7Structs6WeaponE+0x844>
  4465c4:	e1a00005 	mov	r0, r5
  4465c8:	e3a01000 	mov	r1, #0	; 0x0
  4465cc:	ebfd176b 	bl	38c380 <_Z10CustomFreePvi>
  4465d0:	eafffe94 	b	446028 <_ZN6Weapon4LoadERKN7Structs6WeaponE+0x844>
  4465d4:	e2850008 	add	r0, r5, #8	; 0x8
  4465d8:	e3e01000 	mvn	r1, #0	; 0x0
  4465dc:	eb20f63f 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  4465e0:	e3500000 	cmp	r0, #0	; 0x0
  4465e4:	cafffe73 	bgt	445fb8 <_ZN6Weapon4LoadERKN7Structs6WeaponE+0x7d4>
  4465e8:	e1a00005 	mov	r0, r5
  4465ec:	e28d1054 	add	r1, sp, #84	; 0x54
  4465f0:	eb209e5f 	bl	c6df74 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x35e38>
  4465f4:	eafffe6f 	b	445fb8 <_ZN6Weapon4LoadERKN7Structs6WeaponE+0x7d4>
  4465f8:	e2850008 	add	r0, r5, #8	; 0x8
  4465fc:	e3e01000 	mvn	r1, #0	; 0x0
  446600:	eb20f636 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  446604:	e3500000 	cmp	r0, #0	; 0x0
  446608:	cafffe38 	bgt	445ef0 <_ZN6Weapon4LoadERKN7Structs6WeaponE+0x70c>
  44660c:	e1a00005 	mov	r0, r5
  446610:	e28d1058 	add	r1, sp, #88	; 0x58
  446614:	eb209e56 	bl	c6df74 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x35e38>
  446618:	eafffe34 	b	445ef0 <_ZN6Weapon4LoadERKN7Structs6WeaponE+0x70c>
