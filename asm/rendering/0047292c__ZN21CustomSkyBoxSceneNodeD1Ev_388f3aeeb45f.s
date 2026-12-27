/* _ZN21CustomSkyBoxSceneNodeD1Ev
 * CustomSkyBoxSceneNode::~CustomSkyBoxSceneNode()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 22787
 * Address: 0x0047292c  Size: 0x2c8
 * Instruction mode: ARM
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:CustomSkyBoxSceneNode; source candidate from embedded path
 * Source file candidate: CustomSkyBoxSceneNode.cpp
 * Section: .text
 * Alias symbol indices: 22787
 * Status: analysis listing
 */

0047292c <_ZN21CustomSkyBoxSceneNodeD1Ev>:
  47292c:	e92d4070 	push	{r4, r5, r6, lr}
  472930:	e59f52b0 	ldr	r5, [pc, #688]	; 472be8 <_ZN21CustomSkyBoxSceneNodeD1Ev+0x2bc>
  472934:	e59f32b0 	ldr	r3, [pc, #688]	; 472bec <_ZN21CustomSkyBoxSceneNodeD1Ev+0x2c0>
  472938:	e24dd008 	sub	sp, sp, #8	; 0x8
  47293c:	e08f5005 	add	r5, pc, r5
  472940:	e5906110 	ldr	r6, [r0, #272]
  472944:	e1a04000 	mov	r4, r0
  472948:	e7953003 	ldr	r3, [r5, r3]
  47294c:	e3560000 	cmp	r6, #0	; 0x0
  472950:	e2832f49 	add	r2, r3, #292	; 0x124
  472954:	e283301c 	add	r3, r3, #28	; 0x1c
  472958:	e580219c 	str	r2, [r0, #412]
  47295c:	e5803000 	str	r3, [r0]
  472960:	0a000006 	beq	472980 <_ZN21CustomSkyBoxSceneNodeD1Ev+0x54>
  472964:	e5960000 	ldr	r0, [r6]
  472968:	e3500000 	cmp	r0, #0	; 0x0
  47296c:	0a000001 	beq	472978 <_ZN21CustomSkyBoxSceneNodeD1Ev+0x4c>
  472970:	e3a01000 	mov	r1, #0	; 0x0
  472974:	ebfc6681 	bl	38c380 <_Z10CustomFreePvi>
  472978:	e1a00006 	mov	r0, r6
  47297c:	ebfc6738 	bl	38c664 <_ZdlPv>
  472980:	e5946114 	ldr	r6, [r4, #276]
  472984:	e3a01000 	mov	r1, #0	; 0x0
  472988:	e5841110 	str	r1, [r4, #272]
  47298c:	e1560001 	cmp	r6, r1
  472990:	0a000005 	beq	4729ac <_ZN21CustomSkyBoxSceneNodeD1Ev+0x80>
  472994:	e5960000 	ldr	r0, [r6]
  472998:	e1500001 	cmp	r0, r1
  47299c:	0a000000 	beq	4729a4 <_ZN21CustomSkyBoxSceneNodeD1Ev+0x78>
  4729a0:	ebfc6676 	bl	38c380 <_Z10CustomFreePvi>
  4729a4:	e1a00006 	mov	r0, r6
  4729a8:	ebfc672d 	bl	38c664 <_ZdlPv>
  4729ac:	e5946118 	ldr	r6, [r4, #280]
  4729b0:	e3a01000 	mov	r1, #0	; 0x0
  4729b4:	e5841114 	str	r1, [r4, #276]
  4729b8:	e1560001 	cmp	r6, r1
  4729bc:	0a000005 	beq	4729d8 <_ZN21CustomSkyBoxSceneNodeD1Ev+0xac>
  4729c0:	e5960000 	ldr	r0, [r6]
  4729c4:	e1500001 	cmp	r0, r1
  4729c8:	0a000000 	beq	4729d0 <_ZN21CustomSkyBoxSceneNodeD1Ev+0xa4>
  4729cc:	ebfc666b 	bl	38c380 <_Z10CustomFreePvi>
  4729d0:	e1a00006 	mov	r0, r6
  4729d4:	ebfc6722 	bl	38c664 <_ZdlPv>
  4729d8:	e594611c 	ldr	r6, [r4, #284]
  4729dc:	e3a01000 	mov	r1, #0	; 0x0
  4729e0:	e5841118 	str	r1, [r4, #280]
  4729e4:	e1560001 	cmp	r6, r1
  4729e8:	0a000005 	beq	472a04 <_ZN21CustomSkyBoxSceneNodeD1Ev+0xd8>
  4729ec:	e5960000 	ldr	r0, [r6]
  4729f0:	e1500001 	cmp	r0, r1
  4729f4:	0a000000 	beq	4729fc <_ZN21CustomSkyBoxSceneNodeD1Ev+0xd0>
  4729f8:	ebfc6660 	bl	38c380 <_Z10CustomFreePvi>
  4729fc:	e1a00006 	mov	r0, r6
  472a00:	ebfc6717 	bl	38c664 <_ZdlPv>
  472a04:	e5946120 	ldr	r6, [r4, #288]
  472a08:	e3a01000 	mov	r1, #0	; 0x0
  472a0c:	e584111c 	str	r1, [r4, #284]
  472a10:	e1560001 	cmp	r6, r1
  472a14:	0a000005 	beq	472a30 <_ZN21CustomSkyBoxSceneNodeD1Ev+0x104>
  472a18:	e5960000 	ldr	r0, [r6]
  472a1c:	e1500001 	cmp	r0, r1
  472a20:	0a000000 	beq	472a28 <_ZN21CustomSkyBoxSceneNodeD1Ev+0xfc>
  472a24:	ebfc6655 	bl	38c380 <_Z10CustomFreePvi>
  472a28:	e1a00006 	mov	r0, r6
  472a2c:	ebfc670c 	bl	38c664 <_ZdlPv>
  472a30:	e5946124 	ldr	r6, [r4, #292]
  472a34:	e3a01000 	mov	r1, #0	; 0x0
  472a38:	e5841120 	str	r1, [r4, #288]
  472a3c:	e1560001 	cmp	r6, r1
  472a40:	0a000005 	beq	472a5c <_ZN21CustomSkyBoxSceneNodeD1Ev+0x130>
  472a44:	e5960000 	ldr	r0, [r6]
  472a48:	e1500001 	cmp	r0, r1
  472a4c:	0a000000 	beq	472a54 <_ZN21CustomSkyBoxSceneNodeD1Ev+0x128>
  472a50:	ebfc664a 	bl	38c380 <_Z10CustomFreePvi>
  472a54:	e1a00006 	mov	r0, r6
  472a58:	ebfc6701 	bl	38c664 <_ZdlPv>
  472a5c:	e5946128 	ldr	r6, [r4, #296]
  472a60:	e3a01000 	mov	r1, #0	; 0x0
  472a64:	e5841124 	str	r1, [r4, #292]
  472a68:	e1560001 	cmp	r6, r1
  472a6c:	0a000005 	beq	472a88 <_ZN21CustomSkyBoxSceneNodeD1Ev+0x15c>
  472a70:	e5960000 	ldr	r0, [r6]
  472a74:	e1500001 	cmp	r0, r1
  472a78:	0a000000 	beq	472a80 <_ZN21CustomSkyBoxSceneNodeD1Ev+0x154>
  472a7c:	ebfc663f 	bl	38c380 <_Z10CustomFreePvi>
  472a80:	e1a00006 	mov	r0, r6
  472a84:	ebfc66f6 	bl	38c664 <_ZdlPv>
  472a88:	e594612c 	ldr	r6, [r4, #300]
  472a8c:	e3a01000 	mov	r1, #0	; 0x0
  472a90:	e5841128 	str	r1, [r4, #296]
  472a94:	e1560001 	cmp	r6, r1
  472a98:	0a000005 	beq	472ab4 <_ZN21CustomSkyBoxSceneNodeD1Ev+0x188>
  472a9c:	e5960000 	ldr	r0, [r6]
  472aa0:	e1500001 	cmp	r0, r1
  472aa4:	0a000000 	beq	472aac <_ZN21CustomSkyBoxSceneNodeD1Ev+0x180>
  472aa8:	ebfc6634 	bl	38c380 <_Z10CustomFreePvi>
  472aac:	e1a00006 	mov	r0, r6
  472ab0:	ebfc66eb 	bl	38c664 <_ZdlPv>
  472ab4:	e5943108 	ldr	r3, [r4, #264]
  472ab8:	e3a06000 	mov	r6, #0	; 0x0
  472abc:	e584612c 	str	r6, [r4, #300]
  472ac0:	e1530006 	cmp	r3, r6
  472ac4:	0a000006 	beq	472ae4 <_ZN21CustomSkyBoxSceneNodeD1Ev+0x1b8>
  472ac8:	e2830004 	add	r0, r3, #4	; 0x4
  472acc:	e5933004 	ldr	r3, [r3, #4]
  472ad0:	e1a0e00f 	mov	lr, pc
  472ad4:	e593f07c 	ldr	pc, [r3, #124]
  472ad8:	e1a01006 	mov	r1, r6
  472adc:	e2840f42 	add	r0, r4, #264	; 0x108
  472ae0:	eb007670 	bl	4904a8 <_ZN5boost13intrusive_ptrI11MyBillboardEaSEPS1_>
  472ae4:	e594310c 	ldr	r3, [r4, #268]
  472ae8:	e3530000 	cmp	r3, #0	; 0x0
  472aec:	0a000006 	beq	472b0c <_ZN21CustomSkyBoxSceneNodeD1Ev+0x1e0>
  472af0:	e2830004 	add	r0, r3, #4	; 0x4
  472af4:	e5933004 	ldr	r3, [r3, #4]
  472af8:	e1a0e00f 	mov	lr, pc
  472afc:	e593f07c 	ldr	pc, [r3, #124]
  472b00:	e2840f43 	add	r0, r4, #268	; 0x10c
  472b04:	e3a01000 	mov	r1, #0	; 0x0
  472b08:	eb007666 	bl	4904a8 <_ZN5boost13intrusive_ptrI11MyBillboardEaSEPS1_>
  472b0c:	e5940198 	ldr	r0, [r4, #408]
  472b10:	e28d1004 	add	r1, sp, #4	; 0x4
  472b14:	e240000c 	sub	r0, r0, #12	; 0xc
  472b18:	ebfe4950 	bl	405060 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE4_Rep10_M_disposeERKS2_>
  472b1c:	e5943184 	ldr	r3, [r4, #388]
  472b20:	e3530000 	cmp	r3, #0	; 0x0
  472b24:	0a000003 	beq	472b38 <_ZN21CustomSkyBoxSceneNodeD1Ev+0x20c>
  472b28:	e5932000 	ldr	r2, [r3]
  472b2c:	e512000c 	ldr	r0, [r2, #-12]
  472b30:	e0830000 	add	r0, r3, r0
  472b34:	ebfc5aa8 	bl	3895dc <_ZN6glitch21intrusive_ptr_releaseEPKNS_17IReferenceCountedE>
  472b38:	e5940174 	ldr	r0, [r4, #372]
  472b3c:	e3500000 	cmp	r0, #0	; 0x0
  472b40:	0a000000 	beq	472b48 <_ZN21CustomSkyBoxSceneNodeD1Ev+0x21c>
  472b44:	ebfc66c6 	bl	38c664 <_ZdlPv>
  472b48:	e5940164 	ldr	r0, [r4, #356]
  472b4c:	e3500000 	cmp	r0, #0	; 0x0
  472b50:	0a000000 	beq	472b58 <_ZN21CustomSkyBoxSceneNodeD1Ev+0x22c>
  472b54:	ebfeb072 	bl	41ed24 <_ZN6glitch5video21intrusive_ptr_releaseEPKNS0_9CMaterialE>
  472b58:	e5940160 	ldr	r0, [r4, #352]
  472b5c:	e3500000 	cmp	r0, #0	; 0x0
  472b60:	0a000000 	beq	472b68 <_ZN21CustomSkyBoxSceneNodeD1Ev+0x23c>
  472b64:	ebfeb06e 	bl	41ed24 <_ZN6glitch5video21intrusive_ptr_releaseEPKNS0_9CMaterialE>
  472b68:	e594013c 	ldr	r0, [r4, #316]
  472b6c:	e3500000 	cmp	r0, #0	; 0x0
  472b70:	0a000001 	beq	472b7c <_ZN21CustomSkyBoxSceneNodeD1Ev+0x250>
  472b74:	e3a01000 	mov	r1, #0	; 0x0
  472b78:	ebfc6600 	bl	38c380 <_Z10CustomFreePvi>
  472b7c:	e5940130 	ldr	r0, [r4, #304]
  472b80:	e3500000 	cmp	r0, #0	; 0x0
  472b84:	0a000001 	beq	472b90 <_ZN21CustomSkyBoxSceneNodeD1Ev+0x264>
  472b88:	e3a01000 	mov	r1, #0	; 0x0
  472b8c:	ebfc65fb 	bl	38c380 <_Z10CustomFreePvi>
  472b90:	e594310c 	ldr	r3, [r4, #268]
  472b94:	e3530000 	cmp	r3, #0	; 0x0
  472b98:	0a000003 	beq	472bac <_ZN21CustomSkyBoxSceneNodeD1Ev+0x280>
  472b9c:	e5932000 	ldr	r2, [r3]
  472ba0:	e5120010 	ldr	r0, [r2, #-16]
  472ba4:	e0830000 	add	r0, r3, r0
  472ba8:	ebfc5a8b 	bl	3895dc <_ZN6glitch21intrusive_ptr_releaseEPKNS_17IReferenceCountedE>
  472bac:	e5943108 	ldr	r3, [r4, #264]
  472bb0:	e3530000 	cmp	r3, #0	; 0x0
  472bb4:	0a000003 	beq	472bc8 <_ZN21CustomSkyBoxSceneNodeD1Ev+0x29c>
  472bb8:	e5932000 	ldr	r2, [r3]
  472bbc:	e5120010 	ldr	r0, [r2, #-16]
  472bc0:	e0830000 	add	r0, r3, r0
  472bc4:	ebfc5a84 	bl	3895dc <_ZN6glitch21intrusive_ptr_releaseEPKNS_17IReferenceCountedE>
  472bc8:	e59f1020 	ldr	r1, [pc, #32]	; 472bf0 <_ZN21CustomSkyBoxSceneNodeD1Ev+0x2c4>
  472bcc:	e1a00004 	mov	r0, r4
  472bd0:	e7951001 	ldr	r1, [r5, r1]
  472bd4:	e2811004 	add	r1, r1, #4	; 0x4
  472bd8:	eb08920b 	bl	69740c <_ZN6glitch5scene10ISceneNodeD2Ev>
  472bdc:	e1a00004 	mov	r0, r4
  472be0:	e28dd008 	add	sp, sp, #8	; 0x8
  472be4:	e8bd8070 	pop	{r4, r5, r6, pc}
  472be8:	00a12b68 	.word	0x00a12b68
  472bec:	000011dc 	.word	0x000011dc
  472bf0:	00001c58 	.word	0x00001c58
