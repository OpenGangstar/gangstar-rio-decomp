/* _Z11FindMarkersPN6glitch5scene10ISceneNodeES2_RSt6vectorI15CineMeshMapping13GameAllocatorIS4_EE
 * FindMarkers(glitch::scene::ISceneNode*, glitch::scene::ISceneNode*, std::vector<CineMeshMapping, GameAllocator<CineMeshMapping> >&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 33356
 * Address: 0x005597f8  Size: 0x4c0
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:FindMarkers
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 33356
 * Status: analysis listing
 */

005597f8 <_Z11FindMarkersPN6glitch5scene10ISceneNodeES2_RSt6vectorI15CineMeshMapping13GameAllocatorIS4_EE>:
  5597f8:	e92d4ff0 	push	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
  5597fc:	e59f648c 	ldr	r6, [pc, #1164]	; 559c90 <_Z11FindMarkersPN6glitch5scene10ISceneNodeES2_RSt6vectorI15CineMeshMapping13GameAllocatorIS4_EE+0x498>
  559800:	e59fb48c 	ldr	fp, [pc, #1164]	; 559c94 <_Z11FindMarkersPN6glitch5scene10ISceneNodeES2_RSt6vectorI15CineMeshMapping13GameAllocatorIS4_EE+0x49c>
  559804:	e1a0a001 	mov	sl, r1
  559808:	e08f6006 	add	r6, pc, r6
  55980c:	e24ddfd9 	sub	sp, sp, #868	; 0x364
  559810:	e5ba80dc 	ldr	r8, [sl, #220]!
  559814:	e1a04000 	mov	r4, r0
  559818:	e796300b 	ldr	r3, [r6, fp]
  55981c:	e1a05002 	mov	r5, r2
  559820:	e1a09001 	mov	r9, r1
  559824:	e1a07008 	mov	r7, r8
  559828:	e5933000 	ldr	r3, [r3]
  55982c:	e58d335c 	str	r3, [sp, #860]
  559830:	ea000004 	b	559848 <_Z11FindMarkersPN6glitch5scene10ISceneNodeES2_RSt6vectorI15CineMeshMapping13GameAllocatorIS4_EE+0x50>
  559834:	e1a01007 	mov	r1, r7
  559838:	e1a00004 	mov	r0, r4
  55983c:	e1a02005 	mov	r2, r5
  559840:	e4117004 	ldr	r7, [r1], #-4
  559844:	ebffffeb 	bl	5597f8 <_Z11FindMarkersPN6glitch5scene10ISceneNodeES2_RSt6vectorI15CineMeshMapping13GameAllocatorIS4_EE>
  559848:	e157000a 	cmp	r7, sl
  55984c:	1afffff8 	bne	559834 <_Z11FindMarkersPN6glitch5scene10ISceneNodeES2_RSt6vectorI15CineMeshMapping13GameAllocatorIS4_EE+0x3c>
  559850:	e5993000 	ldr	r3, [r9]
  559854:	e1a00009 	mov	r0, r9
  559858:	e1a0e00f 	mov	lr, pc
  55985c:	e593f038 	ldr	pc, [r3, #56]
  559860:	e59f1430 	ldr	r1, [pc, #1072]	; 559c98 <_Z11FindMarkersPN6glitch5scene10ISceneNodeES2_RSt6vectorI15CineMeshMapping13GameAllocatorIS4_EE+0x4a0>
  559864:	e28d3fd5 	add	r3, sp, #852	; 0x354
  559868:	e3062f67 	movw	r2, #28519	; 0x6f67
  55986c:	e08f1001 	add	r1, pc, r1
  559870:	e340205f 	movt	r2, #95	; 0x5f
  559874:	e1a07009 	mov	r7, r9
  559878:	e1a08000 	mov	r8, r0
  55987c:	e8910003 	ldm	r1, {r0, r1}
  559880:	e58d2040 	str	r2, [sp, #64]
  559884:	e8830003 	stm	r3, {r0, r1}
  559888:	e1a01003 	mov	r1, r3
  55988c:	e1a00008 	mov	r0, r8
  559890:	ebff3f52 	bl	5295e0 <_Z7stristrPKcS0_>
  559894:	e250a000 	subs	sl, r0, #0	; 0x0
  559898:	0a000083 	beq	559aac <_Z11FindMarkersPN6glitch5scene10ISceneNodeES2_RSt6vectorI15CineMeshMapping13GameAllocatorIS4_EE+0x2b4>
  55989c:	e28d2fd1 	add	r2, sp, #836	; 0x344
  5598a0:	e3a0105f 	mov	r1, #95	; 0x5f
  5598a4:	e2823004 	add	r3, r2, #4	; 0x4
  5598a8:	e58d200c 	str	r2, [sp, #12]
  5598ac:	e1a00008 	mov	r0, r8
  5598b0:	e3a02000 	mov	r2, #0	; 0x0
  5598b4:	e4832004 	str	r2, [r3], #4
  5598b8:	e28d9f91 	add	r9, sp, #580	; 0x244
  5598bc:	e4832004 	str	r2, [r3], #4
  5598c0:	e5832000 	str	r2, [r3]
  5598c4:	e58d2344 	str	r2, [sp, #836]
  5598c8:	ebf85ea3 	bl	37135c <strchr@plt>
  5598cc:	e250a000 	subs	sl, r0, #0	; 0x0
  5598d0:	128aa001 	addne	sl, sl, #1	; 0x1
  5598d4:	e1a0000a 	mov	r0, sl
  5598d8:	ebf85b21 	bl	370564 <strlen@plt>
  5598dc:	e59f13b8 	ldr	r1, [pc, #952]	; 559c9c <_Z11FindMarkersPN6glitch5scene10ISceneNodeES2_RSt6vectorI15CineMeshMapping13GameAllocatorIS4_EE+0x4a4>
  5598e0:	e1a0200a 	mov	r2, sl
  5598e4:	e08f1001 	add	r1, pc, r1
  5598e8:	e58d0010 	str	r0, [sp, #16]
  5598ec:	e1a00009 	mov	r0, r9
  5598f0:	ebf85e45 	bl	37120c <sprintf@plt>
  5598f4:	e28d003c 	add	r0, sp, #60	; 0x3c
  5598f8:	e1a01009 	mov	r1, r9
  5598fc:	e3a02000 	mov	r2, #0	; 0x0
  559900:	ebf8de78 	bl	3912e8 <_Z14ConstructScenePKcPN6glitch7collada15CColladaFactoryE>
  559904:	e59dc03c 	ldr	ip, [sp, #60]
  559908:	e35c0000 	cmp	ip, #0	; 0x0
  55990c:	0a000096 	beq	559b6c <_Z11FindMarkersPN6glitch5scene10ISceneNodeES2_RSt6vectorI15CineMeshMapping13GameAllocatorIS4_EE+0x374>
  559910:	e59f1388 	ldr	r1, [pc, #904]	; 559ca0 <_Z11FindMarkersPN6glitch5scene10ISceneNodeES2_RSt6vectorI15CineMeshMapping13GameAllocatorIS4_EE+0x4a8>
  559914:	e1a0200a 	mov	r2, sl
  559918:	e28d0f51 	add	r0, sp, #324	; 0x144
  55991c:	e08f1001 	add	r1, pc, r1
  559920:	ebf85e39 	bl	37120c <sprintf@plt>
  559924:	e59d003c 	ldr	r0, [sp, #60]
  559928:	ebffff52 	bl	559678 <_Z11FindBipNodePN6glitch5scene10ISceneNodeE>
  55992c:	e250a000 	subs	sl, r0, #0	; 0x0
  559930:	0a000042 	beq	559a40 <_Z11FindMarkersPN6glitch5scene10ISceneNodeES2_RSt6vectorI15CineMeshMapping13GameAllocatorIS4_EE+0x248>
  559934:	e59a3000 	ldr	r3, [sl]
  559938:	e28d9044 	add	r9, sp, #68	; 0x44
  55993c:	e1a0e00f 	mov	lr, pc
  559940:	e593f038 	ldr	pc, [r3, #56]
  559944:	e59f1358 	ldr	r1, [pc, #856]	; 559ca4 <_Z11FindMarkersPN6glitch5scene10ISceneNodeES2_RSt6vectorI15CineMeshMapping13GameAllocatorIS4_EE+0x4ac>
  559948:	e59d300c 	ldr	r3, [sp, #12]
  55994c:	e08f1001 	add	r1, pc, r1
  559950:	e1a02000 	mov	r2, r0
  559954:	e1a00009 	mov	r0, r9
  559958:	ebf85e2b 	bl	37120c <sprintf@plt>
  55995c:	e1a01004 	mov	r1, r4
  559960:	e1a02009 	mov	r2, r9
  559964:	e28d0034 	add	r0, sp, #52	; 0x34
  559968:	eb04fbf8 	bl	698950 <_ZN6glitch5scene10ISceneNode20getSceneNodeFromNameEPKc>
  55996c:	e59d4034 	ldr	r4, [sp, #52]
  559970:	e3540000 	cmp	r4, #0	; 0x0
  559974:	0a000031 	beq	559a40 <_Z11FindMarkersPN6glitch5scene10ISceneNodeES2_RSt6vectorI15CineMeshMapping13GameAllocatorIS4_EE+0x248>
  559978:	e5943000 	ldr	r3, [r4]
  55997c:	e28d9018 	add	r9, sp, #24	; 0x18
  559980:	e513000c 	ldr	r0, [r3, #-12]
  559984:	e0840000 	add	r0, r4, r0
  559988:	ebf8bf13 	bl	3895dc <_ZN6glitch21intrusive_ptr_releaseEPKNS_17IReferenceCountedE>
  55998c:	e59d303c 	ldr	r3, [sp, #60]
  559990:	e3a01000 	mov	r1, #0	; 0x0
  559994:	e2892004 	add	r2, r9, #4	; 0x4
  559998:	e1530001 	cmp	r3, r1
  55999c:	e4821004 	str	r1, [r2], #4
  5599a0:	e58d3018 	str	r3, [sp, #24]
  5599a4:	e4821004 	str	r1, [r2], #4
  5599a8:	e4821004 	str	r1, [r2], #4
  5599ac:	e4821004 	str	r1, [r2], #4
  5599b0:	e4821004 	str	r1, [r2], #4
  5599b4:	e1c210b0 	strh	r1, [r2]
  5599b8:	0a000005 	beq	5599d4 <_Z11FindMarkersPN6glitch5scene10ISceneNodeES2_RSt6vectorI15CineMeshMapping13GameAllocatorIS4_EE+0x1dc>
  5599bc:	e5932000 	ldr	r2, [r3]
  5599c0:	e3a01001 	mov	r1, #1	; 0x1
  5599c4:	e512000c 	ldr	r0, [r2, #-12]
  5599c8:	e2800004 	add	r0, r0, #4	; 0x4
  5599cc:	e0830000 	add	r0, r3, r0
  5599d0:	ebf8b49a 	bl	386c40 <__aeabi_uwrite8+0x610>
  5599d4:	e59730d8 	ldr	r3, [r7, #216]
  5599d8:	e1a00008 	mov	r0, r8
  5599dc:	e59f12c4 	ldr	r1, [pc, #708]	; 559ca8 <_Z11FindMarkersPN6glitch5scene10ISceneNodeES2_RSt6vectorI15CineMeshMapping13GameAllocatorIS4_EE+0x4b0>
  5599e0:	e58d401c 	str	r4, [sp, #28]
  5599e4:	e08f1001 	add	r1, pc, r1
  5599e8:	e58da020 	str	sl, [sp, #32]
  5599ec:	e58d3024 	str	r3, [sp, #36]
  5599f0:	ebf85e41 	bl	3712fc <strstr@plt>
  5599f4:	e3500000 	cmp	r0, #0	; 0x0
  5599f8:	0a000006 	beq	559a18 <_Z11FindMarkersPN6glitch5scene10ISceneNodeES2_RSt6vectorI15CineMeshMapping13GameAllocatorIS4_EE+0x220>
  5599fc:	e59f32a8 	ldr	r3, [pc, #680]	; 559cac <_Z11FindMarkersPN6glitch5scene10ISceneNodeES2_RSt6vectorI15CineMeshMapping13GameAllocatorIS4_EE+0x4b4>
  559a00:	e59d103c 	ldr	r1, [sp, #60]
  559a04:	e7963003 	ldr	r3, [r6, r3]
  559a08:	e5930000 	ldr	r0, [r3]
  559a0c:	eb00275e 	bl	56378c <_ZN9Character5DressEPN6glitch5scene10ISceneNodeE>
  559a10:	e3a03001 	mov	r3, #1	; 0x1
  559a14:	e5cd3031 	strb	r3, [sp, #49]
  559a18:	e1a00005 	mov	r0, r5
  559a1c:	e1a01009 	mov	r1, r9
  559a20:	eb0006c4 	bl	55b538 <_ZNSt6vectorI15CineMeshMapping13GameAllocatorIS0_EE9push_backERKS0_>
  559a24:	e59d3018 	ldr	r3, [sp, #24]
  559a28:	e3530000 	cmp	r3, #0	; 0x0
  559a2c:	0a000003 	beq	559a40 <_Z11FindMarkersPN6glitch5scene10ISceneNodeES2_RSt6vectorI15CineMeshMapping13GameAllocatorIS4_EE+0x248>
  559a30:	e5932000 	ldr	r2, [r3]
  559a34:	e512000c 	ldr	r0, [r2, #-12]
  559a38:	e0830000 	add	r0, r3, r0
  559a3c:	ebf8bee6 	bl	3895dc <_ZN6glitch21intrusive_ptr_releaseEPKNS_17IReferenceCountedE>
  559a40:	e59d403c 	ldr	r4, [sp, #60]
  559a44:	e3540000 	cmp	r4, #0	; 0x0
  559a48:	0a000007 	beq	559a6c <_Z11FindMarkersPN6glitch5scene10ISceneNodeES2_RSt6vectorI15CineMeshMapping13GameAllocatorIS4_EE+0x274>
  559a4c:	e5943000 	ldr	r3, [r4]
  559a50:	e3a01001 	mov	r1, #1	; 0x1
  559a54:	e513700c 	ldr	r7, [r3, #-12]
  559a58:	e0845007 	add	r5, r4, r7
  559a5c:	e2850004 	add	r0, r5, #4	; 0x4
  559a60:	ebf8b484 	bl	386c78 <__aeabi_uwrite8+0x648>
  559a64:	e3500000 	cmp	r0, #0	; 0x0
  559a68:	0a000006 	beq	559a88 <_Z11FindMarkersPN6glitch5scene10ISceneNodeES2_RSt6vectorI15CineMeshMapping13GameAllocatorIS4_EE+0x290>
  559a6c:	e796300b 	ldr	r3, [r6, fp]
  559a70:	e59d235c 	ldr	r2, [sp, #860]
  559a74:	e5933000 	ldr	r3, [r3]
  559a78:	e1520003 	cmp	r2, r3
  559a7c:	1a000082 	bne	559c8c <_Z11FindMarkersPN6glitch5scene10ISceneNodeES2_RSt6vectorI15CineMeshMapping13GameAllocatorIS4_EE+0x494>
  559a80:	e28ddfd9 	add	sp, sp, #868	; 0x364
  559a84:	e8bd8ff0 	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
  559a88:	e1a00005 	mov	r0, r5
  559a8c:	e7943007 	ldr	r3, [r4, r7]
  559a90:	e1a0e00f 	mov	lr, pc
  559a94:	e593f008 	ldr	pc, [r3, #8]
  559a98:	e7943007 	ldr	r3, [r4, r7]
  559a9c:	e1a00005 	mov	r0, r5
  559aa0:	e1a0e00f 	mov	lr, pc
  559aa4:	e593f004 	ldr	pc, [r3, #4]
  559aa8:	eaffffef 	b	559a6c <_Z11FindMarkersPN6glitch5scene10ISceneNodeES2_RSt6vectorI15CineMeshMapping13GameAllocatorIS4_EE+0x274>
  559aac:	e1a00008 	mov	r0, r8
  559ab0:	e28d1040 	add	r1, sp, #64	; 0x40
  559ab4:	ebff3ec9 	bl	5295e0 <_Z7stristrPKcS0_>
  559ab8:	e3500000 	cmp	r0, #0	; 0x0
  559abc:	0affffea 	beq	559a6c <_Z11FindMarkersPN6glitch5scene10ISceneNodeES2_RSt6vectorI15CineMeshMapping13GameAllocatorIS4_EE+0x274>
  559ac0:	e59f31e8 	ldr	r3, [pc, #488]	; 559cb0 <_Z11FindMarkersPN6glitch5scene10ISceneNodeES2_RSt6vectorI15CineMeshMapping13GameAllocatorIS4_EE+0x4b8>
  559ac4:	e2881003 	add	r1, r8, #3	; 0x3
  559ac8:	e1a0200a 	mov	r2, sl
  559acc:	e7964003 	ldr	r4, [r6, r3]
  559ad0:	e1a00004 	mov	r0, r4
  559ad4:	eb020f12 	bl	5dd724 <_ZNK17GameObjectManager19GetGameObjectByNameEPKcb>
  559ad8:	e2508000 	subs	r8, r0, #0	; 0x0
  559adc:	0affffe2 	beq	559a6c <_Z11FindMarkersPN6glitch5scene10ISceneNodeES2_RSt6vectorI15CineMeshMapping13GameAllocatorIS4_EE+0x274>
  559ae0:	e28d301c 	add	r3, sp, #28	; 0x1c
  559ae4:	e58da018 	str	sl, [sp, #24]
  559ae8:	e28d7018 	add	r7, sp, #24	; 0x18
  559aec:	e1a00005 	mov	r0, r5
  559af0:	e483a004 	str	sl, [r3], #4
  559af4:	e1a01007 	mov	r1, r7
  559af8:	e483a004 	str	sl, [r3], #4
  559afc:	e483a004 	str	sl, [r3], #4
  559b00:	e483a004 	str	sl, [r3], #4
  559b04:	e58d8028 	str	r8, [sp, #40]
  559b08:	e483a004 	str	sl, [r3], #4
  559b0c:	e1c3a0b0 	strh	sl, [r3]
  559b10:	e5983034 	ldr	r3, [r8, #52]
  559b14:	e58d302c 	str	r3, [sp, #44]
  559b18:	e5983024 	ldr	r3, [r8, #36]
  559b1c:	e59330f8 	ldr	r3, [r3, #248]
  559b20:	e2033018 	and	r3, r3, #24	; 0x18
  559b24:	e3530018 	cmp	r3, #24	; 0x18
  559b28:	13a03000 	movne	r3, #0	; 0x0
  559b2c:	03a03001 	moveq	r3, #1	; 0x1
  559b30:	e5cd3030 	strb	r3, [sp, #48]
  559b34:	eb00067f 	bl	55b538 <_ZNSt6vectorI15CineMeshMapping13GameAllocatorIS0_EE9push_backERKS0_>
  559b38:	e5983034 	ldr	r3, [r8, #52]
  559b3c:	e1a01008 	mov	r1, r8
  559b40:	e1a00003 	mov	r0, r3
  559b44:	e5933000 	ldr	r3, [r3]
  559b48:	e1a0e00f 	mov	lr, pc
  559b4c:	e593f00c 	ldr	pc, [r3, #12]
  559b50:	e1a00004 	mov	r0, r4
  559b54:	e1a01008 	mov	r1, r8
  559b58:	e3a02002 	mov	r2, #2	; 0x2
  559b5c:	eb02103d 	bl	5ddc58 <_ZN17GameObjectManager3AddEP11LevelObjecti>
  559b60:	e1a00007 	mov	r0, r7
  559b64:	ebfa6c55 	bl	3f4cc0 <_ZN5boost13intrusive_ptrIN6glitch5scene10ISceneNodeEED1Ev>
  559b68:	eaffffbf 	b	559a6c <_Z11FindMarkersPN6glitch5scene10ISceneNodeES2_RSt6vectorI15CineMeshMapping13GameAllocatorIS4_EE+0x274>
  559b6c:	e59d3010 	ldr	r3, [sp, #16]
  559b70:	e1a0100a 	mov	r1, sl
  559b74:	e1a00009 	mov	r0, r9
  559b78:	e5cdc244 	strb	ip, [sp, #580]
  559b7c:	e2432002 	sub	r2, r3, #2	; 0x2
  559b80:	e58dc004 	str	ip, [sp, #4]
  559b84:	ebf85bc3 	bl	370a98 <strncat@plt>
  559b88:	e1a00009 	mov	r0, r9
  559b8c:	ebf85a74 	bl	370564 <strlen@plt>
  559b90:	e59f111c 	ldr	r1, [pc, #284]	; 559cb4 <_Z11FindMarkersPN6glitch5scene10ISceneNodeES2_RSt6vectorI15CineMeshMapping13GameAllocatorIS4_EE+0x4bc>
  559b94:	e3a02006 	mov	r2, #6	; 0x6
  559b98:	e28d3038 	add	r3, sp, #56	; 0x38
  559b9c:	e08f1001 	add	r1, pc, r1
  559ba0:	e58d3014 	str	r3, [sp, #20]
  559ba4:	e0890000 	add	r0, r9, r0
  559ba8:	ebf85d01 	bl	370fb4 <memcpy@plt>
  559bac:	e59d2010 	ldr	r2, [sp, #16]
  559bb0:	e59dc004 	ldr	ip, [sp, #4]
  559bb4:	e1a01009 	mov	r1, r9
  559bb8:	e08ae002 	add	lr, sl, r2
  559bbc:	e59d0014 	ldr	r0, [sp, #20]
  559bc0:	e1a0200c 	mov	r2, ip
  559bc4:	e55e3002 	ldrb	r3, [lr, #-2]
  559bc8:	e5cd3344 	strb	r3, [sp, #836]
  559bcc:	e55e3001 	ldrb	r3, [lr, #-1]
  559bd0:	e5cdc346 	strb	ip, [sp, #838]
  559bd4:	e5cd3345 	strb	r3, [sp, #837]
  559bd8:	ebf8ddc2 	bl	3912e8 <_Z14ConstructScenePKcPN6glitch7collada15CColladaFactoryE>
  559bdc:	e59d3038 	ldr	r3, [sp, #56]
  559be0:	e3530000 	cmp	r3, #0	; 0x0
  559be4:	0a000007 	beq	559c08 <_Z11FindMarkersPN6glitch5scene10ISceneNodeES2_RSt6vectorI15CineMeshMapping13GameAllocatorIS4_EE+0x410>
  559be8:	e5932000 	ldr	r2, [r3]
  559bec:	e3a01001 	mov	r1, #1	; 0x1
  559bf0:	e512000c 	ldr	r0, [r2, #-12]
  559bf4:	e58d3008 	str	r3, [sp, #8]
  559bf8:	e2800004 	add	r0, r0, #4	; 0x4
  559bfc:	e0830000 	add	r0, r3, r0
  559c00:	ebf8b40e 	bl	386c40 <__aeabi_uwrite8+0x610>
  559c04:	e59d3008 	ldr	r3, [sp, #8]
  559c08:	e59d903c 	ldr	r9, [sp, #60]
  559c0c:	e58d303c 	str	r3, [sp, #60]
  559c10:	e3590000 	cmp	r9, #0	; 0x0
  559c14:	0a00000b 	beq	559c48 <_Z11FindMarkersPN6glitch5scene10ISceneNodeES2_RSt6vectorI15CineMeshMapping13GameAllocatorIS4_EE+0x450>
  559c18:	e5993000 	ldr	r3, [r9]
  559c1c:	e3a01001 	mov	r1, #1	; 0x1
  559c20:	e513200c 	ldr	r2, [r3, #-12]
  559c24:	e089c002 	add	ip, r9, r2
  559c28:	e58dc004 	str	ip, [sp, #4]
  559c2c:	e28c0004 	add	r0, ip, #4	; 0x4
  559c30:	e58d2008 	str	r2, [sp, #8]
  559c34:	ebf8b40f 	bl	386c78 <__aeabi_uwrite8+0x648>
  559c38:	e59d2008 	ldr	r2, [sp, #8]
  559c3c:	e59dc004 	ldr	ip, [sp, #4]
  559c40:	e3500000 	cmp	r0, #0	; 0x0
  559c44:	0a000005 	beq	559c60 <_Z11FindMarkersPN6glitch5scene10ISceneNodeES2_RSt6vectorI15CineMeshMapping13GameAllocatorIS4_EE+0x468>
  559c48:	e59d0014 	ldr	r0, [sp, #20]
  559c4c:	ebfa6c1b 	bl	3f4cc0 <_ZN5boost13intrusive_ptrIN6glitch5scene10ISceneNodeEED1Ev>
  559c50:	e59d303c 	ldr	r3, [sp, #60]
  559c54:	e3530000 	cmp	r3, #0	; 0x0
  559c58:	0affff83 	beq	559a6c <_Z11FindMarkersPN6glitch5scene10ISceneNodeES2_RSt6vectorI15CineMeshMapping13GameAllocatorIS4_EE+0x274>
  559c5c:	eaffff2b 	b	559910 <_Z11FindMarkersPN6glitch5scene10ISceneNodeES2_RSt6vectorI15CineMeshMapping13GameAllocatorIS4_EE+0x118>
  559c60:	e7993002 	ldr	r3, [r9, r2]
  559c64:	e1a0000c 	mov	r0, ip
  559c68:	e1a0e00f 	mov	lr, pc
  559c6c:	e593f008 	ldr	pc, [r3, #8]
  559c70:	e59d2008 	ldr	r2, [sp, #8]
  559c74:	e59dc004 	ldr	ip, [sp, #4]
  559c78:	e7993002 	ldr	r3, [r9, r2]
  559c7c:	e1a0000c 	mov	r0, ip
  559c80:	e1a0e00f 	mov	lr, pc
  559c84:	e593f004 	ldr	pc, [r3, #4]
  559c88:	eaffffee 	b	559c48 <_Z11FindMarkersPN6glitch5scene10ISceneNodeES2_RSt6vectorI15CineMeshMapping13GameAllocatorIS4_EE+0x450>
  559c8c:	ebf85b66 	bl	370a2c <__stack_chk_fail@plt>
  559c90:	0092bc9c 	.word	0x0092bc9c
  559c94:	00004038 	.word	0x00004038
  559c98:	007f26cc 	.word	0x007f26cc
  559c9c:	007d4a60 	.word	0x007d4a60
  559ca0:	007f2600 	.word	0x007f2600
  559ca4:	008626c4 	.word	0x008626c4
  559ca8:	007f2544 	.word	0x007f2544
  559cac:	00003748 	.word	0x00003748
  559cb0:	00003600 	.word	0x00003600
  559cb4:	007f4b8c 	.word	0x007f4b8c
