/* _ZN7DayTime12SetLightInfoEPN6glitch5scene10ISceneNodeEP13LightZoneInfo
 * DayTime::SetLightInfo(glitch::scene::ISceneNode*, LightZoneInfo*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 3167
 * Address: 0x005d7850  Size: 0x59c
 * Instruction mode: ARM
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:DayTime; source candidate from embedded path
 * Source file candidate: DayTime.cpp
 * Section: .text
 * Alias symbol indices: 3167
 * Status: analysis listing
 */

005d7850 <_ZN7DayTime12SetLightInfoEPN6glitch5scene10ISceneNodeEP13LightZoneInfo>:
  5d7850:	e92d4ff0 	push	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
  5d7854:	e1a05000 	mov	r5, r0
  5d7858:	e24dd034 	sub	sp, sp, #52	; 0x34
  5d785c:	e1a00001 	mov	r0, r1
  5d7860:	e5953168 	ldr	r3, [r5, #360]
  5d7864:	e5852174 	str	r2, [r5, #372]
  5d7868:	e3530000 	cmp	r3, #0	; 0x0
  5d786c:	0a000001 	beq	5d7878 <_ZN7DayTime12SetLightInfoEPN6glitch5scene10ISceneNodeEP13LightZoneInfo+0x28>
  5d7870:	e28dd034 	add	sp, sp, #52	; 0x34
  5d7874:	e8bd8ff0 	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
  5d7878:	e5952188 	ldr	r2, [r5, #392]
  5d787c:	e3510000 	cmp	r1, #0	; 0x0
  5d7880:	e5851168 	str	r1, [r5, #360]
  5d7884:	e585218c 	str	r2, [r5, #396]
  5d7888:	0afffff8 	beq	5d7870 <_ZN7DayTime12SetLightInfoEPN6glitch5scene10ISceneNodeEP13LightZoneInfo+0x20>
  5d788c:	e306176c 	movw	r1, #26476	; 0x676c
  5d7890:	e28d2018 	add	r2, sp, #24	; 0x18
  5d7894:	e3471468 	movt	r1, #29800	; 0x7468
  5d7898:	e58d3020 	str	r3, [sp, #32]
  5d789c:	e285cf62 	add	ip, r5, #392	; 0x188
  5d78a0:	e58d3018 	str	r3, [sp, #24]
  5d78a4:	e58d301c 	str	r3, [sp, #28]
  5d78a8:	e58dc010 	str	ip, [sp, #16]
  5d78ac:	eb03045f 	bl	698a30 <_ZN6glitch5scene10ISceneNode21getSceneNodesFromTypeENS0_17E_SCENE_NODE_TYPEERSt6vectorIN5boost13intrusive_ptrIS1_EENS_4core10SAllocatorIS6_LNS_6memory13E_MEMORY_HINTE0EEEE>
  5d78b0:	e59f350c 	ldr	r3, [pc, #1292]	; 5d7dc4 <_ZN7DayTime12SetLightInfoEPN6glitch5scene10ISceneNodeEP13LightZoneInfo+0x574>
  5d78b4:	e59f850c 	ldr	r8, [pc, #1292]	; 5d7dc8 <_ZN7DayTime12SetLightInfoEPN6glitch5scene10ISceneNodeEP13LightZoneInfo+0x578>
  5d78b8:	e59fa50c 	ldr	sl, [pc, #1292]	; 5d7dcc <_ZN7DayTime12SetLightInfoEPN6glitch5scene10ISceneNodeEP13LightZoneInfo+0x57c>
  5d78bc:	e08f3003 	add	r3, pc, r3
  5d78c0:	e59f7508 	ldr	r7, [pc, #1288]	; 5d7dd0 <_ZN7DayTime12SetLightInfoEPN6glitch5scene10ISceneNodeEP13LightZoneInfo+0x580>
  5d78c4:	e08f8008 	add	r8, pc, r8
  5d78c8:	e58d300c 	str	r3, [sp, #12]
  5d78cc:	e08fa00a 	add	sl, pc, sl
  5d78d0:	e59f34fc 	ldr	r3, [pc, #1276]	; 5d7dd4 <_ZN7DayTime12SetLightInfoEPN6glitch5scene10ISceneNodeEP13LightZoneInfo+0x584>
  5d78d4:	e08f7007 	add	r7, pc, r7
  5d78d8:	e59d6018 	ldr	r6, [sp, #24]
  5d78dc:	e58d3014 	str	r3, [sp, #20]
  5d78e0:	e59d301c 	ldr	r3, [sp, #28]
  5d78e4:	e1530006 	cmp	r3, r6
  5d78e8:	0a000033 	beq	5d79bc <_ZN7DayTime12SetLightInfoEPN6glitch5scene10ISceneNodeEP13LightZoneInfo+0x16c>
  5d78ec:	e4964004 	ldr	r4, [r6], #4
  5d78f0:	e3540000 	cmp	r4, #0	; 0x0
  5d78f4:	0a000005 	beq	5d7910 <_ZN7DayTime12SetLightInfoEPN6glitch5scene10ISceneNodeEP13LightZoneInfo+0xc0>
  5d78f8:	e5943000 	ldr	r3, [r4]
  5d78fc:	e3a01001 	mov	r1, #1	; 0x1
  5d7900:	e513000c 	ldr	r0, [r3, #-12]
  5d7904:	e2800004 	add	r0, r0, #4	; 0x4
  5d7908:	e0840000 	add	r0, r4, r0
  5d790c:	ebf6bccb 	bl	386c40 <__aeabi_uwrite8+0x610>
  5d7910:	e594210c 	ldr	r2, [r4, #268]
  5d7914:	e3520000 	cmp	r2, #0	; 0x0
  5d7918:	0a0000c4 	beq	5d7c30 <_ZN7DayTime12SetLightInfoEPN6glitch5scene10ISceneNodeEP13LightZoneInfo+0x3e0>
  5d791c:	e59430d8 	ldr	r3, [r4, #216]
  5d7920:	e1d2b6b4 	ldrh	fp, [r2, #100]
  5d7924:	e1a00003 	mov	r0, r3
  5d7928:	e5933000 	ldr	r3, [r3]
  5d792c:	e1a0e00f 	mov	lr, pc
  5d7930:	e593f038 	ldr	pc, [r3, #56]
  5d7934:	e35b0003 	cmp	fp, #3	; 0x3
  5d7938:	e1a09000 	mov	r9, r0
  5d793c:	0a000006 	beq	5d795c <_ZN7DayTime12SetLightInfoEPN6glitch5scene10ISceneNodeEP13LightZoneInfo+0x10c>
  5d7940:	e35b0000 	cmp	fp, #0	; 0x0
  5d7944:	1a0000a3 	bne	5d7bd8 <_ZN7DayTime12SetLightInfoEPN6glitch5scene10ISceneNodeEP13LightZoneInfo+0x388>
  5d7948:	e59f1488 	ldr	r1, [pc, #1160]	; 5d7dd8 <_ZN7DayTime12SetLightInfoEPN6glitch5scene10ISceneNodeEP13LightZoneInfo+0x588>
  5d794c:	e08f1001 	add	r1, pc, r1
  5d7950:	ebf66669 	bl	3712fc <_ZN3glf11GlobalsBaseD1Ev-0x24c>
  5d7954:	e3500000 	cmp	r0, #0	; 0x0
  5d7958:	0a0000aa 	beq	5d7c08 <_ZN7DayTime12SetLightInfoEPN6glitch5scene10ISceneNodeEP13LightZoneInfo+0x3b8>
  5d795c:	e5943000 	ldr	r3, [r4]
  5d7960:	e1a00004 	mov	r0, r4
  5d7964:	e3a01000 	mov	r1, #0	; 0x0
  5d7968:	e1a0e00f 	mov	lr, pc
  5d796c:	e593f054 	ldr	pc, [r3, #84]
  5d7970:	e5943000 	ldr	r3, [r4]
  5d7974:	e3a01001 	mov	r1, #1	; 0x1
  5d7978:	e513b00c 	ldr	fp, [r3, #-12]
  5d797c:	e084900b 	add	r9, r4, fp
  5d7980:	e2890004 	add	r0, r9, #4	; 0x4
  5d7984:	ebf6bcbb 	bl	386c78 <__aeabi_uwrite8+0x648>
  5d7988:	e3500000 	cmp	r0, #0	; 0x0
  5d798c:	1affffd3 	bne	5d78e0 <_ZN7DayTime12SetLightInfoEPN6glitch5scene10ISceneNodeEP13LightZoneInfo+0x90>
  5d7990:	e1a00009 	mov	r0, r9
  5d7994:	e794300b 	ldr	r3, [r4, fp]
  5d7998:	e1a0e00f 	mov	lr, pc
  5d799c:	e593f008 	ldr	pc, [r3, #8]
  5d79a0:	e794300b 	ldr	r3, [r4, fp]
  5d79a4:	e1a00009 	mov	r0, r9
  5d79a8:	e1a0e00f 	mov	lr, pc
  5d79ac:	e593f004 	ldr	pc, [r3, #4]
  5d79b0:	e59d301c 	ldr	r3, [sp, #28]
  5d79b4:	e1530006 	cmp	r3, r6
  5d79b8:	1affffcb 	bne	5d78ec <_ZN7DayTime12SetLightInfoEPN6glitch5scene10ISceneNodeEP13LightZoneInfo+0x9c>
  5d79bc:	e59f3418 	ldr	r3, [pc, #1048]	; 5d7ddc <_ZN7DayTime12SetLightInfoEPN6glitch5scene10ISceneNodeEP13LightZoneInfo+0x58c>
  5d79c0:	e79f0003 	ldr	r0, [pc, r3]
  5d79c4:	ebf85a0b 	bl	3ee1f8 <_ZN5World13GetObjectRootEv>
  5d79c8:	e5953168 	ldr	r3, [r5, #360]
  5d79cc:	e3530000 	cmp	r3, #0	; 0x0
  5d79d0:	e5902000 	ldr	r2, [r0]
  5d79d4:	e1a04000 	mov	r4, r0
  5d79d8:	e5926070 	ldr	r6, [r2, #112]
  5d79dc:	e58d302c 	str	r3, [sp, #44]
  5d79e0:	0a000005 	beq	5d79fc <_ZN7DayTime12SetLightInfoEPN6glitch5scene10ISceneNodeEP13LightZoneInfo+0x1ac>
  5d79e4:	e5932000 	ldr	r2, [r3]
  5d79e8:	e3a01001 	mov	r1, #1	; 0x1
  5d79ec:	e512000c 	ldr	r0, [r2, #-12]
  5d79f0:	e2800004 	add	r0, r0, #4	; 0x4
  5d79f4:	e0830000 	add	r0, r3, r0
  5d79f8:	ebf6bc90 	bl	386c40 <__aeabi_uwrite8+0x610>
  5d79fc:	e1a00004 	mov	r0, r4
  5d7a00:	e28d102c 	add	r1, sp, #44	; 0x2c
  5d7a04:	e12fff36 	blx	r6
  5d7a08:	e59d402c 	ldr	r4, [sp, #44]
  5d7a0c:	e3540000 	cmp	r4, #0	; 0x0
  5d7a10:	0a00000f 	beq	5d7a54 <_ZN7DayTime12SetLightInfoEPN6glitch5scene10ISceneNodeEP13LightZoneInfo+0x204>
  5d7a14:	e5943000 	ldr	r3, [r4]
  5d7a18:	e3a01001 	mov	r1, #1	; 0x1
  5d7a1c:	e513700c 	ldr	r7, [r3, #-12]
  5d7a20:	e0846007 	add	r6, r4, r7
  5d7a24:	e2860004 	add	r0, r6, #4	; 0x4
  5d7a28:	ebf6bc92 	bl	386c78 <__aeabi_uwrite8+0x648>
  5d7a2c:	e3500000 	cmp	r0, #0	; 0x0
  5d7a30:	1a000007 	bne	5d7a54 <_ZN7DayTime12SetLightInfoEPN6glitch5scene10ISceneNodeEP13LightZoneInfo+0x204>
  5d7a34:	e1a00006 	mov	r0, r6
  5d7a38:	e7943007 	ldr	r3, [r4, r7]
  5d7a3c:	e1a0e00f 	mov	lr, pc
  5d7a40:	e593f008 	ldr	pc, [r3, #8]
  5d7a44:	e7943007 	ldr	r3, [r4, r7]
  5d7a48:	e1a00006 	mov	r0, r6
  5d7a4c:	e1a0e00f 	mov	lr, pc
  5d7a50:	e593f004 	ldr	pc, [r3, #4]
  5d7a54:	e59f2384 	ldr	r2, [pc, #900]	; 5d7de0 <_ZN7DayTime12SetLightInfoEPN6glitch5scene10ISceneNodeEP13LightZoneInfo+0x590>
  5d7a58:	e28d0028 	add	r0, sp, #40	; 0x28
  5d7a5c:	e5951168 	ldr	r1, [r5, #360]
  5d7a60:	e08f2002 	add	r2, pc, r2
  5d7a64:	eb0303d5 	bl	6989c0 <_ZN6glitch5scene10ISceneNode19getSceneNodeFromUIDEPKc>
  5d7a68:	e59d4028 	ldr	r4, [sp, #40]
  5d7a6c:	e3540000 	cmp	r4, #0	; 0x0
  5d7a70:	e585416c 	str	r4, [r5, #364]
  5d7a74:	0a00000f 	beq	5d7ab8 <_ZN7DayTime12SetLightInfoEPN6glitch5scene10ISceneNodeEP13LightZoneInfo+0x268>
  5d7a78:	e5943000 	ldr	r3, [r4]
  5d7a7c:	e3a01001 	mov	r1, #1	; 0x1
  5d7a80:	e513700c 	ldr	r7, [r3, #-12]
  5d7a84:	e0846007 	add	r6, r4, r7
  5d7a88:	e2860004 	add	r0, r6, #4	; 0x4
  5d7a8c:	ebf6bc79 	bl	386c78 <__aeabi_uwrite8+0x648>
  5d7a90:	e3500000 	cmp	r0, #0	; 0x0
  5d7a94:	1a000007 	bne	5d7ab8 <_ZN7DayTime12SetLightInfoEPN6glitch5scene10ISceneNodeEP13LightZoneInfo+0x268>
  5d7a98:	e1a00006 	mov	r0, r6
  5d7a9c:	e7943007 	ldr	r3, [r4, r7]
  5d7aa0:	e1a0e00f 	mov	lr, pc
  5d7aa4:	e593f008 	ldr	pc, [r3, #8]
  5d7aa8:	e7943007 	ldr	r3, [r4, r7]
  5d7aac:	e1a00006 	mov	r0, r6
  5d7ab0:	e1a0e00f 	mov	lr, pc
  5d7ab4:	e593f004 	ldr	pc, [r3, #4]
  5d7ab8:	e59f2324 	ldr	r2, [pc, #804]	; 5d7de4 <_ZN7DayTime12SetLightInfoEPN6glitch5scene10ISceneNodeEP13LightZoneInfo+0x594>
  5d7abc:	e28d0024 	add	r0, sp, #36	; 0x24
  5d7ac0:	e5951168 	ldr	r1, [r5, #360]
  5d7ac4:	e08f2002 	add	r2, pc, r2
  5d7ac8:	eb0303bc 	bl	6989c0 <_ZN6glitch5scene10ISceneNode19getSceneNodeFromUIDEPKc>
  5d7acc:	e59d4024 	ldr	r4, [sp, #36]
  5d7ad0:	e3540000 	cmp	r4, #0	; 0x0
  5d7ad4:	e5854170 	str	r4, [r5, #368]
  5d7ad8:	0a00000f 	beq	5d7b1c <_ZN7DayTime12SetLightInfoEPN6glitch5scene10ISceneNodeEP13LightZoneInfo+0x2cc>
  5d7adc:	e5943000 	ldr	r3, [r4]
  5d7ae0:	e3a01001 	mov	r1, #1	; 0x1
  5d7ae4:	e513700c 	ldr	r7, [r3, #-12]
  5d7ae8:	e0846007 	add	r6, r4, r7
  5d7aec:	e2860004 	add	r0, r6, #4	; 0x4
  5d7af0:	ebf6bc60 	bl	386c78 <__aeabi_uwrite8+0x648>
  5d7af4:	e3500000 	cmp	r0, #0	; 0x0
  5d7af8:	1a000007 	bne	5d7b1c <_ZN7DayTime12SetLightInfoEPN6glitch5scene10ISceneNodeEP13LightZoneInfo+0x2cc>
  5d7afc:	e1a00006 	mov	r0, r6
  5d7b00:	e7943007 	ldr	r3, [r4, r7]
  5d7b04:	e1a0e00f 	mov	lr, pc
  5d7b08:	e593f008 	ldr	pc, [r3, #8]
  5d7b0c:	e7943007 	ldr	r3, [r4, r7]
  5d7b10:	e1a00006 	mov	r0, r6
  5d7b14:	e1a0e00f 	mov	lr, pc
  5d7b18:	e593f004 	ldr	pc, [r3, #4]
  5d7b1c:	e595316c 	ldr	r3, [r5, #364]
  5d7b20:	e3530000 	cmp	r3, #0	; 0x0
  5d7b24:	0a000004 	beq	5d7b3c <_ZN7DayTime12SetLightInfoEPN6glitch5scene10ISceneNodeEP13LightZoneInfo+0x2ec>
  5d7b28:	e1a00003 	mov	r0, r3
  5d7b2c:	e28510f8 	add	r1, r5, #248	; 0xf8
  5d7b30:	e5933000 	ldr	r3, [r3]
  5d7b34:	e1a0e00f 	mov	lr, pc
  5d7b38:	e593f070 	ldr	pc, [r3, #112]
  5d7b3c:	e5953170 	ldr	r3, [r5, #368]
  5d7b40:	e3530000 	cmp	r3, #0	; 0x0
  5d7b44:	0a000004 	beq	5d7b5c <_ZN7DayTime12SetLightInfoEPN6glitch5scene10ISceneNodeEP13LightZoneInfo+0x30c>
  5d7b48:	e1a00003 	mov	r0, r3
  5d7b4c:	e28510fc 	add	r1, r5, #252	; 0xfc
  5d7b50:	e5933000 	ldr	r3, [r3]
  5d7b54:	e1a0e00f 	mov	lr, pc
  5d7b58:	e593f070 	ldr	pc, [r3, #112]
  5d7b5c:	e59d5018 	ldr	r5, [sp, #24]
  5d7b60:	e59d801c 	ldr	r8, [sp, #28]
  5d7b64:	e1550008 	cmp	r5, r8
  5d7b68:	0a000015 	beq	5d7bc4 <_ZN7DayTime12SetLightInfoEPN6glitch5scene10ISceneNodeEP13LightZoneInfo+0x374>
  5d7b6c:	e4954004 	ldr	r4, [r5], #4
  5d7b70:	e3540000 	cmp	r4, #0	; 0x0
  5d7b74:	0a00000f 	beq	5d7bb8 <_ZN7DayTime12SetLightInfoEPN6glitch5scene10ISceneNodeEP13LightZoneInfo+0x368>
  5d7b78:	e5943000 	ldr	r3, [r4]
  5d7b7c:	e3a01001 	mov	r1, #1	; 0x1
  5d7b80:	e513700c 	ldr	r7, [r3, #-12]
  5d7b84:	e0846007 	add	r6, r4, r7
  5d7b88:	e2860004 	add	r0, r6, #4	; 0x4
  5d7b8c:	ebf6bc39 	bl	386c78 <__aeabi_uwrite8+0x648>
  5d7b90:	e3500000 	cmp	r0, #0	; 0x0
  5d7b94:	1a000007 	bne	5d7bb8 <_ZN7DayTime12SetLightInfoEPN6glitch5scene10ISceneNodeEP13LightZoneInfo+0x368>
  5d7b98:	e1a00006 	mov	r0, r6
  5d7b9c:	e7943007 	ldr	r3, [r4, r7]
  5d7ba0:	e1a0e00f 	mov	lr, pc
  5d7ba4:	e593f008 	ldr	pc, [r3, #8]
  5d7ba8:	e7943007 	ldr	r3, [r4, r7]
  5d7bac:	e1a00006 	mov	r0, r6
  5d7bb0:	e1a0e00f 	mov	lr, pc
  5d7bb4:	e593f004 	ldr	pc, [r3, #4]
  5d7bb8:	e1580005 	cmp	r8, r5
  5d7bbc:	1affffea 	bne	5d7b6c <_ZN7DayTime12SetLightInfoEPN6glitch5scene10ISceneNodeEP13LightZoneInfo+0x31c>
  5d7bc0:	e59d8018 	ldr	r8, [sp, #24]
  5d7bc4:	e3580000 	cmp	r8, #0	; 0x0
  5d7bc8:	0affff28 	beq	5d7870 <_ZN7DayTime12SetLightInfoEPN6glitch5scene10ISceneNodeEP13LightZoneInfo+0x20>
  5d7bcc:	e1a00008 	mov	r0, r8
  5d7bd0:	ebf6d249 	bl	38c4fc <_Z10GlitchFreePv>
  5d7bd4:	eaffff25 	b	5d7870 <_ZN7DayTime12SetLightInfoEPN6glitch5scene10ISceneNodeEP13LightZoneInfo+0x20>
  5d7bd8:	e35b0002 	cmp	fp, #2	; 0x2
  5d7bdc:	1a000009 	bne	5d7c08 <_ZN7DayTime12SetLightInfoEPN6glitch5scene10ISceneNodeEP13LightZoneInfo+0x3b8>
  5d7be0:	e1a01007 	mov	r1, r7
  5d7be4:	ebf665c4 	bl	3712fc <_ZN3glf11GlobalsBaseD1Ev-0x24c>
  5d7be8:	e3500000 	cmp	r0, #0	; 0x0
  5d7bec:	1affff5a 	bne	5d795c <_ZN7DayTime12SetLightInfoEPN6glitch5scene10ISceneNodeEP13LightZoneInfo+0x10c>
  5d7bf0:	e59dc014 	ldr	ip, [sp, #20]
  5d7bf4:	e1a00009 	mov	r0, r9
  5d7bf8:	e08f100c 	add	r1, pc, ip
  5d7bfc:	ebf665be 	bl	3712fc <_ZN3glf11GlobalsBaseD1Ev-0x24c>
  5d7c00:	e3500000 	cmp	r0, #0	; 0x0
  5d7c04:	1affff54 	bne	5d795c <_ZN7DayTime12SetLightInfoEPN6glitch5scene10ISceneNodeEP13LightZoneInfo+0x10c>
  5d7c08:	e595318c 	ldr	r3, [r5, #396]
  5d7c0c:	e595b190 	ldr	fp, [r5, #400]
  5d7c10:	e153000b 	cmp	r3, fp
  5d7c14:	0a00000c 	beq	5d7c4c <_ZN7DayTime12SetLightInfoEPN6glitch5scene10ISceneNodeEP13LightZoneInfo+0x3fc>
  5d7c18:	e3530000 	cmp	r3, #0	; 0x0
  5d7c1c:	15834000 	strne	r4, [r3]
  5d7c20:	1595318c 	ldrne	r3, [r5, #396]
  5d7c24:	e2833004 	add	r3, r3, #4	; 0x4
  5d7c28:	e585318c 	str	r3, [r5, #396]
  5d7c2c:	eaffff4f 	b	5d7970 <_ZN7DayTime12SetLightInfoEPN6glitch5scene10ISceneNodeEP13LightZoneInfo+0x120>
  5d7c30:	e1a0200a 	mov	r2, sl
  5d7c34:	e1a00008 	mov	r0, r8
  5d7c38:	e3a010a6 	mov	r1, #166	; 0xa6
  5d7c3c:	e59d300c 	ldr	r3, [sp, #12]
  5d7c40:	ebf665ce 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  5d7c44:	e594210c 	ldr	r2, [r4, #268]
  5d7c48:	eaffff33 	b	5d791c <_ZN7DayTime12SetLightInfoEPN6glitch5scene10ISceneNodeEP13LightZoneInfo+0xcc>
  5d7c4c:	e59d0010 	ldr	r0, [sp, #16]
  5d7c50:	e58d3000 	str	r3, [sp]
  5d7c54:	eb000285 	bl	5d8670 <_ZNKSt6vectorIPN6glitch5scene15CLightSceneNodeE13GameAllocatorIS3_EE4sizeEv>
  5d7c58:	e59d3000 	ldr	r3, [sp]
  5d7c5c:	e3700107 	cmn	r0, #-1073741823	; 0xc0000001
  5d7c60:	0a000054 	beq	5d7db8 <_ZN7DayTime12SetLightInfoEPN6glitch5scene10ISceneNodeEP13LightZoneInfo+0x568>
  5d7c64:	e59d0010 	ldr	r0, [sp, #16]
  5d7c68:	e58d3000 	str	r3, [sp]
  5d7c6c:	eb00027f 	bl	5d8670 <_ZNKSt6vectorIPN6glitch5scene15CLightSceneNodeE13GameAllocatorIS3_EE4sizeEv>
  5d7c70:	e1a09000 	mov	r9, r0
  5d7c74:	e59d0010 	ldr	r0, [sp, #16]
  5d7c78:	eb00027c 	bl	5d8670 <_ZNKSt6vectorIPN6glitch5scene15CLightSceneNodeE13GameAllocatorIS3_EE4sizeEv>
  5d7c7c:	e3500001 	cmp	r0, #1	; 0x1
  5d7c80:	20899000 	addcs	r9, r9, r0
  5d7c84:	32899001 	addcc	r9, r9, #1	; 0x1
  5d7c88:	e59d0010 	ldr	r0, [sp, #16]
  5d7c8c:	eb000277 	bl	5d8670 <_ZNKSt6vectorIPN6glitch5scene15CLightSceneNodeE13GameAllocatorIS3_EE4sizeEv>
  5d7c90:	e59d3000 	ldr	r3, [sp]
  5d7c94:	e1590000 	cmp	r9, r0
  5d7c98:	33e0c003 	mvncc	ip, #3	; 0x3
  5d7c9c:	33e09103 	mvncc	r9, #-1073741824	; 0xc0000000
  5d7ca0:	2a000037 	bcs	5d7d84 <_ZN7DayTime12SetLightInfoEPN6glitch5scene10ISceneNodeEP13LightZoneInfo+0x534>
  5d7ca4:	e5952188 	ldr	r2, [r5, #392]
  5d7ca8:	e3590000 	cmp	r9, #0	; 0x0
  5d7cac:	e0622003 	rsb	r2, r2, r3
  5d7cb0:	e1a02142 	asr	r2, r2, #2
  5d7cb4:	1a000037 	bne	5d7d98 <_ZN7DayTime12SetLightInfoEPN6glitch5scene10ISceneNodeEP13LightZoneInfo+0x548>
  5d7cb8:	e0891102 	add	r1, r9, r2, lsl #2
  5d7cbc:	e3510000 	cmp	r1, #0	; 0x0
  5d7cc0:	17894102 	strne	r4, [r9, r2, lsl #2]
  5d7cc4:	e5951188 	ldr	r1, [r5, #392]
  5d7cc8:	e1530001 	cmp	r3, r1
  5d7ccc:	01a02009 	moveq	r2, r9
  5d7cd0:	0a00000d 	beq	5d7d0c <_ZN7DayTime12SetLightInfoEPN6glitch5scene10ISceneNodeEP13LightZoneInfo+0x4bc>
  5d7cd4:	e2813004 	add	r3, r1, #4	; 0x4
  5d7cd8:	e3a02000 	mov	r2, #0	; 0x0
  5d7cdc:	e063300b 	rsb	r3, r3, fp
  5d7ce0:	e3c30003 	bic	r0, r3, #3	; 0x3
  5d7ce4:	e2800004 	add	r0, r0, #4	; 0x4
  5d7ce8:	e0893002 	add	r3, r9, r2
  5d7cec:	e3530000 	cmp	r3, #0	; 0x0
  5d7cf0:	17913002 	ldrne	r3, [r1, r2]
  5d7cf4:	17893002 	strne	r3, [r9, r2]
  5d7cf8:	e2822004 	add	r2, r2, #4	; 0x4
  5d7cfc:	e1520000 	cmp	r2, r0
  5d7d00:	1afffff8 	bne	5d7ce8 <_ZN7DayTime12SetLightInfoEPN6glitch5scene10ISceneNodeEP13LightZoneInfo+0x498>
  5d7d04:	e0813002 	add	r3, r1, r2
  5d7d08:	e0892002 	add	r2, r9, r2
  5d7d0c:	e595e18c 	ldr	lr, [r5, #396]
  5d7d10:	e282b004 	add	fp, r2, #4	; 0x4
  5d7d14:	e153000e 	cmp	r3, lr
  5d7d18:	0a00000d 	beq	5d7d54 <_ZN7DayTime12SetLightInfoEPN6glitch5scene10ISceneNodeEP13LightZoneInfo+0x504>
  5d7d1c:	e1a01003 	mov	r1, r3
  5d7d20:	e1a0200b 	mov	r2, fp
  5d7d24:	e3520000 	cmp	r2, #0	; 0x0
  5d7d28:	15910000 	ldrne	r0, [r1]
  5d7d2c:	e2811004 	add	r1, r1, #4	; 0x4
  5d7d30:	15820000 	strne	r0, [r2]
  5d7d34:	e15e0001 	cmp	lr, r1
  5d7d38:	e2822004 	add	r2, r2, #4	; 0x4
  5d7d3c:	1afffff8 	bne	5d7d24 <_ZN7DayTime12SetLightInfoEPN6glitch5scene10ISceneNodeEP13LightZoneInfo+0x4d4>
  5d7d40:	e2833004 	add	r3, r3, #4	; 0x4
  5d7d44:	e063300e 	rsb	r3, r3, lr
  5d7d48:	e3c33003 	bic	r3, r3, #3	; 0x3
  5d7d4c:	e2833004 	add	r3, r3, #4	; 0x4
  5d7d50:	e08bb003 	add	fp, fp, r3
  5d7d54:	e5950188 	ldr	r0, [r5, #392]
  5d7d58:	e3500000 	cmp	r0, #0	; 0x0
  5d7d5c:	0a000003 	beq	5d7d70 <_ZN7DayTime12SetLightInfoEPN6glitch5scene10ISceneNodeEP13LightZoneInfo+0x520>
  5d7d60:	e3a01000 	mov	r1, #0	; 0x0
  5d7d64:	e58dc004 	str	ip, [sp, #4]
  5d7d68:	ebf6d184 	bl	38c380 <_Z10CustomFreePvi>
  5d7d6c:	e59dc004 	ldr	ip, [sp, #4]
  5d7d70:	e089c00c 	add	ip, r9, ip
  5d7d74:	e585b18c 	str	fp, [r5, #396]
  5d7d78:	e585c190 	str	ip, [r5, #400]
  5d7d7c:	e5859188 	str	r9, [r5, #392]
  5d7d80:	eafffefa 	b	5d7970 <_ZN7DayTime12SetLightInfoEPN6glitch5scene10ISceneNodeEP13LightZoneInfo+0x120>
  5d7d84:	e3e02103 	mvn	r2, #-1073741824	; 0xc0000000
  5d7d88:	e1590002 	cmp	r9, r2
  5d7d8c:	21a09002 	movcs	r9, r2
  5d7d90:	e1a0c109 	lsl	ip, r9, #2
  5d7d94:	eaffffc2 	b	5d7ca4 <_ZN7DayTime12SetLightInfoEPN6glitch5scene10ISceneNodeEP13LightZoneInfo+0x454>
  5d7d98:	e1a0000c 	mov	r0, ip
  5d7d9c:	e58d2008 	str	r2, [sp, #8]
  5d7da0:	e88d1008 	stm	sp, {r3, ip}
  5d7da4:	ebf6d16f 	bl	38c368 <_Z11CustomAllocj>
  5d7da8:	e89d1008 	ldm	sp, {r3, ip}
  5d7dac:	e59d2008 	ldr	r2, [sp, #8]
  5d7db0:	e1a09000 	mov	r9, r0
  5d7db4:	eaffffbf 	b	5d7cb8 <_ZN7DayTime12SetLightInfoEPN6glitch5scene10ISceneNodeEP13LightZoneInfo+0x468>
  5d7db8:	e59f0028 	ldr	r0, [pc, #40]	; 5d7de8 <_ZN7DayTime12SetLightInfoEPN6glitch5scene10ISceneNodeEP13LightZoneInfo+0x598>
  5d7dbc:	e08f0000 	add	r0, pc, r0
  5d7dc0:	eb1985da 	bl	c39530 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x13f4>
  5d7dc4:	00752514 	.word	0x00752514
  5d7dc8:	007524d0 	.word	0x007524d0
  5d7dcc:	0077ab20 	.word	0x0077ab20
  5d7dd0:	00754354 	.word	0x00754354
  5d7dd4:	00754040 	.word	0x00754040
  5d7dd8:	0077b090 	.word	0x0077b090
  5d7ddc:	008b0098 	.word	0x008b0098
  5d7de0:	0077af88 	.word	0x0077af88
  5d7de4:	0077af34 	.word	0x0077af34
  5d7de8:	007520e0 	.word	0x007520e0
