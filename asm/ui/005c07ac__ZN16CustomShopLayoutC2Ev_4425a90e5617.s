/* _ZN16CustomShopLayoutC2Ev
 * CustomShopLayout::CustomShopLayout()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 9279
 * Address: 0x005c07ac  Size: 0x504
 * Instruction mode: ARM
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:CustomShopLayout
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 9279
 * Status: analysis listing
 */

005c07ac <_ZN16CustomShopLayoutC2Ev>:
  5c07ac:	e92d4ff0 	push	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
  5c07b0:	ed2d8b02 	vstmdb	sp!, {d8}
  5c07b4:	e59f44b8 	ldr	r4, [pc, #1208]	; 5c0c74 <_ZN16CustomShopLayoutC2Ev+0x4c8>
  5c07b8:	e59f94b8 	ldr	r9, [pc, #1208]	; 5c0c78 <_ZN16CustomShopLayoutC2Ev+0x4cc>
  5c07bc:	e24dd084 	sub	sp, sp, #132	; 0x84
  5c07c0:	e08f4004 	add	r4, pc, r4
  5c07c4:	e1a05000 	mov	r5, r0
  5c07c8:	e3a06000 	mov	r6, #0	; 0x0
  5c07cc:	e28d8058 	add	r8, sp, #88	; 0x58
  5c07d0:	e7943009 	ldr	r3, [r4, r9]
  5c07d4:	e28d7034 	add	r7, sp, #52	; 0x34
  5c07d8:	e59fa49c 	ldr	sl, [pc, #1180]	; 5c0c7c <_ZN16CustomShopLayoutC2Ev+0x4d0>
  5c07dc:	e5933000 	ldr	r3, [r3]
  5c07e0:	e58d307c 	str	r3, [sp, #124]
  5c07e4:	ebf74088 	bl	390a0c <_ZN7MenuMgr11getInstanceEv>
  5c07e8:	eb001468 	bl	5c5990 <_ZN7MenuMgr13GetShopsFlashEv>
  5c07ec:	e59f348c 	ldr	r3, [pc, #1164]	; 5c0c80 <_ZN16CustomShopLayoutC2Ev+0x4d4>
  5c07f0:	e59f148c 	ldr	r1, [pc, #1164]	; 5c0c84 <_ZN16CustomShopLayoutC2Ev+0x4d8>
  5c07f4:	e1a02006 	mov	r2, r6
  5c07f8:	e5c56008 	strb	r6, [r5, #8]
  5c07fc:	e7943003 	ldr	r3, [r4, r3]
  5c0800:	e08f1001 	add	r1, pc, r1
  5c0804:	e2833008 	add	r3, r3, #8	; 0x8
  5c0808:	e5853000 	str	r3, [r5]
  5c080c:	e59f3474 	ldr	r3, [pc, #1140]	; 5c0c88 <_ZN16CustomShopLayoutC2Ev+0x4dc>
  5c0810:	e5850004 	str	r0, [r5, #4]
  5c0814:	e7940003 	ldr	r0, [r4, r3]
  5c0818:	eb0073c1 	bl	5dd724 <_ZNK17GameObjectManager19GetGameObjectByNameEPKcb>
  5c081c:	e1a01006 	mov	r1, r6
  5c0820:	e595b004 	ldr	fp, [r5, #4]
  5c0824:	e585000c 	str	r0, [r5, #12]
  5c0828:	e1a00008 	mov	r0, r8
  5c082c:	eb0f6445 	bl	999948 <_ZN7gameswf15CharacterHandleC1EPNS_9CharacterE>
  5c0830:	e59f2454 	ldr	r2, [pc, #1108]	; 5c0c8c <_ZN16CustomShopLayoutC2Ev+0x4e0>
  5c0834:	e1a0100b 	mov	r1, fp
  5c0838:	e1a03008 	mov	r3, r8
  5c083c:	e1a00007 	mov	r0, r7
  5c0840:	e08f2002 	add	r2, pc, r2
  5c0844:	eb117891 	bl	a1ea90 <_ZN7gameswf8RenderFX4findEPKcNS_15CharacterHandleE>
  5c0848:	e59f3440 	ldr	r3, [pc, #1088]	; 5c0c90 <_ZN16CustomShopLayoutC2Ev+0x4e4>
  5c084c:	e1a02005 	mov	r2, r5
  5c0850:	e1a00007 	mov	r0, r7
  5c0854:	e7941003 	ldr	r1, [r4, r3]
  5c0858:	eb0f68bf 	bl	99ab5c <_ZN7gameswf15CharacterHandle23registerDisplayCallbackEPFvRNS_11RenderStateEPvES3_>
  5c085c:	e1a00007 	mov	r0, r7
  5c0860:	eb0f6460 	bl	9999e8 <_ZN7gameswf15CharacterHandleD1Ev>
  5c0864:	e1a00008 	mov	r0, r8
  5c0868:	eb0f645e 	bl	9999e8 <_ZN7gameswf15CharacterHandleD1Ev>
  5c086c:	e595000c 	ldr	r0, [r5, #12]
  5c0870:	ebfbda71 	bl	4b723c <_ZNK6Player10getCustomsEv>
  5c0874:	e59f3418 	ldr	r3, [pc, #1048]	; 5c0c94 <_ZN16CustomShopLayoutC2Ev+0x4e8>
  5c0878:	e7947003 	ldr	r7, [r4, r3]
  5c087c:	e1a08000 	mov	r8, r0
  5c0880:	e5970000 	ldr	r0, [r7]
  5c0884:	ebfbda6c 	bl	4b723c <_ZNK6Player10getCustomsEv>
  5c0888:	e1a01000 	mov	r1, r0
  5c088c:	e1a00008 	mov	r0, r8
  5c0890:	ebfb1ba7 	bl	487734 <_ZN13PlayerCustoms8CopyFromERS_>
  5c0894:	e595000c 	ldr	r0, [r5, #12]
  5c0898:	ebfbda67 	bl	4b723c <_ZNK6Player10getCustomsEv>
  5c089c:	e1a08000 	mov	r8, r0
  5c08a0:	e5970000 	ldr	r0, [r7]
  5c08a4:	ebfbda64 	bl	4b723c <_ZNK6Player10getCustomsEv>
  5c08a8:	e2801004 	add	r1, r0, #4	; 0x4
  5c08ac:	e1a00008 	mov	r0, r8
  5c08b0:	ebffdc9a 	bl	5b7b20 <_ZN13PlayerCustoms8SetBonusERKSt6vectorIi13GameAllocatorIiEE>
  5c08b4:	ebf740d9 	bl	390c20 <_ZN13ScriptManager11getInstanceEv>
  5c08b8:	e59f13d8 	ldr	r1, [pc, #984]	; 5c0c98 <_ZN16CustomShopLayoutC2Ev+0x4ec>
  5c08bc:	e1a02006 	mov	r2, r6
  5c08c0:	e08f1001 	add	r1, pc, r1
  5c08c4:	ebfe579a 	bl	556734 <_ZNK13ScriptManager17getScriptFromNameEPKcN6Script5eTypeE>
  5c08c8:	e1a07000 	mov	r7, r0
  5c08cc:	ebfb0b6e 	bl	48368c <_ZN6Script3runEv>
  5c08d0:	e1a01006 	mov	r1, r6
  5c08d4:	e1a00007 	mov	r0, r7
  5c08d8:	ebfb0a55 	bl	483234 <_ZN6Script6updateEi>
  5c08dc:	ebfd0330 	bl	5015a4 <_ZN13CameraManager11getInstanceEv>
  5c08e0:	ebfd0db4 	bl	503fb8 <_ZNK13CameraManager9getCameraEv>
  5c08e4:	e794700a 	ldr	r7, [r4, sl]
  5c08e8:	e597b000 	ldr	fp, [r7]
  5c08ec:	e59b2000 	ldr	r2, [fp]
  5c08f0:	e5928154 	ldr	r8, [r2, #340]
  5c08f4:	e5903000 	ldr	r3, [r0]
  5c08f8:	e1a06000 	mov	r6, r0
  5c08fc:	e1a0e00f 	mov	lr, pc
  5c0900:	e593f150 	ldr	pc, [r3, #336]
  5c0904:	e1a01000 	mov	r1, r0
  5c0908:	e1a0000b 	mov	r0, fp
  5c090c:	e12fff38 	blx	r8
  5c0910:	e597b000 	ldr	fp, [r7]
  5c0914:	e5963000 	ldr	r3, [r6]
  5c0918:	e1a00006 	mov	r0, r6
  5c091c:	e59b2000 	ldr	r2, [fp]
  5c0920:	e5928134 	ldr	r8, [r2, #308]
  5c0924:	e1a0e00f 	mov	lr, pc
  5c0928:	e593f120 	ldr	pc, [r3, #288]
  5c092c:	e1a01000 	mov	r1, r0
  5c0930:	e1a0000b 	mov	r0, fp
  5c0934:	e12fff38 	blx	r8
  5c0938:	e597b000 	ldr	fp, [r7]
  5c093c:	e5963000 	ldr	r3, [r6]
  5c0940:	e1a00006 	mov	r0, r6
  5c0944:	e59b2000 	ldr	r2, [fp]
  5c0948:	e592812c 	ldr	r8, [r2, #300]
  5c094c:	e1a0e00f 	mov	lr, pc
  5c0950:	e593f118 	ldr	pc, [r3, #280]
  5c0954:	e1a01000 	mov	r1, r0
  5c0958:	e1a0000b 	mov	r0, fp
  5c095c:	e12fff38 	blx	r8
  5c0960:	e597b000 	ldr	fp, [r7]
  5c0964:	e5963000 	ldr	r3, [r6]
  5c0968:	e1a00006 	mov	r0, r6
  5c096c:	e59b2000 	ldr	r2, [fp]
  5c0970:	e5928128 	ldr	r8, [r2, #296]
  5c0974:	e1a0e00f 	mov	lr, pc
  5c0978:	e593f114 	ldr	pc, [r3, #276]
  5c097c:	e1a01000 	mov	r1, r0
  5c0980:	e1a0000b 	mov	r0, fp
  5c0984:	e12fff38 	blx	r8
  5c0988:	e597b000 	ldr	fp, [r7]
  5c098c:	e5963000 	ldr	r3, [r6]
  5c0990:	e1a00006 	mov	r0, r6
  5c0994:	e59b2000 	ldr	r2, [fp]
  5c0998:	e5928130 	ldr	r8, [r2, #304]
  5c099c:	e1a0e00f 	mov	lr, pc
  5c09a0:	e593f11c 	ldr	pc, [r3, #284]
  5c09a4:	e1a01000 	mov	r1, r0
  5c09a8:	e1a0000b 	mov	r0, fp
  5c09ac:	e12fff38 	blx	r8
  5c09b0:	e5973000 	ldr	r3, [r7]
  5c09b4:	eddf7aa9 	flds	s15, [pc, #676]
  5c09b8:	e28d1024 	add	r1, sp, #36	; 0x24
  5c09bc:	e1a00003 	mov	r0, r3
  5c09c0:	e5933000 	ldr	r3, [r3]
  5c09c4:	e593310c 	ldr	r3, [r3, #268]
  5c09c8:	edcd7a0a 	fsts	s15, [sp, #40]
  5c09cc:	edcd7a09 	fsts	s15, [sp, #36]
  5c09d0:	eef77a00 	fconsts	s15, #112
  5c09d4:	edcd7a0b 	fsts	s15, [sp, #44]
  5c09d8:	e12fff33 	blx	r3
  5c09dc:	e5963000 	ldr	r3, [r6]
  5c09e0:	e1a00006 	mov	r0, r6
  5c09e4:	e5977000 	ldr	r7, [r7]
  5c09e8:	e1a0e00f 	mov	lr, pc
  5c09ec:	e593f050 	ldr	pc, [r3, #80]
  5c09f0:	e1a01000 	mov	r1, r0
  5c09f4:	e1a00007 	mov	r0, r7
  5c09f8:	eb035c21 	bl	697a84 <_ZN6glitch5scene10ISceneNode25setAbsoluteTransformationERKNS_4core8CMatrix4IfEE>
  5c09fc:	ebf74136 	bl	390edc <_ZN12StateMachine11getInstanceEv>
  5c0a00:	e5902010 	ldr	r2, [r0, #16]
  5c0a04:	e5903014 	ldr	r3, [r0, #20]
  5c0a08:	e0622003 	rsb	r2, r2, r3
  5c0a0c:	e1b02122 	lsrs	r2, r2, #2
  5c0a10:	0a000013 	beq	5c0a64 <_ZN16CustomShopLayoutC2Ev+0x2b8>
  5c0a14:	e5137004 	ldr	r7, [r3, #-4]
  5c0a18:	e3570000 	cmp	r7, #0	; 0x0
  5c0a1c:	0a000010 	beq	5c0a64 <_ZN16CustomShopLayoutC2Ev+0x2b8>
  5c0a20:	e5973000 	ldr	r3, [r7]
  5c0a24:	e1a00007 	mov	r0, r7
  5c0a28:	e1a0e00f 	mov	lr, pc
  5c0a2c:	e593f008 	ldr	pc, [r3, #8]
  5c0a30:	e3500000 	cmp	r0, #0	; 0x0
  5c0a34:	0a00000a 	beq	5c0a64 <_ZN16CustomShopLayoutC2Ev+0x2b8>
  5c0a38:	e59f225c 	ldr	r2, [pc, #604]	; 5c0c9c <_ZN16CustomShopLayoutC2Ev+0x4f0>
  5c0a3c:	e7943002 	ldr	r3, [r4, r2]
  5c0a40:	e1500003 	cmp	r0, r3
  5c0a44:	1a000003 	bne	5c0a58 <_ZN16CustomShopLayoutC2Ev+0x2ac>
  5c0a48:	ea000006 	b	5c0a68 <_ZN16CustomShopLayoutC2Ev+0x2bc>
  5c0a4c:	e7943002 	ldr	r3, [r4, r2]
  5c0a50:	e1500003 	cmp	r0, r3
  5c0a54:	0a000003 	beq	5c0a68 <_ZN16CustomShopLayoutC2Ev+0x2bc>
  5c0a58:	e5900004 	ldr	r0, [r0, #4]
  5c0a5c:	e3500000 	cmp	r0, #0	; 0x0
  5c0a60:	1afffff9 	bne	5c0a4c <_ZN16CustomShopLayoutC2Ev+0x2a0>
  5c0a64:	e3a07000 	mov	r7, #0	; 0x0
  5c0a68:	e1a00006 	mov	r0, r6
  5c0a6c:	e5963000 	ldr	r3, [r6]
  5c0a70:	e1a0e00f 	mov	lr, pc
  5c0a74:	e593f11c 	ldr	pc, [r3, #284]
  5c0a78:	eef77a08 	fconsts	s15, #120
  5c0a7c:	ee070a10 	fmsr	s14, r0
  5c0a80:	ee777a67 	fsubs	s15, s14, s15
  5c0a84:	eef57ac0 	fcmpezs	s15
  5c0a88:	eef1fa10 	fmstat
  5c0a8c:	da000058 	ble	5c0bf4 <_ZN16CustomShopLayoutC2Ev+0x448>
  5c0a90:	e5d73050 	ldrb	r3, [r7, #80]
  5c0a94:	e3530000 	cmp	r3, #0	; 0x0
  5c0a98:	0a00004e 	beq	5c0bd8 <_ZN16CustomShopLayoutC2Ev+0x42c>
  5c0a9c:	eeb28a04 	fconsts	s16, #36
  5c0aa0:	ed9f7a6f 	flds	s14, [pc, #444]
  5c0aa4:	eddf8a6f 	flds	s17, [pc, #444]
  5c0aa8:	ee478a87 	fmacs	s17, s15, s14
  5c0aac:	ed9f7a6e 	flds	s14, [pc, #440]
  5c0ab0:	ee078a87 	fmacs	s16, s15, s14
  5c0ab4:	e794300a 	ldr	r3, [r4, sl]
  5c0ab8:	e5937000 	ldr	r7, [r3]
  5c0abc:	e5973000 	ldr	r3, [r7]
  5c0ac0:	e59360a8 	ldr	r6, [r3, #168]
  5c0ac4:	ebfd02b6 	bl	5015a4 <_ZN13CameraManager11getInstanceEv>
  5c0ac8:	e28d1018 	add	r1, sp, #24	; 0x18
  5c0acc:	edd07a14 	flds	s15, [r0, #80]
  5c0ad0:	ed907a16 	flds	s14, [r0, #88]
  5c0ad4:	ee378a88 	fadds	s16, s15, s16
  5c0ad8:	edd07a15 	flds	s15, [r0, #84]
  5c0adc:	e1a00007 	mov	r0, r7
  5c0ae0:	ee778aa8 	fadds	s17, s15, s17
  5c0ae4:	eddf7a5d 	flds	s15, [pc, #372]
  5c0ae8:	ed8d8a06 	fsts	s16, [sp, #24]
  5c0aec:	ee777a27 	fadds	s15, s14, s15
  5c0af0:	edcd8a07 	fsts	s17, [sp, #28]
  5c0af4:	edcd7a08 	fsts	s15, [sp, #32]
  5c0af8:	e12fff36 	blx	r6
  5c0afc:	e794600a 	ldr	r6, [r4, sl]
  5c0b00:	e5968000 	ldr	r8, [r6]
  5c0b04:	e5983000 	ldr	r3, [r8]
  5c0b08:	e5937100 	ldr	r7, [r3, #256]
  5c0b0c:	ebfd02a4 	bl	5015a4 <_ZN13CameraManager11getInstanceEv>
  5c0b10:	e1a0100d 	mov	r1, sp
  5c0b14:	e1a03000 	mov	r3, r0
  5c0b18:	e1a00008 	mov	r0, r8
  5c0b1c:	edd37a21 	flds	s15, [r3, #132]
  5c0b20:	edcd7a00 	fsts	s15, [sp]
  5c0b24:	edd37a22 	flds	s15, [r3, #136]
  5c0b28:	edcd7a01 	fsts	s15, [sp, #4]
  5c0b2c:	edd37a23 	flds	s15, [r3, #140]
  5c0b30:	edcd7a02 	fsts	s15, [sp, #8]
  5c0b34:	e12fff37 	blx	r7
  5c0b38:	e5960000 	ldr	r0, [r6]
  5c0b3c:	eb030283 	bl	681550 <_ZN6glitch5scene16CCameraSceneNode19recalculateMatricesEv>
  5c0b40:	e59f3158 	ldr	r3, [pc, #344]	; 5c0ca0 <_ZN16CustomShopLayoutC2Ev+0x4f4>
  5c0b44:	e7943003 	ldr	r3, [r4, r3]
  5c0b48:	e5936000 	ldr	r6, [r3]
  5c0b4c:	e5967004 	ldr	r7, [r6, #4]
  5c0b50:	e3570000 	cmp	r7, #0	; 0x0
  5c0b54:	0a000036 	beq	5c0c34 <_ZN16CustomShopLayoutC2Ev+0x488>
  5c0b58:	e595300c 	ldr	r3, [r5, #12]
  5c0b5c:	e5972000 	ldr	r2, [r7]
  5c0b60:	e5933024 	ldr	r3, [r3, #36]
  5c0b64:	e5926070 	ldr	r6, [r2, #112]
  5c0b68:	e3530000 	cmp	r3, #0	; 0x0
  5c0b6c:	e58d3030 	str	r3, [sp, #48]
  5c0b70:	0a000005 	beq	5c0b8c <_ZN16CustomShopLayoutC2Ev+0x3e0>
  5c0b74:	e5932000 	ldr	r2, [r3]
  5c0b78:	e3a01001 	mov	r1, #1	; 0x1
  5c0b7c:	e512000c 	ldr	r0, [r2, #-12]
  5c0b80:	e2800004 	add	r0, r0, #4	; 0x4
  5c0b84:	e0830000 	add	r0, r3, r0
  5c0b88:	ebf7182c 	bl	386c40 <__aeabi_uwrite8+0x610>
  5c0b8c:	e1a00007 	mov	r0, r7
  5c0b90:	e28d1030 	add	r1, sp, #48	; 0x30
  5c0b94:	e12fff36 	blx	r6
  5c0b98:	e59d3030 	ldr	r3, [sp, #48]
  5c0b9c:	e3530000 	cmp	r3, #0	; 0x0
  5c0ba0:	0a000003 	beq	5c0bb4 <_ZN16CustomShopLayoutC2Ev+0x408>
  5c0ba4:	e5932000 	ldr	r2, [r3]
  5c0ba8:	e512000c 	ldr	r0, [r2, #-12]
  5c0bac:	e0830000 	add	r0, r3, r0
  5c0bb0:	ebf72289 	bl	3895dc <_ZN6glitch21intrusive_ptr_releaseEPKNS_17IReferenceCountedE>
  5c0bb4:	e7943009 	ldr	r3, [r4, r9]
  5c0bb8:	e1a00005 	mov	r0, r5
  5c0bbc:	e59d207c 	ldr	r2, [sp, #124]
  5c0bc0:	e5933000 	ldr	r3, [r3]
  5c0bc4:	e1520003 	cmp	r2, r3
  5c0bc8:	1a000023 	bne	5c0c5c <_ZN16CustomShopLayoutC2Ev+0x4b0>
  5c0bcc:	e28dd084 	add	sp, sp, #132	; 0x84
  5c0bd0:	ecbd8b02 	vldmia	sp!, {d8}
  5c0bd4:	e8bd8ff0 	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
  5c0bd8:	ed9f7a24 	flds	s14, [pc, #144]
  5c0bdc:	ee677a87 	fmuls	s15, s15, s14
  5c0be0:	eef38a0e 	fconsts	s17, #62
  5c0be4:	eeb28a04 	fconsts	s16, #36
  5c0be8:	ee778aa8 	fadds	s17, s15, s17
  5c0bec:	ee378a88 	fadds	s16, s15, s16
  5c0bf0:	eaffffaf 	b	5c0ab4 <_ZN16CustomShopLayoutC2Ev+0x308>
  5c0bf4:	e794300a 	ldr	r3, [r4, sl]
  5c0bf8:	e5937000 	ldr	r7, [r3]
  5c0bfc:	e5973000 	ldr	r3, [r7]
  5c0c00:	e59360a8 	ldr	r6, [r3, #168]
  5c0c04:	ebfd0266 	bl	5015a4 <_ZN13CameraManager11getInstanceEv>
  5c0c08:	e28d100c 	add	r1, sp, #12	; 0xc
  5c0c0c:	e1a03000 	mov	r3, r0
  5c0c10:	e1a00007 	mov	r0, r7
  5c0c14:	edd37a14 	flds	s15, [r3, #80]
  5c0c18:	edcd7a03 	fsts	s15, [sp, #12]
  5c0c1c:	edd37a15 	flds	s15, [r3, #84]
  5c0c20:	edcd7a04 	fsts	s15, [sp, #16]
  5c0c24:	edd37a16 	flds	s15, [r3, #88]
  5c0c28:	edcd7a05 	fsts	s15, [sp, #20]
  5c0c2c:	e12fff36 	blx	r6
  5c0c30:	eaffffb1 	b	5c0afc <_ZN16CustomShopLayoutC2Ev+0x350>
  5c0c34:	e59f0068 	ldr	r0, [pc, #104]	; 5c0ca4 <_ZN16CustomShopLayoutC2Ev+0x4f8>
  5c0c38:	e3a010a6 	mov	r1, #166	; 0xa6
  5c0c3c:	e59f2064 	ldr	r2, [pc, #100]	; 5c0ca8 <_ZN16CustomShopLayoutC2Ev+0x4fc>
  5c0c40:	e59f3064 	ldr	r3, [pc, #100]	; 5c0cac <_ZN16CustomShopLayoutC2Ev+0x500>
  5c0c44:	e08f0000 	add	r0, pc, r0
  5c0c48:	e08f2002 	add	r2, pc, r2
  5c0c4c:	e08f3003 	add	r3, pc, r3
  5c0c50:	ebf6c1ca 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  5c0c54:	e5967004 	ldr	r7, [r6, #4]
  5c0c58:	eaffffbe 	b	5c0b58 <_ZN16CustomShopLayoutC2Ev+0x3ac>
  5c0c5c:	ebf6bf72 	bl	370a2c <_ZN3glf11GlobalsBaseD1Ev-0xb1c>
  5c0c60:	00000000 	.word	0x00000000
  5c0c64:	42f00000 	.word	0x42f00000
  5c0c68:	42480000 	.word	0x42480000
  5c0c6c:	428c0000 	.word	0x428c0000
  5c0c70:	42700000 	.word	0x42700000
  5c0c74:	008c4ce4 	.word	0x008c4ce4
  5c0c78:	00004038 	.word	0x00004038
  5c0c7c:	00001f5c 	.word	0x00001f5c
  5c0c80:	000016ec 	.word	0x000016ec
  5c0c84:	0077a924 	.word	0x0077a924
  5c0c88:	00003600 	.word	0x00003600
  5c0c8c:	0079135c 	.word	0x0079135c
  5c0c90:	00000cb8 	.word	0x00000cb8
  5c0c94:	00003748 	.word	0x00003748
  5c0c98:	007912f8 	.word	0x007912f8
  5c0c9c:	00003ae4 	.word	0x00003ae4
  5c0ca0:	00000618 	.word	0x00000618
  5c0ca4:	00769150 	.word	0x00769150
  5c0ca8:	00791350 	.word	0x00791350
  5c0cac:	00769184 	.word	0x00769184
