/* _Z12SunMoonSetupPN6glitch5scene13CSceneManagerEPNS0_10ISceneNodeEPKcS4_
 * SunMoonSetup(glitch::scene::CSceneManager*, glitch::scene::ISceneNode*, char const*, glitch::scene::ISceneNode*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 2770
 * Address: 0x005cf79c  Size: 0x754
 * Instruction mode: ARM
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:SunMoonSetup
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 2770
 * Status: analysis listing
 */

005cf79c <_Z12SunMoonSetupPN6glitch5scene13CSceneManagerEPNS0_10ISceneNodeEPKcS4_>:
  5cf79c:	e92d4ff0 	push	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
  5cf7a0:	e24dd064 	sub	sp, sp, #100	; 0x64
  5cf7a4:	e1a04000 	mov	r4, r0
  5cf7a8:	e1a00002 	mov	r0, r2
  5cf7ac:	e5922000 	ldr	r2, [r2]
  5cf7b0:	e1a09001 	mov	r9, r1
  5cf7b4:	e58d3014 	str	r3, [sp, #20]
  5cf7b8:	e59d5088 	ldr	r5, [sp, #136]
  5cf7bc:	e1a0e00f 	mov	lr, pc
  5cf7c0:	e592f0a4 	ldr	pc, [r2, #164]
  5cf7c4:	ed907a00 	flds	s14, [r0]
  5cf7c8:	ed8d7a0c 	fsts	s14, [sp, #48]
  5cf7cc:	ed906a01 	flds	s12, [r0, #4]
  5cf7d0:	ee667a06 	fmuls	s15, s12, s12
  5cf7d4:	ed8d6a0d 	fsts	s12, [sp, #52]
  5cf7d8:	edd06a02 	flds	s13, [r0, #8]
  5cf7dc:	edcd6a0e 	fsts	s13, [sp, #56]
  5cf7e0:	ee477a07 	fmacs	s15, s14, s14
  5cf7e4:	ee467aa6 	fmacs	s15, s13, s13
  5cf7e8:	eef57a40 	fcmpzs	s15
  5cf7ec:	eef1fa10 	fmstat
  5cf7f0:	1a000136 	bne	5cfcd0 <_Z12SunMoonSetupPN6glitch5scene13CSceneManagerEPNS0_10ISceneNodeEPKcS4_+0x534>
  5cf7f4:	eddf7af0 	flds	s15, [pc, #960]
  5cf7f8:	ee666aa7 	fmuls	s13, s13, s15
  5cf7fc:	ee277a27 	fmuls	s14, s14, s15
  5cf800:	edcd6a0e 	fsts	s13, [sp, #56]
  5cf804:	ee667a27 	fmuls	s15, s12, s15
  5cf808:	ed8d7a0c 	fsts	s14, [sp, #48]
  5cf80c:	edcd7a0d 	fsts	s15, [sp, #52]
  5cf810:	ebf7076c 	bl	3915c8 <_Z14GetVideoDriverv>
  5cf814:	e59f13a8 	ldr	r1, [pc, #936]	; 5cfbc4 <_Z12SunMoonSetupPN6glitch5scene13CSceneManagerEPNS0_10ISceneNodeEPKcS4_+0x428>
  5cf818:	e3a020f8 	mov	r2, #248	; 0xf8
  5cf81c:	e3a03001 	mov	r3, #1	; 0x1
  5cf820:	eddf7ae6 	flds	s15, [pc, #920]
  5cf824:	e08f1001 	add	r1, pc, r1
  5cf828:	edcd7a10 	fsts	s15, [sp, #64]
  5cf82c:	edcd7a0f 	fsts	s15, [sp, #60]
  5cf830:	e1a07000 	mov	r7, r0
  5cf834:	e3a00e1d 	mov	r0, #464	; 0x1d0
  5cf838:	ebf6f29b 	bl	38c2ac <_Z11CustomAllocjPKcii>
  5cf83c:	e1a01007 	mov	r1, r7
  5cf840:	e3a02000 	mov	r2, #0	; 0x0
  5cf844:	e28d3030 	add	r3, sp, #48	; 0x30
  5cf848:	e3e0c000 	mvn	ip, #0	; 0x0
  5cf84c:	e58dc004 	str	ip, [sp, #4]
  5cf850:	e58dc008 	str	ip, [sp, #8]
  5cf854:	e28dc03c 	add	ip, sp, #60	; 0x3c
  5cf858:	e58dc000 	str	ip, [sp]
  5cf85c:	e1a06000 	mov	r6, r0
  5cf860:	eb02c243 	bl	680174 <_ZN6glitch5scene19CBillboardSceneNodeC1EPNS_5video12IVideoDriverEiRKNS_4core8vector3dIfEERKNS5_11dimension2dIfEENS2_6SColorESE_>
  5cf864:	e3560000 	cmp	r6, #0	; 0x0
  5cf868:	e5846000 	str	r6, [r4]
  5cf86c:	0a000151 	beq	5cfdb8 <_Z12SunMoonSetupPN6glitch5scene13CSceneManagerEPNS0_10ISceneNodeEPKcS4_+0x61c>
  5cf870:	e5963000 	ldr	r3, [r6]
  5cf874:	e3a01001 	mov	r1, #1	; 0x1
  5cf878:	e5130010 	ldr	r0, [r3, #-16]
  5cf87c:	e2800004 	add	r0, r0, #4	; 0x4
  5cf880:	e0860000 	add	r0, r6, r0
  5cf884:	ebf6dced 	bl	386c40 <__aeabi_uwrite8+0x610>
  5cf888:	e5943000 	ldr	r3, [r4]
  5cf88c:	e3530000 	cmp	r3, #0	; 0x0
  5cf890:	0a000148 	beq	5cfdb8 <_Z12SunMoonSetupPN6glitch5scene13CSceneManagerEPNS0_10ISceneNodeEPKcS4_+0x61c>
  5cf894:	e2830004 	add	r0, r3, #4	; 0x4
  5cf898:	e3e01000 	mvn	r1, #0	; 0x0
  5cf89c:	e5933004 	ldr	r3, [r3, #4]
  5cf8a0:	e1a0e00f 	mov	lr, pc
  5cf8a4:	e593f0d4 	ldr	pc, [r3, #212]
  5cf8a8:	e5943000 	ldr	r3, [r4]
  5cf8ac:	e3530000 	cmp	r3, #0	; 0x0
  5cf8b0:	0a00012c 	beq	5cfd68 <_Z12SunMoonSetupPN6glitch5scene13CSceneManagerEPNS0_10ISceneNodeEPKcS4_+0x5cc>
  5cf8b4:	e2830004 	add	r0, r3, #4	; 0x4
  5cf8b8:	e3a01001 	mov	r1, #1	; 0x1
  5cf8bc:	e5933004 	ldr	r3, [r3, #4]
  5cf8c0:	e28d601c 	add	r6, sp, #28	; 0x1c
  5cf8c4:	e1a0e00f 	mov	lr, pc
  5cf8c8:	e593f054 	ldr	pc, [r3, #84]
  5cf8cc:	e59f12f4 	ldr	r1, [pc, #756]	; 5cfbc8 <_Z12SunMoonSetupPN6glitch5scene13CSceneManagerEPNS0_10ISceneNodeEPKcS4_+0x42c>
  5cf8d0:	e3a02000 	mov	r2, #0	; 0x0
  5cf8d4:	e1a00006 	mov	r0, r6
  5cf8d8:	e08f1001 	add	r1, pc, r1
  5cf8dc:	e28d705c 	add	r7, sp, #92	; 0x5c
  5cf8e0:	eb0785d7 	bl	7b1044 <_ZN6glitch7collada16CColladaDatabaseC1EPKcPNS0_15CColladaFactoryE>
  5cf8e4:	ebf70737 	bl	3915c8 <_Z14GetVideoDriverv>
  5cf8e8:	e59f32dc 	ldr	r3, [pc, #732]	; 5cfbcc <_Z12SunMoonSetupPN6glitch5scene13CSceneManagerEPNS0_10ISceneNodeEPKcS4_+0x430>
  5cf8ec:	e1a01006 	mov	r1, r6
  5cf8f0:	e3a0c000 	mov	ip, #0	; 0x0
  5cf8f4:	e08f3003 	add	r3, pc, r3
  5cf8f8:	e58dc058 	str	ip, [sp, #88]
  5cf8fc:	e28dc058 	add	ip, sp, #88	; 0x58
  5cf900:	e58dc000 	str	ip, [sp]
  5cf904:	e1a02000 	mov	r2, r0
  5cf908:	e1a00007 	mov	r0, r7
  5cf90c:	eb078eb3 	bl	7b33e0 <_ZNK6glitch7collada16CColladaDatabase15constructEffectEPNS_5video12IVideoDriverEPKcRKN5boost13intrusive_ptrINS0_14CRootSceneNodeEEE>
  5cf910:	e59d8058 	ldr	r8, [sp, #88]
  5cf914:	e3580000 	cmp	r8, #0	; 0x0
  5cf918:	0a000007 	beq	5cf93c <_Z12SunMoonSetupPN6glitch5scene13CSceneManagerEPNS0_10ISceneNodeEPKcS4_+0x1a0>
  5cf91c:	e5983000 	ldr	r3, [r8]
  5cf920:	e3a01001 	mov	r1, #1	; 0x1
  5cf924:	e513b00c 	ldr	fp, [r3, #-12]
  5cf928:	e088a00b 	add	sl, r8, fp
  5cf92c:	e28a0004 	add	r0, sl, #4	; 0x4
  5cf930:	ebf6dcd0 	bl	386c78 <__aeabi_uwrite8+0x648>
  5cf934:	e3500000 	cmp	r0, #0	; 0x0
  5cf938:	0a0000d2 	beq	5cfc88 <_Z12SunMoonSetupPN6glitch5scene13CSceneManagerEPNS0_10ISceneNodeEPKcS4_+0x4ec>
  5cf93c:	e3a02000 	mov	r2, #0	; 0x0
  5cf940:	e28da054 	add	sl, sp, #84	; 0x54
  5cf944:	e1a01007 	mov	r1, r7
  5cf948:	e1a03002 	mov	r3, r2
  5cf94c:	e1a0000a 	mov	r0, sl
  5cf950:	e28d8050 	add	r8, sp, #80	; 0x50
  5cf954:	eb05ef6f 	bl	74b718 <_ZN6glitch5video9CMaterial8allocateERKN5boost13intrusive_ptrINS0_17CMaterialRendererEEEPKch>
  5cf958:	ebf7071a 	bl	3915c8 <_Z14GetVideoDriverv>
  5cf95c:	e59d2014 	ldr	r2, [sp, #20]
  5cf960:	e3a03000 	mov	r3, #0	; 0x0
  5cf964:	e59010c8 	ldr	r1, [r0, #200]
  5cf968:	e1a00008 	mov	r0, r8
  5cf96c:	eb062254 	bl	7582c4 <_ZN6glitch5video15CTextureManager10getTextureEPKcS3_>
  5cf970:	e59d7054 	ldr	r7, [sp, #84]
  5cf974:	e3570000 	cmp	r7, #0	; 0x0
  5cf978:	0a0000f0 	beq	5cfd40 <_Z12SunMoonSetupPN6glitch5scene13CSceneManagerEPNS0_10ISceneNodeEPKcS4_+0x5a4>
  5cf97c:	e59d005c 	ldr	r0, [sp, #92]
  5cf980:	e3500000 	cmp	r0, #0	; 0x0
  5cf984:	0a00014f 	beq	5cfec8 <_Z12SunMoonSetupPN6glitch5scene13CSceneManagerEPNS0_10ISceneNodeEPKcS4_+0x72c>
  5cf988:	e59f1240 	ldr	r1, [pc, #576]	; 5cfbd0 <_Z12SunMoonSetupPN6glitch5scene13CSceneManagerEPNS0_10ISceneNodeEPKcS4_+0x434>
  5cf98c:	e08f1001 	add	r1, pc, r1
  5cf990:	eb05f9cd 	bl	74e0cc <_ZNK6glitch5video17CMaterialRenderer14getTechniqueIDEPKc>
  5cf994:	e5c70008 	strb	r0, [r7, #8]
  5cf998:	e59d7054 	ldr	r7, [sp, #84]
  5cf99c:	e3570000 	cmp	r7, #0	; 0x0
  5cf9a0:	0a00010e 	beq	5cfde0 <_Z12SunMoonSetupPN6glitch5scene13CSceneManagerEPNS0_10ISceneNodeEPKcS4_+0x644>
  5cf9a4:	e5970004 	ldr	r0, [r7, #4]
  5cf9a8:	e3500000 	cmp	r0, #0	; 0x0
  5cf9ac:	0a000117 	beq	5cfe10 <_Z12SunMoonSetupPN6glitch5scene13CSceneManagerEPNS0_10ISceneNodeEPKcS4_+0x674>
  5cf9b0:	e59f121c 	ldr	r1, [pc, #540]	; 5cfbd4 <_Z12SunMoonSetupPN6glitch5scene13CSceneManagerEPNS0_10ISceneNodeEPKcS4_+0x438>
  5cf9b4:	e3a02000 	mov	r2, #0	; 0x0
  5cf9b8:	e08f1001 	add	r1, pc, r1
  5cf9bc:	eb05fb24 	bl	74e654 <_ZNK6glitch5video17CMaterialRenderer14getParameterIDEPKct>
  5cf9c0:	e1a07000 	mov	r7, r0
  5cf9c4:	e59d0054 	ldr	r0, [sp, #84]
  5cf9c8:	e3500000 	cmp	r0, #0	; 0x0
  5cf9cc:	0a000119 	beq	5cfe38 <_Z12SunMoonSetupPN6glitch5scene13CSceneManagerEPNS0_10ISceneNodeEPKcS4_+0x69c>
  5cf9d0:	e1a01007 	mov	r1, r7
  5cf9d4:	e1a03008 	mov	r3, r8
  5cf9d8:	e3a02000 	mov	r2, #0	; 0x0
  5cf9dc:	eb06cf9b 	bl	783850 <_ZN6glitch5video6detail19IMaterialParametersINS0_9CMaterialENS_24ISharedMemoryBlockHeaderIS3_EEE15setParameterCvtIN5boost13intrusive_ptrINS0_8ITextureEEEEENS8_9enable_ifINS1_36SIsValidSetMaterialParamaterOverloadIT_EEbE4typeEtjRKSE_>
  5cf9e0:	e5940000 	ldr	r0, [r4]
  5cf9e4:	e3500000 	cmp	r0, #0	; 0x0
  5cf9e8:	0a000122 	beq	5cfe78 <_Z12SunMoonSetupPN6glitch5scene13CSceneManagerEPNS0_10ISceneNodeEPKcS4_+0x6dc>
  5cf9ec:	e1a0100a 	mov	r1, sl
  5cf9f0:	eb02c3e5 	bl	68098c <_ZN6glitch5scene19CBillboardSceneNode11setMaterialERKN5boost13intrusive_ptrINS_5video9CMaterialEEE>
  5cf9f4:	e59970d8 	ldr	r7, [r9, #216]
  5cf9f8:	e3570000 	cmp	r7, #0	; 0x0
  5cf9fc:	0a0000e3 	beq	5cfd90 <_Z12SunMoonSetupPN6glitch5scene13CSceneManagerEPNS0_10ISceneNodeEPKcS4_+0x5f4>
  5cfa00:	e5942000 	ldr	r2, [r4]
  5cfa04:	e5973000 	ldr	r3, [r7]
  5cfa08:	e3520000 	cmp	r2, #0	; 0x0
  5cfa0c:	e5938070 	ldr	r8, [r3, #112]
  5cfa10:	058d204c 	streq	r2, [sp, #76]
  5cfa14:	0a000007 	beq	5cfa38 <_Z12SunMoonSetupPN6glitch5scene13CSceneManagerEPNS0_10ISceneNodeEPKcS4_+0x29c>
  5cfa18:	e2823004 	add	r3, r2, #4	; 0x4
  5cfa1c:	e58d304c 	str	r3, [sp, #76]
  5cfa20:	e5922004 	ldr	r2, [r2, #4]
  5cfa24:	e3a01001 	mov	r1, #1	; 0x1
  5cfa28:	e512000c 	ldr	r0, [r2, #-12]
  5cfa2c:	e2800004 	add	r0, r0, #4	; 0x4
  5cfa30:	e0830000 	add	r0, r3, r0
  5cfa34:	ebf6dc81 	bl	386c40 <__aeabi_uwrite8+0x610>
  5cfa38:	e1a00007 	mov	r0, r7
  5cfa3c:	e28d104c 	add	r1, sp, #76	; 0x4c
  5cfa40:	e12fff38 	blx	r8
  5cfa44:	e59d704c 	ldr	r7, [sp, #76]
  5cfa48:	e3570000 	cmp	r7, #0	; 0x0
  5cfa4c:	0a000007 	beq	5cfa70 <_Z12SunMoonSetupPN6glitch5scene13CSceneManagerEPNS0_10ISceneNodeEPKcS4_+0x2d4>
  5cfa50:	e5973000 	ldr	r3, [r7]
  5cfa54:	e3a01001 	mov	r1, #1	; 0x1
  5cfa58:	e513a00c 	ldr	sl, [r3, #-12]
  5cfa5c:	e087800a 	add	r8, r7, sl
  5cfa60:	e2880004 	add	r0, r8, #4	; 0x4
  5cfa64:	ebf6dc83 	bl	386c78 <__aeabi_uwrite8+0x648>
  5cfa68:	e3500000 	cmp	r0, #0	; 0x0
  5cfa6c:	0a00007c 	beq	5cfc64 <_Z12SunMoonSetupPN6glitch5scene13CSceneManagerEPNS0_10ISceneNodeEPKcS4_+0x4c8>
  5cfa70:	e3550000 	cmp	r5, #0	; 0x0
  5cfa74:	0a00001a 	beq	5cfae4 <_Z12SunMoonSetupPN6glitch5scene13CSceneManagerEPNS0_10ISceneNodeEPKcS4_+0x348>
  5cfa78:	e59970d8 	ldr	r7, [r9, #216]
  5cfa7c:	e3570000 	cmp	r7, #0	; 0x0
  5cfa80:	0a000106 	beq	5cfea0 <_Z12SunMoonSetupPN6glitch5scene13CSceneManagerEPNS0_10ISceneNodeEPKcS4_+0x704>
  5cfa84:	e5953000 	ldr	r3, [r5]
  5cfa88:	e28d8060 	add	r8, sp, #96	; 0x60
  5cfa8c:	e5972000 	ldr	r2, [r7]
  5cfa90:	e3a01001 	mov	r1, #1	; 0x1
  5cfa94:	e592a070 	ldr	sl, [r2, #112]
  5cfa98:	e5285018 	str	r5, [r8, #-24]!
  5cfa9c:	e513000c 	ldr	r0, [r3, #-12]
  5cfaa0:	e2800004 	add	r0, r0, #4	; 0x4
  5cfaa4:	e0850000 	add	r0, r5, r0
  5cfaa8:	ebf6dc64 	bl	386c40 <__aeabi_uwrite8+0x610>
  5cfaac:	e1a00007 	mov	r0, r7
  5cfab0:	e1a01008 	mov	r1, r8
  5cfab4:	e12fff3a 	blx	sl
  5cfab8:	e59d5048 	ldr	r5, [sp, #72]
  5cfabc:	e3550000 	cmp	r5, #0	; 0x0
  5cfac0:	0a000007 	beq	5cfae4 <_Z12SunMoonSetupPN6glitch5scene13CSceneManagerEPNS0_10ISceneNodeEPKcS4_+0x348>
  5cfac4:	e5953000 	ldr	r3, [r5]
  5cfac8:	e3a01001 	mov	r1, #1	; 0x1
  5cfacc:	e513800c 	ldr	r8, [r3, #-12]
  5cfad0:	e0857008 	add	r7, r5, r8
  5cfad4:	e2870004 	add	r0, r7, #4	; 0x4
  5cfad8:	ebf6dc66 	bl	386c78 <__aeabi_uwrite8+0x648>
  5cfadc:	e3500000 	cmp	r0, #0	; 0x0
  5cfae0:	0a000071 	beq	5cfcac <_Z12SunMoonSetupPN6glitch5scene13CSceneManagerEPNS0_10ISceneNodeEPKcS4_+0x510>
  5cfae4:	e59d5050 	ldr	r5, [sp, #80]
  5cfae8:	e3550000 	cmp	r5, #0	; 0x0
  5cfaec:	0a000008 	beq	5cfb14 <_Z12SunMoonSetupPN6glitch5scene13CSceneManagerEPNS0_10ISceneNodeEPKcS4_+0x378>
  5cfaf0:	e2850004 	add	r0, r5, #4	; 0x4
  5cfaf4:	e3a01001 	mov	r1, #1	; 0x1
  5cfaf8:	ebf6dc5e 	bl	386c78 <__aeabi_uwrite8+0x648>
  5cfafc:	e3500000 	cmp	r0, #0	; 0x0
  5cfb00:	1a00001f 	bne	5cfb84 <_Z12SunMoonSetupPN6glitch5scene13CSceneManagerEPNS0_10ISceneNodeEPKcS4_+0x3e8>
  5cfb04:	e1a00005 	mov	r0, r5
  5cfb08:	e5953000 	ldr	r3, [r5]
  5cfb0c:	e1a0e00f 	mov	lr, pc
  5cfb10:	e593f004 	ldr	pc, [r3, #4]
  5cfb14:	e59d5054 	ldr	r5, [sp, #84]
  5cfb18:	e3550000 	cmp	r5, #0	; 0x0
  5cfb1c:	0a00000b 	beq	5cfb50 <_Z12SunMoonSetupPN6glitch5scene13CSceneManagerEPNS0_10ISceneNodeEPKcS4_+0x3b4>
  5cfb20:	e5953000 	ldr	r3, [r5]
  5cfb24:	e3530002 	cmp	r3, #2	; 0x2
  5cfb28:	0a000081 	beq	5cfd34 <_Z12SunMoonSetupPN6glitch5scene13CSceneManagerEPNS0_10ISceneNodeEPKcS4_+0x598>
  5cfb2c:	e1a00005 	mov	r0, r5
  5cfb30:	e3a01001 	mov	r1, #1	; 0x1
  5cfb34:	ebf6dc4f 	bl	386c78 <__aeabi_uwrite8+0x648>
  5cfb38:	e3500000 	cmp	r0, #0	; 0x0
  5cfb3c:	1a000003 	bne	5cfb50 <_Z12SunMoonSetupPN6glitch5scene13CSceneManagerEPNS0_10ISceneNodeEPKcS4_+0x3b4>
  5cfb40:	e1a00005 	mov	r0, r5
  5cfb44:	eb05ee1e 	bl	74b3c4 <_ZN6glitch5video9CMaterialD1Ev>
  5cfb48:	e1a00005 	mov	r0, r5
  5cfb4c:	ebf6f2c4 	bl	38c664 <_ZdlPv>
  5cfb50:	e59d505c 	ldr	r5, [sp, #92]
  5cfb54:	e3550000 	cmp	r5, #0	; 0x0
  5cfb58:	0a000004 	beq	5cfb70 <_Z12SunMoonSetupPN6glitch5scene13CSceneManagerEPNS0_10ISceneNodeEPKcS4_+0x3d4>
  5cfb5c:	e1a00005 	mov	r0, r5
  5cfb60:	e3a01001 	mov	r1, #1	; 0x1
  5cfb64:	ebf6dc43 	bl	386c78 <__aeabi_uwrite8+0x648>
  5cfb68:	e3500000 	cmp	r0, #0	; 0x0
  5cfb6c:	0a000037 	beq	5cfc50 <_Z12SunMoonSetupPN6glitch5scene13CSceneManagerEPNS0_10ISceneNodeEPKcS4_+0x4b4>
  5cfb70:	e1a00006 	mov	r0, r6
  5cfb74:	eb078678 	bl	7b155c <_ZN6glitch7collada16CColladaDatabaseD1Ev>
  5cfb78:	e1a00004 	mov	r0, r4
  5cfb7c:	e28dd064 	add	sp, sp, #100	; 0x64
  5cfb80:	e8bd8ff0 	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
  5cfb84:	e5951004 	ldr	r1, [r5, #4]
  5cfb88:	e3510001 	cmp	r1, #1	; 0x1
  5cfb8c:	1affffe0 	bne	5cfb14 <_Z12SunMoonSetupPN6glitch5scene13CSceneManagerEPNS0_10ISceneNodeEPKcS4_+0x378>
  5cfb90:	e5950050 	ldr	r0, [r5, #80]
  5cfb94:	e3500000 	cmp	r0, #0	; 0x0
  5cfb98:	e58d0044 	str	r0, [sp, #68]
  5cfb9c:	0a000001 	beq	5cfba8 <_Z12SunMoonSetupPN6glitch5scene13CSceneManagerEPNS0_10ISceneNodeEPKcS4_+0x40c>
  5cfba0:	e2800004 	add	r0, r0, #4	; 0x4
  5cfba4:	ebf6dc25 	bl	386c40 <__aeabi_uwrite8+0x610>
  5cfba8:	e1a00005 	mov	r0, r5
  5cfbac:	eb063f63 	bl	75f940 <_ZNK6glitch5video8ITexture24removeFromTextureManagerEv>
  5cfbb0:	e28d0044 	add	r0, sp, #68	; 0x44
  5cfbb4:	ebf8937c 	bl	3f49ac <_ZN5boost13intrusive_ptrIN6glitch5video8ITextureEED1Ev>
  5cfbb8:	eaffffd5 	b	5cfb14 <_Z12SunMoonSetupPN6glitch5scene13CSceneManagerEPNS0_10ISceneNodeEPKcS4_+0x378>
  5cfbbc:	447a0000 	.word	0x447a0000
  5cfbc0:	45000000 	.word	0x45000000
  5cfbc4:	00783040 	.word	0x00783040
  5cfbc8:	0075d168 	.word	0x0075d168
  5cfbcc:	0075e0c0 	.word	0x0075e0c0
  5cfbd0:	00782f18 	.word	0x00782f18
  5cfbd4:	007687c0 	.word	0x007687c0
  5cfbd8:	0075a044 	.word	0x0075a044
  5cfbdc:	0078288c 	.word	0x0078288c
  5cfbe0:	0075a078 	.word	0x0075a078
  5cfbe4:	0075a01c 	.word	0x0075a01c
  5cfbe8:	00782a68 	.word	0x00782a68
  5cfbec:	0075a050 	.word	0x0075a050
  5cfbf0:	00759ff4 	.word	0x00759ff4
  5cfbf4:	007829e4 	.word	0x007829e4
  5cfbf8:	0075a028 	.word	0x0075a028
  5cfbfc:	00759fcc 	.word	0x00759fcc
  5cfc00:	00782a18 	.word	0x00782a18
  5cfc04:	0075a000 	.word	0x0075a000
  5cfc08:	00759fa4 	.word	0x00759fa4
  5cfc0c:	007827ec 	.word	0x007827ec
  5cfc10:	00759fd8 	.word	0x00759fd8
  5cfc14:	00759f74 	.word	0x00759f74
  5cfc18:	00782760 	.word	0x00782760
  5cfc1c:	00759fa8 	.word	0x00759fa8
  5cfc20:	00759f4c 	.word	0x00759f4c
  5cfc24:	00782794 	.word	0x00782794
  5cfc28:	00759f80 	.word	0x00759f80
  5cfc2c:	00759f0c 	.word	0x00759f0c
  5cfc30:	00782958 	.word	0x00782958
  5cfc34:	00759f40 	.word	0x00759f40
  5cfc38:	00759ee4 	.word	0x00759ee4
  5cfc3c:	007828d4 	.word	0x007828d4
  5cfc40:	00759f18 	.word	0x00759f18
  5cfc44:	00759ebc 	.word	0x00759ebc
  5cfc48:	007826a8 	.word	0x007826a8
  5cfc4c:	00759ef0 	.word	0x00759ef0
  5cfc50:	e1a00005 	mov	r0, r5
  5cfc54:	eb05f833 	bl	74dd28 <_ZN6glitch5video17CMaterialRendererD1Ev>
  5cfc58:	e1a00005 	mov	r0, r5
  5cfc5c:	ebf6f280 	bl	38c664 <_ZdlPv>
  5cfc60:	eaffffc2 	b	5cfb70 <_Z12SunMoonSetupPN6glitch5scene13CSceneManagerEPNS0_10ISceneNodeEPKcS4_+0x3d4>
  5cfc64:	e1a00008 	mov	r0, r8
  5cfc68:	e797300a 	ldr	r3, [r7, sl]
  5cfc6c:	e1a0e00f 	mov	lr, pc
  5cfc70:	e593f008 	ldr	pc, [r3, #8]
  5cfc74:	e797300a 	ldr	r3, [r7, sl]
  5cfc78:	e1a00008 	mov	r0, r8
  5cfc7c:	e1a0e00f 	mov	lr, pc
  5cfc80:	e593f004 	ldr	pc, [r3, #4]
  5cfc84:	eaffff79 	b	5cfa70 <_Z12SunMoonSetupPN6glitch5scene13CSceneManagerEPNS0_10ISceneNodeEPKcS4_+0x2d4>
  5cfc88:	e1a0000a 	mov	r0, sl
  5cfc8c:	e798300b 	ldr	r3, [r8, fp]
  5cfc90:	e1a0e00f 	mov	lr, pc
  5cfc94:	e593f008 	ldr	pc, [r3, #8]
  5cfc98:	e798300b 	ldr	r3, [r8, fp]
  5cfc9c:	e1a0000a 	mov	r0, sl
  5cfca0:	e1a0e00f 	mov	lr, pc
  5cfca4:	e593f004 	ldr	pc, [r3, #4]
  5cfca8:	eaffff23 	b	5cf93c <_Z12SunMoonSetupPN6glitch5scene13CSceneManagerEPNS0_10ISceneNodeEPKcS4_+0x1a0>
  5cfcac:	e1a00007 	mov	r0, r7
  5cfcb0:	e7953008 	ldr	r3, [r5, r8]
  5cfcb4:	e1a0e00f 	mov	lr, pc
  5cfcb8:	e593f008 	ldr	pc, [r3, #8]
  5cfcbc:	e7953008 	ldr	r3, [r5, r8]
  5cfcc0:	e1a00007 	mov	r0, r7
  5cfcc4:	e1a0e00f 	mov	lr, pc
  5cfcc8:	e593f004 	ldr	pc, [r3, #4]
  5cfccc:	eaffff84 	b	5cfae4 <_Z12SunMoonSetupPN6glitch5scene13CSceneManagerEPNS0_10ISceneNodeEPKcS4_+0x348>
  5cfcd0:	eeb17ae7 	fsqrts	s14, s15
  5cfcd4:	eeb47a47 	fcmps	s14, s14
  5cfcd8:	eef1fa10 	fmstat
  5cfcdc:	1a000008 	bne	5cfd04 <_Z12SunMoonSetupPN6glitch5scene13CSceneManagerEPNS0_10ISceneNodeEPKcS4_+0x568>
  5cfce0:	eef77a00 	fconsts	s15, #112
  5cfce4:	ed9d6a0d 	flds	s12, [sp, #52]
  5cfce8:	eddd6a0e 	flds	s13, [sp, #56]
  5cfcec:	eec77a87 	fdivs	s15, s15, s14
  5cfcf0:	ed9d7a0c 	flds	s14, [sp, #48]
  5cfcf4:	ee666aa7 	fmuls	s13, s13, s15
  5cfcf8:	ee277a87 	fmuls	s14, s15, s14
  5cfcfc:	ee266a27 	fmuls	s12, s12, s15
  5cfd00:	eafffebb 	b	5cf7f4 <_Z12SunMoonSetupPN6glitch5scene13CSceneManagerEPNS0_10ISceneNodeEPKcS4_+0x58>
  5cfd04:	ee170a90 	fmrs	r0, s15
  5cfd08:	ebf682c6 	bl	370828 <_ZN3glf11GlobalsBaseD1Ev-0xd20>
  5cfd0c:	eef77a00 	fconsts	s15, #112
  5cfd10:	ed9d6a0d 	flds	s12, [sp, #52]
  5cfd14:	eddd6a0e 	flds	s13, [sp, #56]
  5cfd18:	ee070a10 	fmsr	s14, r0
  5cfd1c:	eec77a87 	fdivs	s15, s15, s14
  5cfd20:	ed9d7a0c 	flds	s14, [sp, #48]
  5cfd24:	ee666aa7 	fmuls	s13, s13, s15
  5cfd28:	ee277a87 	fmuls	s14, s15, s14
  5cfd2c:	ee266a27 	fmuls	s12, s12, s15
  5cfd30:	eafffeaf 	b	5cf7f4 <_Z12SunMoonSetupPN6glitch5scene13CSceneManagerEPNS0_10ISceneNodeEPKcS4_+0x58>
  5cfd34:	e1a00005 	mov	r0, r5
  5cfd38:	eb05f42c 	bl	74cdf0 <_ZNK6glitch5video9CMaterial23removeFromRootSceneNodeEv>
  5cfd3c:	eaffff7a 	b	5cfb2c <_Z12SunMoonSetupPN6glitch5scene13CSceneManagerEPNS0_10ISceneNodeEPKcS4_+0x390>
  5cfd40:	e51f0170 	ldr	r0, [pc, #-368]	; 5cfbd8 <_Z12SunMoonSetupPN6glitch5scene13CSceneManagerEPNS0_10ISceneNodeEPKcS4_+0x43c>
  5cfd44:	e3a010a6 	mov	r1, #166	; 0xa6
  5cfd48:	e51f2174 	ldr	r2, [pc, #-372]	; 5cfbdc <_Z12SunMoonSetupPN6glitch5scene13CSceneManagerEPNS0_10ISceneNodeEPKcS4_+0x440>
  5cfd4c:	e51f3174 	ldr	r3, [pc, #-372]	; 5cfbe0 <_Z12SunMoonSetupPN6glitch5scene13CSceneManagerEPNS0_10ISceneNodeEPKcS4_+0x444>
  5cfd50:	e08f0000 	add	r0, pc, r0
  5cfd54:	e08f2002 	add	r2, pc, r2
  5cfd58:	e08f3003 	add	r3, pc, r3
  5cfd5c:	ebf68587 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  5cfd60:	e59d7054 	ldr	r7, [sp, #84]
  5cfd64:	eaffff04 	b	5cf97c <_Z12SunMoonSetupPN6glitch5scene13CSceneManagerEPNS0_10ISceneNodeEPKcS4_+0x1e0>
  5cfd68:	e51f018c 	ldr	r0, [pc, #-396]	; 5cfbe4 <_Z12SunMoonSetupPN6glitch5scene13CSceneManagerEPNS0_10ISceneNodeEPKcS4_+0x448>
  5cfd6c:	e3a010a6 	mov	r1, #166	; 0xa6
  5cfd70:	e51f2190 	ldr	r2, [pc, #-400]	; 5cfbe8 <_Z12SunMoonSetupPN6glitch5scene13CSceneManagerEPNS0_10ISceneNodeEPKcS4_+0x44c>
  5cfd74:	e51f3190 	ldr	r3, [pc, #-400]	; 5cfbec <_Z12SunMoonSetupPN6glitch5scene13CSceneManagerEPNS0_10ISceneNodeEPKcS4_+0x450>
  5cfd78:	e08f0000 	add	r0, pc, r0
  5cfd7c:	e08f2002 	add	r2, pc, r2
  5cfd80:	e08f3003 	add	r3, pc, r3
  5cfd84:	ebf6857d 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  5cfd88:	e5943000 	ldr	r3, [r4]
  5cfd8c:	eafffec8 	b	5cf8b4 <_Z12SunMoonSetupPN6glitch5scene13CSceneManagerEPNS0_10ISceneNodeEPKcS4_+0x118>
  5cfd90:	e51f01a8 	ldr	r0, [pc, #-424]	; 5cfbf0 <_Z12SunMoonSetupPN6glitch5scene13CSceneManagerEPNS0_10ISceneNodeEPKcS4_+0x454>
  5cfd94:	e3a010a6 	mov	r1, #166	; 0xa6
  5cfd98:	e51f21ac 	ldr	r2, [pc, #-428]	; 5cfbf4 <_Z12SunMoonSetupPN6glitch5scene13CSceneManagerEPNS0_10ISceneNodeEPKcS4_+0x458>
  5cfd9c:	e51f31ac 	ldr	r3, [pc, #-428]	; 5cfbf8 <_Z12SunMoonSetupPN6glitch5scene13CSceneManagerEPNS0_10ISceneNodeEPKcS4_+0x45c>
  5cfda0:	e08f0000 	add	r0, pc, r0
  5cfda4:	e08f2002 	add	r2, pc, r2
  5cfda8:	e08f3003 	add	r3, pc, r3
  5cfdac:	ebf68573 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  5cfdb0:	e59970d8 	ldr	r7, [r9, #216]
  5cfdb4:	eaffff11 	b	5cfa00 <_Z12SunMoonSetupPN6glitch5scene13CSceneManagerEPNS0_10ISceneNodeEPKcS4_+0x264>
  5cfdb8:	e51f01c4 	ldr	r0, [pc, #-452]	; 5cfbfc <_Z12SunMoonSetupPN6glitch5scene13CSceneManagerEPNS0_10ISceneNodeEPKcS4_+0x460>
  5cfdbc:	e3a010a6 	mov	r1, #166	; 0xa6
  5cfdc0:	e51f21c8 	ldr	r2, [pc, #-456]	; 5cfc00 <_Z12SunMoonSetupPN6glitch5scene13CSceneManagerEPNS0_10ISceneNodeEPKcS4_+0x464>
  5cfdc4:	e51f31c8 	ldr	r3, [pc, #-456]	; 5cfc04 <_Z12SunMoonSetupPN6glitch5scene13CSceneManagerEPNS0_10ISceneNodeEPKcS4_+0x468>
  5cfdc8:	e08f0000 	add	r0, pc, r0
  5cfdcc:	e08f2002 	add	r2, pc, r2
  5cfdd0:	e08f3003 	add	r3, pc, r3
  5cfdd4:	ebf68569 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  5cfdd8:	e5943000 	ldr	r3, [r4]
  5cfddc:	eafffeac 	b	5cf894 <_Z12SunMoonSetupPN6glitch5scene13CSceneManagerEPNS0_10ISceneNodeEPKcS4_+0xf8>
  5cfde0:	e51f01e0 	ldr	r0, [pc, #-480]	; 5cfc08 <_Z12SunMoonSetupPN6glitch5scene13CSceneManagerEPNS0_10ISceneNodeEPKcS4_+0x46c>
  5cfde4:	e3a010a6 	mov	r1, #166	; 0xa6
  5cfde8:	e51f21e4 	ldr	r2, [pc, #-484]	; 5cfc0c <_Z12SunMoonSetupPN6glitch5scene13CSceneManagerEPNS0_10ISceneNodeEPKcS4_+0x470>
  5cfdec:	e51f31e4 	ldr	r3, [pc, #-484]	; 5cfc10 <_Z12SunMoonSetupPN6glitch5scene13CSceneManagerEPNS0_10ISceneNodeEPKcS4_+0x474>
  5cfdf0:	e08f0000 	add	r0, pc, r0
  5cfdf4:	e08f2002 	add	r2, pc, r2
  5cfdf8:	e08f3003 	add	r3, pc, r3
  5cfdfc:	ebf6855f 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  5cfe00:	e59d7054 	ldr	r7, [sp, #84]
  5cfe04:	e5970004 	ldr	r0, [r7, #4]
  5cfe08:	e3500000 	cmp	r0, #0	; 0x0
  5cfe0c:	1afffee7 	bne	5cf9b0 <_Z12SunMoonSetupPN6glitch5scene13CSceneManagerEPNS0_10ISceneNodeEPKcS4_+0x214>
  5cfe10:	e51f0204 	ldr	r0, [pc, #-516]	; 5cfc14 <_Z12SunMoonSetupPN6glitch5scene13CSceneManagerEPNS0_10ISceneNodeEPKcS4_+0x478>
  5cfe14:	e3a010a6 	mov	r1, #166	; 0xa6
  5cfe18:	e51f2208 	ldr	r2, [pc, #-520]	; 5cfc18 <_Z12SunMoonSetupPN6glitch5scene13CSceneManagerEPNS0_10ISceneNodeEPKcS4_+0x47c>
  5cfe1c:	e51f3208 	ldr	r3, [pc, #-520]	; 5cfc1c <_Z12SunMoonSetupPN6glitch5scene13CSceneManagerEPNS0_10ISceneNodeEPKcS4_+0x480>
  5cfe20:	e08f0000 	add	r0, pc, r0
  5cfe24:	e08f2002 	add	r2, pc, r2
  5cfe28:	e08f3003 	add	r3, pc, r3
  5cfe2c:	ebf68553 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  5cfe30:	e5970004 	ldr	r0, [r7, #4]
  5cfe34:	eafffedd 	b	5cf9b0 <_Z12SunMoonSetupPN6glitch5scene13CSceneManagerEPNS0_10ISceneNodeEPKcS4_+0x214>
  5cfe38:	e51f0220 	ldr	r0, [pc, #-544]	; 5cfc20 <_Z12SunMoonSetupPN6glitch5scene13CSceneManagerEPNS0_10ISceneNodeEPKcS4_+0x484>
  5cfe3c:	e3a010a6 	mov	r1, #166	; 0xa6
  5cfe40:	e51f2224 	ldr	r2, [pc, #-548]	; 5cfc24 <_Z12SunMoonSetupPN6glitch5scene13CSceneManagerEPNS0_10ISceneNodeEPKcS4_+0x488>
  5cfe44:	e51f3224 	ldr	r3, [pc, #-548]	; 5cfc28 <_Z12SunMoonSetupPN6glitch5scene13CSceneManagerEPNS0_10ISceneNodeEPKcS4_+0x48c>
  5cfe48:	e08f0000 	add	r0, pc, r0
  5cfe4c:	e08f2002 	add	r2, pc, r2
  5cfe50:	e08f3003 	add	r3, pc, r3
  5cfe54:	ebf68549 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  5cfe58:	e59d0054 	ldr	r0, [sp, #84]
  5cfe5c:	e1a01007 	mov	r1, r7
  5cfe60:	e1a03008 	mov	r3, r8
  5cfe64:	e3a02000 	mov	r2, #0	; 0x0
  5cfe68:	eb06ce78 	bl	783850 <_ZN6glitch5video6detail19IMaterialParametersINS0_9CMaterialENS_24ISharedMemoryBlockHeaderIS3_EEE15setParameterCvtIN5boost13intrusive_ptrINS0_8ITextureEEEEENS8_9enable_ifINS1_36SIsValidSetMaterialParamaterOverloadIT_EEbE4typeEtjRKSE_>
  5cfe6c:	e5940000 	ldr	r0, [r4]
  5cfe70:	e3500000 	cmp	r0, #0	; 0x0
  5cfe74:	1afffedc 	bne	5cf9ec <_Z12SunMoonSetupPN6glitch5scene13CSceneManagerEPNS0_10ISceneNodeEPKcS4_+0x250>
  5cfe78:	e51f0254 	ldr	r0, [pc, #-596]	; 5cfc2c <_Z12SunMoonSetupPN6glitch5scene13CSceneManagerEPNS0_10ISceneNodeEPKcS4_+0x490>
  5cfe7c:	e3a010a6 	mov	r1, #166	; 0xa6
  5cfe80:	e51f2258 	ldr	r2, [pc, #-600]	; 5cfc30 <_Z12SunMoonSetupPN6glitch5scene13CSceneManagerEPNS0_10ISceneNodeEPKcS4_+0x494>
  5cfe84:	e51f3258 	ldr	r3, [pc, #-600]	; 5cfc34 <_Z12SunMoonSetupPN6glitch5scene13CSceneManagerEPNS0_10ISceneNodeEPKcS4_+0x498>
  5cfe88:	e08f0000 	add	r0, pc, r0
  5cfe8c:	e08f2002 	add	r2, pc, r2
  5cfe90:	e08f3003 	add	r3, pc, r3
  5cfe94:	ebf68539 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  5cfe98:	e5940000 	ldr	r0, [r4]
  5cfe9c:	eafffed2 	b	5cf9ec <_Z12SunMoonSetupPN6glitch5scene13CSceneManagerEPNS0_10ISceneNodeEPKcS4_+0x250>
  5cfea0:	e51f0270 	ldr	r0, [pc, #-624]	; 5cfc38 <_Z12SunMoonSetupPN6glitch5scene13CSceneManagerEPNS0_10ISceneNodeEPKcS4_+0x49c>
  5cfea4:	e3a010a6 	mov	r1, #166	; 0xa6
  5cfea8:	e51f2274 	ldr	r2, [pc, #-628]	; 5cfc3c <_Z12SunMoonSetupPN6glitch5scene13CSceneManagerEPNS0_10ISceneNodeEPKcS4_+0x4a0>
  5cfeac:	e51f3274 	ldr	r3, [pc, #-628]	; 5cfc40 <_Z12SunMoonSetupPN6glitch5scene13CSceneManagerEPNS0_10ISceneNodeEPKcS4_+0x4a4>
  5cfeb0:	e08f0000 	add	r0, pc, r0
  5cfeb4:	e08f2002 	add	r2, pc, r2
  5cfeb8:	e08f3003 	add	r3, pc, r3
  5cfebc:	ebf6852f 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  5cfec0:	e59970d8 	ldr	r7, [r9, #216]
  5cfec4:	eafffeee 	b	5cfa84 <_Z12SunMoonSetupPN6glitch5scene13CSceneManagerEPNS0_10ISceneNodeEPKcS4_+0x2e8>
  5cfec8:	e51f028c 	ldr	r0, [pc, #-652]	; 5cfc44 <_Z12SunMoonSetupPN6glitch5scene13CSceneManagerEPNS0_10ISceneNodeEPKcS4_+0x4a8>
  5cfecc:	e3a010a6 	mov	r1, #166	; 0xa6
  5cfed0:	e51f2290 	ldr	r2, [pc, #-656]	; 5cfc48 <_Z12SunMoonSetupPN6glitch5scene13CSceneManagerEPNS0_10ISceneNodeEPKcS4_+0x4ac>
  5cfed4:	e51f3290 	ldr	r3, [pc, #-656]	; 5cfc4c <_Z12SunMoonSetupPN6glitch5scene13CSceneManagerEPNS0_10ISceneNodeEPKcS4_+0x4b0>
  5cfed8:	e08f0000 	add	r0, pc, r0
  5cfedc:	e08f2002 	add	r2, pc, r2
  5cfee0:	e08f3003 	add	r3, pc, r3
  5cfee4:	ebf68525 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  5cfee8:	e59d005c 	ldr	r0, [sp, #92]
  5cfeec:	eafffea5 	b	5cf988 <_Z12SunMoonSetupPN6glitch5scene13CSceneManagerEPNS0_10ISceneNodeEPKcS4_+0x1ec>
