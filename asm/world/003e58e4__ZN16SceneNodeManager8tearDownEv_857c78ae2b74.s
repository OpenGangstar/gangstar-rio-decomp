/* _ZN16SceneNodeManager8tearDownEv
 * SceneNodeManager::tearDown()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 34328
 * Address: 0x003e58e4  Size: 0x2d8
 * Instruction mode: ARM
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:SceneNodeManager; source candidate from embedded path
 * Source file candidate: SceneNodeManager.cpp
 * Section: .text
 * Alias symbol indices: 34328
 * Status: analysis listing
 */

003e58e4 <_ZN16SceneNodeManager8tearDownEv>:
  3e58e4:	e92d4ff0 	push	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
  3e58e8:	e1a08000 	mov	r8, r0
  3e58ec:	e59f02a4 	ldr	r0, [pc, #676]	; 3e5b98 <_ZN16SceneNodeManager8tearDownEv+0x2b4>
  3e58f0:	e24dd01c 	sub	sp, sp, #28	; 0x1c
  3e58f4:	e08f0000 	add	r0, pc, r0
  3e58f8:	eb145651 	bl	8fb244 <_ZN3glf5Mutex4LockEv>
  3e58fc:	e59f3298 	ldr	r3, [pc, #664]	; 3e5b9c <_ZN16SceneNodeManager8tearDownEv+0x2b8>
  3e5900:	e59f2298 	ldr	r2, [pc, #664]	; 3e5ba0 <_ZN16SceneNodeManager8tearDownEv+0x2bc>
  3e5904:	e08f3003 	add	r3, pc, r3
  3e5908:	e58d3008 	str	r3, [sp, #8]
  3e590c:	e59f3290 	ldr	r3, [pc, #656]	; 3e5ba4 <_ZN16SceneNodeManager8tearDownEv+0x2c0>
  3e5910:	e08f2002 	add	r2, pc, r2
  3e5914:	e08f3003 	add	r3, pc, r3
  3e5918:	e58d300c 	str	r3, [sp, #12]
  3e591c:	e59f3284 	ldr	r3, [pc, #644]	; 3e5ba8 <_ZN16SceneNodeManager8tearDownEv+0x2c4>
  3e5920:	e08f3003 	add	r3, pc, r3
  3e5924:	e58d3010 	str	r3, [sp, #16]
  3e5928:	e598301c 	ldr	r3, [r8, #28]
  3e592c:	e58d2014 	str	r2, [sp, #20]
  3e5930:	e5987018 	ldr	r7, [r8, #24]
  3e5934:	e1570003 	cmp	r7, r3
  3e5938:	0a00006d 	beq	3e5af4 <_ZN16SceneNodeManager8tearDownEv+0x210>
  3e593c:	e4976004 	ldr	r6, [r7], #4
  3e5940:	e3560000 	cmp	r6, #0	; 0x0
  3e5944:	0afffffa 	beq	3e5934 <_ZN16SceneNodeManager8tearDownEv+0x50>
  3e5948:	e59f225c 	ldr	r2, [pc, #604]	; 3e5bac <_ZN16SceneNodeManager8tearDownEv+0x2c8>
  3e594c:	e596301c 	ldr	r3, [r6, #28]
  3e5950:	e5965018 	ldr	r5, [r6, #24]
  3e5954:	e58d2004 	str	r2, [sp, #4]
  3e5958:	e1550003 	cmp	r5, r3
  3e595c:	0a000050 	beq	3e5aa4 <_ZN16SceneNodeManager8tearDownEv+0x1c0>
  3e5960:	e4954004 	ldr	r4, [r5], #4
  3e5964:	e3540000 	cmp	r4, #0	; 0x0
  3e5968:	0afffffa 	beq	3e5958 <_ZN16SceneNodeManager8tearDownEv+0x74>
  3e596c:	e5941004 	ldr	r1, [r4, #4]
  3e5970:	e3510000 	cmp	r1, #0	; 0x0
  3e5974:	0a00002c 	beq	3e5a2c <_ZN16SceneNodeManager8tearDownEv+0x148>
  3e5978:	e594c014 	ldr	ip, [r4, #20]
  3e597c:	e35c0000 	cmp	ip, #0	; 0x0
  3e5980:	0a000006 	beq	3e59a0 <_ZN16SceneNodeManager8tearDownEv+0xbc>
  3e5984:	e3a00000 	mov	r0, #0	; 0x0
  3e5988:	e5943008 	ldr	r3, [r4, #8]
  3e598c:	e1a02000 	mov	r2, r0
  3e5990:	e12fff3c 	blx	ip
  3e5994:	e5941004 	ldr	r1, [r4, #4]
  3e5998:	e3510000 	cmp	r1, #0	; 0x0
  3e599c:	0a00006b 	beq	3e5b50 <_ZN16SceneNodeManager8tearDownEv+0x26c>
  3e59a0:	e5913000 	ldr	r3, [r1]
  3e59a4:	e1a00001 	mov	r0, r1
  3e59a8:	e3a01000 	mov	r1, #0	; 0x0
  3e59ac:	e1a0e00f 	mov	lr, pc
  3e59b0:	e593f054 	ldr	pc, [r3, #84]
  3e59b4:	e5943004 	ldr	r3, [r4, #4]
  3e59b8:	e3530000 	cmp	r3, #0	; 0x0
  3e59bc:	0a00005c 	beq	3e5b34 <_ZN16SceneNodeManager8tearDownEv+0x250>
  3e59c0:	e1a00003 	mov	r0, r3
  3e59c4:	e5933000 	ldr	r3, [r3]
  3e59c8:	e1a0e00f 	mov	lr, pc
  3e59cc:	e593f07c 	ldr	pc, [r3, #124]
  3e59d0:	e2840004 	add	r0, r4, #4	; 0x4
  3e59d4:	eb05f69a 	bl	563444 <_Z12dropAllInOneRKN5boost13intrusive_ptrIN6glitch5scene10ISceneNodeEEE>
  3e59d8:	e594a004 	ldr	sl, [r4, #4]
  3e59dc:	e3a03000 	mov	r3, #0	; 0x0
  3e59e0:	e5843004 	str	r3, [r4, #4]
  3e59e4:	e15a0003 	cmp	sl, r3
  3e59e8:	0a00000f 	beq	3e5a2c <_ZN16SceneNodeManager8tearDownEv+0x148>
  3e59ec:	e59a3000 	ldr	r3, [sl]
  3e59f0:	e3a01001 	mov	r1, #1	; 0x1
  3e59f4:	e513b00c 	ldr	fp, [r3, #-12]
  3e59f8:	e08a900b 	add	r9, sl, fp
  3e59fc:	e2890004 	add	r0, r9, #4	; 0x4
  3e5a00:	ebfe849c 	bl	386c78 <__aeabi_uwrite8+0x648>
  3e5a04:	e3500000 	cmp	r0, #0	; 0x0
  3e5a08:	1a000007 	bne	3e5a2c <_ZN16SceneNodeManager8tearDownEv+0x148>
  3e5a0c:	e1a00009 	mov	r0, r9
  3e5a10:	e79a300b 	ldr	r3, [sl, fp]
  3e5a14:	e1a0e00f 	mov	lr, pc
  3e5a18:	e593f008 	ldr	pc, [r3, #8]
  3e5a1c:	e79a300b 	ldr	r3, [sl, fp]
  3e5a20:	e1a00009 	mov	r0, r9
  3e5a24:	e1a0e00f 	mov	lr, pc
  3e5a28:	e593f004 	ldr	pc, [r3, #4]
  3e5a2c:	e5940008 	ldr	r0, [r4, #8]
  3e5a30:	e3500000 	cmp	r0, #0	; 0x0
  3e5a34:	0a000002 	beq	3e5a44 <_ZN16SceneNodeManager8tearDownEv+0x160>
  3e5a38:	ebfe9b0b 	bl	38c66c <_ZdaPv>
  3e5a3c:	e3a03000 	mov	r3, #0	; 0x0
  3e5a40:	e5843008 	str	r3, [r4, #8]
  3e5a44:	e594a004 	ldr	sl, [r4, #4]
  3e5a48:	e35a0000 	cmp	sl, #0	; 0x0
  3e5a4c:	0a00000f 	beq	3e5a90 <_ZN16SceneNodeManager8tearDownEv+0x1ac>
  3e5a50:	e59a3000 	ldr	r3, [sl]
  3e5a54:	e3a01001 	mov	r1, #1	; 0x1
  3e5a58:	e513b00c 	ldr	fp, [r3, #-12]
  3e5a5c:	e08a900b 	add	r9, sl, fp
  3e5a60:	e2890004 	add	r0, r9, #4	; 0x4
  3e5a64:	ebfe8483 	bl	386c78 <__aeabi_uwrite8+0x648>
  3e5a68:	e3500000 	cmp	r0, #0	; 0x0
  3e5a6c:	1a000007 	bne	3e5a90 <_ZN16SceneNodeManager8tearDownEv+0x1ac>
  3e5a70:	e1a00009 	mov	r0, r9
  3e5a74:	e79a300b 	ldr	r3, [sl, fp]
  3e5a78:	e1a0e00f 	mov	lr, pc
  3e5a7c:	e593f008 	ldr	pc, [r3, #8]
  3e5a80:	e79a300b 	ldr	r3, [sl, fp]
  3e5a84:	e1a00009 	mov	r0, r9
  3e5a88:	e1a0e00f 	mov	lr, pc
  3e5a8c:	e593f004 	ldr	pc, [r3, #4]
  3e5a90:	e1a00004 	mov	r0, r4
  3e5a94:	ebfe9af2 	bl	38c664 <_ZdlPv>
  3e5a98:	e596301c 	ldr	r3, [r6, #28]
  3e5a9c:	e1550003 	cmp	r5, r3
  3e5aa0:	1affffae 	bne	3e5960 <_ZN16SceneNodeManager8tearDownEv+0x7c>
  3e5aa4:	e5963018 	ldr	r3, [r6, #24]
  3e5aa8:	e2860024 	add	r0, r6, #36	; 0x24
  3e5aac:	e586301c 	str	r3, [r6, #28]
  3e5ab0:	eb1455dd 	bl	8fb22c <_ZN3glf5MutexD1Ev>
  3e5ab4:	e5960018 	ldr	r0, [r6, #24]
  3e5ab8:	e3500000 	cmp	r0, #0	; 0x0
  3e5abc:	0a000001 	beq	3e5ac8 <_ZN16SceneNodeManager8tearDownEv+0x1e4>
  3e5ac0:	e3a01000 	mov	r1, #0	; 0x0
  3e5ac4:	ebfe9a2d 	bl	38c380 <_Z10CustomFreePvi>
  3e5ac8:	e5964000 	ldr	r4, [r6]
  3e5acc:	e59f30dc 	ldr	r3, [pc, #220]	; 3e5bb0 <_ZN16SceneNodeManager8tearDownEv+0x2cc>
  3e5ad0:	e244400c 	sub	r4, r4, #12	; 0xc
  3e5ad4:	e79f3003 	ldr	r3, [pc, r3]
  3e5ad8:	e1540003 	cmp	r4, r3
  3e5adc:	1a000024 	bne	3e5b74 <_ZN16SceneNodeManager8tearDownEv+0x290>
  3e5ae0:	e1a00006 	mov	r0, r6
  3e5ae4:	ebfe9ade 	bl	38c664 <_ZdlPv>
  3e5ae8:	e598301c 	ldr	r3, [r8, #28]
  3e5aec:	e1570003 	cmp	r7, r3
  3e5af0:	1affff91 	bne	3e593c <_ZN16SceneNodeManager8tearDownEv+0x58>
  3e5af4:	e5983018 	ldr	r3, [r8, #24]
  3e5af8:	e1a00008 	mov	r0, r8
  3e5afc:	e5981008 	ldr	r1, [r8, #8]
  3e5b00:	e588301c 	str	r3, [r8, #28]
  3e5b04:	eb00819e 	bl	406184 <_ZNSt8_Rb_treeIiSt4pairIKiiESt10_Select1stIS2_ESt4lessIiESaIS2_EE8_M_eraseEPSt13_Rb_tree_nodeIS2_E>
  3e5b08:	e59f00a4 	ldr	r0, [pc, #164]	; 3e5bb4 <_ZN16SceneNodeManager8tearDownEv+0x2d0>
  3e5b0c:	e2883004 	add	r3, r8, #4	; 0x4
  3e5b10:	e5883010 	str	r3, [r8, #16]
  3e5b14:	e588300c 	str	r3, [r8, #12]
  3e5b18:	e08f0000 	add	r0, pc, r0
  3e5b1c:	e3a03000 	mov	r3, #0	; 0x0
  3e5b20:	e5883014 	str	r3, [r8, #20]
  3e5b24:	e5883008 	str	r3, [r8, #8]
  3e5b28:	e28dd01c 	add	sp, sp, #28	; 0x1c
  3e5b2c:	e8bd4ff0 	pop	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
  3e5b30:	ea1455cb 	b	8fb264 <_ZN3glf5Mutex6UnlockEv>
  3e5b34:	e59d3010 	ldr	r3, [sp, #16]
  3e5b38:	e3a010a6 	mov	r1, #166	; 0xa6
  3e5b3c:	e59d0008 	ldr	r0, [sp, #8]
  3e5b40:	e59d200c 	ldr	r2, [sp, #12]
  3e5b44:	ebfe2e0d 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  3e5b48:	e5943004 	ldr	r3, [r4, #4]
  3e5b4c:	eaffff9b 	b	3e59c0 <_ZN16SceneNodeManager8tearDownEv+0xdc>
  3e5b50:	e59d3004 	ldr	r3, [sp, #4]
  3e5b54:	e3a010a6 	mov	r1, #166	; 0xa6
  3e5b58:	e59d0014 	ldr	r0, [sp, #20]
  3e5b5c:	e08f2003 	add	r2, pc, r3
  3e5b60:	e59f3050 	ldr	r3, [pc, #80]	; 3e5bb8 <_ZN16SceneNodeManager8tearDownEv+0x2d4>
  3e5b64:	e08f3003 	add	r3, pc, r3
  3e5b68:	ebfe2e04 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  3e5b6c:	e5941004 	ldr	r1, [r4, #4]
  3e5b70:	eaffff8a 	b	3e59a0 <_ZN16SceneNodeManager8tearDownEv+0xbc>
  3e5b74:	e2840008 	add	r0, r4, #8	; 0x8
  3e5b78:	e3e01000 	mvn	r1, #0	; 0x0
  3e5b7c:	eb2278d7 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  3e5b80:	e3500000 	cmp	r0, #0	; 0x0
  3e5b84:	caffffd5 	bgt	3e5ae0 <_ZN16SceneNodeManager8tearDownEv+0x1fc>
  3e5b88:	e1a00004 	mov	r0, r4
  3e5b8c:	e3a01000 	mov	r1, #0	; 0x0
  3e5b90:	ebfe99fa 	bl	38c380 <_Z10CustomFreePvi>
  3e5b94:	eaffffd1 	b	3e5ae0 <_ZN16SceneNodeManager8tearDownEv+0x1fc>
  3e5b98:	00ab8914 	.word	0x00ab8914
  3e5b9c:	00944490 	.word	0x00944490
  3e5ba0:	00944484 	.word	0x00944484
  3e5ba4:	009494ec 	.word	0x009494ec
  3e5ba8:	009444b0 	.word	0x009444b0
  3e5bac:	009492a4 	.word	0x009492a4
  3e5bb0:	00aa3b88 	.word	0x00aa3b88
  3e5bb4:	00ab86f0 	.word	0x00ab86f0
  3e5bb8:	0094426c 	.word	0x0094426c
