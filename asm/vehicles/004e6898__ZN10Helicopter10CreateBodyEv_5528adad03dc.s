/* _ZN10Helicopter10CreateBodyEv
 * Helicopter::CreateBody()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 34139
 * Address: 0x004e6898  Size: 0x189c
 * Instruction mode: ARM
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Helicopter; source candidate from embedded path
 * Source file candidate: Helicopter.cpp
 * Section: .text
 * Alias symbol indices: 34139
 * Status: analysis listing
 */

004e6898 <_ZN10Helicopter10CreateBodyEv>:
  4e6898:	e92d4ff0 	push	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
  4e689c:	ed2d8b0c 	vstmdb	sp!, {d8-d13}
  4e68a0:	e5903050 	ldr	r3, [r0, #80]
  4e68a4:	e59f61e0 	ldr	r6, [pc, #480]	; 4e6a8c <_ZN10Helicopter10CreateBodyEv+0x1f4>
  4e68a8:	e24dde47 	sub	sp, sp, #1136	; 0x470
  4e68ac:	e3530014 	cmp	r3, #20	; 0x14
  4e68b0:	e24dd00c 	sub	sp, sp, #12	; 0xc
  4e68b4:	e08f6006 	add	r6, pc, r6
  4e68b8:	e1a04000 	mov	r4, r0
  4e68bc:	0a000004 	beq	4e68d4 <_ZN10Helicopter10CreateBodyEv+0x3c>
  4e68c0:	eb04e212 	bl	61f110 <_ZN7Vehicle10CreateBodyEv>
  4e68c4:	e28dd07c 	add	sp, sp, #124	; 0x7c
  4e68c8:	e28ddb01 	add	sp, sp, #1024	; 0x400
  4e68cc:	ecbd8b0c 	vldmia	sp!, {d8-d13}
  4e68d0:	e8bd8ff0 	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
  4e68d4:	e59f31b4 	ldr	r3, [pc, #436]	; 4e6a90 <_ZN10Helicopter10CreateBodyEv+0x1f8>
  4e68d8:	e5900024 	ldr	r0, [r0, #36]
  4e68dc:	e7963003 	ldr	r3, [r6, r3]
  4e68e0:	e3500000 	cmp	r0, #0	; 0x0
  4e68e4:	e5935000 	ldr	r5, [r3]
  4e68e8:	0a000028 	beq	4e6990 <_ZN10Helicopter10CreateBodyEv+0xf8>
  4e68ec:	e5903000 	ldr	r3, [r0]
  4e68f0:	e28d1d11 	add	r1, sp, #1088	; 0x440
  4e68f4:	eddf7a71 	flds	s15, [pc, #452]
  4e68f8:	e2811004 	add	r1, r1, #4	; 0x4
  4e68fc:	ee172a90 	fmrs	r2, s15
  4e6900:	e59330a8 	ldr	r3, [r3, #168]
  4e6904:	e58d244c 	str	r2, [sp, #1100]
  4e6908:	e58d2444 	str	r2, [sp, #1092]
  4e690c:	e58d2448 	str	r2, [sp, #1096]
  4e6910:	e12fff33 	blx	r3
  4e6914:	e5940024 	ldr	r0, [r4, #36]
  4e6918:	e3500000 	cmp	r0, #0	; 0x0
  4e691c:	0a000582 	beq	4e7f2c <_ZN10Helicopter10CreateBodyEv+0x1694>
  4e6920:	eef77a00 	fconsts	s15, #112
  4e6924:	e5903000 	ldr	r3, [r0]
  4e6928:	e28d1e43 	add	r1, sp, #1072	; 0x430
  4e692c:	e2811008 	add	r1, r1, #8	; 0x8
  4e6930:	e5933098 	ldr	r3, [r3, #152]
  4e6934:	ee177a90 	fmrs	r7, s15
  4e6938:	e58d7440 	str	r7, [sp, #1088]
  4e693c:	e58d7438 	str	r7, [sp, #1080]
  4e6940:	e58d743c 	str	r7, [sp, #1084]
  4e6944:	e12fff33 	blx	r3
  4e6948:	e5940024 	ldr	r0, [r4, #36]
  4e694c:	e3500000 	cmp	r0, #0	; 0x0
  4e6950:	0a00057f 	beq	4e7f54 <_ZN10Helicopter10CreateBodyEv+0x16bc>
  4e6954:	e5903000 	ldr	r3, [r0]
  4e6958:	eddf7a58 	flds	s15, [pc, #352]
  4e695c:	e28d1ff5 	add	r1, sp, #980	; 0x3d4
  4e6960:	e59330a0 	ldr	r3, [r3, #160]
  4e6964:	edcd7af7 	fsts	s15, [sp, #988]
  4e6968:	edcd7af5 	fsts	s15, [sp, #980]
  4e696c:	edcd7af6 	fsts	s15, [sp, #984]
  4e6970:	eef77a00 	fconsts	s15, #112
  4e6974:	edcd7af8 	fsts	s15, [sp, #992]
  4e6978:	e12fff33 	blx	r3
  4e697c:	e5940024 	ldr	r0, [r4, #36]
  4e6980:	e3500000 	cmp	r0, #0	; 0x0
  4e6984:	0a00057c 	beq	4e7f7c <_ZN10Helicopter10CreateBodyEv+0x16e4>
  4e6988:	e3a01001 	mov	r1, #1	; 0x1
  4e698c:	eb06c8db 	bl	698d00 <_ZN6glitch5scene10ISceneNode22updateAbsolutePositionEb>
  4e6990:	e594309c 	ldr	r3, [r4, #156]
  4e6994:	e3a07001 	mov	r7, #1	; 0x1
  4e6998:	e3a08000 	mov	r8, #0	; 0x0
  4e699c:	e3530000 	cmp	r3, #0	; 0x0
  4e69a0:	059430dc 	ldreq	r3, [r4, #220]
  4e69a4:	e1a00003 	mov	r0, r3
  4e69a8:	e5933000 	ldr	r3, [r3]
  4e69ac:	e1a0e00f 	mov	lr, pc
  4e69b0:	e593f044 	ldr	pc, [r3, #68]
  4e69b4:	ed9f7a33 	flds	s14, [pc, #204]
  4e69b8:	e28d1c02 	add	r1, sp, #512	; 0x200
  4e69bc:	e3a03002 	mov	r3, #2	; 0x2
  4e69c0:	edd06a02 	flds	s13, [r0, #8]
  4e69c4:	edd07a05 	flds	s15, [r0, #20]
  4e69c8:	ee869a87 	fdivs	s18, s13, s14
  4e69cc:	ed90aa00 	flds	s20, [r0]
  4e69d0:	edd0aa01 	flds	s21, [r0, #4]
  4e69d4:	edd09a03 	flds	s19, [r0, #12]
  4e69d8:	ed908a04 	flds	s16, [r0, #16]
  4e69dc:	e1a00005 	mov	r0, r5
  4e69e0:	e58d3200 	str	r3, [sp, #512]
  4e69e4:	e58d822c 	str	r8, [sp, #556]
  4e69e8:	e5cd7224 	strb	r7, [sp, #548]
  4e69ec:	e5cd7225 	strb	r7, [sp, #549]
  4e69f0:	e5cd8226 	strb	r8, [sp, #550]
  4e69f4:	e5cd7228 	strb	r7, [sp, #552]
  4e69f8:	e5cd7227 	strb	r7, [sp, #551]
  4e69fc:	eec78a87 	fdivs	s17, s15, s14
  4e6a00:	eddf7a2e 	flds	s15, [pc, #184]
  4e6a04:	edcd7a88 	fsts	s15, [sp, #544]
  4e6a08:	edcd7a81 	fsts	s15, [sp, #516]
  4e6a0c:	edcd7a82 	fsts	s15, [sp, #520]
  4e6a10:	edcd7a83 	fsts	s15, [sp, #524]
  4e6a14:	edcd7a84 	fsts	s15, [sp, #528]
  4e6a18:	edcd7a85 	fsts	s15, [sp, #532]
  4e6a1c:	edcd7a86 	fsts	s15, [sp, #536]
  4e6a20:	edcd7a87 	fsts	s15, [sp, #540]
  4e6a24:	ed8d9a8d 	fsts	s18, [sp, #564]
  4e6a28:	eef77a00 	fconsts	s15, #112
  4e6a2c:	edcd8a8e 	fsts	s17, [sp, #568]
  4e6a30:	edcd7a8c 	fsts	s15, [sp, #560]
  4e6a34:	eb1214b0 	bl	96bcfc <_ZN7b2World10CreateBodyEPK9b2BodyDef>
  4e6a38:	e59f1054 	ldr	r1, [pc, #84]	; 4e6a94 <_ZN10Helicopter10CreateBodyEv+0x1fc>
  4e6a3c:	e3002131 	movw	r2, #305	; 0x131
  4e6a40:	e1a03007 	mov	r3, r7
  4e6a44:	e08f1001 	add	r1, pc, r1
  4e6a48:	e5840184 	str	r0, [r4, #388]
  4e6a4c:	e58080a4 	str	r8, [r0, #164]
  4e6a50:	e3a000a0 	mov	r0, #160	; 0xa0
  4e6a54:	ebfa9614 	bl	38c2ac <_Z11CustomAllocjPKcii>
  4e6a58:	e59412dc 	ldr	r1, [r4, #732]
  4e6a5c:	e1a03007 	mov	r3, r7
  4e6a60:	e5942184 	ldr	r2, [r4, #388]
  4e6a64:	e0811007 	add	r1, r1, r7
  4e6a68:	e1a05000 	mov	r5, r0
  4e6a6c:	ebfbc034 	bl	3d6b44 <_ZN16PhysicAttributesC1EiP6b2Bodyb>
  4e6a70:	e59432dc 	ldr	r3, [r4, #732]
  4e6a74:	e584502c 	str	r5, [r4, #44]
  4e6a78:	e1530008 	cmp	r3, r8
  4e6a7c:	da00001a 	ble	4e6aec <_ZN10Helicopter10CreateBodyEv+0x254>
  4e6a80:	e1a00005 	mov	r0, r5
  4e6a84:	ea000011 	b	4e6ad0 <_ZN10Helicopter10CreateBodyEv+0x238>
  4e6a88:	42c80000 	.word	0x42c80000
  4e6a8c:	0099ebf0 	.word	0x0099ebf0
  4e6a90:	0000192c 	.word	0x0000192c
  4e6a94:	0085cf3c 	.word	0x0085cf3c
  4e6a98:	0085ca8c 	.word	0x0085ca8c
  4e6a9c:	0085ca5c 	.word	0x0085ca5c
  4e6aa0:	0085ca28 	.word	0x0085ca28
  4e6aa4:	0085c9f4 	.word	0x0085c9f4
  4e6aa8:	0085c9a8 	.word	0x0085c9a8
  4e6aac:	0085c978 	.word	0x0085c978
  4e6ab0:	0085c944 	.word	0x0085c944
  4e6ab4:	0085c910 	.word	0x0085c910
  4e6ab8:	000026a0 	.word	0x000026a0
  4e6abc:	00001828 	.word	0x00001828
  4e6ac0:	00000000 	.word	0x00000000
  4e6ac4:	3e4ccccd 	.word	0x3e4ccccd
  4e6ac8:	3c23d70a 	.word	0x3c23d70a
  4e6acc:	e594002c 	ldr	r0, [r4, #44]
  4e6ad0:	e2888001 	add	r8, r8, #1	; 0x1
  4e6ad4:	e3a02001 	mov	r2, #1	; 0x1
  4e6ad8:	e1a01008 	mov	r1, r8
  4e6adc:	ebfbe975 	bl	3e10b8 <_ZN16PhysicAttributes13SetIsOnGroundEib>
  4e6ae0:	e59432dc 	ldr	r3, [r4, #732]
  4e6ae4:	e1530008 	cmp	r3, r8
  4e6ae8:	cafffff7 	bgt	4e6acc <_ZN10Helicopter10CreateBodyEv+0x234>
  4e6aec:	ee799aca 	fsubs	s19, s19, s20
  4e6af0:	e5941024 	ldr	r1, [r4, #36]
  4e6af4:	e3a03000 	mov	r3, #0	; 0x0
  4e6af8:	e58d33d0 	str	r3, [sp, #976]
  4e6afc:	e1510003 	cmp	r1, r3
  4e6b00:	e58d33c4 	str	r3, [sp, #964]
  4e6b04:	e58d33c8 	str	r3, [sp, #968]
  4e6b08:	e58d33cc 	str	r3, [sp, #972]
  4e6b0c:	ee38da6a 	fsubs	s26, s16, s21
  4e6b10:	edc49acb 	fsts	s19, [r4, #812]
  4e6b14:	ed84daca 	fsts	s26, [r4, #808]
  4e6b18:	0a0004b3 	beq	4e7dec <_ZN10Helicopter10CreateBodyEv+0x1554>
  4e6b1c:	e28d7e47 	add	r7, sp, #1136	; 0x470
  4e6b20:	e51f2090 	ldr	r2, [pc, #-144]	; 4e6a98 <_ZN10Helicopter10CreateBodyEv+0x200>
  4e6b24:	e2877004 	add	r7, r7, #4	; 0x4
  4e6b28:	e28d5ff1 	add	r5, sp, #964	; 0x3c4
  4e6b2c:	e1a00007 	mov	r0, r7
  4e6b30:	e08f2002 	add	r2, pc, r2
  4e6b34:	eb06c7a1 	bl	6989c0 <_ZN6glitch5scene10ISceneNode19getSceneNodeFromUIDEPKc>
  4e6b38:	e1a01007 	mov	r1, r7
  4e6b3c:	e1a00005 	mov	r0, r5
  4e6b40:	ebfc3ea3 	bl	3f65d4 <_ZN5boost13intrusive_ptrIN6glitch5scene10ISceneNodeEEaSERKS4_>
  4e6b44:	e59d3474 	ldr	r3, [sp, #1140]
  4e6b48:	e3530000 	cmp	r3, #0	; 0x0
  4e6b4c:	0a000003 	beq	4e6b60 <_ZN10Helicopter10CreateBodyEv+0x2c8>
  4e6b50:	e5932000 	ldr	r2, [r3]
  4e6b54:	e512000c 	ldr	r0, [r2, #-12]
  4e6b58:	e0830000 	add	r0, r3, r0
  4e6b5c:	ebfa8a9e 	bl	3895dc <_ZN6glitch21intrusive_ptr_releaseEPKNS_17IReferenceCountedE>
  4e6b60:	e5941024 	ldr	r1, [r4, #36]
  4e6b64:	e3510000 	cmp	r1, #0	; 0x0
  4e6b68:	0a0004a9 	beq	4e7e14 <_ZN10Helicopter10CreateBodyEv+0x157c>
  4e6b6c:	e51f20d8 	ldr	r2, [pc, #-216]	; 4e6a9c <_ZN10Helicopter10CreateBodyEv+0x204>
  4e6b70:	e28d7e47 	add	r7, sp, #1136	; 0x470
  4e6b74:	e1a00007 	mov	r0, r7
  4e6b78:	e08f2002 	add	r2, pc, r2
  4e6b7c:	eb06c78f 	bl	6989c0 <_ZN6glitch5scene10ISceneNode19getSceneNodeFromUIDEPKc>
  4e6b80:	e1a01007 	mov	r1, r7
  4e6b84:	e2850004 	add	r0, r5, #4	; 0x4
  4e6b88:	ebfc3e91 	bl	3f65d4 <_ZN5boost13intrusive_ptrIN6glitch5scene10ISceneNodeEEaSERKS4_>
  4e6b8c:	e59d3470 	ldr	r3, [sp, #1136]
  4e6b90:	e3530000 	cmp	r3, #0	; 0x0
  4e6b94:	0a000003 	beq	4e6ba8 <_ZN10Helicopter10CreateBodyEv+0x310>
  4e6b98:	e5932000 	ldr	r2, [r3]
  4e6b9c:	e512000c 	ldr	r0, [r2, #-12]
  4e6ba0:	e0830000 	add	r0, r3, r0
  4e6ba4:	ebfa8a8c 	bl	3895dc <_ZN6glitch21intrusive_ptr_releaseEPKNS_17IReferenceCountedE>
  4e6ba8:	e5941024 	ldr	r1, [r4, #36]
  4e6bac:	e3510000 	cmp	r1, #0	; 0x0
  4e6bb0:	0a0004a1 	beq	4e7e3c <_ZN10Helicopter10CreateBodyEv+0x15a4>
  4e6bb4:	e28d7e46 	add	r7, sp, #1120	; 0x460
  4e6bb8:	e51f2120 	ldr	r2, [pc, #-288]	; 4e6aa0 <_ZN10Helicopter10CreateBodyEv+0x208>
  4e6bbc:	e287700c 	add	r7, r7, #12	; 0xc
  4e6bc0:	e1a00007 	mov	r0, r7
  4e6bc4:	e08f2002 	add	r2, pc, r2
  4e6bc8:	eb06c77c 	bl	6989c0 <_ZN6glitch5scene10ISceneNode19getSceneNodeFromUIDEPKc>
  4e6bcc:	e1a01007 	mov	r1, r7
  4e6bd0:	e2850008 	add	r0, r5, #8	; 0x8
  4e6bd4:	ebfc3e7e 	bl	3f65d4 <_ZN5boost13intrusive_ptrIN6glitch5scene10ISceneNodeEEaSERKS4_>
  4e6bd8:	e59d346c 	ldr	r3, [sp, #1132]
  4e6bdc:	e3530000 	cmp	r3, #0	; 0x0
  4e6be0:	0a000003 	beq	4e6bf4 <_ZN10Helicopter10CreateBodyEv+0x35c>
  4e6be4:	e5932000 	ldr	r2, [r3]
  4e6be8:	e512000c 	ldr	r0, [r2, #-12]
  4e6bec:	e0830000 	add	r0, r3, r0
  4e6bf0:	ebfa8a79 	bl	3895dc <_ZN6glitch21intrusive_ptr_releaseEPKNS_17IReferenceCountedE>
  4e6bf4:	e5941024 	ldr	r1, [r4, #36]
  4e6bf8:	e3510000 	cmp	r1, #0	; 0x0
  4e6bfc:	0a000498 	beq	4e7e64 <_ZN10Helicopter10CreateBodyEv+0x15cc>
  4e6c00:	e28d7e46 	add	r7, sp, #1120	; 0x460
  4e6c04:	e51f2168 	ldr	r2, [pc, #-360]	; 4e6aa4 <_ZN10Helicopter10CreateBodyEv+0x20c>
  4e6c08:	e2877008 	add	r7, r7, #8	; 0x8
  4e6c0c:	e1a00007 	mov	r0, r7
  4e6c10:	e08f2002 	add	r2, pc, r2
  4e6c14:	eb06c769 	bl	6989c0 <_ZN6glitch5scene10ISceneNode19getSceneNodeFromUIDEPKc>
  4e6c18:	e285000c 	add	r0, r5, #12	; 0xc
  4e6c1c:	e1a01007 	mov	r1, r7
  4e6c20:	ebfc3e6b 	bl	3f65d4 <_ZN5boost13intrusive_ptrIN6glitch5scene10ISceneNodeEEaSERKS4_>
  4e6c24:	e59d3468 	ldr	r3, [sp, #1128]
  4e6c28:	e3530000 	cmp	r3, #0	; 0x0
  4e6c2c:	0a000003 	beq	4e6c40 <_ZN10Helicopter10CreateBodyEv+0x3a8>
  4e6c30:	e5932000 	ldr	r2, [r3]
  4e6c34:	e512000c 	ldr	r0, [r2, #-12]
  4e6c38:	e0830000 	add	r0, r3, r0
  4e6c3c:	ebfa8a66 	bl	3895dc <_ZN6glitch21intrusive_ptr_releaseEPKNS_17IReferenceCountedE>
  4e6c40:	e5941024 	ldr	r1, [r4, #36]
  4e6c44:	e3a03000 	mov	r3, #0	; 0x0
  4e6c48:	e58d33c0 	str	r3, [sp, #960]
  4e6c4c:	e1510003 	cmp	r1, r3
  4e6c50:	e58d33b4 	str	r3, [sp, #948]
  4e6c54:	e58d33b8 	str	r3, [sp, #952]
  4e6c58:	e58d33bc 	str	r3, [sp, #956]
  4e6c5c:	0a00048a 	beq	4e7e8c <_ZN10Helicopter10CreateBodyEv+0x15f4>
  4e6c60:	e28d7e46 	add	r7, sp, #1120	; 0x460
  4e6c64:	e51f21c4 	ldr	r2, [pc, #-452]	; 4e6aa8 <_ZN10Helicopter10CreateBodyEv+0x210>
  4e6c68:	e2877004 	add	r7, r7, #4	; 0x4
  4e6c6c:	e28d5fed 	add	r5, sp, #948	; 0x3b4
  4e6c70:	e1a00007 	mov	r0, r7
  4e6c74:	e08f2002 	add	r2, pc, r2
  4e6c78:	eb06c750 	bl	6989c0 <_ZN6glitch5scene10ISceneNode19getSceneNodeFromUIDEPKc>
  4e6c7c:	e1a01007 	mov	r1, r7
  4e6c80:	e1a00005 	mov	r0, r5
  4e6c84:	ebfc3e52 	bl	3f65d4 <_ZN5boost13intrusive_ptrIN6glitch5scene10ISceneNodeEEaSERKS4_>
  4e6c88:	e59d3464 	ldr	r3, [sp, #1124]
  4e6c8c:	e3530000 	cmp	r3, #0	; 0x0
  4e6c90:	0a000003 	beq	4e6ca4 <_ZN10Helicopter10CreateBodyEv+0x40c>
  4e6c94:	e5932000 	ldr	r2, [r3]
  4e6c98:	e512000c 	ldr	r0, [r2, #-12]
  4e6c9c:	e0830000 	add	r0, r3, r0
  4e6ca0:	ebfa8a4d 	bl	3895dc <_ZN6glitch21intrusive_ptr_releaseEPKNS_17IReferenceCountedE>
  4e6ca4:	e5941024 	ldr	r1, [r4, #36]
  4e6ca8:	e3510000 	cmp	r1, #0	; 0x0
  4e6cac:	0a00048a 	beq	4e7edc <_ZN10Helicopter10CreateBodyEv+0x1644>
  4e6cb0:	e51f220c 	ldr	r2, [pc, #-524]	; 4e6aac <_ZN10Helicopter10CreateBodyEv+0x214>
  4e6cb4:	e28d7e46 	add	r7, sp, #1120	; 0x460
  4e6cb8:	e1a00007 	mov	r0, r7
  4e6cbc:	e08f2002 	add	r2, pc, r2
  4e6cc0:	eb06c73e 	bl	6989c0 <_ZN6glitch5scene10ISceneNode19getSceneNodeFromUIDEPKc>
  4e6cc4:	e1a01007 	mov	r1, r7
  4e6cc8:	e2850004 	add	r0, r5, #4	; 0x4
  4e6ccc:	ebfc3e40 	bl	3f65d4 <_ZN5boost13intrusive_ptrIN6glitch5scene10ISceneNodeEEaSERKS4_>
  4e6cd0:	e59d3460 	ldr	r3, [sp, #1120]
  4e6cd4:	e3530000 	cmp	r3, #0	; 0x0
  4e6cd8:	0a000003 	beq	4e6cec <_ZN10Helicopter10CreateBodyEv+0x454>
  4e6cdc:	e5932000 	ldr	r2, [r3]
  4e6ce0:	e512000c 	ldr	r0, [r2, #-12]
  4e6ce4:	e0830000 	add	r0, r3, r0
  4e6ce8:	ebfa8a3b 	bl	3895dc <_ZN6glitch21intrusive_ptr_releaseEPKNS_17IReferenceCountedE>
  4e6cec:	e5941024 	ldr	r1, [r4, #36]
  4e6cf0:	e3510000 	cmp	r1, #0	; 0x0
  4e6cf4:	0a000482 	beq	4e7f04 <_ZN10Helicopter10CreateBodyEv+0x166c>
  4e6cf8:	e28d7e45 	add	r7, sp, #1104	; 0x450
  4e6cfc:	e51f2254 	ldr	r2, [pc, #-596]	; 4e6ab0 <_ZN10Helicopter10CreateBodyEv+0x218>
  4e6d00:	e287700c 	add	r7, r7, #12	; 0xc
  4e6d04:	e1a00007 	mov	r0, r7
  4e6d08:	e08f2002 	add	r2, pc, r2
  4e6d0c:	eb06c72b 	bl	6989c0 <_ZN6glitch5scene10ISceneNode19getSceneNodeFromUIDEPKc>
  4e6d10:	e1a01007 	mov	r1, r7
  4e6d14:	e2850008 	add	r0, r5, #8	; 0x8
  4e6d18:	ebfc3e2d 	bl	3f65d4 <_ZN5boost13intrusive_ptrIN6glitch5scene10ISceneNodeEEaSERKS4_>
  4e6d1c:	e59d345c 	ldr	r3, [sp, #1116]
  4e6d20:	e3530000 	cmp	r3, #0	; 0x0
  4e6d24:	0a000003 	beq	4e6d38 <_ZN10Helicopter10CreateBodyEv+0x4a0>
  4e6d28:	e5932000 	ldr	r2, [r3]
  4e6d2c:	e512000c 	ldr	r0, [r2, #-12]
  4e6d30:	e0830000 	add	r0, r3, r0
  4e6d34:	ebfa8a28 	bl	3895dc <_ZN6glitch21intrusive_ptr_releaseEPKNS_17IReferenceCountedE>
  4e6d38:	e5941024 	ldr	r1, [r4, #36]
  4e6d3c:	e3510000 	cmp	r1, #0	; 0x0
  4e6d40:	0a00041f 	beq	4e7dc4 <_ZN10Helicopter10CreateBodyEv+0x152c>
  4e6d44:	e28d7e45 	add	r7, sp, #1104	; 0x450
  4e6d48:	e51f229c 	ldr	r2, [pc, #-668]	; 4e6ab4 <_ZN10Helicopter10CreateBodyEv+0x21c>
  4e6d4c:	e2877008 	add	r7, r7, #8	; 0x8
  4e6d50:	e1a00007 	mov	r0, r7
  4e6d54:	e08f2002 	add	r2, pc, r2
  4e6d58:	eb06c718 	bl	6989c0 <_ZN6glitch5scene10ISceneNode19getSceneNodeFromUIDEPKc>
  4e6d5c:	e285000c 	add	r0, r5, #12	; 0xc
  4e6d60:	e1a01007 	mov	r1, r7
  4e6d64:	ebfc3e1a 	bl	3f65d4 <_ZN5boost13intrusive_ptrIN6glitch5scene10ISceneNodeEEaSERKS4_>
  4e6d68:	e59d3458 	ldr	r3, [sp, #1112]
  4e6d6c:	e3530000 	cmp	r3, #0	; 0x0
  4e6d70:	0a000003 	beq	4e6d84 <_ZN10Helicopter10CreateBodyEv+0x4ec>
  4e6d74:	e5932000 	ldr	r2, [r3]
  4e6d78:	e512000c 	ldr	r0, [r2, #-12]
  4e6d7c:	e0830000 	add	r0, r3, r0
  4e6d80:	ebfa8a15 	bl	3895dc <_ZN6glitch21intrusive_ptr_releaseEPKNS_17IReferenceCountedE>
  4e6d84:	e51f82d4 	ldr	r8, [pc, #-724]	; 4e6ab8 <_ZN10Helicopter10CreateBodyEv+0x220>
  4e6d88:	e30f0efe 	movw	r0, #65278	; 0xfefe
  4e6d8c:	e51f92d8 	ldr	r9, [pc, #-728]	; 4e6abc <_ZN10Helicopter10CreateBodyEv+0x224>
  4e6d90:	e30f1ede 	movw	r1, #65246	; 0xfede
  4e6d94:	e30f2ee2 	movw	r2, #65250	; 0xfee2
  4e6d98:	e30fcee0 	movw	ip, #65248	; 0xfee0
  4e6d9c:	e796e008 	ldr	lr, [r6, r8]
  4e6da0:	e28dbe47 	add	fp, sp, #1136	; 0x470
  4e6da4:	e28bb008 	add	fp, fp, #8	; 0x8
  4e6da8:	e34f1fff 	movt	r1, #65535	; 0xffff
  4e6dac:	e28ee008 	add	lr, lr, #8	; 0x8
  4e6db0:	e34f2fff 	movt	r2, #65535	; 0xffff
  4e6db4:	e7965009 	ldr	r5, [r6, r9]
  4e6db8:	e34fcfff 	movt	ip, #65535	; 0xffff
  4e6dbc:	e58de33c 	str	lr, [sp, #828]
  4e6dc0:	e34f0fff 	movt	r0, #65535	; 0xffff
  4e6dc4:	e58de35c 	str	lr, [sp, #860]
  4e6dc8:	e3e070ff 	mvn	r7, #255	; 0xff
  4e6dcc:	e28dec03 	add	lr, sp, #768	; 0x300
  4e6dd0:	e3a03000 	mov	r3, #0	; 0x0
  4e6dd4:	ed5f7ac7 	flds	s15, [pc, #-796]
  4e6dd8:	e18b30b2 	strh	r3, [fp, r2]
  4e6ddc:	e3e0a000 	mvn	sl, #0	; 0x0
  4e6de0:	e3a02001 	mov	r2, #1	; 0x1
  4e6de4:	e18ba0bc 	strh	sl, [fp, ip]
  4e6de8:	ed5f6acb 	flds	s13, [pc, #-812]
  4e6dec:	e58d3184 	str	r3, [sp, #388]
  4e6df0:	e285c008 	add	ip, r5, #8	; 0x8
  4e6df4:	e18b20b1 	strh	r2, [fp, r1]
  4e6df8:	ed1f7ace 	flds	s14, [pc, #-824]
  4e6dfc:	e1a01003 	mov	r1, r3
  4e6e00:	e5cd3354 	strb	r3, [sp, #852]
  4e6e04:	e58d3360 	str	r3, [sp, #864]
  4e6e08:	edcd6ad2 	fsts	s13, [sp, #840]
  4e6e0c:	e58d3364 	str	r3, [sp, #868]
  4e6e10:	ed8d7a46 	fsts	s14, [sp, #280]
  4e6e14:	e1ce37ba 	strh	r3, [lr, #122]
  4e6e18:	edcd6ada 	fsts	s13, [sp, #872]
  4e6e1c:	e5cd3374 	strb	r3, [sp, #884]
  4e6e20:	edcd7adb 	fsts	s15, [sp, #876]
  4e6e24:	e58d3340 	str	r3, [sp, #832]
  4e6e28:	edcd7adc 	fsts	s15, [sp, #880]
  4e6e2c:	e58d3344 	str	r3, [sp, #836]
  4e6e30:	edcd7ad3 	fsts	s15, [sp, #844]
  4e6e34:	e58d31fc 	str	r3, [sp, #508]
  4e6e38:	edcd7ad4 	fsts	s15, [sp, #848]
  4e6e3c:	e58d8010 	str	r8, [sp, #16]
  4e6e40:	ed8d7a64 	fsts	s14, [sp, #400]
  4e6e44:	e58d900c 	str	r9, [sp, #12]
  4e6e48:	edcd7a65 	fsts	s15, [sp, #404]
  4e6e4c:	e18ba0b7 	strh	sl, [fp, r7]
  4e6e50:	e58dc110 	str	ip, [sp, #272]
  4e6e54:	e18b20b0 	strh	r2, [fp, r0]
  4e6e58:	e58d2114 	str	r2, [sp, #276]
  4e6e5c:	e58dc188 	str	ip, [sp, #392]
  4e6e60:	e58d218c 	str	r2, [sp, #396]
  4e6e64:	edcd7a66 	fsts	s15, [sp, #408]
  4e6e68:	e59d33c4 	ldr	r3, [sp, #964]
  4e6e6c:	edcd7a47 	fsts	s15, [sp, #284]
  4e6e70:	edcd7a48 	fsts	s15, [sp, #288]
  4e6e74:	e3530000 	cmp	r3, #0	; 0x0
  4e6e78:	01a01003 	moveq	r1, r3
  4e6e7c:	0a000002 	beq	4e6e8c <_ZN10Helicopter10CreateBodyEv+0x5f4>
  4e6e80:	e59d13b4 	ldr	r1, [sp, #948]
  4e6e84:	e2511000 	subs	r1, r1, #0	; 0x0
  4e6e88:	13a01001 	movne	r1, #1	; 0x1
  4e6e8c:	e59d23c8 	ldr	r2, [sp, #968]
  4e6e90:	e3520000 	cmp	r2, #0	; 0x0
  4e6e94:	01a01002 	moveq	r1, r2
  4e6e98:	0a000003 	beq	4e6eac <_ZN10Helicopter10CreateBodyEv+0x614>
  4e6e9c:	e59d23b8 	ldr	r2, [sp, #952]
  4e6ea0:	e3520000 	cmp	r2, #0	; 0x0
  4e6ea4:	03a01000 	moveq	r1, #0	; 0x0
  4e6ea8:	12011001 	andne	r1, r1, #1	; 0x1
  4e6eac:	e59d23cc 	ldr	r2, [sp, #972]
  4e6eb0:	e3520000 	cmp	r2, #0	; 0x0
  4e6eb4:	01a01002 	moveq	r1, r2
  4e6eb8:	0a000003 	beq	4e6ecc <_ZN10Helicopter10CreateBodyEv+0x634>
  4e6ebc:	e59d23bc 	ldr	r2, [sp, #956]
  4e6ec0:	e3520000 	cmp	r2, #0	; 0x0
  4e6ec4:	03a01000 	moveq	r1, #0	; 0x0
  4e6ec8:	12011001 	andne	r1, r1, #1	; 0x1
  4e6ecc:	e59d23d0 	ldr	r2, [sp, #976]
  4e6ed0:	e3520000 	cmp	r2, #0	; 0x0
  4e6ed4:	0a0003b6 	beq	4e7db4 <_ZN10Helicopter10CreateBodyEv+0x151c>
  4e6ed8:	e59d23c0 	ldr	r2, [sp, #960]
  4e6edc:	e3520000 	cmp	r2, #0	; 0x0
  4e6ee0:	03a01000 	moveq	r1, #0	; 0x0
  4e6ee4:	12011001 	andne	r1, r1, #1	; 0x1
  4e6ee8:	e58d1014 	str	r1, [sp, #20]
  4e6eec:	e3510000 	cmp	r1, #0	; 0x0
  4e6ef0:	1a00038f 	bne	4e7d34 <_ZN10Helicopter10CreateBodyEv+0x149c>
  4e6ef4:	ed9f7afd 	flds	s14, [pc, #1012]
  4e6ef8:	eddf9afd 	flds	s19, [pc, #1012]
  4e6efc:	eddf7afd 	flds	s15, [pc, #1012]
  4e6f00:	ee88aa27 	fdivs	s20, s16, s15
  4e6f04:	e59d100c 	ldr	r1, [sp, #12]
  4e6f08:	e30f5ec0 	movw	r5, #65216	; 0xfec0
  4e6f0c:	e59d0010 	ldr	r0, [sp, #16]
  4e6f10:	e28dbe47 	add	fp, sp, #1136	; 0x470
  4e6f14:	e28bb008 	add	fp, fp, #8	; 0x8
  4e6f18:	e34f5fff 	movt	r5, #65535	; 0xffff
  4e6f1c:	e7961001 	ldr	r1, [r6, r1]
  4e6f20:	e30f7ebe 	movw	r7, #65214	; 0xfebe
  4e6f24:	e30f8ec2 	movw	r8, #65218	; 0xfec2
  4e6f28:	e796e000 	ldr	lr, [r6, r0]
  4e6f2c:	e28d2fbf 	add	r2, sp, #764	; 0x2fc
  4e6f30:	e34f7fff 	movt	r7, #65535	; 0xffff
  4e6f34:	e58d1004 	str	r1, [sp, #4]
  4e6f38:	e34f8fff 	movt	r8, #65535	; 0xffff
  4e6f3c:	e28da098 	add	sl, sp, #152	; 0x98
  4e6f40:	e3e09000 	mvn	r9, #0	; 0x0
  4e6f44:	e18b90b5 	strh	r9, [fp, r5]
  4e6f48:	e28d3fb7 	add	r3, sp, #732	; 0x2dc
  4e6f4c:	e59d9004 	ldr	r9, [sp, #4]
  4e6f50:	e1a0000a 	mov	r0, sl
  4e6f54:	e58d201c 	str	r2, [sp, #28]
  4e6f58:	e1a01002 	mov	r1, r2
  4e6f5c:	e3a02004 	mov	r2, #4	; 0x4
  4e6f60:	e3a0c000 	mov	ip, #0	; 0x0
  4e6f64:	ed9f8ae6 	flds	s16, [pc, #920]
  4e6f68:	e18bc0b8 	strh	ip, [fp, r8]
  4e6f6c:	e58d3018 	str	r3, [sp, #24]
  4e6f70:	e28ee008 	add	lr, lr, #8	; 0x8
  4e6f74:	e58dc10c 	str	ip, [sp, #268]
  4e6f78:	ed8d8acb 	fsts	s16, [sp, #812]
  4e6f7c:	e58dc320 	str	ip, [sp, #800]
  4e6f80:	ed8d8acc 	fsts	s16, [sp, #816]
  4e6f84:	e5cdc334 	strb	ip, [sp, #820]
  4e6f88:	ed8d8a29 	fsts	s16, [sp, #164]
  4e6f8c:	e58dc324 	str	ip, [sp, #804]
  4e6f90:	ed8d8a2a 	fsts	s16, [sp, #168]
  4e6f94:	e58de31c 	str	lr, [sp, #796]
  4e6f98:	edcd8ab7 	fsts	s17, [sp, #732]
  4e6f9c:	e289e008 	add	lr, r9, #8	; 0x8
  4e6fa0:	e58de098 	str	lr, [sp, #152]
  4e6fa4:	e3a0e001 	mov	lr, #1	; 0x1
  4e6fa8:	e18be0b7 	strh	lr, [fp, r7]
  4e6fac:	e58de09c 	str	lr, [sp, #156]
  4e6fb0:	ed8d7ac5 	fsts	s14, [sp, #788]
  4e6fb4:	ed8d7abf 	fsts	s14, [sp, #764]
  4e6fb8:	edcd9ac1 	fsts	s19, [sp, #772]
  4e6fbc:	edcd9ac3 	fsts	s19, [sp, #780]
  4e6fc0:	e3a0b008 	mov	fp, #8	; 0x8
  4e6fc4:	eecaaaa7 	fdivs	s21, s21, s15
  4e6fc8:	ee3aaa69 	fsubs	s20, s20, s19
  4e6fcc:	ee79aaaa 	fadds	s21, s19, s21
  4e6fd0:	eef4aaca 	fcmpes	s21, s20
  4e6fd4:	eef1fa10 	fmstat
  4e6fd8:	cef07a6a 	fcpysgt	s15, s21
  4e6fdc:	cef0aa4a 	fcpysgt	s21, s20
  4e6fe0:	ceb0aa67 	fcpysgt	s20, s15
  4e6fe4:	edcdaac0 	fsts	s21, [sp, #768]
  4e6fe8:	eddf7ac6 	flds	s15, [pc, #792]
  4e6fec:	edcdaac2 	fsts	s21, [sp, #776]
  4e6ff0:	edcd7aca 	fsts	s15, [sp, #808]
  4e6ff4:	eddf7ac6 	flds	s15, [pc, #792]
  4e6ff8:	edcd7a28 	fsts	s15, [sp, #160]
  4e6ffc:	ed8daac4 	fsts	s20, [sp, #784]
  4e7000:	ed8daac6 	fsts	s20, [sp, #792]
  4e7004:	edcd8ab8 	fsts	s17, [sp, #736]
  4e7008:	edcd8ab9 	fsts	s17, [sp, #740]
  4e700c:	edcd8aba 	fsts	s17, [sp, #744]
  4e7010:	ed8d9abb 	fsts	s18, [sp, #748]
  4e7014:	ed8d9abc 	fsts	s18, [sp, #752]
  4e7018:	ed8d9abd 	fsts	s18, [sp, #756]
  4e701c:	ed8d9abe 	fsts	s18, [sp, #760]
  4e7020:	eb1204ee 	bl	9683e0 <_ZN14b2PolygonShape3SetEPK6b2Vec2iPKf>
  4e7024:	eef77a00 	fconsts	s15, #112
  4e7028:	e594302c 	ldr	r3, [r4, #44]
  4e702c:	e28dce47 	add	ip, sp, #1136	; 0x470
  4e7030:	e59d0014 	ldr	r0, [sp, #20]
  4e7034:	e28cc008 	add	ip, ip, #8	; 0x8
  4e7038:	e3e0e000 	mvn	lr, #0	; 0x0
  4e703c:	ed8d8acb 	fsts	s16, [sp, #812]
  4e7040:	e3500000 	cmp	r0, #0	; 0x0
  4e7044:	e18cb0b7 	strh	fp, [ip, r7]
  4e7048:	e18ce0b5 	strh	lr, [ip, r5]
  4e704c:	edcd7acc 	fsts	s15, [sp, #816]
  4e7050:	e5933000 	ldr	r3, [r3]
  4e7054:	e58da320 	str	sl, [sp, #800]
  4e7058:	e2833001 	add	r3, r3, #1	; 0x1
  4e705c:	e18c30b8 	strh	r3, [ip, r8]
  4e7060:	0a0000fb 	beq	4e7454 <_ZN10Helicopter10CreateBodyEv+0xbbc>
  4e7064:	e59d13c4 	ldr	r1, [sp, #964]
  4e7068:	e3510000 	cmp	r1, #0	; 0x0
  4e706c:	0a0003cc 	beq	4e7fa4 <_ZN10Helicopter10CreateBodyEv+0x170c>
  4e7070:	e28d5e42 	add	r5, sp, #1056	; 0x420
  4e7074:	e285500c 	add	r5, r5, #12	; 0xc
  4e7078:	e1a00005 	mov	r0, r5
  4e707c:	eb06c617 	bl	6988e0 <_ZNK6glitch5scene10ISceneNode19getAbsolutePositionEv>
  4e7080:	e28d1e43 	add	r1, sp, #1072	; 0x430
  4e7084:	eddf7aa2 	flds	s15, [pc, #648]
  4e7088:	e2811004 	add	r1, r1, #4	; 0x4
  4e708c:	ed917a00 	flds	s14, [r1]
  4e7090:	ee277a27 	fmuls	s14, s14, s15
  4e7094:	e28d2e42 	add	r2, sp, #1056	; 0x420
  4e7098:	e28d3e43 	add	r3, sp, #1072	; 0x430
  4e709c:	e282200c 	add	r2, r2, #12	; 0xc
  4e70a0:	edd26a00 	flds	s13, [r2]
  4e70a4:	e59d13c8 	ldr	r1, [sp, #968]
  4e70a8:	e3510000 	cmp	r1, #0	; 0x0
  4e70ac:	ee666aa7 	fmuls	s13, s13, s15
  4e70b0:	ed8d7aa7 	fsts	s14, [sp, #668]
  4e70b4:	ed936a00 	flds	s12, [r3]
  4e70b8:	ee667a27 	fmuls	s15, s12, s15
  4e70bc:	edcd6aaf 	fsts	s13, [sp, #700]
  4e70c0:	eddf6a8e 	flds	s13, [pc, #568]
  4e70c4:	ee377a66 	fsubs	s14, s14, s13
  4e70c8:	edcd7ab0 	fsts	s15, [sp, #704]
  4e70cc:	ed8d7aab 	fsts	s14, [sp, #684]
  4e70d0:	0a0003e5 	beq	4e806c <_ZN10Helicopter10CreateBodyEv+0x17d4>
  4e70d4:	e1a00005 	mov	r0, r5
  4e70d8:	e28d7e43 	add	r7, sp, #1072	; 0x430
  4e70dc:	eb06c5ff 	bl	6988e0 <_ZNK6glitch5scene10ISceneNode19getAbsolutePositionEv>
  4e70e0:	e2877004 	add	r7, r7, #4	; 0x4
  4e70e4:	eddf7a8a 	flds	s15, [pc, #552]
  4e70e8:	ed977a00 	flds	s14, [r7]
  4e70ec:	ee277a27 	fmuls	s14, s14, s15
  4e70f0:	e28d8e42 	add	r8, sp, #1056	; 0x420
  4e70f4:	e288800c 	add	r8, r8, #12	; 0xc
  4e70f8:	edd86a00 	flds	s13, [r8]
  4e70fc:	e28d9e43 	add	r9, sp, #1072	; 0x430
  4e7100:	e59d13cc 	ldr	r1, [sp, #972]
  4e7104:	e3510000 	cmp	r1, #0	; 0x0
  4e7108:	ee666aa7 	fmuls	s13, s13, s15
  4e710c:	ed8d7aa8 	fsts	s14, [sp, #672]
  4e7110:	ed996a00 	flds	s12, [r9]
  4e7114:	ee667a27 	fmuls	s15, s12, s15
  4e7118:	edcd6ab1 	fsts	s13, [sp, #708]
  4e711c:	eddf6a77 	flds	s13, [pc, #476]
  4e7120:	ee377a66 	fsubs	s14, s14, s13
  4e7124:	edcd7ab2 	fsts	s15, [sp, #712]
  4e7128:	ed8d7aac 	fsts	s14, [sp, #688]
  4e712c:	0a0003d8 	beq	4e8094 <_ZN10Helicopter10CreateBodyEv+0x17fc>
  4e7130:	e1a00005 	mov	r0, r5
  4e7134:	e28dae43 	add	sl, sp, #1072	; 0x430
  4e7138:	eb06c5e8 	bl	6988e0 <_ZNK6glitch5scene10ISceneNode19getAbsolutePositionEv>
  4e713c:	e28aa004 	add	sl, sl, #4	; 0x4
  4e7140:	eddf7a73 	flds	s15, [pc, #460]
  4e7144:	ed9a7a00 	flds	s14, [sl]
  4e7148:	ee277a27 	fmuls	s14, s14, s15
  4e714c:	e28dbe42 	add	fp, sp, #1056	; 0x420
  4e7150:	e28bb00c 	add	fp, fp, #12	; 0xc
  4e7154:	eddb6a00 	flds	s13, [fp]
  4e7158:	e28dce43 	add	ip, sp, #1072	; 0x430
  4e715c:	e59d13d0 	ldr	r1, [sp, #976]
  4e7160:	e3510000 	cmp	r1, #0	; 0x0
  4e7164:	ee666aa7 	fmuls	s13, s13, s15
  4e7168:	ed8d7aa9 	fsts	s14, [sp, #676]
  4e716c:	ed9c6a00 	flds	s12, [ip]
  4e7170:	ee667a27 	fmuls	s15, s12, s15
  4e7174:	edcd6ab3 	fsts	s13, [sp, #716]
  4e7178:	eddf6a60 	flds	s13, [pc, #384]
  4e717c:	ee377a66 	fsubs	s14, s14, s13
  4e7180:	edcd7ab4 	fsts	s15, [sp, #720]
  4e7184:	ed8d7aad 	fsts	s14, [sp, #692]
  4e7188:	0a00038f 	beq	4e7fcc <_ZN10Helicopter10CreateBodyEv+0x1734>
  4e718c:	e1a00005 	mov	r0, r5
  4e7190:	e28d9e43 	add	r9, sp, #1072	; 0x430
  4e7194:	eb06c5d1 	bl	6988e0 <_ZNK6glitch5scene10ISceneNode19getAbsolutePositionEv>
  4e7198:	e28dee43 	add	lr, sp, #1072	; 0x430
  4e719c:	eddf7a5c 	flds	s15, [pc, #368]
  4e71a0:	e28ee004 	add	lr, lr, #4	; 0x4
  4e71a4:	ed9e7a00 	flds	s14, [lr]
  4e71a8:	ee277a27 	fmuls	s14, s14, s15
  4e71ac:	edd96a00 	flds	s13, [r9]
  4e71b0:	e28dae42 	add	sl, sp, #1056	; 0x420
  4e71b4:	e28aa00c 	add	sl, sl, #12	; 0xc
  4e71b8:	e28d5f62 	add	r5, sp, #392	; 0x188
  4e71bc:	e28d7faf 	add	r7, sp, #700	; 0x2bc
  4e71c0:	e28d8fa7 	add	r8, sp, #668	; 0x29c
  4e71c4:	e1a00005 	mov	r0, r5
  4e71c8:	e1a01007 	mov	r1, r7
  4e71cc:	e3a02004 	mov	r2, #4	; 0x4
  4e71d0:	e1a03008 	mov	r3, r8
  4e71d4:	e3a0b008 	mov	fp, #8	; 0x8
  4e71d8:	ee666aa7 	fmuls	s13, s13, s15
  4e71dc:	ed8d7aaa 	fsts	s14, [sp, #680]
  4e71e0:	ed9a6a00 	flds	s12, [sl]
  4e71e4:	ee667a27 	fmuls	s15, s12, s15
  4e71e8:	edcd6ab6 	fsts	s13, [sp, #728]
  4e71ec:	eddf6a43 	flds	s13, [pc, #268]
  4e71f0:	ee377a66 	fsubs	s14, s14, s13
  4e71f4:	edcd7ab5 	fsts	s15, [sp, #724]
  4e71f8:	ed8d7aae 	fsts	s14, [sp, #696]
  4e71fc:	eb120477 	bl	9683e0 <_ZN14b2PolygonShape3SetEPK6b2Vec2iPKf>
  4e7200:	e30f3efe 	movw	r3, #65278	; 0xfefe
  4e7204:	e28dce47 	add	ip, sp, #1136	; 0x470
  4e7208:	e34f3fff 	movt	r3, #65535	; 0xffff
  4e720c:	e28cc008 	add	ip, ip, #8	; 0x8
  4e7210:	eddf7a3b 	flds	s15, [pc, #236]
  4e7214:	e3e020ff 	mvn	r2, #255	; 0xff
  4e7218:	e18cb0b3 	strh	fp, [ip, r3]
  4e721c:	e3e0e000 	mvn	lr, #0	; 0x0
  4e7220:	e594302c 	ldr	r3, [r4, #44]
  4e7224:	edcd7adb 	fsts	s15, [sp, #876]
  4e7228:	eef77a00 	fconsts	s15, #112
  4e722c:	e18ce0b2 	strh	lr, [ip, r2]
  4e7230:	e59d13b4 	ldr	r1, [sp, #948]
  4e7234:	e28d0c03 	add	r0, sp, #768	; 0x300
  4e7238:	e3510000 	cmp	r1, #0	; 0x0
  4e723c:	edcd7adc 	fsts	s15, [sp, #880]
  4e7240:	e5933000 	ldr	r3, [r3]
  4e7244:	e58d5360 	str	r5, [sp, #864]
  4e7248:	e2833001 	add	r3, r3, #1	; 0x1
  4e724c:	e1c037ba 	strh	r3, [r0, #122]
  4e7250:	0a000367 	beq	4e7ff4 <_ZN10Helicopter10CreateBodyEv+0x175c>
  4e7254:	e28d5e42 	add	r5, sp, #1056	; 0x420
  4e7258:	e1a00005 	mov	r0, r5
  4e725c:	eb06c59f 	bl	6988e0 <_ZNK6glitch5scene10ISceneNode19getAbsolutePositionEv>
  4e7260:	e28d1e42 	add	r1, sp, #1056	; 0x420
  4e7264:	eddf7a2a 	flds	s15, [pc, #168]
  4e7268:	e2811008 	add	r1, r1, #8	; 0x8
  4e726c:	ed917a00 	flds	s14, [r1]
  4e7270:	ee277a27 	fmuls	s14, s14, s15
  4e7274:	e28d2e42 	add	r2, sp, #1056	; 0x420
  4e7278:	edd26a00 	flds	s13, [r2]
  4e727c:	e28d3e42 	add	r3, sp, #1056	; 0x420
  4e7280:	e59d13b8 	ldr	r1, [sp, #952]
  4e7284:	e2833004 	add	r3, r3, #4	; 0x4
  4e7288:	e3510000 	cmp	r1, #0	; 0x0
  4e728c:	ee666aa7 	fmuls	s13, s13, s15
  4e7290:	ed8d7aa7 	fsts	s14, [sp, #668]
  4e7294:	ed936a00 	flds	s12, [r3]
  4e7298:	ee667a27 	fmuls	s15, s12, s15
  4e729c:	edcd6aaf 	fsts	s13, [sp, #700]
  4e72a0:	eddf6a16 	flds	s13, [pc, #88]
  4e72a4:	ee377a66 	fsubs	s14, s14, s13
  4e72a8:	edcd7ab0 	fsts	s15, [sp, #704]
  4e72ac:	ed8d7aab 	fsts	s14, [sp, #684]
  4e72b0:	0a000359 	beq	4e801c <_ZN10Helicopter10CreateBodyEv+0x1784>
  4e72b4:	e1a00005 	mov	r0, r5
  4e72b8:	e28d9e42 	add	r9, sp, #1056	; 0x420
  4e72bc:	eb06c587 	bl	6988e0 <_ZNK6glitch5scene10ISceneNode19getAbsolutePositionEv>
  4e72c0:	e2899008 	add	r9, r9, #8	; 0x8
  4e72c4:	eddf7a12 	flds	s15, [pc, #72]
  4e72c8:	ed997a00 	flds	s14, [r9]
  4e72cc:	ee277a27 	fmuls	s14, s14, s15
  4e72d0:	e28dae42 	add	sl, sp, #1056	; 0x420
  4e72d4:	edda6a00 	flds	s13, [sl]
  4e72d8:	e28dbe42 	add	fp, sp, #1056	; 0x420
  4e72dc:	e28bb004 	add	fp, fp, #4	; 0x4
  4e72e0:	e59d13bc 	ldr	r1, [sp, #956]
  4e72e4:	e3510000 	cmp	r1, #0	; 0x0
  4e72e8:	ee666aa7 	fmuls	s13, s13, s15
  4e72ec:	ea000009 	b	4e7318 <_ZN10Helicopter10CreateBodyEv+0xa80>
  4e72f0:	bf99999a 	.word	0xbf99999a
  4e72f4:	3f99999a 	.word	0x3f99999a
  4e72f8:	42c80000 	.word	0x42c80000
  4e72fc:	0000084c 	.word	0x0000084c
  4e7300:	3e19999a 	.word	0x3e19999a
  4e7304:	00000000 	.word	0x00000000
  4e7308:	3e4ccccd 	.word	0x3e4ccccd
  4e730c:	42c80000 	.word	0x42c80000
  4e7310:	43480000 	.word	0x43480000
  4e7314:	3c23d70a 	.word	0x3c23d70a
  4e7318:	ed8d7aa8 	fsts	s14, [sp, #672]
  4e731c:	ed9b6a00 	flds	s12, [fp]
  4e7320:	ee667a27 	fmuls	s15, s12, s15
  4e7324:	edcd6ab1 	fsts	s13, [sp, #708]
  4e7328:	ed5f6a0c 	flds	s13, [pc, #-48]
  4e732c:	ee377a66 	fsubs	s14, s14, s13
  4e7330:	edcd7ab2 	fsts	s15, [sp, #712]
  4e7334:	ed8d7aac 	fsts	s14, [sp, #688]
  4e7338:	0a000341 	beq	4e8044 <_ZN10Helicopter10CreateBodyEv+0x17ac>
  4e733c:	e1a00005 	mov	r0, r5
  4e7340:	eb06c566 	bl	6988e0 <_ZNK6glitch5scene10ISceneNode19getAbsolutePositionEv>
  4e7344:	e28dce42 	add	ip, sp, #1056	; 0x420
  4e7348:	ed5f7a0f 	flds	s15, [pc, #-60]
  4e734c:	e28cc008 	add	ip, ip, #8	; 0x8
  4e7350:	ed9c7a00 	flds	s14, [ip]
  4e7354:	ee277a27 	fmuls	s14, s14, s15
  4e7358:	e28dee42 	add	lr, sp, #1056	; 0x420
  4e735c:	edde6a00 	flds	s13, [lr]
  4e7360:	e28d0e42 	add	r0, sp, #1056	; 0x420
  4e7364:	e59d13c0 	ldr	r1, [sp, #960]
  4e7368:	e2800004 	add	r0, r0, #4	; 0x4
  4e736c:	e3510000 	cmp	r1, #0	; 0x0
  4e7370:	ee666aa7 	fmuls	s13, s13, s15
  4e7374:	ed8d7aa9 	fsts	s14, [sp, #676]
  4e7378:	ed906a00 	flds	s12, [r0]
  4e737c:	ee667a27 	fmuls	s15, s12, s15
  4e7380:	edcd6ab3 	fsts	s13, [sp, #716]
  4e7384:	ed5f6a23 	flds	s13, [pc, #-140]
  4e7388:	ee377a66 	fsubs	s14, s14, s13
  4e738c:	edcd7ab4 	fsts	s15, [sp, #720]
  4e7390:	ed8d7aad 	fsts	s14, [sp, #692]
  4e7394:	0a000348 	beq	4e80bc <_ZN10Helicopter10CreateBodyEv+0x1824>
  4e7398:	e1a00005 	mov	r0, r5
  4e739c:	e28d5e11 	add	r5, sp, #272	; 0x110
  4e73a0:	eb06c54e 	bl	6988e0 <_ZNK6glitch5scene10ISceneNode19getAbsolutePositionEv>
  4e73a4:	e28d1e42 	add	r1, sp, #1056	; 0x420
  4e73a8:	ed5f7a27 	flds	s15, [pc, #-156]
  4e73ac:	e2811008 	add	r1, r1, #8	; 0x8
  4e73b0:	ed917a00 	flds	s14, [r1]
  4e73b4:	ee277a27 	fmuls	s14, s14, s15
  4e73b8:	e1a01007 	mov	r1, r7
  4e73bc:	e28d7e42 	add	r7, sp, #1056	; 0x420
  4e73c0:	e2877004 	add	r7, r7, #4	; 0x4
  4e73c4:	edd76a00 	flds	s13, [r7]
  4e73c8:	e1a03008 	mov	r3, r8
  4e73cc:	e28d8e42 	add	r8, sp, #1056	; 0x420
  4e73d0:	e3a02004 	mov	r2, #4	; 0x4
  4e73d4:	e1a00005 	mov	r0, r5
  4e73d8:	e28dae47 	add	sl, sp, #1136	; 0x470
  4e73dc:	e3e0b000 	mvn	fp, #0	; 0x0
  4e73e0:	e28aa008 	add	sl, sl, #8	; 0x8
  4e73e4:	e3a09008 	mov	r9, #8	; 0x8
  4e73e8:	ee666aa7 	fmuls	s13, s13, s15
  4e73ec:	ed8d7aaa 	fsts	s14, [sp, #680]
  4e73f0:	ed986a00 	flds	s12, [r8]
  4e73f4:	ee667a27 	fmuls	s15, s12, s15
  4e73f8:	edcd6ab6 	fsts	s13, [sp, #728]
  4e73fc:	ed5f6a41 	flds	s13, [pc, #-260]
  4e7400:	ee377a66 	fsubs	s14, s14, s13
  4e7404:	edcd7ab5 	fsts	s15, [sp, #724]
  4e7408:	ed8d7aae 	fsts	s14, [sp, #696]
  4e740c:	eb1203f3 	bl	9683e0 <_ZN14b2PolygonShape3SetEPK6b2Vec2iPKf>
  4e7410:	e594102c 	ldr	r1, [r4, #44]
  4e7414:	ed5f7a46 	flds	s15, [pc, #-280]
  4e7418:	edcd7ad3 	fsts	s15, [sp, #844]
  4e741c:	eef77a00 	fconsts	s15, #112
  4e7420:	e30f3ee0 	movw	r3, #65248	; 0xfee0
  4e7424:	e30f2ede 	movw	r2, #65246	; 0xfede
  4e7428:	e34f3fff 	movt	r3, #65535	; 0xffff
  4e742c:	e34f2fff 	movt	r2, #65535	; 0xffff
  4e7430:	e18ab0b3 	strh	fp, [sl, r3]
  4e7434:	e30f3ee2 	movw	r3, #65250	; 0xfee2
  4e7438:	e18a90b2 	strh	r9, [sl, r2]
  4e743c:	e34f3fff 	movt	r3, #65535	; 0xffff
  4e7440:	edcd7ad4 	fsts	s15, [sp, #848]
  4e7444:	e5912000 	ldr	r2, [r1]
  4e7448:	e58d5340 	str	r5, [sp, #832]
  4e744c:	e2822001 	add	r2, r2, #1	; 0x1
  4e7450:	e18a20b3 	strh	r2, [sl, r3]
  4e7454:	ee7ada6a 	fsubs	s27, s20, s21
  4e7458:	ee897aad 	fdivs	s14, s19, s27
  4e745c:	eef67a00 	fconsts	s15, #96
  4e7460:	ee677a27 	fmuls	s15, s14, s15
  4e7464:	eeb77a00 	fconsts	s14, #112
  4e7468:	eef47ac7 	fcmpes	s15, s14
  4e746c:	eef1fa10 	fmstat
  4e7470:	cef07a47 	fcpysgt	s15, s14
  4e7474:	ca000003 	bgt	4e7488 <_ZN10Helicopter10CreateBodyEv+0xbf0>
  4e7478:	eebf7a00 	fconsts	s14, #240
  4e747c:	eef47a47 	fcmps	s15, s14
  4e7480:	eef1fa10 	fmstat
  4e7484:	4ef07a47 	fcpysmi	s15, s14
  4e7488:	eeb76ae7 	fcvtds	d6, s15
  4e748c:	e51f8198 	ldr	r8, [pc, #-408]	; 4e72fc <_ZN10Helicopter10CreateBodyEv+0xa64>
  4e7490:	e28d9e47 	add	r9, sp, #1136	; 0x470
  4e7494:	e28dbfce 	add	fp, sp, #824	; 0x338
  4e7498:	e2899008 	add	r9, r9, #8	; 0x8
  4e749c:	e24bb002 	sub	fp, fp, #2	; 0x2
  4e74a0:	e3a05000 	mov	r5, #0	; 0x0
  4e74a4:	ed1f8a6a 	flds	s16, [pc, #-424]
  4e74a8:	ed1fba6a 	flds	s22, [pc, #-424]
  4e74ac:	e3e07000 	mvn	r7, #0	; 0x0
  4e74b0:	ed5fca6b 	flds	s25, [pc, #-428]
  4e74b4:	ec510b16 	vmov	r0, r1, d6
  4e74b8:	ebfa25ca 	bl	370be8 <_ZN3glf11GlobalsBaseD1Ev-0x960>
  4e74bc:	e59d2010 	ldr	r2, [sp, #16]
  4e74c0:	e30f3e1e 	movw	r3, #65054	; 0xfe1e
  4e74c4:	e30fce22 	movw	ip, #65058	; 0xfe22
  4e74c8:	e30fee20 	movw	lr, #65056	; 0xfe20
  4e74cc:	e34fcfff 	movt	ip, #65535	; 0xffff
  4e74d0:	e796a002 	ldr	sl, [r6, r2]
  4e74d4:	e34fefff 	movt	lr, #65535	; 0xffff
  4e74d8:	e34f3fff 	movt	r3, #65535	; 0xffff
  4e74dc:	e7968008 	ldr	r8, [r6, r8]
  4e74e0:	e18970be 	strh	r7, [r9, lr]
  4e74e4:	edddbacc 	flds	s23, [sp, #816]
  4e74e8:	e18950bc 	strh	r5, [r9, ip]
  4e74ec:	ed9dcacb 	flds	s24, [sp, #812]
  4e74f0:	e28aa008 	add	sl, sl, #8	; 0x8
  4e74f4:	e3a07001 	mov	r7, #1	; 0x1
  4e74f8:	e2888008 	add	r8, r8, #8	; 0x8
  4e74fc:	e18970b3 	strh	r7, [r9, r3]
  4e7500:	e58da27c 	str	sl, [sp, #636]
  4e7504:	ed8d8ae8 	fsts	s16, [sp, #928]
  4e7508:	e58d5280 	str	r5, [sp, #640]
  4e750c:	ed8d8ae9 	fsts	s16, [sp, #932]
  4e7510:	e58d5284 	str	r5, [sp, #644]
  4e7514:	ed8d8aea 	fsts	s16, [sp, #936]
  4e7518:	e5cd5294 	strb	r5, [sp, #660]
  4e751c:	e3a02006 	mov	r2, #6	; 0x6
  4e7520:	e58d8398 	str	r8, [sp, #920]
  4e7524:	ed8dbaa2 	fsts	s22, [sp, #648]
  4e7528:	e58d539c 	str	r5, [sp, #924]
  4e752c:	edcdbaa4 	fsts	s23, [sp, #656]
  4e7530:	ed8dcaa3 	fsts	s24, [sp, #652]
  4e7534:	e3a09001 	mov	r9, #1	; 0x1
  4e7538:	ec410b16 	vmov	d6, r0, r1
  4e753c:	eef77bc6 	fcvtsd	s15, d6
  4e7540:	e28d0fa6 	add	r0, sp, #664	; 0x298
  4e7544:	e1a0100b 	mov	r1, fp
  4e7548:	e2400002 	sub	r0, r0, #2	; 0x2
  4e754c:	ee173a90 	fmrs	r3, s15
  4e7550:	e58436fc 	str	r3, [r4, #1788]
  4e7554:	ebfa2696 	bl	370fb4 <_ZN3glf11GlobalsBaseD1Ev-0x594>
  4e7558:	e1a0100b 	mov	r1, fp
  4e755c:	e30fedfe 	movw	lr, #65022	; 0xfdfe
  4e7560:	e30f3e02 	movw	r3, #65026	; 0xfe02
  4e7564:	e30fce00 	movw	ip, #65024	; 0xfe00
  4e7568:	e28dbe47 	add	fp, sp, #1136	; 0x470
  4e756c:	e28bb008 	add	fp, fp, #8	; 0x8
  4e7570:	e34fcfff 	movt	ip, #65535	; 0xffff
  4e7574:	e34fefff 	movt	lr, #65535	; 0xffff
  4e7578:	e34f3fff 	movt	r3, #65535	; 0xffff
  4e757c:	e28d0f9e 	add	r0, sp, #632	; 0x278
  4e7580:	e3a02006 	mov	r2, #6	; 0x6
  4e7584:	e18b50b3 	strh	r5, [fp, r3]
  4e7588:	e2400002 	sub	r0, r0, #2	; 0x2
  4e758c:	e18b70be 	strh	r7, [fp, lr]
  4e7590:	e3e0e000 	mvn	lr, #0	; 0x0
  4e7594:	e18be0bc 	strh	lr, [fp, ip]
  4e7598:	e28d3fe6 	add	r3, sp, #920	; 0x398
  4e759c:	e58d837c 	str	r8, [sp, #892]
  4e75a0:	ed8d8ae9 	fsts	s16, [sp, #932]
  4e75a4:	e58d3280 	str	r3, [sp, #640]
  4e75a8:	ed8d8ae1 	fsts	s16, [sp, #900]
  4e75ac:	e58da25c 	str	sl, [sp, #604]
  4e75b0:	ed8d8ae2 	fsts	s16, [sp, #904]
  4e75b4:	e58d5260 	str	r5, [sp, #608]
  4e75b8:	ed8d8ae3 	fsts	s16, [sp, #908]
  4e75bc:	e58d5264 	str	r5, [sp, #612]
  4e75c0:	ed8daaea 	fsts	s20, [sp, #936]
  4e75c4:	e5cd5274 	strb	r5, [sp, #628]
  4e75c8:	edcdba9c 	fsts	s23, [sp, #624]
  4e75cc:	e58d5380 	str	r5, [sp, #896]
  4e75d0:	ed8dca9b 	fsts	s24, [sp, #620]
  4e75d4:	edcd9ae8 	fsts	s19, [sp, #928]
  4e75d8:	ed8d9aeb 	fsts	s18, [sp, #940]
  4e75dc:	edcd8aec 	fsts	s17, [sp, #944]
  4e75e0:	ed8dba9a 	fsts	s22, [sp, #616]
  4e75e4:	ebfa2672 	bl	370fb4 <_ZN3glf11GlobalsBaseD1Ev-0x594>
  4e75e8:	ed5f7ab8 	flds	s15, [pc, #-736]
  4e75ec:	ee3dda27 	fadds	s26, s26, s15
  4e75f0:	ed5f7ab9 	flds	s15, [pc, #-740]
  4e75f4:	edcd7a0a 	fsts	s15, [sp, #40]
  4e75f8:	e59d000c 	ldr	r0, [sp, #12]
  4e75fc:	e28db028 	add	fp, sp, #40	; 0x28
  4e7600:	e30f8de2 	movw	r8, #64994	; 0xfde2
  4e7604:	e24bb008 	sub	fp, fp, #8	; 0x8
  4e7608:	e58db004 	str	fp, [sp, #4]
  4e760c:	e7960000 	ldr	r0, [r6, r0]
  4e7610:	e34f8fff 	movt	r8, #65535	; 0xffff
  4e7614:	e30fedde 	movw	lr, #64990	; 0xfdde
  4e7618:	e30fcde0 	movw	ip, #64992	; 0xfde0
  4e761c:	e34fefff 	movt	lr, #65535	; 0xffff
  4e7620:	e34fcfff 	movt	ip, #65535	; 0xffff
  4e7624:	e58d000c 	str	r0, [sp, #12]
  4e7628:	e1a0000b 	mov	r0, fp
  4e762c:	e28dbe47 	add	fp, sp, #1136	; 0x470
  4e7630:	e59d3018 	ldr	r3, [sp, #24]
  4e7634:	e28bb008 	add	fp, fp, #8	; 0x8
  4e7638:	e59d101c 	ldr	r1, [sp, #28]
  4e763c:	eefe7a00 	fconsts	s15, #224
  4e7640:	e58da23c 	str	sl, [sp, #572]
  4e7644:	e18b50b8 	strh	r5, [fp, r8]
  4e7648:	ed8d8ae2 	fsts	s16, [sp, #904]
  4e764c:	e59d800c 	ldr	r8, [sp, #12]
  4e7650:	ed8d8a93 	fsts	s16, [sp, #588]
  4e7654:	e18b70be 	strh	r7, [fp, lr]
  4e7658:	ed8d8a94 	fsts	s16, [sp, #592]
  4e765c:	e3e0e000 	mvn	lr, #0	; 0x0
  4e7660:	e5cd5254 	strb	r5, [sp, #596]
  4e7664:	e18be0bc 	strh	lr, [fp, ip]
  4e7668:	ed8d8a0b 	fsts	s16, [sp, #44]
  4e766c:	e288c008 	add	ip, r8, #8	; 0x8
  4e7670:	e58d5094 	str	r5, [sp, #148]
  4e7674:	e58dc020 	str	ip, [sp, #32]
  4e7678:	ed8d8a0c 	fsts	s16, [sp, #48]
  4e767c:	e28dcfdf 	add	ip, sp, #892	; 0x37c
  4e7680:	e58d5240 	str	r5, [sp, #576]
  4e7684:	e58dc260 	str	ip, [sp, #608]
  4e7688:	edcdaae3 	fsts	s21, [sp, #908]
  4e768c:	ee6d7a27 	fmuls	s15, s26, s15
  4e7690:	e58d5244 	str	r5, [sp, #580]
  4e7694:	ed8dba92 	fsts	s22, [sp, #584]
  4e7698:	e58d7024 	str	r7, [sp, #36]
  4e769c:	edcd9ae1 	fsts	s19, [sp, #900]
  4e76a0:	ed8d9ae4 	fsts	s18, [sp, #912]
  4e76a4:	edcd8ae5 	fsts	s17, [sp, #916]
  4e76a8:	edcd8ab7 	fsts	s17, [sp, #732]
  4e76ac:	edcd8ab8 	fsts	s17, [sp, #736]
  4e76b0:	e3a02004 	mov	r2, #4	; 0x4
  4e76b4:	e28dbe41 	add	fp, sp, #1040	; 0x410
  4e76b8:	e28bb00c 	add	fp, fp, #12	; 0xc
  4e76bc:	eec76aac 	fdivs	s13, s15, s25
  4e76c0:	eef07a00 	fconsts	s15, #0
  4e76c4:	ee367aa7 	fadds	s14, s13, s15
  4e76c8:	ee767ae7 	fsubs	s15, s13, s15
  4e76cc:	ed8d7ac6 	fsts	s14, [sp, #792]
  4e76d0:	ed8d7ac4 	fsts	s14, [sp, #784]
  4e76d4:	edcd7ac2 	fsts	s15, [sp, #776]
  4e76d8:	ee387a69 	fsubs	s14, s16, s19
  4e76dc:	edcd7ac0 	fsts	s15, [sp, #768]
  4e76e0:	edcd8ab9 	fsts	s17, [sp, #740]
  4e76e4:	edcd8aba 	fsts	s17, [sp, #744]
  4e76e8:	ed8d9abe 	fsts	s18, [sp, #760]
  4e76ec:	ed8d9abb 	fsts	s18, [sp, #748]
  4e76f0:	ed8d9abc 	fsts	s18, [sp, #752]
  4e76f4:	ed8d9abd 	fsts	s18, [sp, #756]
  4e76f8:	ee797a88 	fadds	s15, s19, s16
  4e76fc:	ed8d7ac5 	fsts	s14, [sp, #788]
  4e7700:	ed8d7abf 	fsts	s14, [sp, #764]
  4e7704:	edcd7ac3 	fsts	s15, [sp, #780]
  4e7708:	edcd7ac1 	fsts	s15, [sp, #772]
  4e770c:	eb120333 	bl	9683e0 <_ZN14b2PolygonShape3SetEPK6b2Vec2iPKf>
  4e7710:	e59da004 	ldr	sl, [sp, #4]
  4e7714:	e5940184 	ldr	r0, [r4, #388]
  4e7718:	e28d1f9f 	add	r1, sp, #636	; 0x27c
  4e771c:	ed8d8a94 	fsts	s16, [sp, #592]
  4e7720:	e5cd9254 	strb	r9, [sp, #596]
  4e7724:	e58da240 	str	sl, [sp, #576]
  4e7728:	eb12086d 	bl	9698e4 <_ZN6b2Body13CreateFixtureEPK12b2FixtureDef>
  4e772c:	e28d1f97 	add	r1, sp, #604	; 0x25c
  4e7730:	e5940184 	ldr	r0, [r4, #388]
  4e7734:	eb12086a 	bl	9698e4 <_ZN6b2Body13CreateFixtureEPK12b2FixtureDef>
  4e7738:	e28d1f8f 	add	r1, sp, #572	; 0x23c
  4e773c:	e5940184 	ldr	r0, [r4, #388]
  4e7740:	eb120867 	bl	9698e4 <_ZN6b2Body13CreateFixtureEPK12b2FixtureDef>
  4e7744:	e28d0e41 	add	r0, sp, #1040	; 0x410
  4e7748:	e5943000 	ldr	r3, [r4]
  4e774c:	e2800004 	add	r0, r0, #4	; 0x4
  4e7750:	e1a01004 	mov	r1, r4
  4e7754:	e5945184 	ldr	r5, [r4, #388]
  4e7758:	e1a0e00f 	mov	lr, pc
  4e775c:	e593f06c 	ldr	pc, [r3, #108]
  4e7760:	e5943024 	ldr	r3, [r4, #36]
  4e7764:	eddb7a00 	flds	s15, [fp]
  4e7768:	ee878aac 	fdivs	s16, s15, s25
  4e776c:	e3530000 	cmp	r3, #0	; 0x0
  4e7770:	0a0001cf 	beq	4e7eb4 <_ZN10Helicopter10CreateBodyEv+0x161c>
  4e7774:	e1a00003 	mov	r0, r3
  4e7778:	e5933000 	ldr	r3, [r3]
  4e777c:	e1a0e00f 	mov	lr, pc
  4e7780:	e593f050 	ldr	pc, [r3, #80]
  4e7784:	e28d2b01 	add	r2, sp, #1024	; 0x400
  4e7788:	e2822008 	add	r2, r2, #8	; 0x8
  4e778c:	ee181a10 	fmrs	r1, s16
  4e7790:	eddf8ae7 	flds	s17, [pc, #924]
  4e7794:	e1a03000 	mov	r3, r0
  4e7798:	e1a00005 	mov	r0, r5
  4e779c:	edd36a08 	flds	s13, [r3, #32]
  4e77a0:	ed937a09 	flds	s14, [r3, #36]
  4e77a4:	edd37a0a 	flds	s15, [r3, #40]
  4e77a8:	ee16ca90 	fmrs	ip, s13
  4e77ac:	ee17ea10 	fmrs	lr, s14
  4e77b0:	e58dc408 	str	ip, [sp, #1032]
  4e77b4:	e58de40c 	str	lr, [sp, #1036]
  4e77b8:	ee173a90 	fmrs	r3, s15
  4e77bc:	e58d3410 	str	r3, [sp, #1040]
  4e77c0:	eb1209c8 	bl	969ee8 <_ZN6b2Body13SetTransformZEfPKf>
  4e77c4:	e28d0fff 	add	r0, sp, #1020	; 0x3fc
  4e77c8:	e1a01004 	mov	r1, r4
  4e77cc:	e5943000 	ldr	r3, [r4]
  4e77d0:	e5945184 	ldr	r5, [r4, #388]
  4e77d4:	e1a0e00f 	mov	lr, pc
  4e77d8:	e593f06c 	ldr	pc, [r3, #108]
  4e77dc:	e28d0e3f 	add	r0, sp, #1008	; 0x3f0
  4e77e0:	e1a01004 	mov	r1, r4
  4e77e4:	e5943000 	ldr	r3, [r4]
  4e77e8:	eddd7aff 	flds	s15, [sp, #1020]
  4e77ec:	ee878aa8 	fdivs	s16, s15, s17
  4e77f0:	e1a0e00f 	mov	lr, pc
  4e77f4:	e593f06c 	ldr	pc, [r3, #108]
  4e77f8:	eddd7afd 	flds	s15, [sp, #1012]
  4e77fc:	edd46ab4 	flds	s13, [r4, #720]
  4e7800:	ed9f7acc 	flds	s14, [pc, #816]
  4e7804:	e1a00005 	mov	r0, r5
  4e7808:	e28d1e45 	add	r1, sp, #1104	; 0x450
  4e780c:	eec77aa8 	fdivs	s15, s15, s17
  4e7810:	ee185a10 	fmrs	r5, s16
  4e7814:	e58d5450 	str	r5, [sp, #1104]
  4e7818:	ee266a87 	fmuls	s12, s13, s14
  4e781c:	ee173a90 	fmrs	r3, s15
  4e7820:	e58d3454 	str	r3, [sp, #1108]
  4e7824:	ee162a10 	fmrs	r2, s12
  4e7828:	eb120a0c 	bl	96a060 <_ZN6b2Body12SetTransformERK6b2Vec2f>
  4e782c:	e5940184 	ldr	r0, [r4, #388]
  4e7830:	e28d1fc7 	add	r1, sp, #796	; 0x31c
  4e7834:	eb12082a 	bl	9698e4 <_ZN6b2Body13CreateFixtureEPK12b2FixtureDef>
  4e7838:	e59d5014 	ldr	r5, [sp, #20]
  4e783c:	e3550000 	cmp	r5, #0	; 0x0
  4e7840:	1a000134 	bne	4e7d18 <_ZN10Helicopter10CreateBodyEv+0x1480>
  4e7844:	e5940184 	ldr	r0, [r4, #388]
  4e7848:	ed9f8abb 	flds	s16, [pc, #748]
  4e784c:	eb1208bd 	bl	969b48 <_ZN6b2Body13ResetMassDataEv>
  4e7850:	ee796aa9 	fadds	s13, s19, s19
  4e7854:	ed947abc 	flds	s14, [r4, #752]
  4e7858:	e5940184 	ldr	r0, [r4, #388]
  4e785c:	e2841f62 	add	r1, r4, #392	; 0x188
  4e7860:	ed848a63 	fsts	s16, [r4, #396]
  4e7864:	ed848a64 	fsts	s16, [r4, #400]
  4e7868:	e3a05000 	mov	r5, #0	; 0x0
  4e786c:	ee667aa9 	fmuls	s15, s13, s19
  4e7870:	ee7ddaa6 	fadds	s27, s27, s13
  4e7874:	ee777aa7 	fadds	s15, s15, s15
  4e7878:	ee4d7aad 	fmacs	s15, s27, s27
  4e787c:	eeb87a47 	fuitos	s14, s14
  4e7880:	ee676a27 	fmuls	s13, s14, s15
  4e7884:	ed847a62 	fsts	s14, [r4, #392]
  4e7888:	eef27a08 	fconsts	s15, #40
  4e788c:	eec67aa7 	fdivs	s15, s13, s15
  4e7890:	edc47a65 	fsts	s15, [r4, #404]
  4e7894:	eb12092b 	bl	969d48 <_ZN6b2Body11SetMassDataEPK10b2MassData>
  4e7898:	e59f12a0 	ldr	r1, [pc, #672]	; 4e7b40 <_ZN10Helicopter10CreateBodyEv+0x12a8>
  4e789c:	e300224b 	movw	r2, #587	; 0x24b
  4e78a0:	e3a03001 	mov	r3, #1	; 0x1
  4e78a4:	e08f1001 	add	r1, pc, r1
  4e78a8:	e3a00014 	mov	r0, #20	; 0x14
  4e78ac:	e5947184 	ldr	r7, [r4, #388]
  4e78b0:	ebfa927d 	bl	38c2ac <_Z11CustomAllocjPKcii>
  4e78b4:	e1a03000 	mov	r3, r0
  4e78b8:	ed808a01 	fsts	s16, [r0, #4]
  4e78bc:	ed808a02 	fsts	s16, [r0, #8]
  4e78c0:	e5804000 	str	r4, [r0]
  4e78c4:	e583500c 	str	r5, [r3, #12]
  4e78c8:	e1a00004 	mov	r0, r4
  4e78cc:	e5835010 	str	r5, [r3, #16]
  4e78d0:	e58730a4 	str	r3, [r7, #164]
  4e78d4:	e5942184 	ldr	r2, [r4, #388]
  4e78d8:	e5943000 	ldr	r3, [r4]
  4e78dc:	e59210a4 	ldr	r1, [r2, #164]
  4e78e0:	e1a0e00f 	mov	lr, pc
  4e78e4:	e593f13c 	ldr	pc, [r3, #316]
  4e78e8:	e59432dc 	ldr	r3, [r4, #732]
  4e78ec:	e1530005 	cmp	r3, r5
  4e78f0:	da00000f 	ble	4e7934 <_ZN10Helicopter10CreateBodyEv+0x109c>
  4e78f4:	eeb57a00 	fconsts	s14, #80
  4e78f8:	e1a03005 	mov	r3, r5
  4e78fc:	edd47abc 	flds	s15, [r4, #752]
  4e7900:	eef87a67 	fuitos	s15, s15
  4e7904:	e59422e0 	ldr	r2, [r4, #736]
  4e7908:	e2833001 	add	r3, r3, #1	; 0x1
  4e790c:	e0822005 	add	r2, r2, r5
  4e7910:	ee677a87 	fmuls	s15, s15, s14
  4e7914:	edc27a0e 	fsts	s15, [r2, #56]
  4e7918:	e59422e0 	ldr	r2, [r4, #736]
  4e791c:	e0822005 	add	r2, r2, r5
  4e7920:	ed828a0f 	fsts	s16, [r2, #60]
  4e7924:	e59422dc 	ldr	r2, [r4, #732]
  4e7928:	e2855050 	add	r5, r5, #80	; 0x50
  4e792c:	e1520003 	cmp	r2, r3
  4e7930:	cafffff1 	bgt	4e78fc <_ZN10Helicopter10CreateBodyEv+0x1064>
  4e7934:	e59f2208 	ldr	r2, [pc, #520]	; 4e7b44 <_ZN10Helicopter10CreateBodyEv+0x12ac>
  4e7938:	e59d7010 	ldr	r7, [sp, #16]
  4e793c:	e59d43c0 	ldr	r4, [sp, #960]
  4e7940:	e7962002 	ldr	r2, [r6, r2]
  4e7944:	e7963007 	ldr	r3, [r6, r7]
  4e7948:	e3540000 	cmp	r4, #0	; 0x0
  4e794c:	e2822008 	add	r2, r2, #8	; 0x8
  4e7950:	e58d2188 	str	r2, [sp, #392]
  4e7954:	e2833008 	add	r3, r3, #8	; 0x8
  4e7958:	e58d2020 	str	r2, [sp, #32]
  4e795c:	e58d335c 	str	r3, [sp, #860]
  4e7960:	e58d323c 	str	r3, [sp, #572]
  4e7964:	e58d237c 	str	r2, [sp, #892]
  4e7968:	e58d325c 	str	r3, [sp, #604]
  4e796c:	e58d2398 	str	r2, [sp, #920]
  4e7970:	e58d327c 	str	r3, [sp, #636]
  4e7974:	e58d2098 	str	r2, [sp, #152]
  4e7978:	e58d331c 	str	r3, [sp, #796]
  4e797c:	e58d2110 	str	r2, [sp, #272]
  4e7980:	e58d333c 	str	r3, [sp, #828]
  4e7984:	0a00000f 	beq	4e79c8 <_ZN10Helicopter10CreateBodyEv+0x1130>
  4e7988:	e5943000 	ldr	r3, [r4]
  4e798c:	e3a01001 	mov	r1, #1	; 0x1
  4e7990:	e513600c 	ldr	r6, [r3, #-12]
  4e7994:	e0845006 	add	r5, r4, r6
  4e7998:	e2850004 	add	r0, r5, #4	; 0x4
  4e799c:	ebfa7cb5 	bl	386c78 <__aeabi_uwrite8+0x648>
  4e79a0:	e3500000 	cmp	r0, #0	; 0x0
  4e79a4:	1a000007 	bne	4e79c8 <_ZN10Helicopter10CreateBodyEv+0x1130>
  4e79a8:	e1a00005 	mov	r0, r5
  4e79ac:	e7943006 	ldr	r3, [r4, r6]
  4e79b0:	e1a0e00f 	mov	lr, pc
  4e79b4:	e593f008 	ldr	pc, [r3, #8]
  4e79b8:	e7943006 	ldr	r3, [r4, r6]
  4e79bc:	e1a00005 	mov	r0, r5
  4e79c0:	e1a0e00f 	mov	lr, pc
  4e79c4:	e593f004 	ldr	pc, [r3, #4]
  4e79c8:	e59d43bc 	ldr	r4, [sp, #956]
  4e79cc:	e3540000 	cmp	r4, #0	; 0x0
  4e79d0:	0a00000f 	beq	4e7a14 <_ZN10Helicopter10CreateBodyEv+0x117c>
  4e79d4:	e5943000 	ldr	r3, [r4]
  4e79d8:	e3a01001 	mov	r1, #1	; 0x1
  4e79dc:	e513600c 	ldr	r6, [r3, #-12]
  4e79e0:	e0845006 	add	r5, r4, r6
  4e79e4:	e2850004 	add	r0, r5, #4	; 0x4
  4e79e8:	ebfa7ca2 	bl	386c78 <__aeabi_uwrite8+0x648>
  4e79ec:	e3500000 	cmp	r0, #0	; 0x0
  4e79f0:	1a000007 	bne	4e7a14 <_ZN10Helicopter10CreateBodyEv+0x117c>
  4e79f4:	e1a00005 	mov	r0, r5
  4e79f8:	e7943006 	ldr	r3, [r4, r6]
  4e79fc:	e1a0e00f 	mov	lr, pc
  4e7a00:	e593f008 	ldr	pc, [r3, #8]
  4e7a04:	e7943006 	ldr	r3, [r4, r6]
  4e7a08:	e1a00005 	mov	r0, r5
  4e7a0c:	e1a0e00f 	mov	lr, pc
  4e7a10:	e593f004 	ldr	pc, [r3, #4]
  4e7a14:	e59d43b8 	ldr	r4, [sp, #952]
  4e7a18:	e3540000 	cmp	r4, #0	; 0x0
  4e7a1c:	0a00000f 	beq	4e7a60 <_ZN10Helicopter10CreateBodyEv+0x11c8>
  4e7a20:	e5943000 	ldr	r3, [r4]
  4e7a24:	e3a01001 	mov	r1, #1	; 0x1
  4e7a28:	e513600c 	ldr	r6, [r3, #-12]
  4e7a2c:	e0845006 	add	r5, r4, r6
  4e7a30:	e2850004 	add	r0, r5, #4	; 0x4
  4e7a34:	ebfa7c8f 	bl	386c78 <__aeabi_uwrite8+0x648>
  4e7a38:	e3500000 	cmp	r0, #0	; 0x0
  4e7a3c:	1a000007 	bne	4e7a60 <_ZN10Helicopter10CreateBodyEv+0x11c8>
  4e7a40:	e1a00005 	mov	r0, r5
  4e7a44:	e7943006 	ldr	r3, [r4, r6]
  4e7a48:	e1a0e00f 	mov	lr, pc
  4e7a4c:	e593f008 	ldr	pc, [r3, #8]
  4e7a50:	e7943006 	ldr	r3, [r4, r6]
  4e7a54:	e1a00005 	mov	r0, r5
  4e7a58:	e1a0e00f 	mov	lr, pc
  4e7a5c:	e593f004 	ldr	pc, [r3, #4]
  4e7a60:	e59d43b4 	ldr	r4, [sp, #948]
  4e7a64:	e3540000 	cmp	r4, #0	; 0x0
  4e7a68:	0a00000f 	beq	4e7aac <_ZN10Helicopter10CreateBodyEv+0x1214>
  4e7a6c:	e5943000 	ldr	r3, [r4]
  4e7a70:	e3a01001 	mov	r1, #1	; 0x1
  4e7a74:	e513600c 	ldr	r6, [r3, #-12]
  4e7a78:	e0845006 	add	r5, r4, r6
  4e7a7c:	e2850004 	add	r0, r5, #4	; 0x4
  4e7a80:	ebfa7c7c 	bl	386c78 <__aeabi_uwrite8+0x648>
  4e7a84:	e3500000 	cmp	r0, #0	; 0x0
  4e7a88:	1a000007 	bne	4e7aac <_ZN10Helicopter10CreateBodyEv+0x1214>
  4e7a8c:	e1a00005 	mov	r0, r5
  4e7a90:	e7943006 	ldr	r3, [r4, r6]
  4e7a94:	e1a0e00f 	mov	lr, pc
  4e7a98:	e593f008 	ldr	pc, [r3, #8]
  4e7a9c:	e7943006 	ldr	r3, [r4, r6]
  4e7aa0:	e1a00005 	mov	r0, r5
  4e7aa4:	e1a0e00f 	mov	lr, pc
  4e7aa8:	e593f004 	ldr	pc, [r3, #4]
  4e7aac:	e59d43d0 	ldr	r4, [sp, #976]
  4e7ab0:	e3540000 	cmp	r4, #0	; 0x0
  4e7ab4:	0a000007 	beq	4e7ad8 <_ZN10Helicopter10CreateBodyEv+0x1240>
  4e7ab8:	e5943000 	ldr	r3, [r4]
  4e7abc:	e3a01001 	mov	r1, #1	; 0x1
  4e7ac0:	e513600c 	ldr	r6, [r3, #-12]
  4e7ac4:	e0845006 	add	r5, r4, r6
  4e7ac8:	e2850004 	add	r0, r5, #4	; 0x4
  4e7acc:	ebfa7c69 	bl	386c78 <__aeabi_uwrite8+0x648>
  4e7ad0:	e3500000 	cmp	r0, #0	; 0x0
  4e7ad4:	0a000086 	beq	4e7cf4 <_ZN10Helicopter10CreateBodyEv+0x145c>
  4e7ad8:	e59d43cc 	ldr	r4, [sp, #972]
  4e7adc:	e3540000 	cmp	r4, #0	; 0x0
  4e7ae0:	0a000007 	beq	4e7b04 <_ZN10Helicopter10CreateBodyEv+0x126c>
  4e7ae4:	e5943000 	ldr	r3, [r4]
  4e7ae8:	e3a01001 	mov	r1, #1	; 0x1
  4e7aec:	e513600c 	ldr	r6, [r3, #-12]
  4e7af0:	e0845006 	add	r5, r4, r6
  4e7af4:	e2850004 	add	r0, r5, #4	; 0x4
  4e7af8:	ebfa7c5e 	bl	386c78 <__aeabi_uwrite8+0x648>
  4e7afc:	e3500000 	cmp	r0, #0	; 0x0
  4e7b00:	0a000072 	beq	4e7cd0 <_ZN10Helicopter10CreateBodyEv+0x1438>
  4e7b04:	e59d43c8 	ldr	r4, [sp, #968]
  4e7b08:	e3540000 	cmp	r4, #0	; 0x0
  4e7b0c:	0a000052 	beq	4e7c5c <_ZN10Helicopter10CreateBodyEv+0x13c4>
  4e7b10:	e5943000 	ldr	r3, [r4]
  4e7b14:	e3a01001 	mov	r1, #1	; 0x1
  4e7b18:	e513600c 	ldr	r6, [r3, #-12]
  4e7b1c:	e0845006 	add	r5, r4, r6
  4e7b20:	e2850004 	add	r0, r5, #4	; 0x4
  4e7b24:	ebfa7c53 	bl	386c78 <__aeabi_uwrite8+0x648>
  4e7b28:	e3500000 	cmp	r0, #0	; 0x0
  4e7b2c:	0a00005e 	beq	4e7cac <_ZN10Helicopter10CreateBodyEv+0x1414>
  4e7b30:	ea000049 	b	4e7c5c <_ZN10Helicopter10CreateBodyEv+0x13c4>
  4e7b34:	42c80000 	.word	0x42c80000
  4e7b38:	3c8efa35 	.word	0x3c8efa35
  4e7b3c:	00000000 	.word	0x00000000
  4e7b40:	0085c0dc 	.word	0x0085c0dc
  4e7b44:	00002ff4 	.word	0x00002ff4
  4e7b48:	00841fc0 	.word	0x00841fc0
  4e7b4c:	0085cca8 	.word	0x0085cca8
  4e7b50:	00841ff4 	.word	0x00841ff4
  4e7b54:	00841f98 	.word	0x00841f98
  4e7b58:	0085cc80 	.word	0x0085cc80
  4e7b5c:	00841fcc 	.word	0x00841fcc
  4e7b60:	00841f70 	.word	0x00841f70
  4e7b64:	0085cc58 	.word	0x0085cc58
  4e7b68:	00841fa4 	.word	0x00841fa4
  4e7b6c:	00841f48 	.word	0x00841f48
  4e7b70:	0085cc30 	.word	0x0085cc30
  4e7b74:	00841f7c 	.word	0x00841f7c
  4e7b78:	00841f20 	.word	0x00841f20
  4e7b7c:	0085cc08 	.word	0x0085cc08
  4e7b80:	00841f54 	.word	0x00841f54
  4e7b84:	00841ef8 	.word	0x00841ef8
  4e7b88:	0085cbe0 	.word	0x0085cbe0
  4e7b8c:	00841f2c 	.word	0x00841f2c
  4e7b90:	00841ed0 	.word	0x00841ed0
  4e7b94:	0085cbb8 	.word	0x0085cbb8
  4e7b98:	00841f04 	.word	0x00841f04
  4e7b9c:	00841ea8 	.word	0x00841ea8
  4e7ba0:	0085cb90 	.word	0x0085cb90
  4e7ba4:	00841edc 	.word	0x00841edc
  4e7ba8:	00841e80 	.word	0x00841e80
  4e7bac:	0085cb68 	.word	0x0085cb68
  4e7bb0:	00841eb4 	.word	0x00841eb4
  4e7bb4:	00841e58 	.word	0x00841e58
  4e7bb8:	0085cb40 	.word	0x0085cb40
  4e7bbc:	00841e8c 	.word	0x00841e8c
  4e7bc0:	00841e30 	.word	0x00841e30
  4e7bc4:	0085cb18 	.word	0x0085cb18
  4e7bc8:	00841e64 	.word	0x00841e64
  4e7bcc:	00841e08 	.word	0x00841e08
  4e7bd0:	0085caf0 	.word	0x0085caf0
  4e7bd4:	00841e3c 	.word	0x00841e3c
  4e7bd8:	00841de0 	.word	0x00841de0
  4e7bdc:	0085cac8 	.word	0x0085cac8
  4e7be0:	00841e14 	.word	0x00841e14
  4e7be4:	00841db8 	.word	0x00841db8
  4e7be8:	0085caa0 	.word	0x0085caa0
  4e7bec:	00841dec 	.word	0x00841dec
  4e7bf0:	00841d90 	.word	0x00841d90
  4e7bf4:	0085ca78 	.word	0x0085ca78
  4e7bf8:	00841dc4 	.word	0x00841dc4
  4e7bfc:	00841d68 	.word	0x00841d68
  4e7c00:	0085ca50 	.word	0x0085ca50
  4e7c04:	00841d9c 	.word	0x00841d9c
  4e7c08:	00841d40 	.word	0x00841d40
  4e7c0c:	0085ca28 	.word	0x0085ca28
  4e7c10:	00841d74 	.word	0x00841d74
  4e7c14:	00841d18 	.word	0x00841d18
  4e7c18:	0085ca00 	.word	0x0085ca00
  4e7c1c:	00841d4c 	.word	0x00841d4c
  4e7c20:	00841cf0 	.word	0x00841cf0
  4e7c24:	0085c9d8 	.word	0x0085c9d8
  4e7c28:	00841d24 	.word	0x00841d24
  4e7c2c:	00841cc8 	.word	0x00841cc8
  4e7c30:	0085c9b0 	.word	0x0085c9b0
  4e7c34:	00841cfc 	.word	0x00841cfc
  4e7c38:	00841ca0 	.word	0x00841ca0
  4e7c3c:	0085c988 	.word	0x0085c988
  4e7c40:	00841cd4 	.word	0x00841cd4
  4e7c44:	00841c78 	.word	0x00841c78
  4e7c48:	0085c960 	.word	0x0085c960
  4e7c4c:	00841cac 	.word	0x00841cac
  4e7c50:	43480000 	.word	0x43480000
  4e7c54:	bf99999a 	.word	0xbf99999a
  4e7c58:	3f99999a 	.word	0x3f99999a
  4e7c5c:	e59d43c4 	ldr	r4, [sp, #964]
  4e7c60:	e3540000 	cmp	r4, #0	; 0x0
  4e7c64:	0afffb16 	beq	4e68c4 <_ZN10Helicopter10CreateBodyEv+0x2c>
  4e7c68:	e5943000 	ldr	r3, [r4]
  4e7c6c:	e3a01001 	mov	r1, #1	; 0x1
  4e7c70:	e513600c 	ldr	r6, [r3, #-12]
  4e7c74:	e0845006 	add	r5, r4, r6
  4e7c78:	e2850004 	add	r0, r5, #4	; 0x4
  4e7c7c:	ebfa7bfd 	bl	386c78 <__aeabi_uwrite8+0x648>
  4e7c80:	e3500000 	cmp	r0, #0	; 0x0
  4e7c84:	1afffb0e 	bne	4e68c4 <_ZN10Helicopter10CreateBodyEv+0x2c>
  4e7c88:	e1a00005 	mov	r0, r5
  4e7c8c:	e7943006 	ldr	r3, [r4, r6]
  4e7c90:	e1a0e00f 	mov	lr, pc
  4e7c94:	e593f008 	ldr	pc, [r3, #8]
  4e7c98:	e7943006 	ldr	r3, [r4, r6]
  4e7c9c:	e1a00005 	mov	r0, r5
  4e7ca0:	e1a0e00f 	mov	lr, pc
  4e7ca4:	e593f004 	ldr	pc, [r3, #4]
  4e7ca8:	eafffb05 	b	4e68c4 <_ZN10Helicopter10CreateBodyEv+0x2c>
  4e7cac:	e1a00005 	mov	r0, r5
  4e7cb0:	e7943006 	ldr	r3, [r4, r6]
  4e7cb4:	e1a0e00f 	mov	lr, pc
  4e7cb8:	e593f008 	ldr	pc, [r3, #8]
  4e7cbc:	e7943006 	ldr	r3, [r4, r6]
  4e7cc0:	e1a00005 	mov	r0, r5
  4e7cc4:	e1a0e00f 	mov	lr, pc
  4e7cc8:	e593f004 	ldr	pc, [r3, #4]
  4e7ccc:	eaffffe2 	b	4e7c5c <_ZN10Helicopter10CreateBodyEv+0x13c4>
  4e7cd0:	e1a00005 	mov	r0, r5
  4e7cd4:	e7943006 	ldr	r3, [r4, r6]
  4e7cd8:	e1a0e00f 	mov	lr, pc
  4e7cdc:	e593f008 	ldr	pc, [r3, #8]
  4e7ce0:	e7943006 	ldr	r3, [r4, r6]
  4e7ce4:	e1a00005 	mov	r0, r5
  4e7ce8:	e1a0e00f 	mov	lr, pc
  4e7cec:	e593f004 	ldr	pc, [r3, #4]
  4e7cf0:	eaffff83 	b	4e7b04 <_ZN10Helicopter10CreateBodyEv+0x126c>
  4e7cf4:	e1a00005 	mov	r0, r5
  4e7cf8:	e7943006 	ldr	r3, [r4, r6]
  4e7cfc:	e1a0e00f 	mov	lr, pc
  4e7d00:	e593f008 	ldr	pc, [r3, #8]
  4e7d04:	e7943006 	ldr	r3, [r4, r6]
  4e7d08:	e1a00005 	mov	r0, r5
  4e7d0c:	e1a0e00f 	mov	lr, pc
  4e7d10:	e593f004 	ldr	pc, [r3, #4]
  4e7d14:	eaffff6f 	b	4e7ad8 <_ZN10Helicopter10CreateBodyEv+0x1240>
  4e7d18:	e28d1fd7 	add	r1, sp, #860	; 0x35c
  4e7d1c:	e5940184 	ldr	r0, [r4, #388]
  4e7d20:	eb1206ef 	bl	9698e4 <_ZN6b2Body13CreateFixtureEPK12b2FixtureDef>
  4e7d24:	e5940184 	ldr	r0, [r4, #388]
  4e7d28:	e28d1fcf 	add	r1, sp, #828	; 0x33c
  4e7d2c:	eb1206ec 	bl	9698e4 <_ZN6b2Body13CreateFixtureEPK12b2FixtureDef>
  4e7d30:	eafffec3 	b	4e7844 <_ZN10Helicopter10CreateBodyEv+0xfac>
  4e7d34:	e3530000 	cmp	r3, #0	; 0x0
  4e7d38:	0a0000f3 	beq	4e810c <_ZN10Helicopter10CreateBodyEv+0x1874>
  4e7d3c:	e1a00003 	mov	r0, r3
  4e7d40:	e5933000 	ldr	r3, [r3]
  4e7d44:	e1a0e00f 	mov	lr, pc
  4e7d48:	e593f0a4 	ldr	pc, [r3, #164]
  4e7d4c:	e59d33b4 	ldr	r3, [sp, #948]
  4e7d50:	e3530000 	cmp	r3, #0	; 0x0
  4e7d54:	edd09a02 	flds	s19, [r0, #8]
  4e7d58:	ed90aa00 	flds	s20, [r0]
  4e7d5c:	ed90ba01 	flds	s22, [r0, #4]
  4e7d60:	0a0000df 	beq	4e80e4 <_ZN10Helicopter10CreateBodyEv+0x184c>
  4e7d64:	e1a00003 	mov	r0, r3
  4e7d68:	e5933000 	ldr	r3, [r3]
  4e7d6c:	e1a0e00f 	mov	lr, pc
  4e7d70:	e593f0a4 	ldr	pc, [r3, #164]
  4e7d74:	edd07a02 	flds	s15, [r0, #8]
  4e7d78:	ed907a00 	flds	s14, [r0]
  4e7d7c:	ee799ae7 	fsubs	s19, s19, s15
  4e7d80:	edd07a01 	flds	s15, [r0, #4]
  4e7d84:	e28d0ff9 	add	r0, sp, #996	; 0x3e4
  4e7d88:	ee3aaa47 	fsubs	s20, s20, s14
  4e7d8c:	edcd9afb 	fsts	s19, [sp, #1004]
  4e7d90:	ee3bba67 	fsubs	s22, s22, s15
  4e7d94:	ed8daaf9 	fsts	s20, [sp, #996]
  4e7d98:	ed8dbafa 	fsts	s22, [sp, #1000]
  4e7d9c:	ebfc3b10 	bl	3f69e4 <_ZNK6glitch4core8vector3dIfE9getLengthEv>
  4e7da0:	ed5f7a56 	flds	s15, [pc, #-344]
  4e7da4:	ee060a10 	fmsr	s12, r0
  4e7da8:	eec69a27 	fdivs	s19, s12, s15
  4e7dac:	eeb17a69 	fnegs	s14, s19
  4e7db0:	eafffc51 	b	4e6efc <_ZN10Helicopter10CreateBodyEv+0x664>
  4e7db4:	e58d2014 	str	r2, [sp, #20]
  4e7db8:	ed1f7a5b 	flds	s14, [pc, #-364]
  4e7dbc:	ed5f9a5b 	flds	s19, [pc, #-364]
  4e7dc0:	eafffc4d 	b	4e6efc <_ZN10Helicopter10CreateBodyEv+0x664>
  4e7dc4:	e51f0284 	ldr	r0, [pc, #-644]	; 4e7b48 <_ZN10Helicopter10CreateBodyEv+0x12b0>
  4e7dc8:	e3a010a6 	mov	r1, #166	; 0xa6
  4e7dcc:	e51f2288 	ldr	r2, [pc, #-648]	; 4e7b4c <_ZN10Helicopter10CreateBodyEv+0x12b4>
  4e7dd0:	e51f3288 	ldr	r3, [pc, #-648]	; 4e7b50 <_ZN10Helicopter10CreateBodyEv+0x12b8>
  4e7dd4:	e08f0000 	add	r0, pc, r0
  4e7dd8:	e08f2002 	add	r2, pc, r2
  4e7ddc:	e08f3003 	add	r3, pc, r3
  4e7de0:	ebfa2566 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  4e7de4:	e5941024 	ldr	r1, [r4, #36]
  4e7de8:	eafffbd5 	b	4e6d44 <_ZN10Helicopter10CreateBodyEv+0x4ac>
  4e7dec:	e51f02a0 	ldr	r0, [pc, #-672]	; 4e7b54 <_ZN10Helicopter10CreateBodyEv+0x12bc>
  4e7df0:	e3a010a6 	mov	r1, #166	; 0xa6
  4e7df4:	e51f22a4 	ldr	r2, [pc, #-676]	; 4e7b58 <_ZN10Helicopter10CreateBodyEv+0x12c0>
  4e7df8:	e51f32a4 	ldr	r3, [pc, #-676]	; 4e7b5c <_ZN10Helicopter10CreateBodyEv+0x12c4>
  4e7dfc:	e08f0000 	add	r0, pc, r0
  4e7e00:	e08f2002 	add	r2, pc, r2
  4e7e04:	e08f3003 	add	r3, pc, r3
  4e7e08:	ebfa255c 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  4e7e0c:	e5941024 	ldr	r1, [r4, #36]
  4e7e10:	eafffb41 	b	4e6b1c <_ZN10Helicopter10CreateBodyEv+0x284>
  4e7e14:	e51f02bc 	ldr	r0, [pc, #-700]	; 4e7b60 <_ZN10Helicopter10CreateBodyEv+0x12c8>
  4e7e18:	e3a010a6 	mov	r1, #166	; 0xa6
  4e7e1c:	e51f22c0 	ldr	r2, [pc, #-704]	; 4e7b64 <_ZN10Helicopter10CreateBodyEv+0x12cc>
  4e7e20:	e51f32c0 	ldr	r3, [pc, #-704]	; 4e7b68 <_ZN10Helicopter10CreateBodyEv+0x12d0>
  4e7e24:	e08f0000 	add	r0, pc, r0
  4e7e28:	e08f2002 	add	r2, pc, r2
  4e7e2c:	e08f3003 	add	r3, pc, r3
  4e7e30:	ebfa2552 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  4e7e34:	e5941024 	ldr	r1, [r4, #36]
  4e7e38:	eafffb4b 	b	4e6b6c <_ZN10Helicopter10CreateBodyEv+0x2d4>
  4e7e3c:	e51f02d8 	ldr	r0, [pc, #-728]	; 4e7b6c <_ZN10Helicopter10CreateBodyEv+0x12d4>
  4e7e40:	e3a010a6 	mov	r1, #166	; 0xa6
  4e7e44:	e51f22dc 	ldr	r2, [pc, #-732]	; 4e7b70 <_ZN10Helicopter10CreateBodyEv+0x12d8>
  4e7e48:	e51f32dc 	ldr	r3, [pc, #-732]	; 4e7b74 <_ZN10Helicopter10CreateBodyEv+0x12dc>
  4e7e4c:	e08f0000 	add	r0, pc, r0
  4e7e50:	e08f2002 	add	r2, pc, r2
  4e7e54:	e08f3003 	add	r3, pc, r3
  4e7e58:	ebfa2548 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  4e7e5c:	e5941024 	ldr	r1, [r4, #36]
  4e7e60:	eafffb53 	b	4e6bb4 <_ZN10Helicopter10CreateBodyEv+0x31c>
  4e7e64:	e51f02f4 	ldr	r0, [pc, #-756]	; 4e7b78 <_ZN10Helicopter10CreateBodyEv+0x12e0>
  4e7e68:	e3a010a6 	mov	r1, #166	; 0xa6
  4e7e6c:	e51f22f8 	ldr	r2, [pc, #-760]	; 4e7b7c <_ZN10Helicopter10CreateBodyEv+0x12e4>
  4e7e70:	e51f32f8 	ldr	r3, [pc, #-760]	; 4e7b80 <_ZN10Helicopter10CreateBodyEv+0x12e8>
  4e7e74:	e08f0000 	add	r0, pc, r0
  4e7e78:	e08f2002 	add	r2, pc, r2
  4e7e7c:	e08f3003 	add	r3, pc, r3
  4e7e80:	ebfa253e 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  4e7e84:	e5941024 	ldr	r1, [r4, #36]
  4e7e88:	eafffb5c 	b	4e6c00 <_ZN10Helicopter10CreateBodyEv+0x368>
  4e7e8c:	e51f0310 	ldr	r0, [pc, #-784]	; 4e7b84 <_ZN10Helicopter10CreateBodyEv+0x12ec>
  4e7e90:	e3a010a6 	mov	r1, #166	; 0xa6
  4e7e94:	e51f2314 	ldr	r2, [pc, #-788]	; 4e7b88 <_ZN10Helicopter10CreateBodyEv+0x12f0>
  4e7e98:	e51f3314 	ldr	r3, [pc, #-788]	; 4e7b8c <_ZN10Helicopter10CreateBodyEv+0x12f4>
  4e7e9c:	e08f0000 	add	r0, pc, r0
  4e7ea0:	e08f2002 	add	r2, pc, r2
  4e7ea4:	e08f3003 	add	r3, pc, r3
  4e7ea8:	ebfa2534 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  4e7eac:	e5941024 	ldr	r1, [r4, #36]
  4e7eb0:	eafffb6a 	b	4e6c60 <_ZN10Helicopter10CreateBodyEv+0x3c8>
  4e7eb4:	e51f032c 	ldr	r0, [pc, #-812]	; 4e7b90 <_ZN10Helicopter10CreateBodyEv+0x12f8>
  4e7eb8:	e3a010a6 	mov	r1, #166	; 0xa6
  4e7ebc:	e51f2330 	ldr	r2, [pc, #-816]	; 4e7b94 <_ZN10Helicopter10CreateBodyEv+0x12fc>
  4e7ec0:	e51f3330 	ldr	r3, [pc, #-816]	; 4e7b98 <_ZN10Helicopter10CreateBodyEv+0x1300>
  4e7ec4:	e08f0000 	add	r0, pc, r0
  4e7ec8:	e08f2002 	add	r2, pc, r2
  4e7ecc:	e08f3003 	add	r3, pc, r3
  4e7ed0:	ebfa252a 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  4e7ed4:	e5943024 	ldr	r3, [r4, #36]
  4e7ed8:	eafffe25 	b	4e7774 <_ZN10Helicopter10CreateBodyEv+0xedc>
  4e7edc:	e51f0348 	ldr	r0, [pc, #-840]	; 4e7b9c <_ZN10Helicopter10CreateBodyEv+0x1304>
  4e7ee0:	e3a010a6 	mov	r1, #166	; 0xa6
  4e7ee4:	e51f234c 	ldr	r2, [pc, #-844]	; 4e7ba0 <_ZN10Helicopter10CreateBodyEv+0x1308>
  4e7ee8:	e51f334c 	ldr	r3, [pc, #-844]	; 4e7ba4 <_ZN10Helicopter10CreateBodyEv+0x130c>
  4e7eec:	e08f0000 	add	r0, pc, r0
  4e7ef0:	e08f2002 	add	r2, pc, r2
  4e7ef4:	e08f3003 	add	r3, pc, r3
  4e7ef8:	ebfa2520 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  4e7efc:	e5941024 	ldr	r1, [r4, #36]
  4e7f00:	eafffb6a 	b	4e6cb0 <_ZN10Helicopter10CreateBodyEv+0x418>
  4e7f04:	e51f0364 	ldr	r0, [pc, #-868]	; 4e7ba8 <_ZN10Helicopter10CreateBodyEv+0x1310>
  4e7f08:	e3a010a6 	mov	r1, #166	; 0xa6
  4e7f0c:	e51f2368 	ldr	r2, [pc, #-872]	; 4e7bac <_ZN10Helicopter10CreateBodyEv+0x1314>
  4e7f10:	e51f3368 	ldr	r3, [pc, #-872]	; 4e7bb0 <_ZN10Helicopter10CreateBodyEv+0x1318>
  4e7f14:	e08f0000 	add	r0, pc, r0
  4e7f18:	e08f2002 	add	r2, pc, r2
  4e7f1c:	e08f3003 	add	r3, pc, r3
  4e7f20:	ebfa2516 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  4e7f24:	e5941024 	ldr	r1, [r4, #36]
  4e7f28:	eafffb72 	b	4e6cf8 <_ZN10Helicopter10CreateBodyEv+0x460>
  4e7f2c:	e51f0380 	ldr	r0, [pc, #-896]	; 4e7bb4 <_ZN10Helicopter10CreateBodyEv+0x131c>
  4e7f30:	e3a010a6 	mov	r1, #166	; 0xa6
  4e7f34:	e51f2384 	ldr	r2, [pc, #-900]	; 4e7bb8 <_ZN10Helicopter10CreateBodyEv+0x1320>
  4e7f38:	e51f3384 	ldr	r3, [pc, #-900]	; 4e7bbc <_ZN10Helicopter10CreateBodyEv+0x1324>
  4e7f3c:	e08f0000 	add	r0, pc, r0
  4e7f40:	e08f2002 	add	r2, pc, r2
  4e7f44:	e08f3003 	add	r3, pc, r3
  4e7f48:	ebfa250c 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  4e7f4c:	e5940024 	ldr	r0, [r4, #36]
  4e7f50:	eafffa72 	b	4e6920 <_ZN10Helicopter10CreateBodyEv+0x88>
  4e7f54:	e51f039c 	ldr	r0, [pc, #-924]	; 4e7bc0 <_ZN10Helicopter10CreateBodyEv+0x1328>
  4e7f58:	e3a010a6 	mov	r1, #166	; 0xa6
  4e7f5c:	e51f23a0 	ldr	r2, [pc, #-928]	; 4e7bc4 <_ZN10Helicopter10CreateBodyEv+0x132c>
  4e7f60:	e51f33a0 	ldr	r3, [pc, #-928]	; 4e7bc8 <_ZN10Helicopter10CreateBodyEv+0x1330>
  4e7f64:	e08f0000 	add	r0, pc, r0
  4e7f68:	e08f2002 	add	r2, pc, r2
  4e7f6c:	e08f3003 	add	r3, pc, r3
  4e7f70:	ebfa2502 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  4e7f74:	e5940024 	ldr	r0, [r4, #36]
  4e7f78:	eafffa75 	b	4e6954 <_ZN10Helicopter10CreateBodyEv+0xbc>
  4e7f7c:	e51f03b8 	ldr	r0, [pc, #-952]	; 4e7bcc <_ZN10Helicopter10CreateBodyEv+0x1334>
  4e7f80:	e3a010a6 	mov	r1, #166	; 0xa6
  4e7f84:	e51f23bc 	ldr	r2, [pc, #-956]	; 4e7bd0 <_ZN10Helicopter10CreateBodyEv+0x1338>
  4e7f88:	e51f33bc 	ldr	r3, [pc, #-956]	; 4e7bd4 <_ZN10Helicopter10CreateBodyEv+0x133c>
  4e7f8c:	e08f0000 	add	r0, pc, r0
  4e7f90:	e08f2002 	add	r2, pc, r2
  4e7f94:	e08f3003 	add	r3, pc, r3
  4e7f98:	ebfa24f8 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  4e7f9c:	e5940024 	ldr	r0, [r4, #36]
  4e7fa0:	eafffa78 	b	4e6988 <_ZN10Helicopter10CreateBodyEv+0xf0>
  4e7fa4:	e51f03d4 	ldr	r0, [pc, #-980]	; 4e7bd8 <_ZN10Helicopter10CreateBodyEv+0x1340>
  4e7fa8:	e3a010a6 	mov	r1, #166	; 0xa6
  4e7fac:	e51f23d8 	ldr	r2, [pc, #-984]	; 4e7bdc <_ZN10Helicopter10CreateBodyEv+0x1344>
  4e7fb0:	e51f33d8 	ldr	r3, [pc, #-984]	; 4e7be0 <_ZN10Helicopter10CreateBodyEv+0x1348>
  4e7fb4:	e08f0000 	add	r0, pc, r0
  4e7fb8:	e08f2002 	add	r2, pc, r2
  4e7fbc:	e08f3003 	add	r3, pc, r3
  4e7fc0:	ebfa24ee 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  4e7fc4:	e59d13c4 	ldr	r1, [sp, #964]
  4e7fc8:	eafffc28 	b	4e7070 <_ZN10Helicopter10CreateBodyEv+0x7d8>
  4e7fcc:	e51f03f0 	ldr	r0, [pc, #-1008]	; 4e7be4 <_ZN10Helicopter10CreateBodyEv+0x134c>
  4e7fd0:	e3a010a6 	mov	r1, #166	; 0xa6
  4e7fd4:	e51f23f4 	ldr	r2, [pc, #-1012]	; 4e7be8 <_ZN10Helicopter10CreateBodyEv+0x1350>
  4e7fd8:	e51f33f4 	ldr	r3, [pc, #-1012]	; 4e7bec <_ZN10Helicopter10CreateBodyEv+0x1354>
  4e7fdc:	e08f0000 	add	r0, pc, r0
  4e7fe0:	e08f2002 	add	r2, pc, r2
  4e7fe4:	e08f3003 	add	r3, pc, r3
  4e7fe8:	ebfa24e4 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  4e7fec:	e59d13d0 	ldr	r1, [sp, #976]
  4e7ff0:	eafffc65 	b	4e718c <_ZN10Helicopter10CreateBodyEv+0x8f4>
  4e7ff4:	e51f040c 	ldr	r0, [pc, #-1036]	; 4e7bf0 <_ZN10Helicopter10CreateBodyEv+0x1358>
  4e7ff8:	e3a010a6 	mov	r1, #166	; 0xa6
  4e7ffc:	e51f2410 	ldr	r2, [pc, #-1040]	; 4e7bf4 <_ZN10Helicopter10CreateBodyEv+0x135c>
  4e8000:	e51f3410 	ldr	r3, [pc, #-1040]	; 4e7bf8 <_ZN10Helicopter10CreateBodyEv+0x1360>
  4e8004:	e08f0000 	add	r0, pc, r0
  4e8008:	e08f2002 	add	r2, pc, r2
  4e800c:	e08f3003 	add	r3, pc, r3
  4e8010:	ebfa24da 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  4e8014:	e59d13b4 	ldr	r1, [sp, #948]
  4e8018:	eafffc8d 	b	4e7254 <_ZN10Helicopter10CreateBodyEv+0x9bc>
  4e801c:	e51f0428 	ldr	r0, [pc, #-1064]	; 4e7bfc <_ZN10Helicopter10CreateBodyEv+0x1364>
  4e8020:	e3a010a6 	mov	r1, #166	; 0xa6
  4e8024:	e51f242c 	ldr	r2, [pc, #-1068]	; 4e7c00 <_ZN10Helicopter10CreateBodyEv+0x1368>
  4e8028:	e51f342c 	ldr	r3, [pc, #-1068]	; 4e7c04 <_ZN10Helicopter10CreateBodyEv+0x136c>
  4e802c:	e08f0000 	add	r0, pc, r0
  4e8030:	e08f2002 	add	r2, pc, r2
  4e8034:	e08f3003 	add	r3, pc, r3
  4e8038:	ebfa24d0 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  4e803c:	e59d13b8 	ldr	r1, [sp, #952]
  4e8040:	eafffc9b 	b	4e72b4 <_ZN10Helicopter10CreateBodyEv+0xa1c>
  4e8044:	e51f0444 	ldr	r0, [pc, #-1092]	; 4e7c08 <_ZN10Helicopter10CreateBodyEv+0x1370>
  4e8048:	e3a010a6 	mov	r1, #166	; 0xa6
  4e804c:	e51f2448 	ldr	r2, [pc, #-1096]	; 4e7c0c <_ZN10Helicopter10CreateBodyEv+0x1374>
  4e8050:	e51f3448 	ldr	r3, [pc, #-1096]	; 4e7c10 <_ZN10Helicopter10CreateBodyEv+0x1378>
  4e8054:	e08f0000 	add	r0, pc, r0
  4e8058:	e08f2002 	add	r2, pc, r2
  4e805c:	e08f3003 	add	r3, pc, r3
  4e8060:	ebfa24c6 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  4e8064:	e59d13bc 	ldr	r1, [sp, #956]
  4e8068:	eafffcb3 	b	4e733c <_ZN10Helicopter10CreateBodyEv+0xaa4>
  4e806c:	e51f0460 	ldr	r0, [pc, #-1120]	; 4e7c14 <_ZN10Helicopter10CreateBodyEv+0x137c>
  4e8070:	e3a010a6 	mov	r1, #166	; 0xa6
  4e8074:	e51f2464 	ldr	r2, [pc, #-1124]	; 4e7c18 <_ZN10Helicopter10CreateBodyEv+0x1380>
  4e8078:	e51f3464 	ldr	r3, [pc, #-1124]	; 4e7c1c <_ZN10Helicopter10CreateBodyEv+0x1384>
  4e807c:	e08f0000 	add	r0, pc, r0
  4e8080:	e08f2002 	add	r2, pc, r2
  4e8084:	e08f3003 	add	r3, pc, r3
  4e8088:	ebfa24bc 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  4e808c:	e59d13c8 	ldr	r1, [sp, #968]
  4e8090:	eafffc0f 	b	4e70d4 <_ZN10Helicopter10CreateBodyEv+0x83c>
  4e8094:	e51f047c 	ldr	r0, [pc, #-1148]	; 4e7c20 <_ZN10Helicopter10CreateBodyEv+0x1388>
  4e8098:	e3a010a6 	mov	r1, #166	; 0xa6
  4e809c:	e51f2480 	ldr	r2, [pc, #-1152]	; 4e7c24 <_ZN10Helicopter10CreateBodyEv+0x138c>
  4e80a0:	e51f3480 	ldr	r3, [pc, #-1152]	; 4e7c28 <_ZN10Helicopter10CreateBodyEv+0x1390>
  4e80a4:	e08f0000 	add	r0, pc, r0
  4e80a8:	e08f2002 	add	r2, pc, r2
  4e80ac:	e08f3003 	add	r3, pc, r3
  4e80b0:	ebfa24b2 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  4e80b4:	e59d13cc 	ldr	r1, [sp, #972]
  4e80b8:	eafffc1c 	b	4e7130 <_ZN10Helicopter10CreateBodyEv+0x898>
  4e80bc:	e51f0498 	ldr	r0, [pc, #-1176]	; 4e7c2c <_ZN10Helicopter10CreateBodyEv+0x1394>
  4e80c0:	e3a010a6 	mov	r1, #166	; 0xa6
  4e80c4:	e51f249c 	ldr	r2, [pc, #-1180]	; 4e7c30 <_ZN10Helicopter10CreateBodyEv+0x1398>
  4e80c8:	e51f349c 	ldr	r3, [pc, #-1180]	; 4e7c34 <_ZN10Helicopter10CreateBodyEv+0x139c>
  4e80cc:	e08f0000 	add	r0, pc, r0
  4e80d0:	e08f2002 	add	r2, pc, r2
  4e80d4:	e08f3003 	add	r3, pc, r3
  4e80d8:	ebfa24a8 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  4e80dc:	e59d13c0 	ldr	r1, [sp, #960]
  4e80e0:	eafffcac 	b	4e7398 <_ZN10Helicopter10CreateBodyEv+0xb00>
  4e80e4:	e51f04b4 	ldr	r0, [pc, #-1204]	; 4e7c38 <_ZN10Helicopter10CreateBodyEv+0x13a0>
  4e80e8:	e3a010a6 	mov	r1, #166	; 0xa6
  4e80ec:	e51f24b8 	ldr	r2, [pc, #-1208]	; 4e7c3c <_ZN10Helicopter10CreateBodyEv+0x13a4>
  4e80f0:	e51f34b8 	ldr	r3, [pc, #-1208]	; 4e7c40 <_ZN10Helicopter10CreateBodyEv+0x13a8>
  4e80f4:	e08f0000 	add	r0, pc, r0
  4e80f8:	e08f2002 	add	r2, pc, r2
  4e80fc:	e08f3003 	add	r3, pc, r3
  4e8100:	ebfa249e 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  4e8104:	e59d33b4 	ldr	r3, [sp, #948]
  4e8108:	eaffff15 	b	4e7d64 <_ZN10Helicopter10CreateBodyEv+0x14cc>
  4e810c:	e51f04d0 	ldr	r0, [pc, #-1232]	; 4e7c44 <_ZN10Helicopter10CreateBodyEv+0x13ac>
  4e8110:	e3a010a6 	mov	r1, #166	; 0xa6
  4e8114:	e51f24d4 	ldr	r2, [pc, #-1236]	; 4e7c48 <_ZN10Helicopter10CreateBodyEv+0x13b0>
  4e8118:	e51f34d4 	ldr	r3, [pc, #-1236]	; 4e7c4c <_ZN10Helicopter10CreateBodyEv+0x13b4>
  4e811c:	e08f0000 	add	r0, pc, r0
  4e8120:	e08f2002 	add	r2, pc, r2
  4e8124:	e08f3003 	add	r3, pc, r3
  4e8128:	ebfa2494 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  4e812c:	e59d33c4 	ldr	r3, [sp, #964]
  4e8130:	eaffff01 	b	4e7d3c <_ZN10Helicopter10CreateBodyEv+0x14a4>
