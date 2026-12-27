/* _ZN3NPC4LoadERKN7Structs3NPCEPN6glitch7collada15CColladaFactoryE
 * NPC::Load(Structs::NPC const&, glitch::collada::CColladaFactory*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 994
 * Address: 0x004a7d4c  Size: 0x2c8
 * Instruction mode: ARM
 * Gameplay area: ai
 * Component: unassigned
 * Attribution evidence: symbol scope:NPC
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 994
 * Status: analysis listing
 */

004a7d4c <_ZN3NPC4LoadERKN7Structs3NPCEPN6glitch7collada15CColladaFactoryE>:
  4a7d4c:	e92d41f0 	push	{r4, r5, r6, r7, r8, lr}
  4a7d50:	e5913018 	ldr	r3, [r1, #24]
  4a7d54:	e1a05001 	mov	r5, r1
  4a7d58:	e24dd008 	sub	sp, sp, #8	; 0x8
  4a7d5c:	e3a02000 	mov	r2, #0	; 0x0
  4a7d60:	e3833b01 	orr	r3, r3, #1024	; 0x400
  4a7d64:	e5813018 	str	r3, [r1, #24]
  4a7d68:	e1a04000 	mov	r4, r0
  4a7d6c:	e2807070 	add	r7, r0, #112	; 0x70
  4a7d70:	eb02fa72 	bl	566740 <_ZN9Character4LoadERKN7Structs15GameObjectBasicEPN6glitch7collada15CColladaFactoryE>
  4a7d74:	e595304c 	ldr	r3, [r5, #76]
  4a7d78:	e1a00004 	mov	r0, r4
  4a7d7c:	e5843678 	str	r3, [r4, #1656]
  4a7d80:	e59510c8 	ldr	r1, [r5, #200]
  4a7d84:	eb03b058 	bl	593eec <_ZN9Character8setLevelEi>
  4a7d88:	e59f3270 	ldr	r3, [pc, #624]	; 4a8000 <_ZN3NPC4LoadERKN7Structs3NPCEPN6glitch7collada15CColladaFactoryE+0x2b4>
  4a7d8c:	e5940848 	ldr	r0, [r4, #2120]
  4a7d90:	e79f3003 	ldr	r3, [pc, r3]
  4a7d94:	e5933000 	ldr	r3, [r3]
  4a7d98:	e1a01003 	mov	r1, r3
  4a7d9c:	e584384c 	str	r3, [r4, #2124]
  4a7da0:	ebfe9a3d 	bl	44e69c <_ZN12AIController11setBehaviorEPK8Behavior>
  4a7da4:	e59530d0 	ldr	r3, [r5, #208]
  4a7da8:	e584389c 	str	r3, [r4, #2204]
  4a7dac:	e5843898 	str	r3, [r4, #2200]
  4a7db0:	e5843894 	str	r3, [r4, #2196]
  4a7db4:	e59530ac 	ldr	r3, [r5, #172]
  4a7db8:	e58438c0 	str	r3, [r4, #2240]
  4a7dbc:	e59530f8 	ldr	r3, [r5, #248]
  4a7dc0:	e5843a0c 	str	r3, [r4, #2572]
  4a7dc4:	edd57a2a 	flds	s15, [r5, #168]
  4a7dc8:	ee173a90 	fmrs	r3, s15
  4a7dcc:	e5843a28 	str	r3, [r4, #2600]
  4a7dd0:	e5953074 	ldr	r3, [r5, #116]
  4a7dd4:	e5933000 	ldr	r3, [r3]
  4a7dd8:	e5843a10 	str	r3, [r4, #2576]
  4a7ddc:	e5953074 	ldr	r3, [r5, #116]
  4a7de0:	e5933004 	ldr	r3, [r3, #4]
  4a7de4:	e5843a14 	str	r3, [r4, #2580]
  4a7de8:	e5953080 	ldr	r3, [r5, #128]
  4a7dec:	e5933000 	ldr	r3, [r3]
  4a7df0:	e5843a18 	str	r3, [r4, #2584]
  4a7df4:	e5953080 	ldr	r3, [r5, #128]
  4a7df8:	e5933004 	ldr	r3, [r3, #4]
  4a7dfc:	e5843a1c 	str	r3, [r4, #2588]
  4a7e00:	e59530cc 	ldr	r3, [r5, #204]
  4a7e04:	e5843a24 	str	r3, [r4, #2596]
  4a7e08:	edd57a31 	flds	s15, [r5, #196]
  4a7e0c:	ee173a90 	fmrs	r3, s15
  4a7e10:	e5843a2c 	str	r3, [r4, #2604]
  4a7e14:	edd57a28 	flds	s15, [r5, #160]
  4a7e18:	ee173a90 	fmrs	r3, s15
  4a7e1c:	e5843a34 	str	r3, [r4, #2612]
  4a7e20:	edd57a3b 	flds	s15, [r5, #236]
  4a7e24:	ee173a90 	fmrs	r3, s15
  4a7e28:	e5843a38 	str	r3, [r4, #2616]
  4a7e2c:	e595309c 	ldr	r3, [r5, #156]
  4a7e30:	e5843a44 	str	r3, [r4, #2628]
  4a7e34:	edd57a38 	flds	s15, [r5, #224]
  4a7e38:	ee173a90 	fmrs	r3, s15
  4a7e3c:	e5843a3c 	str	r3, [r4, #2620]
  4a7e40:	edd57a36 	flds	s15, [r5, #216]
  4a7e44:	e3a03000 	mov	r3, #0	; 0x0
  4a7e48:	e5843a58 	str	r3, [r4, #2648]
  4a7e4c:	e59f31b0 	ldr	r3, [pc, #432]	; 4a8004 <_ZN3NPC4LoadERKN7Structs3NPCEPN6glitch7collada15CColladaFactoryE+0x2b8>
  4a7e50:	e79f6003 	ldr	r6, [pc, r3]
  4a7e54:	ee173a90 	fmrs	r3, s15
  4a7e58:	e5843a40 	str	r3, [r4, #2624]
  4a7e5c:	e5953090 	ldr	r3, [r5, #144]
  4a7e60:	e5843b10 	str	r3, [r4, #2832]
  4a7e64:	e59530a4 	ldr	r3, [r5, #164]
  4a7e68:	e58438d0 	str	r3, [r4, #2256]
  4a7e6c:	e59530f4 	ldr	r3, [r5, #244]
  4a7e70:	e58438fc 	str	r3, [r4, #2300]
  4a7e74:	e5953098 	ldr	r3, [r5, #152]
  4a7e78:	e58438cc 	str	r3, [r4, #2252]
  4a7e7c:	e59530e8 	ldr	r3, [r5, #232]
  4a7e80:	e5843674 	str	r3, [r4, #1652]
  4a7e84:	e5951068 	ldr	r1, [r5, #104]
  4a7e88:	e5841424 	str	r1, [r4, #1060]
  4a7e8c:	e5960000 	ldr	r0, [r6]
  4a7e90:	e3500000 	cmp	r0, #0	; 0x0
  4a7e94:	0a00004b 	beq	4a7fc8 <_ZN3NPC4LoadERKN7Structs3NPCEPN6glitch7collada15CColladaFactoryE+0x27c>
  4a7e98:	eb04fbdf 	bl	5e6e1c <_ZNK16AnimationManager15getAnimationSetEi>
  4a7e9c:	e1a01000 	mov	r1, r0
  4a7ea0:	e1a00007 	mov	r0, r7
  4a7ea4:	ebfffdcf 	bl	4a75e8 <_ZN4Data12AnimationSetaSERKS0_>
  4a7ea8:	e5d53064 	ldrb	r3, [r5, #100]
  4a7eac:	e1a00004 	mov	r0, r4
  4a7eb0:	e5c4366d 	strb	r3, [r4, #1645]
  4a7eb4:	e5d5308c 	ldrb	r3, [r5, #140]
  4a7eb8:	e5c438e2 	strb	r3, [r4, #2274]
  4a7ebc:	e5d530c0 	ldrb	r3, [r5, #192]
  4a7ec0:	e5c438e3 	strb	r3, [r4, #2275]
  4a7ec4:	e5d5306c 	ldrb	r3, [r5, #108]
  4a7ec8:	e5c4395c 	strb	r3, [r4, #2396]
  4a7ecc:	edd57a2f 	flds	s15, [r5, #188]
  4a7ed0:	ee173a90 	fmrs	r3, s15
  4a7ed4:	e584394c 	str	r3, [r4, #2380]
  4a7ed8:	edd57a2d 	flds	s15, [r5, #180]
  4a7edc:	ee173a90 	fmrs	r3, s15
  4a7ee0:	e5843950 	str	r3, [r4, #2384]
  4a7ee4:	edd57a2e 	flds	s15, [r5, #184]
  4a7ee8:	ee173a90 	fmrs	r3, s15
  4a7eec:	e5843954 	str	r3, [r4, #2388]
  4a7ef0:	edd57a2c 	flds	s15, [r5, #176]
  4a7ef4:	ee173a90 	fmrs	r3, s15
  4a7ef8:	e5843958 	str	r3, [r4, #2392]
  4a7efc:	e59530e4 	ldr	r3, [r5, #228]
  4a7f00:	e58438ec 	str	r3, [r4, #2284]
  4a7f04:	ebfc8eaa 	bl	3cb9b4 <_ZNK11LevelObject11hasNodePoolEv>
  4a7f08:	e2502000 	subs	r2, r0, #0	; 0x0
  4a7f0c:	0a000004 	beq	4a7f24 <_ZN3NPC4LoadERKN7Structs3NPCEPN6glitch7collada15CColladaFactoryE+0x1d8>
  4a7f10:	e1a00004 	mov	r0, r4
  4a7f14:	e5951068 	ldr	r1, [r5, #104]
  4a7f18:	eb031bfb 	bl	56ef0c <_ZN9Character16loadAnimationSetEi>
  4a7f1c:	e28dd008 	add	sp, sp, #8	; 0x8
  4a7f20:	e8bd81f0 	pop	{r4, r5, r6, r7, r8, pc}
  4a7f24:	e2841e42 	add	r1, r4, #1056	; 0x420
  4a7f28:	e3a03001 	mov	r3, #1	; 0x1
  4a7f2c:	e281100c 	add	r1, r1, #12	; 0xc
  4a7f30:	e1a00004 	mov	r0, r4
  4a7f34:	eb0318e5 	bl	56e2d0 <_ZN9Character13bindAnimationERN17CharacterAnimator13AnimationInfoEPN6glitch5scene10ISceneNodeEb>
  4a7f38:	e59f20c8 	ldr	r2, [pc, #200]	; 4a8008 <_ZN3NPC4LoadERKN7Structs3NPCEPN6glitch7collada15CColladaFactoryE+0x2bc>
  4a7f3c:	e28d0004 	add	r0, sp, #4	; 0x4
  4a7f40:	e5941024 	ldr	r1, [r4, #36]
  4a7f44:	e08f2002 	add	r2, pc, r2
  4a7f48:	eb07c29c 	bl	6989c0 <_ZN6glitch5scene10ISceneNode19getSceneNodeFromUIDEPKc>
  4a7f4c:	e59d3004 	ldr	r3, [sp, #4]
  4a7f50:	e3530000 	cmp	r3, #0	; 0x0
  4a7f54:	e5843a5c 	str	r3, [r4, #2652]
  4a7f58:	0a000003 	beq	4a7f6c <_ZN3NPC4LoadERKN7Structs3NPCEPN6glitch7collada15CColladaFactoryE+0x220>
  4a7f5c:	e5932000 	ldr	r2, [r3]
  4a7f60:	e512000c 	ldr	r0, [r2, #-12]
  4a7f64:	e0830000 	add	r0, r3, r0
  4a7f68:	ebfb859b 	bl	3895dc <_ZN6glitch21intrusive_ptr_releaseEPKNS_17IReferenceCountedE>
  4a7f6c:	e59f2098 	ldr	r2, [pc, #152]	; 4a800c <_ZN3NPC4LoadERKN7Structs3NPCEPN6glitch7collada15CColladaFactoryE+0x2c0>
  4a7f70:	e1a0000d 	mov	r0, sp
  4a7f74:	e5941024 	ldr	r1, [r4, #36]
  4a7f78:	e08f2002 	add	r2, pc, r2
  4a7f7c:	eb07c28f 	bl	6989c0 <_ZN6glitch5scene10ISceneNode19getSceneNodeFromUIDEPKc>
  4a7f80:	e59d3000 	ldr	r3, [sp]
  4a7f84:	e3530000 	cmp	r3, #0	; 0x0
  4a7f88:	e5843a60 	str	r3, [r4, #2656]
  4a7f8c:	0a000003 	beq	4a7fa0 <_ZN3NPC4LoadERKN7Structs3NPCEPN6glitch7collada15CColladaFactoryE+0x254>
  4a7f90:	e5932000 	ldr	r2, [r3]
  4a7f94:	e512000c 	ldr	r0, [r2, #-12]
  4a7f98:	e0830000 	add	r0, r3, r0
  4a7f9c:	ebfb858e 	bl	3895dc <_ZN6glitch21intrusive_ptr_releaseEPKNS_17IReferenceCountedE>
  4a7fa0:	e3a0303f 	mov	r3, #63	; 0x3f
  4a7fa4:	e3a01000 	mov	r1, #0	; 0x0
  4a7fa8:	e7c71013 	bfi	r1, r3, #0, #8
  4a7fac:	e5940024 	ldr	r0, [r4, #36]
  4a7fb0:	e7cf1413 	bfi	r1, r3, #8, #8
  4a7fb4:	e3a02003 	mov	r2, #3	; 0x3
  4a7fb8:	e7d71813 	bfi	r1, r3, #16, #8
  4a7fbc:	e38114ff 	orr	r1, r1, #-16777216	; 0xff000000
  4a7fc0:	ebfc05ff 	bl	3a97c4 <_ZN9GS3DStuff8SetColorEPN6glitch5scene10ISceneNodeENS0_5video6SColorENS_10eColorTypeE>
  4a7fc4:	eaffffd1 	b	4a7f10 <_ZN3NPC4LoadERKN7Structs3NPCEPN6glitch7collada15CColladaFactoryE+0x1c4>
  4a7fc8:	e59f1040 	ldr	r1, [pc, #64]	; 4a8010 <_ZN3NPC4LoadERKN7Structs3NPCEPN6glitch7collada15CColladaFactoryE+0x2c4>
  4a7fcc:	e3a020c0 	mov	r2, #192	; 0xc0
  4a7fd0:	e3a03001 	mov	r3, #1	; 0x1
  4a7fd4:	e3a0004c 	mov	r0, #76	; 0x4c
  4a7fd8:	e08f1001 	add	r1, pc, r1
  4a7fdc:	ebfb90b2 	bl	38c2ac <_Z11CustomAllocjPKcii>
  4a7fe0:	e1a08000 	mov	r8, r0
  4a7fe4:	eb04f633 	bl	5e58b8 <_ZN16AnimationManagerC1Ev>
  4a7fe8:	e1a00008 	mov	r0, r8
  4a7fec:	e5868000 	str	r8, [r6]
  4a7ff0:	eb04f681 	bl	5e59fc <_ZN16AnimationManager4initEv>
  4a7ff4:	e5960000 	ldr	r0, [r6]
  4a7ff8:	e5941424 	ldr	r1, [r4, #1060]
  4a7ffc:	eaffffa5 	b	4a7e98 <_ZN3NPC4LoadERKN7Structs3NPCEPN6glitch7collada15CColladaFactoryE+0x14c>
  4a8000:	009de63c 	.word	0x009de63c
  4a8004:	009e1c8c 	.word	0x009e1c8c
  4a8008:	00892d54 	.word	0x00892d54
  4a800c:	00892d30 	.word	0x00892d30
  4a8010:	0088ea20 	.word	0x0088ea20
