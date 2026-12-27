/* _ZN9GS3DStuff4loadEiRi
 * GS3DStuff::load(int, int&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 31858
 * Address: 0x003a9dcc  Size: 0x1084
 * Instruction mode: ARM
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:GS3DStuff; source candidate from embedded path
 * Source file candidate: GS3DStuff.cpp
 * Section: .text
 * Alias symbol indices: 31858
 * Status: analysis listing
 */

003a9dcc <_ZN9GS3DStuff4loadEiRi>:
  3a9dcc:	e92d4ff0 	push	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
  3a9dd0:	e59f4dcc 	ldr	r4, [pc, #3532]	; 3aaba4 <_ZN9GS3DStuff4loadEiRi+0xdd8>
  3a9dd4:	e59fadcc 	ldr	sl, [pc, #3532]	; 3aaba8 <_ZN9GS3DStuff4loadEiRi+0xddc>
  3a9dd8:	e3073abc 	movw	r3, #31420	; 0x7abc
  3a9ddc:	e08f4004 	add	r4, pc, r4
  3a9de0:	e3403001 	movt	r3, #1	; 0x1
  3a9de4:	e3500000 	cmp	r0, #0	; 0x0
  3a9de8:	e24dd08c 	sub	sp, sp, #140	; 0x8c
  3a9dec:	e794200a 	ldr	r2, [r4, sl]
  3a9df0:	e5926000 	ldr	r6, [r2]
  3a9df4:	e7965003 	ldr	r5, [r6, r3]
  3a9df8:	e5957008 	ldr	r7, [r5, #8]
  3a9dfc:	e5958018 	ldr	r8, [r5, #24]
  3a9e00:	0a00001d 	beq	3a9e7c <_ZN9GS3DStuff4loadEiRi+0xb0>
  3a9e04:	da000008 	ble	3a9e2c <_ZN9GS3DStuff4loadEiRi+0x60>
  3a9e08:	e59f3d9c 	ldr	r3, [pc, #3484]	; 3aabac <_ZN9GS3DStuff4loadEiRi+0xde0>
  3a9e0c:	e2402001 	sub	r2, r0, #1	; 0x1
  3a9e10:	e5919000 	ldr	r9, [r1]
  3a9e14:	e7943003 	ldr	r3, [r4, r3]
  3a9e18:	e793c102 	ldr	ip, [r3, r2, lsl #2]
  3a9e1c:	e089c00c 	add	ip, r9, ip
  3a9e20:	e581c000 	str	ip, [r1]
  3a9e24:	e3a01000 	mov	r1, #0	; 0x0
  3a9e28:	e7831102 	str	r1, [r3, r2, lsl #2]
  3a9e2c:	e3500010 	cmp	r0, #16	; 0x10
  3a9e30:	908ff100 	addls	pc, pc, r0, lsl #2
  3a9e34:	ea00006a 	b	3a9fe4 <_ZN9GS3DStuff4loadEiRi+0x218>
  3a9e38:	ea000010 	b	3a9e80 <_ZN9GS3DStuff4loadEiRi+0xb4>
  3a9e3c:	ea00006c 	b	3a9ff4 <_ZN9GS3DStuff4loadEiRi+0x228>
  3a9e40:	ea000089 	b	3aa06c <_ZN9GS3DStuff4loadEiRi+0x2a0>
  3a9e44:	ea00008f 	b	3aa088 <_ZN9GS3DStuff4loadEiRi+0x2bc>
  3a9e48:	ea0002aa 	b	3aa8f8 <_ZN9GS3DStuff4loadEiRi+0xb2c>
  3a9e4c:	ea000091 	b	3aa098 <_ZN9GS3DStuff4loadEiRi+0x2cc>
  3a9e50:	ea0000fc 	b	3aa248 <_ZN9GS3DStuff4loadEiRi+0x47c>
  3a9e54:	ea000131 	b	3aa320 <_ZN9GS3DStuff4loadEiRi+0x554>
  3a9e58:	ea00016b 	b	3aa40c <_ZN9GS3DStuff4loadEiRi+0x640>
  3a9e5c:	ea0001e8 	b	3aa604 <_ZN9GS3DStuff4loadEiRi+0x838>
  3a9e60:	ea0002a2 	b	3aa8f0 <_ZN9GS3DStuff4loadEiRi+0xb24>
  3a9e64:	ea0001eb 	b	3aa618 <_ZN9GS3DStuff4loadEiRi+0x84c>
  3a9e68:	ea0001ec 	b	3aa620 <_ZN9GS3DStuff4loadEiRi+0x854>
  3a9e6c:	ea0002a3 	b	3aa900 <_ZN9GS3DStuff4loadEiRi+0xb34>
  3a9e70:	ea00022e 	b	3aa730 <_ZN9GS3DStuff4loadEiRi+0x964>
  3a9e74:	ea000245 	b	3aa790 <_ZN9GS3DStuff4loadEiRi+0x9c4>
  3a9e78:	ea00027a 	b	3aa868 <_ZN9GS3DStuff4loadEiRi+0xa9c>
  3a9e7c:	ebff8901 	bl	38c288 <_Z13PrintMemStatsv>
  3a9e80:	e59f1d28 	ldr	r1, [pc, #3368]	; 3aabb0 <_ZN9GS3DStuff4loadEiRi+0xde4>
  3a9e84:	e28d9030 	add	r9, sp, #48	; 0x30
  3a9e88:	e3a02000 	mov	r2, #0	; 0x0
  3a9e8c:	e1a00009 	mov	r0, r9
  3a9e90:	e08f1001 	add	r1, pc, r1
  3a9e94:	e28d6080 	add	r6, sp, #128	; 0x80
  3a9e98:	eb101c69 	bl	7b1044 <_ZN6glitch7collada16CColladaDatabaseC1EPKcPNS0_15CColladaFactoryE>
  3a9e9c:	e28d707c 	add	r7, sp, #124	; 0x7c
  3a9ea0:	ebff9dc8 	bl	3915c8 <_Z14GetVideoDriverv>
  3a9ea4:	e1a05000 	mov	r5, r0
  3a9ea8:	e1a00006 	mov	r0, r6
  3a9eac:	eb01bfcb 	bl	419de0 <_ZSt22__uninitialized_move_aIPN6glitch5scene15SLodSegmentInfoES3_NS0_4core10SAllocatorIS2_LNS0_6memory13E_MEMORY_HINTE0EEEET0_T_SA_S9_RT1_+0x15c8>
  3a9eb0:	e59f3cfc 	ldr	r3, [pc, #3324]	; 3aabb4 <_ZN9GS3DStuff4loadEiRi+0xde8>
  3a9eb4:	e1a00007 	mov	r0, r7
  3a9eb8:	e1a01009 	mov	r1, r9
  3a9ebc:	e1a02005 	mov	r2, r5
  3a9ec0:	e08f3003 	add	r3, pc, r3
  3a9ec4:	e58d6000 	str	r6, [sp]
  3a9ec8:	eb102544 	bl	7b33e0 <_ZNK6glitch7collada16CColladaDatabase15constructEffectEPNS_5video12IVideoDriverEPKcRKN5boost13intrusive_ptrINS0_14CRootSceneNodeEEE>
  3a9ecc:	e59d007c 	ldr	r0, [sp, #124]
  3a9ed0:	e3500000 	cmp	r0, #0	; 0x0
  3a9ed4:	e58d0054 	str	r0, [sp, #84]
  3a9ed8:	01a01000 	moveq	r1, r0
  3a9edc:	0a000001 	beq	3a9ee8 <_ZN9GS3DStuff4loadEiRi+0x11c>
  3a9ee0:	ebff7db4 	bl	3895b8 <_ZN6glitch21intrusive_ptr_add_refEPKNS_21IReferenceCountedBaseE>
  3a9ee4:	e59d1054 	ldr	r1, [sp, #84]
  3a9ee8:	e59f3cc8 	ldr	r3, [pc, #3272]	; 3aabb8 <_ZN9GS3DStuff4loadEiRi+0xdec>
  3a9eec:	e28d0088 	add	r0, sp, #136	; 0x88
  3a9ef0:	e28d5078 	add	r5, sp, #120	; 0x78
  3a9ef4:	e28d8074 	add	r8, sp, #116	; 0x74
  3a9ef8:	e7943003 	ldr	r3, [r4, r3]
  3a9efc:	e5932000 	ldr	r2, [r3]
  3a9f00:	e5831000 	str	r1, [r3]
  3a9f04:	e5202034 	str	r2, [r0, #-52]!
  3a9f08:	eb012b36 	bl	3f4be8 <_ZN5boost13intrusive_ptrIN6glitch5video17CMaterialRendererEED1Ev>
  3a9f0c:	e1a00007 	mov	r0, r7
  3a9f10:	eb012b34 	bl	3f4be8 <_ZN5boost13intrusive_ptrIN6glitch5video17CMaterialRendererEED1Ev>
  3a9f14:	e1a00006 	mov	r0, r6
  3a9f18:	eb012c8d 	bl	3f5154 <_ZN5boost13intrusive_ptrIN6glitch7collada14CRootSceneNodeEED1Ev>
  3a9f1c:	e1a00009 	mov	r0, r9
  3a9f20:	eb101d8d 	bl	7b155c <_ZN6glitch7collada16CColladaDatabaseD1Ev>
  3a9f24:	e59f1c90 	ldr	r1, [pc, #3216]	; 3aabbc <_ZN9GS3DStuff4loadEiRi+0xdf0>
  3a9f28:	e3a02000 	mov	r2, #0	; 0x0
  3a9f2c:	e1a00009 	mov	r0, r9
  3a9f30:	e08f1001 	add	r1, pc, r1
  3a9f34:	eb101c42 	bl	7b1044 <_ZN6glitch7collada16CColladaDatabaseC1EPKcPNS0_15CColladaFactoryE>
  3a9f38:	ebff9da2 	bl	3915c8 <_Z14GetVideoDriverv>
  3a9f3c:	e1a06000 	mov	r6, r0
  3a9f40:	e1a00005 	mov	r0, r5
  3a9f44:	eb01bfa5 	bl	419de0 <_ZSt22__uninitialized_move_aIPN6glitch5scene15SLodSegmentInfoES3_NS0_4core10SAllocatorIS2_LNS0_6memory13E_MEMORY_HINTE0EEEET0_T_SA_S9_RT1_+0x15c8>
  3a9f48:	e59f3c70 	ldr	r3, [pc, #3184]	; 3aabc0 <_ZN9GS3DStuff4loadEiRi+0xdf4>
  3a9f4c:	e1a00008 	mov	r0, r8
  3a9f50:	e1a01009 	mov	r1, r9
  3a9f54:	e1a02006 	mov	r2, r6
  3a9f58:	e08f3003 	add	r3, pc, r3
  3a9f5c:	e58d5000 	str	r5, [sp]
  3a9f60:	eb10251e 	bl	7b33e0 <_ZNK6glitch7collada16CColladaDatabase15constructEffectEPNS_5video12IVideoDriverEPKcRKN5boost13intrusive_ptrINS0_14CRootSceneNodeEEE>
  3a9f64:	e59d0074 	ldr	r0, [sp, #116]
  3a9f68:	e3500000 	cmp	r0, #0	; 0x0
  3a9f6c:	e58d0050 	str	r0, [sp, #80]
  3a9f70:	01a01000 	moveq	r1, r0
  3a9f74:	0a000001 	beq	3a9f80 <_ZN9GS3DStuff4loadEiRi+0x1b4>
  3a9f78:	ebff7d8e 	bl	3895b8 <_ZN6glitch21intrusive_ptr_add_refEPKNS_21IReferenceCountedBaseE>
  3a9f7c:	e59d1050 	ldr	r1, [sp, #80]
  3a9f80:	e59f3c3c 	ldr	r3, [pc, #3132]	; 3aabc4 <_ZN9GS3DStuff4loadEiRi+0xdf8>
  3a9f84:	e28d0088 	add	r0, sp, #136	; 0x88
  3a9f88:	e7943003 	ldr	r3, [r4, r3]
  3a9f8c:	e5932000 	ldr	r2, [r3]
  3a9f90:	e5831000 	str	r1, [r3]
  3a9f94:	e5202038 	str	r2, [r0, #-56]!
  3a9f98:	eb012b12 	bl	3f4be8 <_ZN5boost13intrusive_ptrIN6glitch5video17CMaterialRendererEED1Ev>
  3a9f9c:	e1a00008 	mov	r0, r8
  3a9fa0:	eb012b10 	bl	3f4be8 <_ZN5boost13intrusive_ptrIN6glitch5video17CMaterialRendererEED1Ev>
  3a9fa4:	e1a00005 	mov	r0, r5
  3a9fa8:	eb012c69 	bl	3f5154 <_ZN5boost13intrusive_ptrIN6glitch7collada14CRootSceneNodeEED1Ev>
  3a9fac:	e1a00009 	mov	r0, r9
  3a9fb0:	eb101d69 	bl	7b155c <_ZN6glitch7collada16CColladaDatabaseD1Ev>
  3a9fb4:	ebfff6a8 	bl	3a7a5c <_Z22UpdateFarPlaneDistancev>
  3a9fb8:	eb00ee0a 	bl	3e57e8 <_ZN16SceneNodeManager11getInstanceEv>
  3a9fbc:	eb00ee3c 	bl	3e58b4 <_ZN16SceneNodeManager5setupEv>
  3a9fc0:	e59f3c00 	ldr	r3, [pc, #3072]	; 3aabc8 <_ZN9GS3DStuff4loadEiRi+0xdfc>
  3a9fc4:	e7940003 	ldr	r0, [r4, r3]
  3a9fc8:	eb08bfcc 	bl	5d9f00 <_ZN17GameObjectManager4LoadEv>
  3a9fcc:	e59f1bf8 	ldr	r1, [pc, #3064]	; 3aabcc <_ZN9GS3DStuff4loadEiRi+0xe00>
  3a9fd0:	e3a02001 	mov	r2, #1	; 0x1
  3a9fd4:	e1a03002 	mov	r3, r2
  3a9fd8:	e7941001 	ldr	r1, [r4, r1]
  3a9fdc:	e5c12000 	strb	r2, [r1]
  3a9fe0:	ea000000 	b	3a9fe8 <_ZN9GS3DStuff4loadEiRi+0x21c>
  3a9fe4:	e3a03011 	mov	r3, #17	; 0x11
  3a9fe8:	e1a00003 	mov	r0, r3
  3a9fec:	e28dd08c 	add	sp, sp, #140	; 0x8c
  3a9ff0:	e8bd8ff0 	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
  3a9ff4:	e1a00007 	mov	r0, r7
  3a9ff8:	e3a01002 	mov	r1, #2	; 0x2
  3a9ffc:	e3a02001 	mov	r2, #1	; 0x1
  3aa000:	e5973000 	ldr	r3, [r7]
  3aa004:	e1a0e00f 	mov	lr, pc
  3aa008:	e593f084 	ldr	pc, [r3, #132]
  3aa00c:	e3a01001 	mov	r1, #1	; 0x1
  3aa010:	e1a02001 	mov	r2, r1
  3aa014:	e1a00007 	mov	r0, r7
  3aa018:	e5973000 	ldr	r3, [r7]
  3aa01c:	e1a0e00f 	mov	lr, pc
  3aa020:	e593f084 	ldr	pc, [r3, #132]
  3aa024:	e59730c8 	ldr	r3, [r7, #200]
  3aa028:	e59320c8 	ldr	r2, [r3, #200]
  3aa02c:	e3c22001 	bic	r2, r2, #1	; 0x1
  3aa030:	e58320c8 	str	r2, [r3, #200]
  3aa034:	e595301c 	ldr	r3, [r5, #28]
  3aa038:	e1a00003 	mov	r0, r3
  3aa03c:	e5933000 	ldr	r3, [r3]
  3aa040:	e1a0e00f 	mov	lr, pc
  3aa044:	e593f00c 	ldr	pc, [r3, #12]
  3aa048:	e59f1b80 	ldr	r1, [pc, #2944]	; 3aabd0 <_ZN9GS3DStuff4loadEiRi+0xe04>
  3aa04c:	e3072b04 	movw	r2, #31492	; 0x7b04
  3aa050:	e3a03002 	mov	r3, #2	; 0x2
  3aa054:	e3402001 	movt	r2, #1	; 0x1
  3aa058:	e7941001 	ldr	r1, [r4, r1]
  3aa05c:	e5810000 	str	r0, [r1]
  3aa060:	e3a01064 	mov	r1, #100	; 0x64
  3aa064:	e7861002 	str	r1, [r6, r2]
  3aa068:	eaffffde 	b	3a9fe8 <_ZN9GS3DStuff4loadEiRi+0x21c>
  3aa06c:	e59f3b60 	ldr	r3, [pc, #2912]	; 3aabd4 <_ZN9GS3DStuff4loadEiRi+0xe08>
  3aa070:	e59f1b60 	ldr	r1, [pc, #2912]	; 3aabd8 <_ZN9GS3DStuff4loadEiRi+0xe0c>
  3aa074:	e7940003 	ldr	r0, [r4, r3]
  3aa078:	e08f1001 	add	r1, pc, r1
  3aa07c:	eb01105f 	bl	3ee200 <_ZN5World4LoadEPKc>
  3aa080:	e3a03003 	mov	r3, #3	; 0x3
  3aa084:	eaffffd7 	b	3a9fe8 <_ZN9GS3DStuff4loadEiRi+0x21c>
  3aa088:	eb09ba3b 	bl	61897c <_ZN7Vehicle9InitPoolsEv>
  3aa08c:	ebfff784 	bl	3a7ea4 <_Z15PreloadTexturesv>
  3aa090:	e3a03004 	mov	r3, #4	; 0x4
  3aa094:	eaffffd3 	b	3a9fe8 <_ZN9GS3DStuff4loadEiRi+0x21c>
  3aa098:	eb055d41 	bl	5015a4 <_ZN13CameraManager11getInstanceEv>
  3aa09c:	eb055d40 	bl	5015a4 <_ZN13CameraManager11getInstanceEv>
  3aa0a0:	eb0567c4 	bl	503fb8 <_ZNK13CameraManager9getCameraEv>
  3aa0a4:	e5903000 	ldr	r3, [r0]
  3aa0a8:	e1a06000 	mov	r6, r0
  3aa0ac:	e593512c 	ldr	r5, [r3, #300]
  3aa0b0:	ebfff6f5 	bl	3a7c8c <_Z24GetHiResFarPlaneDistancev>
  3aa0b4:	e1a01000 	mov	r1, r0
  3aa0b8:	e1a00006 	mov	r0, r6
  3aa0bc:	e12fff35 	blx	r5
  3aa0c0:	ebff8870 	bl	38c288 <_Z13PrintMemStatsv>
  3aa0c4:	e59f3b10 	ldr	r3, [pc, #2832]	; 3aabdc <_ZN9GS3DStuff4loadEiRi+0xe10>
  3aa0c8:	e7945003 	ldr	r5, [r4, r3]
  3aa0cc:	e5956000 	ldr	r6, [r5]
  3aa0d0:	e2166001 	ands	r6, r6, #1	; 0x1
  3aa0d4:	0a00024d 	beq	3aaa10 <_ZN9GS3DStuff4loadEiRi+0xc44>
  3aa0d8:	e59f7b00 	ldr	r7, [pc, #2816]	; 3aabe0 <_ZN9GS3DStuff4loadEiRi+0xe14>
  3aa0dc:	e59f6b00 	ldr	r6, [pc, #2816]	; 3aabe4 <_ZN9GS3DStuff4loadEiRi+0xe18>
  3aa0e0:	e28d5070 	add	r5, sp, #112	; 0x70
  3aa0e4:	e59f1afc 	ldr	r1, [pc, #2812]	; 3aabe8 <_ZN9GS3DStuff4loadEiRi+0xe1c>
  3aa0e8:	e1a00005 	mov	r0, r5
  3aa0ec:	e7942007 	ldr	r2, [r4, r7]
  3aa0f0:	e08f1001 	add	r1, pc, r1
  3aa0f4:	ebff9c7b 	bl	3912e8 <_Z14ConstructScenePKcPN6glitch7collada15CColladaFactoryE>
  3aa0f8:	e7947006 	ldr	r7, [r4, r6]
  3aa0fc:	e1a01005 	mov	r1, r5
  3aa100:	e1a00007 	mov	r0, r7
  3aa104:	eb013132 	bl	3f65d4 <_ZN5boost13intrusive_ptrIN6glitch5scene10ISceneNodeEEaSERKS4_>
  3aa108:	e1a00005 	mov	r0, r5
  3aa10c:	eb012aeb 	bl	3f4cc0 <_ZN5boost13intrusive_ptrIN6glitch5scene10ISceneNodeEED1Ev>
  3aa110:	e5973000 	ldr	r3, [r7]
  3aa114:	e3530000 	cmp	r3, #0	; 0x0
  3aa118:	0a000252 	beq	3aaa68 <_ZN9GS3DStuff4loadEiRi+0xc9c>
  3aa11c:	e59f3ab0 	ldr	r3, [pc, #2736]	; 3aabd4 <_ZN9GS3DStuff4loadEiRi+0xe08>
  3aa120:	e7940003 	ldr	r0, [r4, r3]
  3aa124:	e58d3020 	str	r3, [sp, #32]
  3aa128:	eb011032 	bl	3ee1f8 <_ZN5World13GetObjectRootEv>
  3aa12c:	e1a01007 	mov	r1, r7
  3aa130:	e5903000 	ldr	r3, [r0]
  3aa134:	e1a0e00f 	mov	lr, pc
  3aa138:	e593f070 	ldr	pc, [r3, #112]
  3aa13c:	e7940006 	ldr	r0, [r4, r6]
  3aa140:	e3a05000 	mov	r5, #0	; 0x0
  3aa144:	e28db044 	add	fp, sp, #68	; 0x44
  3aa148:	e58d5044 	str	r5, [sp, #68]
  3aa14c:	e58d5048 	str	r5, [sp, #72]
  3aa150:	e58d504c 	str	r5, [sp, #76]
  3aa154:	eb012ac7 	bl	3f4c78 <_ZNK5boost13intrusive_ptrIN6glitch5scene10ISceneNodeEEptEv>
  3aa158:	e3061164 	movw	r1, #24932	; 0x6164
  3aa15c:	e1a0200b 	mov	r2, fp
  3aa160:	e3461d65 	movt	r1, #28005	; 0x6d65
  3aa164:	eb0bba31 	bl	698a30 <_ZN6glitch5scene10ISceneNode21getSceneNodesFromTypeENS0_17E_SCENE_NODE_TYPEERSt6vectorIN5boost13intrusive_ptrIS1_EENS_4core10SAllocatorIS6_LNS_6memory13E_MEMORY_HINTE0EEEE>
  3aa168:	e59d6044 	ldr	r6, [sp, #68]
  3aa16c:	e59d3048 	ldr	r3, [sp, #72]
  3aa170:	e0663003 	rsb	r3, r6, r3
  3aa174:	e1b03123 	lsrs	r3, r3, #2
  3aa178:	0a000251 	beq	3aaac4 <_ZN9GS3DStuff4loadEiRi+0xcf8>
  3aa17c:	e59f3a68 	ldr	r3, [pc, #2664]	; 3aabec <_ZN9GS3DStuff4loadEiRi+0xe20>
  3aa180:	e1a07004 	mov	r7, r4
  3aa184:	e59faa64 	ldr	sl, [pc, #2660]	; 3aabf0 <_ZN9GS3DStuff4loadEiRi+0xe24>
  3aa188:	e08f3003 	add	r3, pc, r3
  3aa18c:	e58d3014 	str	r3, [sp, #20]
  3aa190:	e59f3a5c 	ldr	r3, [pc, #2652]	; 3aabf4 <_ZN9GS3DStuff4loadEiRi+0xe28>
  3aa194:	e08fa00a 	add	sl, pc, sl
  3aa198:	e59f9a58 	ldr	r9, [pc, #2648]	; 3aabf8 <_ZN9GS3DStuff4loadEiRi+0xe2c>
  3aa19c:	e59f8a58 	ldr	r8, [pc, #2648]	; 3aabfc <_ZN9GS3DStuff4loadEiRi+0xe30>
  3aa1a0:	e58d301c 	str	r3, [sp, #28]
  3aa1a4:	e08f9009 	add	r9, pc, r9
  3aa1a8:	e59f3a50 	ldr	r3, [pc, #2640]	; 3aac00 <_ZN9GS3DStuff4loadEiRi+0xe34>
  3aa1ac:	e08f3003 	add	r3, pc, r3
  3aa1b0:	e58d3018 	str	r3, [sp, #24]
  3aa1b4:	ea00000e 	b	3aa1f4 <_ZN9GS3DStuff4loadEiRi+0x428>
  3aa1b8:	e59d6044 	ldr	r6, [sp, #68]
  3aa1bc:	e7963004 	ldr	r3, [r6, r4]
  3aa1c0:	e3530000 	cmp	r3, #0	; 0x0
  3aa1c4:	0a000315 	beq	3aae20 <_ZN9GS3DStuff4loadEiRi+0x1054>
  3aa1c8:	e1a00003 	mov	r0, r3
  3aa1cc:	e3e01096 	mvn	r1, #150	; 0x96
  3aa1d0:	e5933000 	ldr	r3, [r3]
  3aa1d4:	e1a0e00f 	mov	lr, pc
  3aa1d8:	e593f0d4 	ldr	pc, [r3, #212]
  3aa1dc:	e59d6044 	ldr	r6, [sp, #68]
  3aa1e0:	e2855001 	add	r5, r5, #1	; 0x1
  3aa1e4:	e59d3048 	ldr	r3, [sp, #72]
  3aa1e8:	e0663003 	rsb	r3, r6, r3
  3aa1ec:	e1550143 	cmp	r5, r3, asr #2
  3aa1f0:	2a000232 	bcs	3aaac0 <_ZN9GS3DStuff4loadEiRi+0xcf4>
  3aa1f4:	e7963105 	ldr	r3, [r6, r5, lsl #2]
  3aa1f8:	e1a04105 	lsl	r4, r5, #2
  3aa1fc:	e3530000 	cmp	r3, #0	; 0x0
  3aa200:	0a000227 	beq	3aaaa4 <_ZN9GS3DStuff4loadEiRi+0xcd8>
  3aa204:	e59330d8 	ldr	r3, [r3, #216]
  3aa208:	e1a00003 	mov	r0, r3
  3aa20c:	e5933000 	ldr	r3, [r3]
  3aa210:	e1a0e00f 	mov	lr, pc
  3aa214:	e593f038 	ldr	pc, [r3, #56]
  3aa218:	e08f1008 	add	r1, pc, r8
  3aa21c:	ebff1c36 	bl	3712fc <_ZN3glf11GlobalsBaseD1Ev-0x24c>
  3aa220:	e3500000 	cmp	r0, #0	; 0x0
  3aa224:	1affffe3 	bne	3aa1b8 <_ZN9GS3DStuff4loadEiRi+0x3ec>
  3aa228:	e59d0044 	ldr	r0, [sp, #68]
  3aa22c:	e0800004 	add	r0, r0, r4
  3aa230:	eb012a90 	bl	3f4c78 <_ZNK5boost13intrusive_ptrIN6glitch5scene10ISceneNodeEEptEv>
  3aa234:	e3e01095 	mvn	r1, #149	; 0x95
  3aa238:	e5903000 	ldr	r3, [r0]
  3aa23c:	e1a0e00f 	mov	lr, pc
  3aa240:	e593f0d4 	ldr	pc, [r3, #212]
  3aa244:	eaffffe4 	b	3aa1dc <_ZN9GS3DStuff4loadEiRi+0x410>
  3aa248:	eb059ab4 	bl	510d20 <_ZN13LightsManager11GetInstanceEv>
  3aa24c:	e28d5044 	add	r5, sp, #68	; 0x44
  3aa250:	eb05a157 	bl	5127b4 <_ZN19SunOcclusionManager11GetInstanceEv>
  3aa254:	e59f19a8 	ldr	r1, [pc, #2472]	; 3aac04 <_ZN9GS3DStuff4loadEiRi+0xe38>
  3aa258:	e08f1001 	add	r1, pc, r1
  3aa25c:	eb05a1a2 	bl	5128ec <_ZN19SunOcclusionManager4LoadEPKc>
  3aa260:	ebff9cdc 	bl	3915d8 <_Z17GetTextureManagerv>
  3aa264:	e59f299c 	ldr	r2, [pc, #2460]	; 3aac08 <_ZN9GS3DStuff4loadEiRi+0xe3c>
  3aa268:	e3a03000 	mov	r3, #0	; 0x0
  3aa26c:	e08f2002 	add	r2, pc, r2
  3aa270:	e1a01000 	mov	r1, r0
  3aa274:	e1a00005 	mov	r0, r5
  3aa278:	eb0eb811 	bl	7582c4 <_ZN6glitch5video15CTextureManager10getTextureEPKcS3_>
  3aa27c:	ebff9cd1 	bl	3915c8 <_Z14GetVideoDriverv>
  3aa280:	e59060d0 	ldr	r6, [r0, #208]
  3aa284:	ebff9ccf 	bl	3915c8 <_Z14GetVideoDriverv>
  3aa288:	e59f197c 	ldr	r1, [pc, #2428]	; 3aac0c <_ZN9GS3DStuff4loadEiRi+0xe40>
  3aa28c:	e08f1001 	add	r1, pc, r1
  3aa290:	e59000d0 	ldr	r0, [r0, #208]
  3aa294:	eb0a33be 	bl	637194 <_ZNK6glitch4core6detail15SIDedCollectionINS_5video19SShaderParameterDefEtLb0ENS3_6detail30globalmaterialparametermanager10SPropetiesENS6_12SValueTraitsEE5getIdEPKc>
  3aa298:	e3a02000 	mov	r2, #0	; 0x0
  3aa29c:	e1a03005 	mov	r3, r5
  3aa2a0:	e1a01000 	mov	r1, r0
  3aa2a4:	e1a00006 	mov	r0, r6
  3aa2a8:	eb0a459a 	bl	63b918 <_ZN6glitch5video6detail19IMaterialParametersINS0_31CGlobalMaterialParameterManagerENS1_30globalmaterialparametermanager10SEmptyBaseEE12setParameterIN5boost13intrusive_ptrINS0_8ITextureEEEEENS8_9enable_ifINS1_36SIsValidSetMaterialParamaterOverloadIT_EEbE4typeEtjRKSE_>
  3aa2ac:	e59f395c 	ldr	r3, [pc, #2396]	; 3aac10 <_ZN9GS3DStuff4loadEiRi+0xe44>
  3aa2b0:	e3002000 	movw	r2, #0	; 0x0
  3aa2b4:	e3a01c01 	mov	r1, #256	; 0x100
  3aa2b8:	e34420a0 	movt	r2, #16544	; 0x40a0
  3aa2bc:	e3a00001 	mov	r0, #1	; 0x1
  3aa2c0:	e7944003 	ldr	r4, [r4, r3]
  3aa2c4:	e59f3948 	ldr	r3, [pc, #2376]	; 3aac14 <_ZN9GS3DStuff4loadEiRi+0xe48>
  3aa2c8:	e58d0000 	str	r0, [sp]
  3aa2cc:	e1a00004 	mov	r0, r4
  3aa2d0:	e08f3003 	add	r3, pc, r3
  3aa2d4:	eb003b8f 	bl	3b9118 <_ZN9GS3DStuff15generateSpecLUTERN5boost13intrusive_ptrIN6glitch5video8ITextureEEEifPKcb>
  3aa2d8:	ebff9cba 	bl	3915c8 <_Z14GetVideoDriverv>
  3aa2dc:	e59060d0 	ldr	r6, [r0, #208]
  3aa2e0:	ebff9cb8 	bl	3915c8 <_Z14GetVideoDriverv>
  3aa2e4:	e59f192c 	ldr	r1, [pc, #2348]	; 3aac18 <_ZN9GS3DStuff4loadEiRi+0xe4c>
  3aa2e8:	e08f1001 	add	r1, pc, r1
  3aa2ec:	e59000d0 	ldr	r0, [r0, #208]
  3aa2f0:	eb0a33a7 	bl	637194 <_ZNK6glitch4core6detail15SIDedCollectionINS_5video19SShaderParameterDefEtLb0ENS3_6detail30globalmaterialparametermanager10SPropetiesENS6_12SValueTraitsEE5getIdEPKc>
  3aa2f4:	e1a03004 	mov	r3, r4
  3aa2f8:	e3a02000 	mov	r2, #0	; 0x0
  3aa2fc:	e1a01000 	mov	r1, r0
  3aa300:	e1a00006 	mov	r0, r6
  3aa304:	eb0a4583 	bl	63b918 <_ZN6glitch5video6detail19IMaterialParametersINS0_31CGlobalMaterialParameterManagerENS1_30globalmaterialparametermanager10SEmptyBaseEE12setParameterIN5boost13intrusive_ptrINS0_8ITextureEEEEENS8_9enable_ifINS1_36SIsValidSetMaterialParamaterOverloadIT_EEbE4typeEtjRKSE_>
  3aa308:	eb003b63 	bl	3b909c <_ZN9GS3DStuff18UpdateGroundShaderEv>
  3aa30c:	eb003b73 	bl	3b90e0 <_ZN9GS3DStuff17UpdateSpecFactorsEv>
  3aa310:	e1a00005 	mov	r0, r5
  3aa314:	eb0129a4 	bl	3f49ac <_ZN5boost13intrusive_ptrIN6glitch5video8ITextureEED1Ev>
  3aa318:	e3a03007 	mov	r3, #7	; 0x7
  3aa31c:	eaffff31 	b	3a9fe8 <_ZN9GS3DStuff4loadEiRi+0x21c>
  3aa320:	e59f38f4 	ldr	r3, [pc, #2292]	; 3aac1c <_ZN9GS3DStuff4loadEiRi+0xe50>
  3aa324:	e28d6064 	add	r6, sp, #100	; 0x64
  3aa328:	e59f18f0 	ldr	r1, [pc, #2288]	; 3aac20 <_ZN9GS3DStuff4loadEiRi+0xe54>
  3aa32c:	e28db044 	add	fp, sp, #68	; 0x44
  3aa330:	e1a0200b 	mov	r2, fp
  3aa334:	e1a00006 	mov	r0, r6
  3aa338:	e7943003 	ldr	r3, [r4, r3]
  3aa33c:	e08f1001 	add	r1, pc, r1
  3aa340:	e28d5060 	add	r5, sp, #96	; 0x60
  3aa344:	e2833008 	add	r3, r3, #8	; 0x8
  3aa348:	e58d3044 	str	r3, [sp, #68]
  3aa34c:	ebff9be5 	bl	3912e8 <_Z14ConstructScenePKcPN6glitch7collada15CColladaFactoryE>
  3aa350:	e59f38cc 	ldr	r3, [pc, #2252]	; 3aac24 <_ZN9GS3DStuff4loadEiRi+0xe58>
  3aa354:	e1a01006 	mov	r1, r6
  3aa358:	e7947003 	ldr	r7, [r4, r3]
  3aa35c:	e1a00007 	mov	r0, r7
  3aa360:	eb01309b 	bl	3f65d4 <_ZN5boost13intrusive_ptrIN6glitch5scene10ISceneNodeEEaSERKS4_>
  3aa364:	e1a00006 	mov	r0, r6
  3aa368:	eb012a54 	bl	3f4cc0 <_ZN5boost13intrusive_ptrIN6glitch5scene10ISceneNodeEED1Ev>
  3aa36c:	e59f18b4 	ldr	r1, [pc, #2228]	; 3aac28 <_ZN9GS3DStuff4loadEiRi+0xe5c>
  3aa370:	e1a0200b 	mov	r2, fp
  3aa374:	e1a00005 	mov	r0, r5
  3aa378:	e08f1001 	add	r1, pc, r1
  3aa37c:	ebff9bd9 	bl	3912e8 <_Z14ConstructScenePKcPN6glitch7collada15CColladaFactoryE>
  3aa380:	e59f38a4 	ldr	r3, [pc, #2212]	; 3aac2c <_ZN9GS3DStuff4loadEiRi+0xe60>
  3aa384:	e1a01005 	mov	r1, r5
  3aa388:	e7944003 	ldr	r4, [r4, r3]
  3aa38c:	e1a00004 	mov	r0, r4
  3aa390:	eb01308f 	bl	3f65d4 <_ZN5boost13intrusive_ptrIN6glitch5scene10ISceneNodeEEaSERKS4_>
  3aa394:	e1a00005 	mov	r0, r5
  3aa398:	eb012a48 	bl	3f4cc0 <_ZN5boost13intrusive_ptrIN6glitch5scene10ISceneNodeEED1Ev>
  3aa39c:	e5973000 	ldr	r3, [r7]
  3aa3a0:	e3530000 	cmp	r3, #0	; 0x0
  3aa3a4:	0a000014 	beq	3aa3fc <_ZN9GS3DStuff4loadEiRi+0x630>
  3aa3a8:	e1a01007 	mov	r1, r7
  3aa3ac:	e1a00008 	mov	r0, r8
  3aa3b0:	eb02ff8a 	bl	46a1e0 <_ZN19CCustomSceneManager13setLowResCityERKN5boost13intrusive_ptrIN6glitch5scene10ISceneNodeEEE>
  3aa3b4:	e1a00008 	mov	r0, r8
  3aa3b8:	eb030003 	bl	46a3cc <_ZN19CCustomSceneManager25getLowResCitySceneManagerEv>
  3aa3bc:	e1a05000 	mov	r5, r0
  3aa3c0:	eb02fcd2 	bl	469710 <_Z17GetLowResFarPlanev>
  3aa3c4:	e1a01000 	mov	r1, r0
  3aa3c8:	e1a00005 	mov	r0, r5
  3aa3cc:	eb02fdd6 	bl	469b2c <_ZN23CLowResCitySceneManager11setFarPlaneEf>
  3aa3d0:	e5943000 	ldr	r3, [r4]
  3aa3d4:	e3530000 	cmp	r3, #0	; 0x0
  3aa3d8:	0a000007 	beq	3aa3fc <_ZN9GS3DStuff4loadEiRi+0x630>
  3aa3dc:	e1a00008 	mov	r0, r8
  3aa3e0:	eb02fff9 	bl	46a3cc <_ZN19CCustomSceneManager25getLowResCitySceneManagerEv>
  3aa3e4:	e2800004 	add	r0, r0, #4	; 0x4
  3aa3e8:	eb012a22 	bl	3f4c78 <_ZNK5boost13intrusive_ptrIN6glitch5scene10ISceneNodeEEptEv>
  3aa3ec:	e1a01004 	mov	r1, r4
  3aa3f0:	e5903000 	ldr	r3, [r0]
  3aa3f4:	e1a0e00f 	mov	lr, pc
  3aa3f8:	e593f070 	ldr	pc, [r3, #112]
  3aa3fc:	e1a0000b 	mov	r0, fp
  3aa400:	ebff9aec 	bl	390fb8 <_ZN20CCustomLowResFactoryD1Ev>
  3aa404:	e3a03008 	mov	r3, #8	; 0x8
  3aa408:	eafffef6 	b	3a9fe8 <_ZN9GS3DStuff4loadEiRi+0x21c>
  3aa40c:	e59f181c 	ldr	r1, [pc, #2076]	; 3aac30 <_ZN9GS3DStuff4loadEiRi+0xe64>
  3aa410:	e28d5030 	add	r5, sp, #48	; 0x30
  3aa414:	e3a02001 	mov	r2, #1	; 0x1
  3aa418:	e1a00005 	mov	r0, r5
  3aa41c:	e08f1001 	add	r1, pc, r1
  3aa420:	e3a06000 	mov	r6, #0	; 0x0
  3aa424:	ebff9c0d 	bl	391460 <_ZN10TimedScopeC1EPKcb>
  3aa428:	e59f1804 	ldr	r1, [pc, #2052]	; 3aac34 <_ZN9GS3DStuff4loadEiRi+0xe68>
  3aa42c:	e3002781 	movw	r2, #1921	; 0x781
  3aa430:	e3a03001 	mov	r3, #1	; 0x1
  3aa434:	e08f1001 	add	r1, pc, r1
  3aa438:	e3a00038 	mov	r0, #56	; 0x38
  3aa43c:	ebff879a 	bl	38c2ac <_Z11CustomAllocjPKcii>
  3aa440:	e1a07000 	mov	r7, r0
  3aa444:	eb037b72 	bl	489214 <_ZN10EnvZoneMgrC1Ev>
  3aa448:	e59f37e8 	ldr	r3, [pc, #2024]	; 3aac38 <_ZN9GS3DStuff4loadEiRi+0xe6c>
  3aa44c:	e7943003 	ldr	r3, [r4, r3]
  3aa450:	e5837000 	str	r7, [r3]
  3aa454:	eb037b33 	bl	489128 <_ZN10EnvZoneMgr3GetEv>
  3aa458:	eb037d3d 	bl	489954 <_ZN10EnvZoneMgr17StartAmbientSoundEv>
  3aa45c:	e1a00005 	mov	r0, r5
  3aa460:	ebff9c1c 	bl	3914d8 <_ZN10TimedScopeD1Ev>
  3aa464:	e59f17d0 	ldr	r1, [pc, #2000]	; 3aac3c <_ZN9GS3DStuff4loadEiRi+0xe70>
  3aa468:	e3a02001 	mov	r2, #1	; 0x1
  3aa46c:	e1a00005 	mov	r0, r5
  3aa470:	e08f1001 	add	r1, pc, r1
  3aa474:	ebff9bf9 	bl	391460 <_ZN10TimedScopeC1EPKcb>
  3aa478:	ebff9a69 	bl	390e24 <_ZN13WeaponManager11getInstanceEv>
  3aa47c:	eb0282e5 	bl	44b018 <_ZN13WeaponManager4initEv>
  3aa480:	e1a00005 	mov	r0, r5
  3aa484:	ebff9c13 	bl	3914d8 <_ZN10TimedScopeD1Ev>
  3aa488:	e59f17b0 	ldr	r1, [pc, #1968]	; 3aac40 <_ZN9GS3DStuff4loadEiRi+0xe74>
  3aa48c:	e3a02001 	mov	r2, #1	; 0x1
  3aa490:	e1a00005 	mov	r0, r5
  3aa494:	e08f1001 	add	r1, pc, r1
  3aa498:	ebff9bf0 	bl	391460 <_ZN10TimedScopeC1EPKcb>
  3aa49c:	eb02978d 	bl	4502d8 <_ZN15BehaviorManager5setupEv>
  3aa4a0:	eb070f78 	bl	56e288 <_ZN9Character18loadAnimationFilesEv>
  3aa4a4:	e1a00005 	mov	r0, r5
  3aa4a8:	ebff9c0a 	bl	3914d8 <_ZN10TimedScopeD1Ev>
  3aa4ac:	e59f1714 	ldr	r1, [pc, #1812]	; 3aabc8 <_ZN9GS3DStuff4loadEiRi+0xdfc>
  3aa4b0:	e59f378c 	ldr	r3, [pc, #1932]	; 3aac44 <_ZN9GS3DStuff4loadEiRi+0xe78>
  3aa4b4:	e3a02001 	mov	r2, #1	; 0x1
  3aa4b8:	e1a00005 	mov	r0, r5
  3aa4bc:	e794c001 	ldr	ip, [r4, r1]
  3aa4c0:	e7943003 	ldr	r3, [r4, r3]
  3aa4c4:	e59f177c 	ldr	r1, [pc, #1916]	; 3aac48 <_ZN9GS3DStuff4loadEiRi+0xe7c>
  3aa4c8:	e583c000 	str	ip, [r3]
  3aa4cc:	e08f1001 	add	r1, pc, r1
  3aa4d0:	ebff9be2 	bl	391460 <_ZN10TimedScopeC1EPKcb>
  3aa4d4:	e59f36f8 	ldr	r3, [pc, #1784]	; 3aabd4 <_ZN9GS3DStuff4loadEiRi+0xe08>
  3aa4d8:	e7947003 	ldr	r7, [r4, r3]
  3aa4dc:	e1a00007 	mov	r0, r7
  3aa4e0:	eb011644 	bl	3efdf8 <_ZN5World13LoadLocationsEv>
  3aa4e4:	e1a00005 	mov	r0, r5
  3aa4e8:	ebff9bfa 	bl	3914d8 <_ZN10TimedScopeD1Ev>
  3aa4ec:	e59f1758 	ldr	r1, [pc, #1880]	; 3aac4c <_ZN9GS3DStuff4loadEiRi+0xe80>
  3aa4f0:	e3a02001 	mov	r2, #1	; 0x1
  3aa4f4:	e1a00005 	mov	r0, r5
  3aa4f8:	e08f1001 	add	r1, pc, r1
  3aa4fc:	ebff9bd7 	bl	391460 <_ZN10TimedScopeC1EPKcb>
  3aa500:	e1a00007 	mov	r0, r7
  3aa504:	eb0115d8 	bl	3efc6c <_ZN5World12LoadGameplayEv>
  3aa508:	e1a00005 	mov	r0, r5
  3aa50c:	ebff9bf1 	bl	3914d8 <_ZN10TimedScopeD1Ev>
  3aa510:	e59f1738 	ldr	r1, [pc, #1848]	; 3aac50 <_ZN9GS3DStuff4loadEiRi+0xe84>
  3aa514:	e3a02001 	mov	r2, #1	; 0x1
  3aa518:	e1a00005 	mov	r0, r5
  3aa51c:	e08f1001 	add	r1, pc, r1
  3aa520:	ebff9bce 	bl	391460 <_ZN10TimedScopeC1EPKcb>
  3aa524:	e59f3728 	ldr	r3, [pc, #1832]	; 3aac54 <_ZN9GS3DStuff4loadEiRi+0xe88>
  3aa528:	e7940003 	ldr	r0, [r4, r3]
  3aa52c:	eb044a92 	bl	4bcf7c <_ZN8SpawnMgr23CreateAllSpawnInstancesEv>
  3aa530:	e1a00005 	mov	r0, r5
  3aa534:	ebff9be7 	bl	3914d8 <_ZN10TimedScopeD1Ev>
  3aa538:	e59f1718 	ldr	r1, [pc, #1816]	; 3aac58 <_ZN9GS3DStuff4loadEiRi+0xe8c>
  3aa53c:	e3a02001 	mov	r2, #1	; 0x1
  3aa540:	e1a00005 	mov	r0, r5
  3aa544:	e08f1001 	add	r1, pc, r1
  3aa548:	ebff9bc4 	bl	391460 <_ZN10TimedScopeC1EPKcb>
  3aa54c:	eb034946 	bl	47ca6c <_ZN18SideMissionManager4initEv>
  3aa550:	e1a00005 	mov	r0, r5
  3aa554:	ebff9bdf 	bl	3914d8 <_ZN10TimedScopeD1Ev>
  3aa558:	e59f16fc 	ldr	r1, [pc, #1788]	; 3aac5c <_ZN9GS3DStuff4loadEiRi+0xe90>
  3aa55c:	e3a02001 	mov	r2, #1	; 0x1
  3aa560:	e1a00005 	mov	r0, r5
  3aa564:	e08f1001 	add	r1, pc, r1
  3aa568:	ebff9bbc 	bl	391460 <_ZN10TimedScopeC1EPKcb>
  3aa56c:	ebff99ab 	bl	390c20 <_ZN13ScriptManager11getInstanceEv>
  3aa570:	eb06a741 	bl	55427c <_ZN13ScriptManager15loadScriptNamesEv>
  3aa574:	ebfff09e 	bl	3a67f4 <_ZN22RandomEncounterManager11getInstanceEv>
  3aa578:	eb035ca6 	bl	481818 <_ZN22RandomEncounterManager4initEv>
  3aa57c:	eb040f0c 	bl	4ae1b4 <_ZN16JumpParentMarker4InitEv>
  3aa580:	e1a00005 	mov	r0, r5
  3aa584:	ebff9bd3 	bl	3914d8 <_ZN10TimedScopeD1Ev>
  3aa588:	e59f16d0 	ldr	r1, [pc, #1744]	; 3aac60 <_ZN9GS3DStuff4loadEiRi+0xe94>
  3aa58c:	e3a02001 	mov	r2, #1	; 0x1
  3aa590:	e1a00005 	mov	r0, r5
  3aa594:	e08f1001 	add	r1, pc, r1
  3aa598:	ebff9bb0 	bl	391460 <_ZN10TimedScopeC1EPKcb>
  3aa59c:	e59f36c0 	ldr	r3, [pc, #1728]	; 3aac64 <_ZN9GS3DStuff4loadEiRi+0xe98>
  3aa5a0:	e3002000 	movw	r2, #0	; 0x0
  3aa5a4:	e3a01c01 	mov	r1, #256	; 0x100
  3aa5a8:	e34420c0 	movt	r2, #16576	; 0x40c0
  3aa5ac:	e58d6000 	str	r6, [sp]
  3aa5b0:	e7944003 	ldr	r4, [r4, r3]
  3aa5b4:	e59f36ac 	ldr	r3, [pc, #1708]	; 3aac68 <_ZN9GS3DStuff4loadEiRi+0xe9c>
  3aa5b8:	e1a00004 	mov	r0, r4
  3aa5bc:	e08f3003 	add	r3, pc, r3
  3aa5c0:	eb003ad4 	bl	3b9118 <_ZN9GS3DStuff15generateSpecLUTERN5boost13intrusive_ptrIN6glitch5video8ITextureEEEifPKcb>
  3aa5c4:	ebff9bff 	bl	3915c8 <_Z14GetVideoDriverv>
  3aa5c8:	e59070d0 	ldr	r7, [r0, #208]
  3aa5cc:	ebff9bfd 	bl	3915c8 <_Z14GetVideoDriverv>
  3aa5d0:	e59f1694 	ldr	r1, [pc, #1684]	; 3aac6c <_ZN9GS3DStuff4loadEiRi+0xea0>
  3aa5d4:	e08f1001 	add	r1, pc, r1
  3aa5d8:	e59000d0 	ldr	r0, [r0, #208]
  3aa5dc:	eb0a32ec 	bl	637194 <_ZNK6glitch4core6detail15SIDedCollectionINS_5video19SShaderParameterDefEtLb0ENS3_6detail30globalmaterialparametermanager10SPropetiesENS6_12SValueTraitsEE5getIdEPKc>
  3aa5e0:	e1a03004 	mov	r3, r4
  3aa5e4:	e1a02006 	mov	r2, r6
  3aa5e8:	e1a01000 	mov	r1, r0
  3aa5ec:	e1a00007 	mov	r0, r7
  3aa5f0:	eb0a44c8 	bl	63b918 <_ZN6glitch5video6detail19IMaterialParametersINS0_31CGlobalMaterialParameterManagerENS1_30globalmaterialparametermanager10SEmptyBaseEE12setParameterIN5boost13intrusive_ptrINS0_8ITextureEEEEENS8_9enable_ifINS1_36SIsValidSetMaterialParamaterOverloadIT_EEbE4typeEtjRKSE_>
  3aa5f4:	e1a00005 	mov	r0, r5
  3aa5f8:	ebff9bb6 	bl	3914d8 <_ZN10TimedScopeD1Ev>
  3aa5fc:	e3a03009 	mov	r3, #9	; 0x9
  3aa600:	eafffe78 	b	3a9fe8 <_ZN9GS3DStuff4loadEiRi+0x21c>
  3aa604:	e59f3648 	ldr	r3, [pc, #1608]	; 3aac54 <_ZN9GS3DStuff4loadEiRi+0xe88>
  3aa608:	e7940003 	ldr	r0, [r4, r3]
  3aa60c:	eb044c3d 	bl	4bd708 <_ZN8SpawnMgr11PostLoadAllEv>
  3aa610:	e3a0300a 	mov	r3, #10	; 0xa
  3aa614:	eafffe73 	b	3a9fe8 <_ZN9GS3DStuff4loadEiRi+0x21c>
  3aa618:	e3a0300c 	mov	r3, #12	; 0xc
  3aa61c:	eafffe71 	b	3a9fe8 <_ZN9GS3DStuff4loadEiRi+0x21c>
  3aa620:	eb055bdf 	bl	5015a4 <_ZN13CameraManager11getInstanceEv>
  3aa624:	e59f2644 	ldr	r2, [pc, #1604]	; 3aac70 <_ZN9GS3DStuff4loadEiRi+0xea4>
  3aa628:	e3a06000 	mov	r6, #0	; 0x0
  3aa62c:	e3a03000 	mov	r3, #0	; 0x0
  3aa630:	e1a01006 	mov	r1, r6
  3aa634:	e58d6000 	str	r6, [sp]
  3aa638:	e7945002 	ldr	r5, [r4, r2]
  3aa63c:	e28d705c 	add	r7, sp, #92	; 0x5c
  3aa640:	e5952000 	ldr	r2, [r5]
  3aa644:	eb055f1d 	bl	5022c0 <_ZN13CameraManager9enterModeEiP11LevelObjectfi>
  3aa648:	e3a00002 	mov	r0, #2	; 0x2
  3aa64c:	eb003726 	bl	3b82ec <_ZN9GS3DStuff14SwitchLocationEi>
  3aa650:	e3a00002 	mov	r0, #2	; 0x2
  3aa654:	eb022655 	bl	433fb0 <_ZN3Map6getMapEi>
  3aa658:	eb0221e2 	bl	432de8 <_ZN3Map7initMapEPS_>
  3aa65c:	ebff996f 	bl	390c20 <_ZN13ScriptManager11getInstanceEv>
  3aa660:	e59f160c 	ldr	r1, [pc, #1548]	; 3aac74 <_ZN9GS3DStuff4loadEiRi+0xea8>
  3aa664:	e28d2084 	add	r2, sp, #132	; 0x84
  3aa668:	e1a00007 	mov	r0, r7
  3aa66c:	e08f1001 	add	r1, pc, r1
  3aa670:	eb012a74 	bl	3f5048 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEEC1EPKcRKS2_>
  3aa674:	e1a00007 	mov	r0, r7
  3aa678:	eb06afd4 	bl	5565d0 <_ZN13ScriptManager10findObjectERKSbIcSt11char_traitsIcE13GameAllocatorIcEE>
  3aa67c:	e1a08000 	mov	r8, r0
  3aa680:	e1a00007 	mov	r0, r7
  3aa684:	eb012a9e 	bl	3f5104 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEED1Ev>
  3aa688:	e1a00008 	mov	r0, r8
  3aa68c:	e5983000 	ldr	r3, [r8]
  3aa690:	e1a0e00f 	mov	lr, pc
  3aa694:	e593f010 	ldr	pc, [r3, #16]
  3aa698:	e5983000 	ldr	r3, [r8]
  3aa69c:	e1a00008 	mov	r0, r8
  3aa6a0:	e1a0e00f 	mov	lr, pc
  3aa6a4:	e593f17c 	ldr	pc, [r3, #380]
  3aa6a8:	e59f35c8 	ldr	r3, [pc, #1480]	; 3aac78 <_ZN9GS3DStuff4loadEiRi+0xeac>
  3aa6ac:	e7943003 	ldr	r3, [r4, r3]
  3aa6b0:	e5931000 	ldr	r1, [r3]
  3aa6b4:	eb028ff8 	bl	44e69c <_ZN12AIController11setBehaviorEPK8Behavior>
  3aa6b8:	e5858000 	str	r8, [r5]
  3aa6bc:	ebff99d8 	bl	390e24 <_ZN13WeaponManager11getInstanceEv>
  3aa6c0:	e5953000 	ldr	r3, [r5]
  3aa6c4:	e5931700 	ldr	r1, [r3, #1792]
  3aa6c8:	eb02844f 	bl	44b80c <_ZN13WeaponManager16initCarryingListER11WeaponInfos>
  3aa6cc:	e59f25a8 	ldr	r2, [pc, #1448]	; 3aac7c <_ZN9GS3DStuff4loadEiRi+0xeb0>
  3aa6d0:	e5953000 	ldr	r3, [r5]
  3aa6d4:	e7947002 	ldr	r7, [r4, r2]
  3aa6d8:	e1a00003 	mov	r0, r3
  3aa6dc:	e5873000 	str	r3, [r7]
  3aa6e0:	e5933000 	ldr	r3, [r3]
  3aa6e4:	e1a0e00f 	mov	lr, pc
  3aa6e8:	e593f0fc 	ldr	pc, [r3, #252]
  3aa6ec:	ebff99cc 	bl	390e24 <_ZN13WeaponManager11getInstanceEv>
  3aa6f0:	e5973000 	ldr	r3, [r7]
  3aa6f4:	e1a02006 	mov	r2, r6
  3aa6f8:	e5931700 	ldr	r1, [r3, #1792]
  3aa6fc:	eb028408 	bl	44b724 <_ZN13WeaponManager13unlimitedAmmoER11WeaponInfosb>
  3aa700:	e59f34c0 	ldr	r3, [pc, #1216]	; 3aabc8 <_ZN9GS3DStuff4loadEiRi+0xdfc>
  3aa704:	e5951000 	ldr	r1, [r5]
  3aa708:	e7940003 	ldr	r0, [r4, r3]
  3aa70c:	eb08cbbe 	bl	5dd60c <_ZN17GameObjectManager6RemoveEP11LevelObject>
  3aa710:	ebff80f8 	bl	38aaf8 <_ZN11CHudManager11getInstanceEv>
  3aa714:	e5953000 	ldr	r3, [r5]
  3aa718:	e59020c8 	ldr	r2, [r0, #200]
  3aa71c:	e1520006 	cmp	r2, r6
  3aa720:	15823084 	strne	r3, [r2, #132]
  3aa724:	eb0766e6 	bl	5842c4 <_ZN9Character12updateShaderEv>
  3aa728:	e3a0300d 	mov	r3, #13	; 0xd
  3aa72c:	eafffe2d 	b	3a9fe8 <_ZN9GS3DStuff4loadEiRi+0x21c>
  3aa730:	e3a00001 	mov	r0, #1	; 0x1
  3aa734:	e59f5544 	ldr	r5, [pc, #1348]	; 3aac80 <_ZN9GS3DStuff4loadEiRi+0xeb4>
  3aa738:	ebff9baf 	bl	3915fc <_ZN11Application13setGameLoadedEb>
  3aa73c:	ebff9937 	bl	390c20 <_ZN13ScriptManager11getInstanceEv>
  3aa740:	e08f5005 	add	r5, pc, r5
  3aa744:	e59f3538 	ldr	r3, [pc, #1336]	; 3aac84 <_ZN9GS3DStuff4loadEiRi+0xeb8>
  3aa748:	e5d52000 	ldrb	r2, [r5]
  3aa74c:	e7943003 	ldr	r3, [r4, r3]
  3aa750:	e3520000 	cmp	r2, #0	; 0x0
  3aa754:	e3a02000 	mov	r2, #0	; 0x0
  3aa758:	e5c32000 	strb	r2, [r3]
  3aa75c:	e1a06000 	mov	r6, r0
  3aa760:	0a00008c 	beq	3aa998 <_ZN9GS3DStuff4loadEiRi+0xbcc>
  3aa764:	e59f345c 	ldr	r3, [pc, #1116]	; 3aabc8 <_ZN9GS3DStuff4loadEiRi+0xdfc>
  3aa768:	e59f1518 	ldr	r1, [pc, #1304]	; 3aac88 <_ZN9GS3DStuff4loadEiRi+0xebc>
  3aa76c:	e7940003 	ldr	r0, [r4, r3]
  3aa770:	e08f1001 	add	r1, pc, r1
  3aa774:	eb08bc71 	bl	5d9940 <_ZN17GameObjectManager14loadHighlightsEPKc>
  3aa778:	eb0728b3 	bl	574a4c <_ZN9Character13loadParticlesEv>
  3aa77c:	eb055b88 	bl	5015a4 <_ZN13CameraManager11getInstanceEv>
  3aa780:	eb0296cf 	bl	4502c4 <_ZN15BehaviorManager11getInstanceEv>
  3aa784:	eb0296ea 	bl	450334 <_ZN15BehaviorManager14resolveScriptsEv>
  3aa788:	e3a0300f 	mov	r3, #15	; 0xf
  3aa78c:	eafffe15 	b	3a9fe8 <_ZN9GS3DStuff4loadEiRi+0x21c>
  3aa790:	e59f54f4 	ldr	r5, [pc, #1268]	; 3aac8c <_ZN9GS3DStuff4loadEiRi+0xec0>
  3aa794:	e3002861 	movw	r2, #2145	; 0x861
  3aa798:	e3a03001 	mov	r3, #1	; 0x1
  3aa79c:	e3a00d0d 	mov	r0, #832	; 0x340
  3aa7a0:	e08f5005 	add	r5, pc, r5
  3aa7a4:	e28d6058 	add	r6, sp, #88	; 0x58
  3aa7a8:	e1a01005 	mov	r1, r5
  3aa7ac:	ebff86be 	bl	38c2ac <_Z11CustomAllocjPKcii>
  3aa7b0:	e1a07000 	mov	r7, r0
  3aa7b4:	eb036810 	bl	4847fc <_ZN18BulletTraceManagerC1Ev>
  3aa7b8:	e59f34d0 	ldr	r3, [pc, #1232]	; 3aac90 <_ZN9GS3DStuff4loadEiRi+0xec4>
  3aa7bc:	e1a00007 	mov	r0, r7
  3aa7c0:	e3a01001 	mov	r1, #1	; 0x1
  3aa7c4:	e7948003 	ldr	r8, [r4, r3]
  3aa7c8:	e5887000 	str	r7, [r8]
  3aa7cc:	eb0bb84a 	bl	6988fc <_ZN6glitch5scene10ISceneNode19setAutomaticCullingENS0_14E_CULLING_TYPEE>
  3aa7d0:	e59f33fc 	ldr	r3, [pc, #1020]	; 3aabd4 <_ZN9GS3DStuff4loadEiRi+0xe08>
  3aa7d4:	e7940003 	ldr	r0, [r4, r3]
  3aa7d8:	eb010e86 	bl	3ee1f8 <_ZN5World13GetObjectRootEv>
  3aa7dc:	e5981000 	ldr	r1, [r8]
  3aa7e0:	e1a07000 	mov	r7, r0
  3aa7e4:	e1a00006 	mov	r0, r6
  3aa7e8:	e5973000 	ldr	r3, [r7]
  3aa7ec:	e5938070 	ldr	r8, [r3, #112]
  3aa7f0:	eb01bd6c 	bl	419da8 <_ZSt22__uninitialized_move_aIPN6glitch5scene15SLodSegmentInfoES3_NS0_4core10SAllocatorIS2_LNS0_6memory13E_MEMORY_HINTE0EEEET0_T_SA_S9_RT1_+0x1590>
  3aa7f4:	e1a01006 	mov	r1, r6
  3aa7f8:	e1a00007 	mov	r0, r7
  3aa7fc:	e12fff38 	blx	r8
  3aa800:	e1a00006 	mov	r0, r6
  3aa804:	eb01292d 	bl	3f4cc0 <_ZN5boost13intrusive_ptrIN6glitch5scene10ISceneNodeEED1Ev>
  3aa808:	e1a01005 	mov	r1, r5
  3aa80c:	e3002864 	movw	r2, #2148	; 0x864
  3aa810:	e3a03001 	mov	r3, #1	; 0x1
  3aa814:	e3a00f5d 	mov	r0, #372	; 0x174
  3aa818:	ebff86a3 	bl	38c2ac <_Z11CustomAllocjPKcii>
  3aa81c:	e1a05000 	mov	r5, r0
  3aa820:	eb02ecc7 	bl	465b44 <_ZN8TrailMgrC1Ev>
  3aa824:	eddf7adc 	flds	s15, [pc, #880]
  3aa828:	edcd7a02 	fsts	s15, [sp, #8]
  3aa82c:	eef37a09 	fconsts	s15, #57
  3aa830:	e59fc45c 	ldr	ip, [pc, #1116]	; 3aac94 <_ZN9GS3DStuff4loadEiRi+0xec8>
  3aa834:	e3a03000 	mov	r3, #0	; 0x0
  3aa838:	e3a0ef96 	mov	lr, #600	; 0x258
  3aa83c:	e3a01004 	mov	r1, #4	; 0x4
  3aa840:	e58de000 	str	lr, [sp]
  3aa844:	e794c00c 	ldr	ip, [r4, ip]
  3aa848:	e3a0203c 	mov	r2, #60	; 0x3c
  3aa84c:	e1a00005 	mov	r0, r5
  3aa850:	e58c5000 	str	r5, [ip]
  3aa854:	edcd7a01 	fsts	s15, [sp, #4]
  3aa858:	eb02ed0f 	bl	465c9c <_ZN8TrailMgr4InitEiiiiff>
  3aa85c:	ebff99c0 	bl	390f64 <_ZN18WantedLevelManager11getInstanceEv>
  3aa860:	e3a03010 	mov	r3, #16	; 0x10
  3aa864:	eafffddf 	b	3a9fe8 <_ZN9GS3DStuff4loadEiRi+0x21c>
  3aa868:	ebff98ec 	bl	390c20 <_ZN13ScriptManager11getInstanceEv>
  3aa86c:	eb06b026 	bl	55690c <_ZNK13ScriptManager13isInCinematicEv>
  3aa870:	e3500000 	cmp	r0, #0	; 0x0
  3aa874:	1a000044 	bne	3aa98c <_ZN9GS3DStuff4loadEiRi+0xbc0>
  3aa878:	ebff809e 	bl	38aaf8 <_ZN11CHudManager11getInstanceEv>
  3aa87c:	eb01e7bb 	bl	424770 <_ZN11CHudManager14activateScreenEv>
  3aa880:	e1a00006 	mov	r0, r6
  3aa884:	e3a01001 	mov	r1, #1	; 0x1
  3aa888:	ebffb9b2 	bl	398f58 <_ZN11Application10SetDrawAllEb>
  3aa88c:	e794200a 	ldr	r2, [r4, sl]
  3aa890:	e3073af4 	movw	r3, #31476	; 0x7af4
  3aa894:	e3403001 	movt	r3, #1	; 0x1
  3aa898:	e5922000 	ldr	r2, [r2]
  3aa89c:	e7920003 	ldr	r0, [r2, r3]
  3aa8a0:	eb024de7 	bl	43e044 <_ZN15CControlManager4initEv>
  3aa8a4:	e59f33ec 	ldr	r3, [pc, #1004]	; 3aac98 <_ZN9GS3DStuff4loadEiRi+0xecc>
  3aa8a8:	e7943003 	ldr	r3, [r4, r3]
  3aa8ac:	e5d33000 	ldrb	r3, [r3]
  3aa8b0:	e3530000 	cmp	r3, #0	; 0x0
  3aa8b4:	1a000162 	bne	3aae44 <_ZN9GS3DStuff4loadEiRi+0x1078>
  3aa8b8:	ebff808e 	bl	38aaf8 <_ZN11CHudManager11getInstanceEv>
  3aa8bc:	eb01e798 	bl	424724 <_ZN11CHudManager6enableEv>
  3aa8c0:	eb055b37 	bl	5015a4 <_ZN13CameraManager11getInstanceEv>
  3aa8c4:	eddf7ab5 	flds	s15, [pc, #724]
  3aa8c8:	e590001c 	ldr	r0, [r0, #28]
  3aa8cc:	edcd7a0e 	fsts	s15, [sp, #56]
  3aa8d0:	edcd7a0c 	fsts	s15, [sp, #48]
  3aa8d4:	edcd7a0d 	fsts	s15, [sp, #52]
  3aa8d8:	e3500000 	cmp	r0, #0	; 0x0
  3aa8dc:	0afffdc0 	beq	3a9fe4 <_ZN9GS3DStuff4loadEiRi+0x218>
  3aa8e0:	e28d1030 	add	r1, sp, #48	; 0x30
  3aa8e4:	eb0559f0 	bl	5010ac <_ZN6Camera11setPositionERKN6glitch4core8vector3dIfEE>
  3aa8e8:	e3a03011 	mov	r3, #17	; 0x11
  3aa8ec:	eafffdbd 	b	3a9fe8 <_ZN9GS3DStuff4loadEiRi+0x21c>
  3aa8f0:	e3a0300b 	mov	r3, #11	; 0xb
  3aa8f4:	eafffdbb 	b	3a9fe8 <_ZN9GS3DStuff4loadEiRi+0x21c>
  3aa8f8:	e3a03005 	mov	r3, #5	; 0x5
  3aa8fc:	eafffdb9 	b	3a9fe8 <_ZN9GS3DStuff4loadEiRi+0x21c>
  3aa900:	e59f333c 	ldr	r3, [pc, #828]	; 3aac44 <_ZN9GS3DStuff4loadEiRi+0xe78>
  3aa904:	e3a05000 	mov	r5, #0	; 0x0
  3aa908:	e300616f 	movw	r6, #367	; 0x16f
  3aa90c:	e7947003 	ldr	r7, [r4, r3]
  3aa910:	e5970000 	ldr	r0, [r7]
  3aa914:	e1a01005 	mov	r1, r5
  3aa918:	eb08ccf0 	bl	5ddce0 <_ZNK17GameObjectManager8GetFirstEi>
  3aa91c:	e2504000 	subs	r4, r0, #0	; 0x0
  3aa920:	1a000007 	bne	3aa944 <_ZN9GS3DStuff4loadEiRi+0xb78>
  3aa924:	ea000013 	b	3aa978 <_ZN9GS3DStuff4loadEiRi+0xbac>
  3aa928:	e3530018 	cmp	r3, #24	; 0x18
  3aa92c:	0a000050 	beq	3aaa74 <_ZN9GS3DStuff4loadEiRi+0xca8>
  3aa930:	e5940024 	ldr	r0, [r4, #36]
  3aa934:	ebfffcfa 	bl	3a9d24 <_ZN9GS3DStuff9CleanNodeEPN6glitch5scene10ISceneNodeE>
  3aa938:	e5944014 	ldr	r4, [r4, #20]
  3aa93c:	e3540000 	cmp	r4, #0	; 0x0
  3aa940:	0a00000c 	beq	3aa978 <_ZN9GS3DStuff4loadEiRi+0xbac>
  3aa944:	e594304c 	ldr	r3, [r4, #76]
  3aa948:	e5933010 	ldr	r3, [r3, #16]
  3aa94c:	e353000a 	cmp	r3, #10	; 0xa
  3aa950:	1afffff4 	bne	3aa928 <_ZN9GS3DStuff4loadEiRi+0xb5c>
  3aa954:	e5943000 	ldr	r3, [r4]
  3aa958:	e1a00004 	mov	r0, r4
  3aa95c:	e1a0e00f 	mov	lr, pc
  3aa960:	e593f0c8 	ldr	pc, [r3, #200]
  3aa964:	e5940024 	ldr	r0, [r4, #36]
  3aa968:	ebfffced 	bl	3a9d24 <_ZN9GS3DStuff9CleanNodeEPN6glitch5scene10ISceneNodeE>
  3aa96c:	e5944014 	ldr	r4, [r4, #20]
  3aa970:	e3540000 	cmp	r4, #0	; 0x0
  3aa974:	1afffff2 	bne	3aa944 <_ZN9GS3DStuff4loadEiRi+0xb78>
  3aa978:	e2855001 	add	r5, r5, #1	; 0x1
  3aa97c:	e3550003 	cmp	r5, #3	; 0x3
  3aa980:	1affffe2 	bne	3aa910 <_ZN9GS3DStuff4loadEiRi+0xb44>
  3aa984:	e3a0300e 	mov	r3, #14	; 0xe
  3aa988:	eafffd96 	b	3a9fe8 <_ZN9GS3DStuff4loadEiRi+0x21c>
  3aa98c:	ebff8059 	bl	38aaf8 <_ZN11CHudManager11getInstanceEv>
  3aa990:	eb01e77a 	bl	424780 <_ZN11CHudManager16deactivateScreenEv>
  3aa994:	eaffffb9 	b	3aa880 <_ZN9GS3DStuff4loadEiRi+0xab4>
  3aa998:	e59f12fc 	ldr	r1, [pc, #764]	; 3aac9c <_ZN9GS3DStuff4loadEiRi+0xed0>
  3aa99c:	e28d7044 	add	r7, sp, #68	; 0x44
  3aa9a0:	e59f32f8 	ldr	r3, [pc, #760]	; 3aaca0 <_ZN9GS3DStuff4loadEiRi+0xed4>
  3aa9a4:	e3a02706 	mov	r2, #1572864	; 0x180000
  3aa9a8:	e08f1001 	add	r1, pc, r1
  3aa9ac:	e1a00007 	mov	r0, r7
  3aa9b0:	e08f3003 	add	r3, pc, r3
  3aa9b4:	ebff8517 	bl	38be18 <_ZN13MemBlockScopeC1EPKcjPc>
  3aa9b8:	eb02d937 	bl	460e9c <_ZN12StoryManager11getInstanceEv>
  3aa9bc:	e59f12e0 	ldr	r1, [pc, #736]	; 3aaca4 <_ZN9GS3DStuff4loadEiRi+0xed8>
  3aa9c0:	e08f1001 	add	r1, pc, r1
  3aa9c4:	e5900004 	ldr	r0, [r0, #4]
  3aa9c8:	eb0881ec 	bl	5cb180 <_ZN7Mission4loadEPKc>
  3aa9cc:	eb02d932 	bl	460e9c <_ZN12StoryManager11getInstanceEv>
  3aa9d0:	e59f12d0 	ldr	r1, [pc, #720]	; 3aaca8 <_ZN9GS3DStuff4loadEiRi+0xedc>
  3aa9d4:	e08f1001 	add	r1, pc, r1
  3aa9d8:	eb02deb2 	bl	4624a8 <_ZN12StoryManager20loadReputationLevelsEPKc>
  3aa9dc:	e1a00006 	mov	r0, r6
  3aa9e0:	eb06a4f0 	bl	553da8 <_ZN13ScriptManager11loadScriptsEv>
  3aa9e4:	e1a00006 	mov	r0, r6
  3aa9e8:	eb06a722 	bl	554678 <_ZN13ScriptManager16loadDialogSoundsEv>
  3aa9ec:	e1a00006 	mov	r0, r6
  3aa9f0:	eb06b6f8 	bl	5585d8 <_ZN13ScriptManager23loadInterruptConditionsEv>
  3aa9f4:	e1a00007 	mov	r0, r7
  3aa9f8:	ebff85cc 	bl	38c130 <_ZN13MemBlockScopeD1Ev>
  3aa9fc:	e1a00006 	mov	r0, r6
  3aaa00:	eb06a786 	bl	554820 <_ZN13ScriptManager9loadPropsEv>
  3aaa04:	e3a03001 	mov	r3, #1	; 0x1
  3aaa08:	e5c53000 	strb	r3, [r5]
  3aaa0c:	eaffff54 	b	3aa764 <_ZN9GS3DStuff4loadEiRi+0x998>
  3aaa10:	e1a00005 	mov	r0, r5
  3aaa14:	ebff1927 	bl	370eb8 <_ZN3glf11GlobalsBaseD1Ev-0x690>
  3aaa18:	e3500000 	cmp	r0, #0	; 0x0
  3aaa1c:	0afffdad 	beq	3aa0d8 <_ZN9GS3DStuff4loadEiRi+0x30c>
  3aaa20:	e59f71b8 	ldr	r7, [pc, #440]	; 3aabe0 <_ZN9GS3DStuff4loadEiRi+0xe14>
  3aaa24:	e1a01006 	mov	r1, r6
  3aaa28:	e7946007 	ldr	r6, [r4, r7]
  3aaa2c:	e1a00006 	mov	r0, r6
  3aaa30:	eb030765 	bl	46c7cc <_ZN13CLightFactoryC2Eb>
  3aaa34:	e59f3270 	ldr	r3, [pc, #624]	; 3aacac <_ZN9GS3DStuff4loadEiRi+0xee0>
  3aaa38:	e1a00005 	mov	r0, r5
  3aaa3c:	e7943003 	ldr	r3, [r4, r3]
  3aaa40:	e2833008 	add	r3, r3, #8	; 0x8
  3aaa44:	e5863000 	str	r3, [r6]
  3aaa48:	ebff19c8 	bl	371170 <_ZN3glf11GlobalsBaseD1Ev-0x3d8>
  3aaa4c:	e59f325c 	ldr	r3, [pc, #604]	; 3aacb0 <_ZN9GS3DStuff4loadEiRi+0xee4>
  3aaa50:	e1a00006 	mov	r0, r6
  3aaa54:	e7941003 	ldr	r1, [r4, r3]
  3aaa58:	e59f3254 	ldr	r3, [pc, #596]	; 3aacb4 <_ZN9GS3DStuff4loadEiRi+0xee8>
  3aaa5c:	e7942003 	ldr	r2, [r4, r3]
  3aaa60:	ebff17ee 	bl	370a20 <_ZN3glf11GlobalsBaseD1Ev-0xb28>
  3aaa64:	eafffd9c 	b	3aa0dc <_ZN9GS3DStuff4loadEiRi+0x310>
  3aaa68:	e59f3164 	ldr	r3, [pc, #356]	; 3aabd4 <_ZN9GS3DStuff4loadEiRi+0xe08>
  3aaa6c:	e58d3020 	str	r3, [sp, #32]
  3aaa70:	eafffdb1 	b	3aa13c <_ZN9GS3DStuff4loadEiRi+0x370>
  3aaa74:	e5943050 	ldr	r3, [r4, #80]
  3aaa78:	e1530006 	cmp	r3, r6
  3aaa7c:	1affffab 	bne	3aa930 <_ZN9GS3DStuff4loadEiRi+0xb64>
  3aaa80:	ebff801c 	bl	38aaf8 <_ZN11CHudManager11getInstanceEv>
  3aaa84:	e3a02000 	mov	r2, #0	; 0x0
  3aaa88:	e1a01004 	mov	r1, r4
  3aaa8c:	e59030c8 	ldr	r3, [r0, #200]
  3aaa90:	e1530002 	cmp	r3, r2
  3aaa94:	e1a00003 	mov	r0, r3
  3aaa98:	0affffa4 	beq	3aa930 <_ZN9GS3DStuff4loadEiRi+0xb64>
  3aaa9c:	eb0227b5 	bl	434978 <_ZN7MiniMap22registerForMapTrackingEP11LevelObjectb>
  3aaaa0:	eaffffa2 	b	3aa930 <_ZN9GS3DStuff4loadEiRi+0xb64>
  3aaaa4:	e59d3014 	ldr	r3, [sp, #20]
  3aaaa8:	e1a02009 	mov	r2, r9
  3aaaac:	e1a0000a 	mov	r0, sl
  3aaab0:	e3a010a6 	mov	r1, #166	; 0xa6
  3aaab4:	ebff1a31 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  3aaab8:	e7963105 	ldr	r3, [r6, r5, lsl #2]
  3aaabc:	eafffdd0 	b	3aa204 <_ZN9GS3DStuff4loadEiRi+0x438>
  3aaac0:	e1a04007 	mov	r4, r7
  3aaac4:	e59f31ec 	ldr	r3, [pc, #492]	; 3aacb8 <_ZN9GS3DStuff4loadEiRi+0xeec>
  3aaac8:	e28d606c 	add	r6, sp, #108	; 0x6c
  3aaacc:	e3a05000 	mov	r5, #0	; 0x0
  3aaad0:	e28d9030 	add	r9, sp, #48	; 0x30
  3aaad4:	e58d3014 	str	r3, [sp, #20]
  3aaad8:	ebff7fc5 	bl	38a9f4 <_ZN16CLightFactoryVBO11getInstanceEv>
  3aaadc:	e59f11d8 	ldr	r1, [pc, #472]	; 3aacbc <_ZN9GS3DStuff4loadEiRi+0xef0>
  3aaae0:	e08f1001 	add	r1, pc, r1
  3aaae4:	e1a02000 	mov	r2, r0
  3aaae8:	e1a00006 	mov	r0, r6
  3aaaec:	ebff99fd 	bl	3912e8 <_Z14ConstructScenePKcPN6glitch7collada15CColladaFactoryE>
  3aaaf0:	e59d3014 	ldr	r3, [sp, #20]
  3aaaf4:	e1a01006 	mov	r1, r6
  3aaaf8:	e7947003 	ldr	r7, [r4, r3]
  3aaafc:	e1a00007 	mov	r0, r7
  3aab00:	eb012eb3 	bl	3f65d4 <_ZN5boost13intrusive_ptrIN6glitch5scene10ISceneNodeEEaSERKS4_>
  3aab04:	e1a00006 	mov	r0, r6
  3aab08:	eb01286c 	bl	3f4cc0 <_ZN5boost13intrusive_ptrIN6glitch5scene10ISceneNodeEED1Ev>
  3aab0c:	e1a00007 	mov	r0, r7
  3aab10:	eb012858 	bl	3f4c78 <_ZNK5boost13intrusive_ptrIN6glitch5scene10ISceneNodeEEptEv>
  3aab14:	e3a01002 	mov	r1, #2	; 0x2
  3aab18:	eb0bb777 	bl	6988fc <_ZN6glitch5scene10ISceneNode19setAutomaticCullingENS0_14E_CULLING_TYPEE>
  3aab1c:	e1a00007 	mov	r0, r7
  3aab20:	e58d5030 	str	r5, [sp, #48]
  3aab24:	e58d5034 	str	r5, [sp, #52]
  3aab28:	e58d5038 	str	r5, [sp, #56]
  3aab2c:	eb012851 	bl	3f4c78 <_ZNK5boost13intrusive_ptrIN6glitch5scene10ISceneNodeEEptEv>
  3aab30:	e3061164 	movw	r1, #24932	; 0x6164
  3aab34:	e1a02009 	mov	r2, r9
  3aab38:	e3461d65 	movt	r1, #28005	; 0x6d65
  3aab3c:	eb0bb7bb 	bl	698a30 <_ZN6glitch5scene10ISceneNode21getSceneNodesFromTypeENS0_17E_SCENE_NODE_TYPEERSt6vectorIN5boost13intrusive_ptrIS1_EENS_4core10SAllocatorIS6_LNS_6memory13E_MEMORY_HINTE0EEEE>
  3aab40:	e59d6030 	ldr	r6, [sp, #48]
  3aab44:	e59d3034 	ldr	r3, [sp, #52]
  3aab48:	e0663003 	rsb	r3, r6, r3
  3aab4c:	e1b03123 	lsrs	r3, r3, #2
  3aab50:	0a0000a2 	beq	3aade0 <_ZN9GS3DStuff4loadEiRi+0x1014>
  3aab54:	e59f3164 	ldr	r3, [pc, #356]	; 3aacc0 <_ZN9GS3DStuff4loadEiRi+0xef4>
  3aab58:	e28d8068 	add	r8, sp, #104	; 0x68
  3aab5c:	e59fa160 	ldr	sl, [pc, #352]	; 3aacc4 <_ZN9GS3DStuff4loadEiRi+0xef8>
  3aab60:	e1a07004 	mov	r7, r4
  3aab64:	e08f3003 	add	r3, pc, r3
  3aab68:	e58d3018 	str	r3, [sp, #24]
  3aab6c:	e59f3154 	ldr	r3, [pc, #340]	; 3aacc8 <_ZN9GS3DStuff4loadEiRi+0xefc>
  3aab70:	e08f3003 	add	r3, pc, r3
  3aab74:	e58d301c 	str	r3, [sp, #28]
  3aab78:	e59f314c 	ldr	r3, [pc, #332]	; 3aaccc <_ZN9GS3DStuff4loadEiRi+0xf00>
  3aab7c:	e08f3003 	add	r3, pc, r3
  3aab80:	e58d3024 	str	r3, [sp, #36]
  3aab84:	e59f3144 	ldr	r3, [pc, #324]	; 3aacd0 <_ZN9GS3DStuff4loadEiRi+0xf04>
  3aab88:	e58d302c 	str	r3, [sp, #44]
  3aab8c:	e59f3140 	ldr	r3, [pc, #320]	; 3aacd4 <_ZN9GS3DStuff4loadEiRi+0xf08>
  3aab90:	e08f3003 	add	r3, pc, r3
  3aab94:	e58d3028 	str	r3, [sp, #40]
  3aab98:	ea000071 	b	3aad64 <_ZN9GS3DStuff4loadEiRi+0xf98>
  3aab9c:	3e19999a 	.word	0x3e19999a
  3aaba0:	7f7fffff 	.word	0x7f7fffff
  3aaba4:	00adb6c8 	.word	0x00adb6c8
  3aaba8:	000047e0 	.word	0x000047e0
  3aabac:	00004a10 	.word	0x00004a10
  3aabb0:	00982bb0 	.word	0x00982bb0
  3aabb4:	00982b98 	.word	0x00982b98
  3aabb8:	00001360 	.word	0x00001360
  3aabbc:	00982b38 	.word	0x00982b38
  3aabc0:	00982b34 	.word	0x00982b34
  3aabc4:	000015c8 	.word	0x000015c8
  3aabc8:	00003600 	.word	0x00003600
  3aabcc:	00002b48 	.word	0x00002b48
  3aabd0:	000026d0 	.word	0x000026d0
  3aabd4:	000025b4 	.word	0x000025b4
  3aabd8:	00982a34 	.word	0x00982a34
  3aabdc:	00003464 	.word	0x00003464
  3aabe0:	00002418 	.word	0x00002418
  3aabe4:	00000694 	.word	0x00000694
  3aabe8:	009829c8 	.word	0x009829c8
  3aabec:	0097fc48 	.word	0x0097fc48
  3aabf0:	0097fc00 	.word	0x0097fc00
  3aabf4:	00983fd4 	.word	0x00983fd4
  3aabf8:	00984c5c 	.word	0x00984c5c
  3aabfc:	009828b4 	.word	0x009828b4
  3aac00:	0097fbe8 	.word	0x0097fbe8
  3aac04:	0098288c 	.word	0x0098288c
  3aac08:	0098288c 	.word	0x0098288c
  3aac0c:	0098287c 	.word	0x0098287c
  3aac10:	00001458 	.word	0x00001458
  3aac14:	00982848 	.word	0x00982848
  3aac18:	0098283c 	.word	0x0098283c
  3aac1c:	00003288 	.word	0x00003288
  3aac20:	009827fc 	.word	0x009827fc
  3aac24:	00002e40 	.word	0x00002e40
  3aac28:	009827d8 	.word	0x009827d8
  3aac2c:	000048c8 	.word	0x000048c8
  3aac30:	00982748 	.word	0x00982748
  3aac34:	00982738 	.word	0x00982738
  3aac38:	00000e7c 	.word	0x00000e7c
  3aac3c:	00982f64 	.word	0x00982f64
  3aac40:	00982724 	.word	0x00982724
  3aac44:	00002574 	.word	0x00002574
  3aac48:	00982700 	.word	0x00982700
  3aac4c:	009826e4 	.word	0x009826e4
  3aac50:	009826d0 	.word	0x009826d0
  3aac54:	000029f4 	.word	0x000029f4
  3aac58:	009826b8 	.word	0x009826b8
  3aac5c:	009826a8 	.word	0x009826a8
  3aac60:	0098268c 	.word	0x0098268c
  3aac64:	000039ec 	.word	0x000039ec
  3aac68:	00982674 	.word	0x00982674
  3aac6c:	00982668 	.word	0x00982668
  3aac70:	00003748 	.word	0x00003748
  3aac74:	009825e4 	.word	0x009825e4
  3aac78:	00002d50 	.word	0x00002d50
  3aac7c:	0000460c 	.word	0x0000460c
  3aac80:	00af3f48 	.word	0x00af3f48
  3aac84:	000044e4 	.word	0x000044e4
  3aac88:	00982520 	.word	0x00982520
  3aac8c:	009823cc 	.word	0x009823cc
  3aac90:	00003694 	.word	0x00003694
  3aac94:	0000335c 	.word	0x0000335c
  3aac98:	000007c0 	.word	0x000007c0
  3aac9c:	009822b4 	.word	0x009822b4
  3aaca0:	00af3cdc 	.word	0x00af3cdc
  3aaca4:	009822a4 	.word	0x009822a4
  3aaca8:	009822a0 	.word	0x009822a0
  3aacac:	00002cc8 	.word	0x00002cc8
  3aacb0:	000041a0 	.word	0x000041a0
  3aacb4:	00001838 	.word	0x00001838
  3aacb8:	0000479c 	.word	0x0000479c
  3aacbc:	00981ff4 	.word	0x00981ff4
  3aacc0:	0097f230 	.word	0x0097f230
  3aacc4:	000019f8 	.word	0x000019f8
  3aacc8:	00984290 	.word	0x00984290
  3aaccc:	0097f254 	.word	0x0097f254
  3aacd0:	0098403c 	.word	0x0098403c
  3aacd4:	0097f204 	.word	0x0097f204
  3aacd8:	0097eff4 	.word	0x0097eff4
  3aacdc:	00984784 	.word	0x00984784
  3aace0:	0097f028 	.word	0x0097f028
  3aace4:	0097f004 	.word	0x0097f004
  3aace8:	0097ef9c 	.word	0x0097ef9c
  3aacec:	e3a01001 	mov	r1, #1	; 0x1
  3aacf0:	e1a00003 	mov	r0, r3
  3aacf4:	e5933000 	ldr	r3, [r3]
  3aacf8:	e0855001 	add	r5, r5, r1
  3aacfc:	e1a0e00f 	mov	lr, pc
  3aad00:	e593f0d4 	ldr	pc, [r3, #212]
  3aad04:	e59d6030 	ldr	r6, [sp, #48]
  3aad08:	e7963004 	ldr	r3, [r6, r4]
  3aad0c:	e3530000 	cmp	r3, #0	; 0x0
  3aad10:	0a000028 	beq	3aadb8 <_ZN9GS3DStuff4loadEiRi+0xfec>
  3aad14:	e1a01003 	mov	r1, r3
  3aad18:	e1a00008 	mov	r0, r8
  3aad1c:	e5933000 	ldr	r3, [r3]
  3aad20:	e3a02000 	mov	r2, #0	; 0x0
  3aad24:	e1a0e00f 	mov	lr, pc
  3aad28:	e593f08c 	ldr	pc, [r3, #140]
  3aad2c:	e59d3068 	ldr	r3, [sp, #104]
  3aad30:	e3530000 	cmp	r3, #0	; 0x0
  3aad34:	0a000015 	beq	3aad90 <_ZN9GS3DStuff4loadEiRi+0xfc4>
  3aad38:	e797200a 	ldr	r2, [r7, sl]
  3aad3c:	e1a00008 	mov	r0, r8
  3aad40:	e5922000 	ldr	r2, [r2]
  3aad44:	e5d2210a 	ldrb	r2, [r2, #266]
  3aad48:	e5c32008 	strb	r2, [r3, #8]
  3aad4c:	eb012734 	bl	3f4a24 <_ZN5boost13intrusive_ptrIN6glitch5video9CMaterialEED1Ev>
  3aad50:	e59d6030 	ldr	r6, [sp, #48]
  3aad54:	e59d3034 	ldr	r3, [sp, #52]
  3aad58:	e0663003 	rsb	r3, r6, r3
  3aad5c:	e1550143 	cmp	r5, r3, asr #2
  3aad60:	2a00001d 	bcs	3aaddc <_ZN9GS3DStuff4loadEiRi+0x1010>
  3aad64:	e7963105 	ldr	r3, [r6, r5, lsl #2]
  3aad68:	e1a04105 	lsl	r4, r5, #2
  3aad6c:	e3530000 	cmp	r3, #0	; 0x0
  3aad70:	1affffdd 	bne	3aacec <_ZN9GS3DStuff4loadEiRi+0xf20>
  3aad74:	e59d3024 	ldr	r3, [sp, #36]
  3aad78:	e3a010a6 	mov	r1, #166	; 0xa6
  3aad7c:	e59d201c 	ldr	r2, [sp, #28]
  3aad80:	e59d0018 	ldr	r0, [sp, #24]
  3aad84:	ebff197d 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  3aad88:	e7963105 	ldr	r3, [r6, r5, lsl #2]
  3aad8c:	eaffffd6 	b	3aacec <_ZN9GS3DStuff4loadEiRi+0xf20>
  3aad90:	e51f00c0 	ldr	r0, [pc, #-192]	; 3aacd8 <_ZN9GS3DStuff4loadEiRi+0xf0c>
  3aad94:	e3a010a6 	mov	r1, #166	; 0xa6
  3aad98:	e51f20c4 	ldr	r2, [pc, #-196]	; 3aacdc <_ZN9GS3DStuff4loadEiRi+0xf10>
  3aad9c:	e51f30c4 	ldr	r3, [pc, #-196]	; 3aace0 <_ZN9GS3DStuff4loadEiRi+0xf14>
  3aada0:	e08f0000 	add	r0, pc, r0
  3aada4:	e08f2002 	add	r2, pc, r2
  3aada8:	e08f3003 	add	r3, pc, r3
  3aadac:	ebff1973 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  3aadb0:	e59d3068 	ldr	r3, [sp, #104]
  3aadb4:	eaffffdf 	b	3aad38 <_ZN9GS3DStuff4loadEiRi+0xf6c>
  3aadb8:	e59d302c 	ldr	r3, [sp, #44]
  3aadbc:	e3a010a6 	mov	r1, #166	; 0xa6
  3aadc0:	e59d0028 	ldr	r0, [sp, #40]
  3aadc4:	e08f2003 	add	r2, pc, r3
  3aadc8:	e51f30ec 	ldr	r3, [pc, #-236]	; 3aace4 <_ZN9GS3DStuff4loadEiRi+0xf18>
  3aadcc:	e08f3003 	add	r3, pc, r3
  3aadd0:	ebff196a 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  3aadd4:	e7963004 	ldr	r3, [r6, r4]
  3aadd8:	eaffffcd 	b	3aad14 <_ZN9GS3DStuff4loadEiRi+0xf48>
  3aaddc:	e1a04007 	mov	r4, r7
  3aade0:	e59d3020 	ldr	r3, [sp, #32]
  3aade4:	e7940003 	ldr	r0, [r4, r3]
  3aade8:	eb010d02 	bl	3ee1f8 <_ZN5World13GetObjectRootEv>
  3aadec:	e59d3014 	ldr	r3, [sp, #20]
  3aadf0:	e7941003 	ldr	r1, [r4, r3]
  3aadf4:	e5903000 	ldr	r3, [r0]
  3aadf8:	e1a0e00f 	mov	lr, pc
  3aadfc:	e593f070 	ldr	pc, [r3, #112]
  3aae00:	eb0035af 	bl	3b84c4 <_ZN9GS3DStuff18UpdateWaterShadersEv>
  3aae04:	e1a00009 	mov	r0, r9
  3aae08:	eb012e06 	bl	3f6628 <_ZNSt6vectorIN5boost13intrusive_ptrIN6glitch5scene10ISceneNodeEEENS2_4core10SAllocatorIS5_LNS2_6memory13E_MEMORY_HINTE0EEEED1Ev>
  3aae0c:	e1a0000b 	mov	r0, fp
  3aae10:	eb012e04 	bl	3f6628 <_ZNSt6vectorIN5boost13intrusive_ptrIN6glitch5scene10ISceneNodeEEENS2_4core10SAllocatorIS5_LNS2_6memory13E_MEMORY_HINTE0EEEED1Ev>
  3aae14:	eb089c5e 	bl	5d1f94 <_ZN7DayTime4initEv>
  3aae18:	e3a03006 	mov	r3, #6	; 0x6
  3aae1c:	eafffc71 	b	3a9fe8 <_ZN9GS3DStuff4loadEiRi+0x21c>
  3aae20:	e59d301c 	ldr	r3, [sp, #28]
  3aae24:	e3a010a6 	mov	r1, #166	; 0xa6
  3aae28:	e59d0018 	ldr	r0, [sp, #24]
  3aae2c:	e08f2003 	add	r2, pc, r3
  3aae30:	e51f3150 	ldr	r3, [pc, #-336]	; 3aace8 <_ZN9GS3DStuff4loadEiRi+0xf1c>
  3aae34:	e08f3003 	add	r3, pc, r3
  3aae38:	ebff1950 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  3aae3c:	e7963004 	ldr	r3, [r6, r4]
  3aae40:	eafffce0 	b	3aa1c8 <_ZN9GS3DStuff4loadEiRi+0x3fc>
  3aae44:	eb0550b0 	bl	4ff10c <_ZN12TrainManager11getInstanceEv>
  3aae48:	eb0550ce 	bl	4ff188 <_ZN12TrainManager4initEv>
  3aae4c:	eafffe99 	b	3aa8b8 <_ZN9GS3DStuff4loadEiRi+0xaec>
