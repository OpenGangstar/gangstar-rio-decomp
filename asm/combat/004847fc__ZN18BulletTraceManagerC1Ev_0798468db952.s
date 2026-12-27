/* _ZN18BulletTraceManagerC1Ev
 * BulletTraceManager::BulletTraceManager()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 28344
 * Address: 0x004847fc  Size: 0xac8
 * Instruction mode: ARM
 * Gameplay area: combat
 * Component: unassigned
 * Attribution evidence: symbol scope:BulletTraceManager; source candidate from embedded path
 * Source file candidate: BulletTraceManager.cpp
 * Section: .text
 * Alias symbol indices: 28344
 * Status: analysis listing
 */

004847fc <_ZN18BulletTraceManagerC1Ev>:
  4847fc:	e92d4ff0 	push	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
  484800:	ed2d8b02 	vstmdb	sp!, {d8}
  484804:	e59f63dc 	ldr	r6, [pc, #988]	; 484be8 <_ZN18BulletTraceManagerC1Ev+0x3ec>
  484808:	ed9f8af5 	flds	s16, [pc, #980]
  48480c:	e59f33d8 	ldr	r3, [pc, #984]	; 484bec <_ZN18BulletTraceManagerC1Ev+0x3f0>
  484810:	eef77a00 	fconsts	s15, #112
  484814:	e08f6006 	add	r6, pc, r6
  484818:	e59fe3d0 	ldr	lr, [pc, #976]	; 484bf0 <_ZN18BulletTraceManagerC1Ev+0x3f4>
  48481c:	e2801fce 	add	r1, r0, #824	; 0x338
  484820:	e3a04000 	mov	r4, #0	; 0x0
  484824:	e796c003 	ldr	ip, [r6, r3]
  484828:	e24dd0ac 	sub	sp, sp, #172	; 0xac
  48482c:	e796e00e 	ldr	lr, [r6, lr]
  484830:	e1a05000 	mov	r5, r0
  484834:	e5814004 	str	r4, [r1, #4]
  484838:	e28c1004 	add	r1, ip, #4	; 0x4
  48483c:	e59c7018 	ldr	r7, [ip, #24]
  484840:	e28ee008 	add	lr, lr, #8	; 0x8
  484844:	e580e338 	str	lr, [r0, #824]
  484848:	e3e02000 	mvn	r2, #0	; 0x0
  48484c:	e59ce01c 	ldr	lr, [ip, #28]
  484850:	e28d3074 	add	r3, sp, #116	; 0x74
  484854:	e5807000 	str	r7, [r0]
  484858:	e285bc03 	add	fp, r5, #768	; 0x300
  48485c:	e517c00c 	ldr	ip, [r7, #-12]
  484860:	edcd7a1c 	fsts	s15, [sp, #112]
  484864:	e59f8388 	ldr	r8, [pc, #904]	; 484bf4 <_ZN18BulletTraceManagerC1Ev+0x3f8>
  484868:	e28d7058 	add	r7, sp, #88	; 0x58
  48486c:	e58d7000 	str	r7, [sp]
  484870:	e2859fc2 	add	r9, r5, #776	; 0x308
  484874:	e780e00c 	str	lr, [r0, ip]
  484878:	e285ae31 	add	sl, r5, #784	; 0x310
  48487c:	e28dc068 	add	ip, sp, #104	; 0x68
  484880:	edcd7a19 	fsts	s15, [sp, #100]
  484884:	edcd7a1a 	fsts	s15, [sp, #104]
  484888:	edcd7a1b 	fsts	s15, [sp, #108]
  48488c:	e58dc004 	str	ip, [sp, #4]
  484890:	ed8d8a1d 	fsts	s16, [sp, #116]
  484894:	ed8d8a1e 	fsts	s16, [sp, #120]
  484898:	ed8d8a1f 	fsts	s16, [sp, #124]
  48489c:	ed8d8a16 	fsts	s16, [sp, #88]
  4848a0:	ed8d8a17 	fsts	s16, [sp, #92]
  4848a4:	ed8d8a18 	fsts	s16, [sp, #96]
  4848a8:	eb084a29 	bl	697154 <_ZN6glitch5scene10ISceneNodeC2EiRKNS_4core8vector3dIfEERKNS2_10quaternionES6_>
  4848ac:	e7968008 	ldr	r8, [r6, r8]
  4848b0:	e285cf6f 	add	ip, r5, #444	; 0x1bc
  4848b4:	e2851f8d 	add	r1, r5, #564	; 0x234
  4848b8:	e2852e27 	add	r2, r5, #624	; 0x270
  4848bc:	e2850f7e 	add	r0, r5, #504	; 0x1f8
  4848c0:	e2857f51 	add	r7, r5, #324	; 0x144
  4848c4:	e2853fc6 	add	r3, r5, #792	; 0x318
  4848c8:	e285ee32 	add	lr, r5, #800	; 0x320
  4848cc:	e58d301c 	str	r3, [sp, #28]
  4848d0:	e2853fca 	add	r3, r5, #808	; 0x328
  4848d4:	e58de018 	str	lr, [sp, #24]
  4848d8:	e285ee33 	add	lr, r5, #816	; 0x330
  4848dc:	e58d3014 	str	r3, [sp, #20]
  4848e0:	e2883e12 	add	r3, r8, #288	; 0x120
  4848e4:	e58de010 	str	lr, [sp, #16]
  4848e8:	e288801c 	add	r8, r8, #28	; 0x1c
  4848ec:	e5853338 	str	r3, [r5, #824]
  4848f0:	ed858a43 	fsts	s16, [r5, #268]
  4848f4:	ed858a44 	fsts	s16, [r5, #272]
  4848f8:	ed858a45 	fsts	s16, [r5, #276]
  4848fc:	ed858a46 	fsts	s16, [r5, #280]
  484900:	ed858a47 	fsts	s16, [r5, #284]
  484904:	ed858a48 	fsts	s16, [r5, #288]
  484908:	ed858a49 	fsts	s16, [r5, #292]
  48490c:	ed858a4a 	fsts	s16, [r5, #296]
  484910:	ed858a4b 	fsts	s16, [r5, #300]
  484914:	e5858000 	str	r8, [r5]
  484918:	e285ed06 	add	lr, r5, #384	; 0x180
  48491c:	e2853fab 	add	r3, r5, #684	; 0x2ac
  484920:	ed878a09 	fsts	s16, [r7, #36]
  484924:	ed878a01 	fsts	s16, [r7, #4]
  484928:	ed878a02 	fsts	s16, [r7, #8]
  48492c:	ed878a03 	fsts	s16, [r7, #12]
  484930:	ed878a04 	fsts	s16, [r7, #16]
  484934:	ed878a05 	fsts	s16, [r7, #20]
  484938:	ed878a06 	fsts	s16, [r7, #24]
  48493c:	ed878a07 	fsts	s16, [r7, #28]
  484940:	ed878a08 	fsts	s16, [r7, #32]
  484944:	ed8e8a09 	fsts	s16, [lr, #36]
  484948:	ed8e8a01 	fsts	s16, [lr, #4]
  48494c:	ed8e8a02 	fsts	s16, [lr, #8]
  484950:	ed8e8a03 	fsts	s16, [lr, #12]
  484954:	ed8e8a04 	fsts	s16, [lr, #16]
  484958:	ed8e8a05 	fsts	s16, [lr, #20]
  48495c:	ed8e8a06 	fsts	s16, [lr, #24]
  484960:	ed8e8a07 	fsts	s16, [lr, #28]
  484964:	ed8e8a08 	fsts	s16, [lr, #32]
  484968:	ed8c8a01 	fsts	s16, [ip, #4]
  48496c:	ed8c8a02 	fsts	s16, [ip, #8]
  484970:	ed8c8a03 	fsts	s16, [ip, #12]
  484974:	ed8c8a04 	fsts	s16, [ip, #16]
  484978:	ed8c8a09 	fsts	s16, [ip, #36]
  48497c:	ed8c8a05 	fsts	s16, [ip, #20]
  484980:	ed8c8a06 	fsts	s16, [ip, #24]
  484984:	ed8c8a07 	fsts	s16, [ip, #28]
  484988:	ed8c8a08 	fsts	s16, [ip, #32]
  48498c:	ed808a09 	fsts	s16, [r0, #36]
  484990:	ed808a01 	fsts	s16, [r0, #4]
  484994:	ed808a02 	fsts	s16, [r0, #8]
  484998:	ed808a03 	fsts	s16, [r0, #12]
  48499c:	ed808a04 	fsts	s16, [r0, #16]
  4849a0:	ed808a05 	fsts	s16, [r0, #20]
  4849a4:	ed808a06 	fsts	s16, [r0, #24]
  4849a8:	ed808a07 	fsts	s16, [r0, #28]
  4849ac:	ed808a08 	fsts	s16, [r0, #32]
  4849b0:	ed818a09 	fsts	s16, [r1, #36]
  4849b4:	ed818a01 	fsts	s16, [r1, #4]
  4849b8:	ed818a02 	fsts	s16, [r1, #8]
  4849bc:	ed818a03 	fsts	s16, [r1, #12]
  4849c0:	ed818a04 	fsts	s16, [r1, #16]
  4849c4:	ed818a05 	fsts	s16, [r1, #20]
  4849c8:	ed818a06 	fsts	s16, [r1, #24]
  4849cc:	ed818a07 	fsts	s16, [r1, #28]
  4849d0:	ed818a08 	fsts	s16, [r1, #32]
  4849d4:	ed828a09 	fsts	s16, [r2, #36]
  4849d8:	ed828a01 	fsts	s16, [r2, #4]
  4849dc:	ed828a02 	fsts	s16, [r2, #8]
  4849e0:	ed828a03 	fsts	s16, [r2, #12]
  4849e4:	ed828a04 	fsts	s16, [r2, #16]
  4849e8:	ed828a05 	fsts	s16, [r2, #20]
  4849ec:	ed828a06 	fsts	s16, [r2, #24]
  4849f0:	ed828a07 	fsts	s16, [r2, #28]
  4849f4:	ed828a08 	fsts	s16, [r2, #32]
  4849f8:	ed838a01 	fsts	s16, [r3, #4]
  4849fc:	ed838a02 	fsts	s16, [r3, #8]
  484a00:	ed838a09 	fsts	s16, [r3, #36]
  484a04:	ed838a03 	fsts	s16, [r3, #12]
  484a08:	ed838a04 	fsts	s16, [r3, #16]
  484a0c:	ed838a05 	fsts	s16, [r3, #20]
  484a10:	ed838a06 	fsts	s16, [r3, #24]
  484a14:	ed838a07 	fsts	s16, [r3, #28]
  484a18:	ed838a08 	fsts	s16, [r3, #32]
  484a1c:	e58542e8 	str	r4, [r5, #744]
  484a20:	e58542ec 	str	r4, [r5, #748]
  484a24:	e58542f0 	str	r4, [r5, #752]
  484a28:	e58542f4 	str	r4, [r5, #756]
  484a2c:	e58542f8 	str	r4, [r5, #760]
  484a30:	e58542fc 	str	r4, [r5, #764]
  484a34:	e5854300 	str	r4, [r5, #768]
  484a38:	e58b4004 	str	r4, [fp, #4]
  484a3c:	e5854308 	str	r4, [r5, #776]
  484a40:	e5894004 	str	r4, [r9, #4]
  484a44:	e5854310 	str	r4, [r5, #784]
  484a48:	e58a4004 	str	r4, [sl, #4]
  484a4c:	e5854318 	str	r4, [r5, #792]
  484a50:	e59d301c 	ldr	r3, [sp, #28]
  484a54:	e5834004 	str	r4, [r3, #4]
  484a58:	e5854320 	str	r4, [r5, #800]
  484a5c:	e59de018 	ldr	lr, [sp, #24]
  484a60:	e58e4004 	str	r4, [lr, #4]
  484a64:	e5854328 	str	r4, [r5, #808]
  484a68:	e59d3014 	ldr	r3, [sp, #20]
  484a6c:	e5834004 	str	r4, [r3, #4]
  484a70:	e5854330 	str	r4, [r5, #816]
  484a74:	e59de010 	ldr	lr, [sp, #16]
  484a78:	e58e4004 	str	r4, [lr, #4]
  484a7c:	ebfc32d1 	bl	3915c8 <_Z14GetVideoDriverv>
  484a80:	e1a03004 	mov	r3, r4
  484a84:	e3a02001 	mov	r2, #1	; 0x1
  484a88:	e59010c4 	ldr	r1, [r0, #196]
  484a8c:	e28d00a4 	add	r0, sp, #164	; 0xa4
  484a90:	eb0b3d0a 	bl	753ec0 <_ZN6glitch5video24CMaterialRendererManager22createMaterialInstanceENS0_15E_MATERIAL_TYPEEPNS_7collada15CColladaFactoryE>
  484a94:	e59d40a4 	ldr	r4, [sp, #164]
  484a98:	e3540000 	cmp	r4, #0	; 0x0
  484a9c:	0a000002 	beq	484aac <_ZN18BulletTraceManagerC1Ev+0x2b0>
  484aa0:	e1a00004 	mov	r0, r4
  484aa4:	e3a01001 	mov	r1, #1	; 0x1
  484aa8:	ebfc0864 	bl	386c40 <__aeabi_uwrite8+0x610>
  484aac:	e59502ec 	ldr	r0, [r5, #748]
  484ab0:	e58542ec 	str	r4, [r5, #748]
  484ab4:	e3500000 	cmp	r0, #0	; 0x0
  484ab8:	0a000000 	beq	484ac0 <_ZN18BulletTraceManagerC1Ev+0x2c4>
  484abc:	ebfe6898 	bl	41ed24 <_ZN6glitch5video21intrusive_ptr_releaseEPKNS0_9CMaterialE>
  484ac0:	e59d00a4 	ldr	r0, [sp, #164]
  484ac4:	e3500000 	cmp	r0, #0	; 0x0
  484ac8:	0a000000 	beq	484ad0 <_ZN18BulletTraceManagerC1Ev+0x2d4>
  484acc:	ebfe6894 	bl	41ed24 <_ZN6glitch5video21intrusive_ptr_releaseEPKNS0_9CMaterialE>
  484ad0:	e59542ec 	ldr	r4, [r5, #748]
  484ad4:	e3540000 	cmp	r4, #0	; 0x0
  484ad8:	0a0001b1 	beq	4851a4 <_ZN18BulletTraceManagerC1Ev+0x9a8>
  484adc:	e5943004 	ldr	r3, [r4, #4]
  484ae0:	e3530000 	cmp	r3, #0	; 0x0
  484ae4:	0a0001ba 	beq	4851d4 <_ZN18BulletTraceManagerC1Ev+0x9d8>
  484ae8:	e5933018 	ldr	r3, [r3, #24]
  484aec:	e28d70a0 	add	r7, sp, #160	; 0xa0
  484af0:	e1a00007 	mov	r0, r7
  484af4:	e5933008 	ldr	r3, [r3, #8]
  484af8:	e5932000 	ldr	r2, [r3]
  484afc:	e3c210ff 	bic	r1, r2, #255	; 0xff
  484b00:	e6ef2072 	uxtb	r2, r2
  484b04:	e3811011 	orr	r1, r1, #17	; 0x11
  484b08:	e3520011 	cmp	r2, #17	; 0x11
  484b0c:	e5831000 	str	r1, [r3]
  484b10:	13a02001 	movne	r2, #1	; 0x1
  484b14:	15c32030 	strbne	r2, [r3, #48]
  484b18:	e3002001 	movw	r2, #1	; 0x1
  484b1c:	e3a01000 	mov	r1, #0	; 0x0
  484b20:	e3402004 	movt	r2, #4	; 0x4
  484b24:	eb0ae98a 	bl	73f154 <_ZN6glitch5video14CVertexStreams8allocateEhj>
  484b28:	e59d00a0 	ldr	r0, [sp, #160]
  484b2c:	e3500000 	cmp	r0, #0	; 0x0
  484b30:	e58d0088 	str	r0, [sp, #136]
  484b34:	01a02000 	moveq	r2, r0
  484b38:	0a000002 	beq	484b48 <_ZN18BulletTraceManagerC1Ev+0x34c>
  484b3c:	e3a01001 	mov	r1, #1	; 0x1
  484b40:	ebfc083e 	bl	386c40 <__aeabi_uwrite8+0x610>
  484b44:	e59d2088 	ldr	r2, [sp, #136]
  484b48:	e59532f0 	ldr	r3, [r5, #752]
  484b4c:	e28d00a8 	add	r0, sp, #168	; 0xa8
  484b50:	e58522f0 	str	r2, [r5, #752]
  484b54:	e28d409c 	add	r4, sp, #156	; 0x9c
  484b58:	e5203020 	str	r3, [r0, #-32]!
  484b5c:	ebfdbfd8 	bl	3f4ac4 <_ZN5boost13intrusive_ptrIN6glitch5video14CVertexStreamsEED1Ev>
  484b60:	e1a00007 	mov	r0, r7
  484b64:	ebfdbfd6 	bl	3f4ac4 <_ZN5boost13intrusive_ptrIN6glitch5video14CVertexStreamsEED1Ev>
  484b68:	e3a07001 	mov	r7, #1	; 0x1
  484b6c:	ebfc3295 	bl	3915c8 <_Z14GetVideoDriverv>
  484b70:	e3a0e000 	mov	lr, #0	; 0x0
  484b74:	e1a0200e 	mov	r2, lr
  484b78:	e1a03007 	mov	r3, r7
  484b7c:	e590c000 	ldr	ip, [r0]
  484b80:	e1a01000 	mov	r1, r0
  484b84:	e58de000 	str	lr, [sp]
  484b88:	e1a00004 	mov	r0, r4
  484b8c:	e58de004 	str	lr, [sp, #4]
  484b90:	e58d7008 	str	r7, [sp, #8]
  484b94:	e1a0e00f 	mov	lr, pc
  484b98:	e59cf058 	ldr	pc, [ip, #88]
  484b9c:	e1a01004 	mov	r1, r4
  484ba0:	e2850fbd 	add	r0, r5, #756	; 0x2f4
  484ba4:	ebfdbf5b 	bl	3f4918 <_ZN5boost13intrusive_ptrIN6glitch5video7IBufferEEaSERKS4_>
  484ba8:	e59d009c 	ldr	r0, [sp, #156]
  484bac:	e3500000 	cmp	r0, #0	; 0x0
  484bb0:	0a000000 	beq	484bb8 <_ZN18BulletTraceManagerC1Ev+0x3bc>
  484bb4:	ebfc1288 	bl	3895dc <_ZN6glitch21intrusive_ptr_releaseEPKNS_17IReferenceCountedE>
  484bb8:	e59502f4 	ldr	r0, [r5, #756]
  484bbc:	e3500000 	cmp	r0, #0	; 0x0
  484bc0:	e58d0098 	str	r0, [sp, #152]
  484bc4:	0a000002 	beq	484bd4 <_ZN18BulletTraceManagerC1Ev+0x3d8>
  484bc8:	e2800004 	add	r0, r0, #4	; 0x4
  484bcc:	e3a01001 	mov	r1, #1	; 0x1
  484bd0:	ebfc081a 	bl	386c40 <__aeabi_uwrite8+0x610>
  484bd4:	e59572f0 	ldr	r7, [r5, #752]
  484bd8:	e3570000 	cmp	r7, #0	; 0x0
  484bdc:	0a000186 	beq	4851fc <_ZN18BulletTraceManagerC1Ev+0xa00>
  484be0:	ea000026 	b	484c80 <_ZN18BulletTraceManagerC1Ev+0x484>
  484be4:	00000000 	.word	0x00000000
  484be8:	00a00c90 	.word	0x00a00c90
  484bec:	00003f44 	.word	0x00003f44
  484bf0:	00002b58 	.word	0x00002b58
  484bf4:	000044a4 	.word	0x000044a4
  484bf8:	008b406c 	.word	0x008b406c
  484bfc:	00001204 	.word	0x00001204
  484c00:	000028d0 	.word	0x000028d0
  484c04:	008a4f1c 	.word	0x008a4f1c
  484c08:	008b3ec4 	.word	0x008b3ec4
  484c0c:	008b4678 	.word	0x008b4678
  484c10:	008b3fa8 	.word	0x008b3fa8
  484c14:	008a4f34 	.word	0x008a4f34
  484c18:	008a4ee4 	.word	0x008a4ee4
  484c1c:	000025b4 	.word	0x000025b4
  484c20:	008b438c 	.word	0x008b438c
  484c24:	008a4c58 	.word	0x008a4c58
  484c28:	008a4be0 	.word	0x008a4be0
  484c2c:	008b457c 	.word	0x008b457c
  484c30:	008a4c14 	.word	0x008a4c14
  484c34:	008a4bb0 	.word	0x008a4bb0
  484c38:	008b436c 	.word	0x008b436c
  484c3c:	008a4be4 	.word	0x008a4be4
  484c40:	008a4b88 	.word	0x008a4b88
  484c44:	008b441c 	.word	0x008b441c
  484c48:	008a4bbc 	.word	0x008a4bbc
  484c4c:	008a4b60 	.word	0x008a4b60
  484c50:	008b43f4 	.word	0x008b43f4
  484c54:	008a4b94 	.word	0x008a4b94
  484c58:	008a4b38 	.word	0x008a4b38
  484c5c:	008b43cc 	.word	0x008b43cc
  484c60:	008a4b6c 	.word	0x008a4b6c
  484c64:	008a4b10 	.word	0x008a4b10
  484c68:	008b43fc 	.word	0x008b43fc
  484c6c:	008a4b44 	.word	0x008a4b44
  484c70:	008a4ae8 	.word	0x008a4ae8
  484c74:	008b43d4 	.word	0x008b43d4
  484c78:	008a4b1c 	.word	0x008a4b1c
  484c7c:	00000000 	.word	0x00000000
  484c80:	e59d0098 	ldr	r0, [sp, #152]
  484c84:	e3500000 	cmp	r0, #0	; 0x0
  484c88:	e58d0048 	str	r0, [sp, #72]
  484c8c:	0a000002 	beq	484c9c <_ZN18BulletTraceManagerC1Ev+0x4a0>
  484c90:	e2800004 	add	r0, r0, #4	; 0x4
  484c94:	e3a01001 	mov	r1, #1	; 0x1
  484c98:	ebfc07e8 	bl	386c40 <__aeabi_uwrite8+0x610>
  484c9c:	e2874014 	add	r4, r7, #20	; 0x14
  484ca0:	e28d1048 	add	r1, sp, #72	; 0x48
  484ca4:	e1a00004 	mov	r0, r4
  484ca8:	e3a0e010 	mov	lr, #16	; 0x10
  484cac:	e3a08000 	mov	r8, #0	; 0x0
  484cb0:	e3a03003 	mov	r3, #3	; 0x3
  484cb4:	e1cde5b6 	strh	lr, [sp, #86]
  484cb8:	e1cd35b4 	strh	r3, [sp, #84]
  484cbc:	e3a03006 	mov	r3, #6	; 0x6
  484cc0:	e58d804c 	str	r8, [sp, #76]
  484cc4:	e58d3050 	str	r3, [sp, #80]
  484cc8:	ebfdbf12 	bl	3f4918 <_ZN5boost13intrusive_ptrIN6glitch5video7IBufferEEaSERKS4_>
  484ccc:	e59d304c 	ldr	r3, [sp, #76]
  484cd0:	e1a00007 	mov	r0, r7
  484cd4:	e1a01008 	mov	r1, r8
  484cd8:	e5843004 	str	r3, [r4, #4]
  484cdc:	e1dd35b0 	ldrh	r3, [sp, #80]
  484ce0:	e1c430ba 	strh	r3, [r4, #10]
  484ce4:	e1dde5b4 	ldrh	lr, [sp, #84]
  484ce8:	e1c4e0bc 	strh	lr, [r4, #12]
  484cec:	e1dd35b6 	ldrh	r3, [sp, #86]
  484cf0:	e1c430be 	strh	r3, [r4, #14]
  484cf4:	eb0aebf2 	bl	73fcc4 <_ZN6glitch5video14CVertexStreams25updateHomogeneityInternalEb>
  484cf8:	e59d0048 	ldr	r0, [sp, #72]
  484cfc:	e1500008 	cmp	r0, r8
  484d00:	0a000000 	beq	484d08 <_ZN18BulletTraceManagerC1Ev+0x50c>
  484d04:	ebfc1234 	bl	3895dc <_ZN6glitch21intrusive_ptr_releaseEPKNS_17IReferenceCountedE>
  484d08:	e59572f0 	ldr	r7, [r5, #752]
  484d0c:	e3570000 	cmp	r7, #0	; 0x0
  484d10:	0a000143 	beq	485224 <_ZN18BulletTraceManagerC1Ev+0xa28>
  484d14:	e59d0098 	ldr	r0, [sp, #152]
  484d18:	e3500000 	cmp	r0, #0	; 0x0
  484d1c:	e58d0038 	str	r0, [sp, #56]
  484d20:	0a000002 	beq	484d30 <_ZN18BulletTraceManagerC1Ev+0x534>
  484d24:	e2800004 	add	r0, r0, #4	; 0x4
  484d28:	e3a01001 	mov	r1, #1	; 0x1
  484d2c:	ebfc07c3 	bl	386c40 <__aeabi_uwrite8+0x610>
  484d30:	e2874024 	add	r4, r7, #36	; 0x24
  484d34:	e28d1038 	add	r1, sp, #56	; 0x38
  484d38:	e1a00004 	mov	r0, r4
  484d3c:	e3a0e004 	mov	lr, #4	; 0x4
  484d40:	e3a03010 	mov	r3, #16	; 0x10
  484d44:	e1cde4b4 	strh	lr, [sp, #68]
  484d48:	e1cd34b6 	strh	r3, [sp, #70]
  484d4c:	e3a0300c 	mov	r3, #12	; 0xc
  484d50:	e58d303c 	str	r3, [sp, #60]
  484d54:	e3a03001 	mov	r3, #1	; 0x1
  484d58:	e58d3040 	str	r3, [sp, #64]
  484d5c:	ebfdbeed 	bl	3f4918 <_ZN5boost13intrusive_ptrIN6glitch5video7IBufferEEaSERKS4_>
  484d60:	e59d303c 	ldr	r3, [sp, #60]
  484d64:	e1a00007 	mov	r0, r7
  484d68:	e3a01000 	mov	r1, #0	; 0x0
  484d6c:	e5843004 	str	r3, [r4, #4]
  484d70:	e1dde4b0 	ldrh	lr, [sp, #64]
  484d74:	e1c4e0ba 	strh	lr, [r4, #10]
  484d78:	e1dd34b4 	ldrh	r3, [sp, #68]
  484d7c:	e1c430bc 	strh	r3, [r4, #12]
  484d80:	e1dde4b6 	ldrh	lr, [sp, #70]
  484d84:	e1c4e0be 	strh	lr, [r4, #14]
  484d88:	eb0aebcd 	bl	73fcc4 <_ZN6glitch5video14CVertexStreams25updateHomogeneityInternalEb>
  484d8c:	e59d0038 	ldr	r0, [sp, #56]
  484d90:	e3500000 	cmp	r0, #0	; 0x0
  484d94:	0a000000 	beq	484d9c <_ZN18BulletTraceManagerC1Ev+0x5a0>
  484d98:	ebfc120f 	bl	3895dc <_ZN6glitch21intrusive_ptr_releaseEPKNS_17IReferenceCountedE>
  484d9c:	e59532f0 	ldr	r3, [r5, #752]
  484da0:	e3530000 	cmp	r3, #0	; 0x0
  484da4:	0a000128 	beq	48524c <_ZN18BulletTraceManagerC1Ev+0xa50>
  484da8:	e51f11b8 	ldr	r1, [pc, #-440]	; 484bf8 <_ZN18BulletTraceManagerC1Ev+0x3fc>
  484dac:	e3a02018 	mov	r2, #24	; 0x18
  484db0:	e3a00d06 	mov	r0, #384	; 0x180
  484db4:	e5832008 	str	r2, [r3, #8]
  484db8:	e08f1001 	add	r1, pc, r1
  484dbc:	e3a0203e 	mov	r2, #62	; 0x3e
  484dc0:	e3a03002 	mov	r3, #2	; 0x2
  484dc4:	ebfc1d38 	bl	38c2ac <_Z11CustomAllocjPKcii>
  484dc8:	e59dc098 	ldr	ip, [sp, #152]
  484dcc:	e35c0000 	cmp	ip, #0	; 0x0
  484dd0:	e1a04000 	mov	r4, r0
  484dd4:	0a000126 	beq	485274 <_ZN18BulletTraceManagerC1Ev+0xa78>
  484dd8:	e1a0000c 	mov	r0, ip
  484ddc:	e1a02004 	mov	r2, r4
  484de0:	e59cc000 	ldr	ip, [ip]
  484de4:	e3a03001 	mov	r3, #1	; 0x1
  484de8:	e3a01d06 	mov	r1, #384	; 0x180
  484dec:	e28d4080 	add	r4, sp, #128	; 0x80
  484df0:	e58d4020 	str	r4, [sp, #32]
  484df4:	e1a0e00f 	mov	lr, pc
  484df8:	e59cf00c 	ldr	pc, [ip, #12]
  484dfc:	e3a02004 	mov	r2, #4	; 0x4
  484e00:	e59d0020 	ldr	r0, [sp, #32]
  484e04:	e28d1098 	add	r1, sp, #152	; 0x98
  484e08:	ebff3eb3 	bl	4548dc <_ZN6glitch5video15SMapBufferWriteC1ERKN5boost13intrusive_ptrINS0_7IBufferEEENS0_19E_BUFFER_MAP_ACCESSE>
  484e0c:	e3050556 	movw	r0, #21846	; 0x5556
  484e10:	e59d2084 	ldr	r2, [sp, #132]
  484e14:	e3450555 	movt	r0, #21845	; 0x5555
  484e18:	e51fe224 	ldr	lr, [pc, #-548]	; 484bfc <_ZN18BulletTraceManagerC1Ev+0x400>
  484e1c:	e3a03000 	mov	r3, #0	; 0x0
  484e20:	e51fc228 	ldr	ip, [pc, #-552]	; 484c00 <_ZN18BulletTraceManagerC1Ev+0x404>
  484e24:	ed5f7a6c 	flds	s15, [pc, #-432]
  484e28:	e0c14390 	smull	r4, r1, r0, r3
  484e2c:	edc27a00 	fsts	s15, [r2]
  484e30:	edc27a01 	fsts	s15, [r2, #4]
  484e34:	edc27a02 	fsts	s15, [r2, #8]
  484e38:	e0411fc3 	sub	r1, r1, r3, asr #31
  484e3c:	e0811081 	add	r1, r1, r1, lsl #1
  484e40:	e0611003 	rsb	r1, r1, r3
  484e44:	e2833001 	add	r3, r3, #1	; 0x1
  484e48:	e3510002 	cmp	r1, #2	; 0x2
  484e4c:	1796100c 	ldrne	r1, [r6, ip]
  484e50:	0796100e 	ldreq	r1, [r6, lr]
  484e54:	e3530018 	cmp	r3, #24	; 0x18
  484e58:	e5911000 	ldr	r1, [r1]
  484e5c:	e582100c 	str	r1, [r2, #12]
  484e60:	e2822010 	add	r2, r2, #16	; 0x10
  484e64:	1affffef 	bne	484e28 <_ZN18BulletTraceManagerC1Ev+0x62c>
  484e68:	e51f326c 	ldr	r3, [pc, #-620]	; 484c04 <_ZN18BulletTraceManagerC1Ev+0x408>
  484e6c:	e1a04005 	mov	r4, r5
  484e70:	e51fe270 	ldr	lr, [pc, #-624]	; 484c08 <_ZN18BulletTraceManagerC1Ev+0x40c>
  484e74:	e3a07000 	mov	r7, #0	; 0x0
  484e78:	e08f3003 	add	r3, pc, r3
  484e7c:	e58d3024 	str	r3, [sp, #36]
  484e80:	e51f327c 	ldr	r3, [pc, #-636]	; 484c0c <_ZN18BulletTraceManagerC1Ev+0x410>
  484e84:	e51f827c 	ldr	r8, [pc, #-636]	; 484c10 <_ZN18BulletTraceManagerC1Ev+0x414>
  484e88:	e08f3003 	add	r3, pc, r3
  484e8c:	e58d3028 	str	r3, [sp, #40]
  484e90:	e51f3284 	ldr	r3, [pc, #-644]	; 484c14 <_ZN18BulletTraceManagerC1Ev+0x418>
  484e94:	e58de010 	str	lr, [sp, #16]
  484e98:	e28de094 	add	lr, sp, #148	; 0x94
  484e9c:	e08f3003 	add	r3, pc, r3
  484ea0:	e58d302c 	str	r3, [sp, #44]
  484ea4:	e51f3294 	ldr	r3, [pc, #-660]	; 484c18 <_ZN18BulletTraceManagerC1Ev+0x41c>
  484ea8:	e58de01c 	str	lr, [sp, #28]
  484eac:	e28de090 	add	lr, sp, #144	; 0x90
  484eb0:	e08f3003 	add	r3, pc, r3
  484eb4:	e58d3030 	str	r3, [sp, #48]
  484eb8:	e51f32a4 	ldr	r3, [pc, #-676]	; 484c1c <_ZN18BulletTraceManagerC1Ev+0x420>
  484ebc:	e58de018 	str	lr, [sp, #24]
  484ec0:	e58d3014 	str	r3, [sp, #20]
  484ec4:	e51f32ac 	ldr	r3, [pc, #-684]	; 484c20 <_ZN18BulletTraceManagerC1Ev+0x424>
  484ec8:	e58d3034 	str	r3, [sp, #52]
  484ecc:	e59d001c 	ldr	r0, [sp, #28]
  484ed0:	e08f1008 	add	r1, pc, r8
  484ed4:	e3a02001 	mov	r2, #1	; 0x1
  484ed8:	e3a03000 	mov	r3, #0	; 0x0
  484edc:	ebfc30a7 	bl	391180 <_Z14ConstructScenePKcbPN6glitch7collada15CColladaFactoryE>
  484ee0:	e59d9094 	ldr	r9, [sp, #148]
  484ee4:	e3590000 	cmp	r9, #0	; 0x0
  484ee8:	0a000005 	beq	484f04 <_ZN18BulletTraceManagerC1Ev+0x708>
  484eec:	e5993000 	ldr	r3, [r9]
  484ef0:	e3a01001 	mov	r1, #1	; 0x1
  484ef4:	e513000c 	ldr	r0, [r3, #-12]
  484ef8:	e2800004 	add	r0, r0, #4	; 0x4
  484efc:	e0890000 	add	r0, r9, r0
  484f00:	ebfc074e 	bl	386c40 <__aeabi_uwrite8+0x610>
  484f04:	e594a2f8 	ldr	sl, [r4, #760]
  484f08:	e58492f8 	str	r9, [r4, #760]
  484f0c:	e35a0000 	cmp	sl, #0	; 0x0
  484f10:	0a00000f 	beq	484f54 <_ZN18BulletTraceManagerC1Ev+0x758>
  484f14:	e59a3000 	ldr	r3, [sl]
  484f18:	e3a01001 	mov	r1, #1	; 0x1
  484f1c:	e513b00c 	ldr	fp, [r3, #-12]
  484f20:	e08a900b 	add	r9, sl, fp
  484f24:	e2890004 	add	r0, r9, #4	; 0x4
  484f28:	ebfc0752 	bl	386c78 <__aeabi_uwrite8+0x648>
  484f2c:	e3500000 	cmp	r0, #0	; 0x0
  484f30:	1a000007 	bne	484f54 <_ZN18BulletTraceManagerC1Ev+0x758>
  484f34:	e1a00009 	mov	r0, r9
  484f38:	e79a300b 	ldr	r3, [sl, fp]
  484f3c:	e1a0e00f 	mov	lr, pc
  484f40:	e593f008 	ldr	pc, [r3, #8]
  484f44:	e79a300b 	ldr	r3, [sl, fp]
  484f48:	e1a00009 	mov	r0, r9
  484f4c:	e1a0e00f 	mov	lr, pc
  484f50:	e593f004 	ldr	pc, [r3, #4]
  484f54:	e59da094 	ldr	sl, [sp, #148]
  484f58:	e35a0000 	cmp	sl, #0	; 0x0
  484f5c:	0a00000f 	beq	484fa0 <_ZN18BulletTraceManagerC1Ev+0x7a4>
  484f60:	e59a3000 	ldr	r3, [sl]
  484f64:	e3a01001 	mov	r1, #1	; 0x1
  484f68:	e513b00c 	ldr	fp, [r3, #-12]
  484f6c:	e08a900b 	add	r9, sl, fp
  484f70:	e2890004 	add	r0, r9, #4	; 0x4
  484f74:	ebfc073f 	bl	386c78 <__aeabi_uwrite8+0x648>
  484f78:	e3500000 	cmp	r0, #0	; 0x0
  484f7c:	1a000007 	bne	484fa0 <_ZN18BulletTraceManagerC1Ev+0x7a4>
  484f80:	e1a00009 	mov	r0, r9
  484f84:	e79a300b 	ldr	r3, [sl, fp]
  484f88:	e1a0e00f 	mov	lr, pc
  484f8c:	e593f008 	ldr	pc, [r3, #8]
  484f90:	e79a300b 	ldr	r3, [sl, fp]
  484f94:	e1a00009 	mov	r0, r9
  484f98:	e1a0e00f 	mov	lr, pc
  484f9c:	e593f004 	ldr	pc, [r3, #4]
  484fa0:	e59432f8 	ldr	r3, [r4, #760]
  484fa4:	e3530000 	cmp	r3, #0	; 0x0
  484fa8:	0a000076 	beq	485188 <_ZN18BulletTraceManagerC1Ev+0x98c>
  484fac:	e1a00003 	mov	r0, r3
  484fb0:	e3a01000 	mov	r1, #0	; 0x0
  484fb4:	e5933000 	ldr	r3, [r3]
  484fb8:	e1a0e00f 	mov	lr, pc
  484fbc:	e593f054 	ldr	pc, [r3, #84]
  484fc0:	e59d3010 	ldr	r3, [sp, #16]
  484fc4:	e59d0018 	ldr	r0, [sp, #24]
  484fc8:	e3a02001 	mov	r2, #1	; 0x1
  484fcc:	e08f1003 	add	r1, pc, r3
  484fd0:	e3a03000 	mov	r3, #0	; 0x0
  484fd4:	ebfc3069 	bl	391180 <_Z14ConstructScenePKcbPN6glitch7collada15CColladaFactoryE>
  484fd8:	e59d9090 	ldr	r9, [sp, #144]
  484fdc:	e3590000 	cmp	r9, #0	; 0x0
  484fe0:	0a000005 	beq	484ffc <_ZN18BulletTraceManagerC1Ev+0x800>
  484fe4:	e5993000 	ldr	r3, [r9]
  484fe8:	e3a01001 	mov	r1, #1	; 0x1
  484fec:	e513000c 	ldr	r0, [r3, #-12]
  484ff0:	e2800004 	add	r0, r0, #4	; 0x4
  484ff4:	e0890000 	add	r0, r9, r0
  484ff8:	ebfc0710 	bl	386c40 <__aeabi_uwrite8+0x610>
  484ffc:	e594a2fc 	ldr	sl, [r4, #764]
  485000:	e58492fc 	str	r9, [r4, #764]
  485004:	e35a0000 	cmp	sl, #0	; 0x0
  485008:	0a00000f 	beq	48504c <_ZN18BulletTraceManagerC1Ev+0x850>
  48500c:	e59a3000 	ldr	r3, [sl]
  485010:	e3a01001 	mov	r1, #1	; 0x1
  485014:	e513b00c 	ldr	fp, [r3, #-12]
  485018:	e08a900b 	add	r9, sl, fp
  48501c:	e2890004 	add	r0, r9, #4	; 0x4
  485020:	ebfc0714 	bl	386c78 <__aeabi_uwrite8+0x648>
  485024:	e3500000 	cmp	r0, #0	; 0x0
  485028:	1a000007 	bne	48504c <_ZN18BulletTraceManagerC1Ev+0x850>
  48502c:	e1a00009 	mov	r0, r9
  485030:	e79a300b 	ldr	r3, [sl, fp]
  485034:	e1a0e00f 	mov	lr, pc
  485038:	e593f008 	ldr	pc, [r3, #8]
  48503c:	e79a300b 	ldr	r3, [sl, fp]
  485040:	e1a00009 	mov	r0, r9
  485044:	e1a0e00f 	mov	lr, pc
  485048:	e593f004 	ldr	pc, [r3, #4]
  48504c:	e59da090 	ldr	sl, [sp, #144]
  485050:	e35a0000 	cmp	sl, #0	; 0x0
  485054:	0a00000f 	beq	485098 <_ZN18BulletTraceManagerC1Ev+0x89c>
  485058:	e59a3000 	ldr	r3, [sl]
  48505c:	e3a01001 	mov	r1, #1	; 0x1
  485060:	e513b00c 	ldr	fp, [r3, #-12]
  485064:	e08a900b 	add	r9, sl, fp
  485068:	e2890004 	add	r0, r9, #4	; 0x4
  48506c:	ebfc0701 	bl	386c78 <__aeabi_uwrite8+0x648>
  485070:	e3500000 	cmp	r0, #0	; 0x0
  485074:	1a000007 	bne	485098 <_ZN18BulletTraceManagerC1Ev+0x89c>
  485078:	e1a00009 	mov	r0, r9
  48507c:	e79a300b 	ldr	r3, [sl, fp]
  485080:	e1a0e00f 	mov	lr, pc
  485084:	e593f008 	ldr	pc, [r3, #8]
  485088:	e79a300b 	ldr	r3, [sl, fp]
  48508c:	e1a00009 	mov	r0, r9
  485090:	e1a0e00f 	mov	lr, pc
  485094:	e593f004 	ldr	pc, [r3, #4]
  485098:	e59432fc 	ldr	r3, [r4, #764]
  48509c:	e3530000 	cmp	r3, #0	; 0x0
  4850a0:	0a00002f 	beq	485164 <_ZN18BulletTraceManagerC1Ev+0x968>
  4850a4:	e1a00003 	mov	r0, r3
  4850a8:	e3a01000 	mov	r1, #0	; 0x0
  4850ac:	e5933000 	ldr	r3, [r3]
  4850b0:	e287a05f 	add	sl, r7, #95	; 0x5f
  4850b4:	e1a0e00f 	mov	lr, pc
  4850b8:	e593f054 	ldr	pc, [r3, #84]
  4850bc:	e59d3014 	ldr	r3, [sp, #20]
  4850c0:	e085a18a 	add	sl, r5, sl, lsl #3
  4850c4:	e2877001 	add	r7, r7, #1	; 0x1
  4850c8:	e2844008 	add	r4, r4, #8	; 0x8
  4850cc:	e7969003 	ldr	r9, [r6, r3]
  4850d0:	e1a00009 	mov	r0, r9
  4850d4:	ebfda447 	bl	3ee1f8 <_ZN5World13GetObjectRootEv>
  4850d8:	e1a0100a 	mov	r1, sl
  4850dc:	e5903000 	ldr	r3, [r0]
  4850e0:	e1a0e00f 	mov	lr, pc
  4850e4:	e593f070 	ldr	pc, [r3, #112]
  4850e8:	e1a00009 	mov	r0, r9
  4850ec:	ebfda441 	bl	3ee1f8 <_ZN5World13GetObjectRootEv>
  4850f0:	e28a1004 	add	r1, sl, #4	; 0x4
  4850f4:	e5903000 	ldr	r3, [r0]
  4850f8:	e1a0e00f 	mov	lr, pc
  4850fc:	e593f070 	ldr	pc, [r3, #112]
  485100:	e3570008 	cmp	r7, #8	; 0x8
  485104:	1affff70 	bne	484ecc <_ZN18BulletTraceManagerC1Ev+0x6d0>
  485108:	e28d10a8 	add	r1, sp, #168	; 0xa8
  48510c:	e59d0020 	ldr	r0, [sp, #32]
  485110:	e3a03000 	mov	r3, #0	; 0x0
  485114:	e521301c 	str	r3, [r1, #-28]!
  485118:	eb006afb 	bl	49fd0c <_ZN6glitch5scene10CBatchMeshI14SSegmentExtPtr23ExtraDataHandlingPolicyE6SBatchaSERKS5_+0x226c>
  48511c:	e59d008c 	ldr	r0, [sp, #140]
  485120:	e3500000 	cmp	r0, #0	; 0x0
  485124:	0a000000 	beq	48512c <_ZN18BulletTraceManagerC1Ev+0x930>
  485128:	ebfc112b 	bl	3895dc <_ZN6glitch21intrusive_ptr_releaseEPKNS_17IReferenceCountedE>
  48512c:	e59d0098 	ldr	r0, [sp, #152]
  485130:	e3500000 	cmp	r0, #0	; 0x0
  485134:	0a000058 	beq	48529c <_ZN18BulletTraceManagerC1Ev+0xaa0>
  485138:	eb006618 	bl	49e9a0 <_ZN6glitch5scene10CBatchMeshI14SSegmentExtPtr23ExtraDataHandlingPolicyE6SBatchaSERKS5_+0xf00>
  48513c:	e59d0020 	ldr	r0, [sp, #32]
  485140:	ebff3f17 	bl	454da4 <_ZN6glitch5video15SMapBufferWriteD1Ev>
  485144:	e59d0098 	ldr	r0, [sp, #152]
  485148:	e3500000 	cmp	r0, #0	; 0x0
  48514c:	0a000000 	beq	485154 <_ZN18BulletTraceManagerC1Ev+0x958>
  485150:	ebfc1121 	bl	3895dc <_ZN6glitch21intrusive_ptr_releaseEPKNS_17IReferenceCountedE>
  485154:	e1a00005 	mov	r0, r5
  485158:	e28dd0ac 	add	sp, sp, #172	; 0xac
  48515c:	ecbd8b02 	vldmia	sp!, {d8}
  485160:	e8bd8ff0 	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
  485164:	e59de034 	ldr	lr, [sp, #52]
  485168:	e3a010a6 	mov	r1, #166	; 0xa6
  48516c:	e51f3550 	ldr	r3, [pc, #-1360]	; 484c24 <_ZN18BulletTraceManagerC1Ev+0x428>
  485170:	e59d0030 	ldr	r0, [sp, #48]
  485174:	e08f200e 	add	r2, pc, lr
  485178:	e08f3003 	add	r3, pc, r3
  48517c:	ebfbb07f 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  485180:	e59432fc 	ldr	r3, [r4, #764]
  485184:	eaffffc6 	b	4850a4 <_ZN18BulletTraceManagerC1Ev+0x8a8>
  485188:	e59d302c 	ldr	r3, [sp, #44]
  48518c:	e3a010a6 	mov	r1, #166	; 0xa6
  485190:	e59d0024 	ldr	r0, [sp, #36]
  485194:	e59d2028 	ldr	r2, [sp, #40]
  485198:	ebfbb078 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  48519c:	e59432f8 	ldr	r3, [r4, #760]
  4851a0:	eaffff81 	b	484fac <_ZN18BulletTraceManagerC1Ev+0x7b0>
  4851a4:	e51f0584 	ldr	r0, [pc, #-1412]	; 484c28 <_ZN18BulletTraceManagerC1Ev+0x42c>
  4851a8:	e3a010a6 	mov	r1, #166	; 0xa6
  4851ac:	e51f2588 	ldr	r2, [pc, #-1416]	; 484c2c <_ZN18BulletTraceManagerC1Ev+0x430>
  4851b0:	e51f3588 	ldr	r3, [pc, #-1416]	; 484c30 <_ZN18BulletTraceManagerC1Ev+0x434>
  4851b4:	e08f0000 	add	r0, pc, r0
  4851b8:	e08f2002 	add	r2, pc, r2
  4851bc:	e08f3003 	add	r3, pc, r3
  4851c0:	ebfbb06e 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  4851c4:	e59542ec 	ldr	r4, [r5, #748]
  4851c8:	e5943004 	ldr	r3, [r4, #4]
  4851cc:	e3530000 	cmp	r3, #0	; 0x0
  4851d0:	1afffe44 	bne	484ae8 <_ZN18BulletTraceManagerC1Ev+0x2ec>
  4851d4:	e51f05a8 	ldr	r0, [pc, #-1448]	; 484c34 <_ZN18BulletTraceManagerC1Ev+0x438>
  4851d8:	e3a010a6 	mov	r1, #166	; 0xa6
  4851dc:	e51f25ac 	ldr	r2, [pc, #-1452]	; 484c38 <_ZN18BulletTraceManagerC1Ev+0x43c>
  4851e0:	e51f35ac 	ldr	r3, [pc, #-1452]	; 484c3c <_ZN18BulletTraceManagerC1Ev+0x440>
  4851e4:	e08f0000 	add	r0, pc, r0
  4851e8:	e08f2002 	add	r2, pc, r2
  4851ec:	e08f3003 	add	r3, pc, r3
  4851f0:	ebfbb062 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  4851f4:	e5943004 	ldr	r3, [r4, #4]
  4851f8:	eafffe3a 	b	484ae8 <_ZN18BulletTraceManagerC1Ev+0x2ec>
  4851fc:	e51f05c4 	ldr	r0, [pc, #-1476]	; 484c40 <_ZN18BulletTraceManagerC1Ev+0x444>
  485200:	e3a010a6 	mov	r1, #166	; 0xa6
  485204:	e51f25c8 	ldr	r2, [pc, #-1480]	; 484c44 <_ZN18BulletTraceManagerC1Ev+0x448>
  485208:	e51f35c8 	ldr	r3, [pc, #-1480]	; 484c48 <_ZN18BulletTraceManagerC1Ev+0x44c>
  48520c:	e08f0000 	add	r0, pc, r0
  485210:	e08f2002 	add	r2, pc, r2
  485214:	e08f3003 	add	r3, pc, r3
  485218:	ebfbb058 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  48521c:	e59572f0 	ldr	r7, [r5, #752]
  485220:	eafffe96 	b	484c80 <_ZN18BulletTraceManagerC1Ev+0x484>
  485224:	e51f05e0 	ldr	r0, [pc, #-1504]	; 484c4c <_ZN18BulletTraceManagerC1Ev+0x450>
  485228:	e3a010a6 	mov	r1, #166	; 0xa6
  48522c:	e51f25e4 	ldr	r2, [pc, #-1508]	; 484c50 <_ZN18BulletTraceManagerC1Ev+0x454>
  485230:	e51f35e4 	ldr	r3, [pc, #-1508]	; 484c54 <_ZN18BulletTraceManagerC1Ev+0x458>
  485234:	e08f0000 	add	r0, pc, r0
  485238:	e08f2002 	add	r2, pc, r2
  48523c:	e08f3003 	add	r3, pc, r3
  485240:	ebfbb04e 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  485244:	e59572f0 	ldr	r7, [r5, #752]
  485248:	eafffeb1 	b	484d14 <_ZN18BulletTraceManagerC1Ev+0x518>
  48524c:	e51f05fc 	ldr	r0, [pc, #-1532]	; 484c58 <_ZN18BulletTraceManagerC1Ev+0x45c>
  485250:	e3a010a6 	mov	r1, #166	; 0xa6
  485254:	e51f2600 	ldr	r2, [pc, #-1536]	; 484c5c <_ZN18BulletTraceManagerC1Ev+0x460>
  485258:	e51f3600 	ldr	r3, [pc, #-1536]	; 484c60 <_ZN18BulletTraceManagerC1Ev+0x464>
  48525c:	e08f0000 	add	r0, pc, r0
  485260:	e08f2002 	add	r2, pc, r2
  485264:	e08f3003 	add	r3, pc, r3
  485268:	ebfbb044 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  48526c:	e59532f0 	ldr	r3, [r5, #752]
  485270:	eafffecc 	b	484da8 <_ZN18BulletTraceManagerC1Ev+0x5ac>
  485274:	e51f0618 	ldr	r0, [pc, #-1560]	; 484c64 <_ZN18BulletTraceManagerC1Ev+0x468>
  485278:	e3a010a6 	mov	r1, #166	; 0xa6
  48527c:	e51f261c 	ldr	r2, [pc, #-1564]	; 484c68 <_ZN18BulletTraceManagerC1Ev+0x46c>
  485280:	e51f361c 	ldr	r3, [pc, #-1564]	; 484c6c <_ZN18BulletTraceManagerC1Ev+0x470>
  485284:	e08f0000 	add	r0, pc, r0
  485288:	e08f2002 	add	r2, pc, r2
  48528c:	e08f3003 	add	r3, pc, r3
  485290:	ebfbb03a 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  485294:	e59dc098 	ldr	ip, [sp, #152]
  485298:	eafffece 	b	484dd8 <_ZN18BulletTraceManagerC1Ev+0x5dc>
  48529c:	e51f0634 	ldr	r0, [pc, #-1588]	; 484c70 <_ZN18BulletTraceManagerC1Ev+0x474>
  4852a0:	e3a010a6 	mov	r1, #166	; 0xa6
  4852a4:	e51f2638 	ldr	r2, [pc, #-1592]	; 484c74 <_ZN18BulletTraceManagerC1Ev+0x478>
  4852a8:	e51f3638 	ldr	r3, [pc, #-1592]	; 484c78 <_ZN18BulletTraceManagerC1Ev+0x47c>
  4852ac:	e08f0000 	add	r0, pc, r0
  4852b0:	e08f2002 	add	r2, pc, r2
  4852b4:	e08f3003 	add	r3, pc, r3
  4852b8:	ebfbb030 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  4852bc:	e59d0098 	ldr	r0, [sp, #152]
  4852c0:	eaffff9c 	b	485138 <_ZN18BulletTraceManagerC1Ev+0x93c>
