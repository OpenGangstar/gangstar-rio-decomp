/* _ZN16SceneNodeManager16findOrCreatePoolEPKciPN6glitch7collada15CColladaFactoryE
 * SceneNodeManager::findOrCreatePool(char const*, int, glitch::collada::CColladaFactory*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 2362
 * Address: 0x003e5bbc  Size: 0x5ac
 * Instruction mode: ARM
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:SceneNodeManager; source candidate from embedded path
 * Source file candidate: SceneNodeManager.cpp
 * Section: .text
 * Alias symbol indices: 2362
 * Status: analysis listing
 */

003e5bbc <_ZN16SceneNodeManager16findOrCreatePoolEPKciPN6glitch7collada15CColladaFactoryE>:
  3e5bbc:	e92d4ff0 	push	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
  3e5bc0:	e1a06000 	mov	r6, r0
  3e5bc4:	e59f056c 	ldr	r0, [pc, #1388]	; 3e6138 <_ZN16SceneNodeManager16findOrCreatePoolEPKciPN6glitch7collada15CColladaFactoryE+0x57c>
  3e5bc8:	e24dd04c 	sub	sp, sp, #76	; 0x4c
  3e5bcc:	e59f4568 	ldr	r4, [pc, #1384]	; 3e613c <_ZN16SceneNodeManager16findOrCreatePoolEPKciPN6glitch7collada15CColladaFactoryE+0x580>
  3e5bd0:	e1a08002 	mov	r8, r2
  3e5bd4:	e1a07001 	mov	r7, r1
  3e5bd8:	e58d300c 	str	r3, [sp, #12]
  3e5bdc:	e58d0008 	str	r0, [sp, #8]
  3e5be0:	e08f4004 	add	r4, pc, r4
  3e5be4:	e59f0554 	ldr	r0, [pc, #1364]	; 3e6140 <_ZN16SceneNodeManager16findOrCreatePoolEPKciPN6glitch7collada15CColladaFactoryE+0x584>
  3e5be8:	e08f0000 	add	r0, pc, r0
  3e5bec:	eb145594 	bl	8fb244 <_ZN3glf5Mutex4LockEv>
  3e5bf0:	e59d1008 	ldr	r1, [sp, #8]
  3e5bf4:	e3073abc 	movw	r3, #31420	; 0x7abc
  3e5bf8:	e3403001 	movt	r3, #1	; 0x1
  3e5bfc:	e7942001 	ldr	r2, [r4, r1]
  3e5c00:	e59f153c 	ldr	r1, [pc, #1340]	; 3e6144 <_ZN16SceneNodeManager16findOrCreatePoolEPKciPN6glitch7collada15CColladaFactoryE+0x588>
  3e5c04:	e5922000 	ldr	r2, [r2]
  3e5c08:	e7941001 	ldr	r1, [r4, r1]
  3e5c0c:	e7922003 	ldr	r2, [r2, r3]
  3e5c10:	e5d13000 	ldrb	r3, [r1]
  3e5c14:	e592502c 	ldr	r5, [r2, #44]
  3e5c18:	e3530000 	cmp	r3, #0	; 0x0
  3e5c1c:	13a08000 	movne	r8, #0	; 0x0
  3e5c20:	e3550000 	cmp	r5, #0	; 0x0
  3e5c24:	0a000032 	beq	3e5cf4 <_ZN16SceneNodeManager16findOrCreatePoolEPKciPN6glitch7collada15CColladaFactoryE+0x138>
  3e5c28:	e2850004 	add	r0, r5, #4	; 0x4
  3e5c2c:	e3a01001 	mov	r1, #1	; 0x1
  3e5c30:	ebfe8402 	bl	386c40 <__aeabi_uwrite8+0x610>
  3e5c34:	e5953000 	ldr	r3, [r5]
  3e5c38:	e28da03c 	add	sl, sp, #60	; 0x3c
  3e5c3c:	e1a01007 	mov	r1, r7
  3e5c40:	e28d2044 	add	r2, sp, #68	; 0x44
  3e5c44:	e1a0000a 	mov	r0, sl
  3e5c48:	e5937038 	ldr	r7, [r3, #56]
  3e5c4c:	eb0039bc 	bl	3f4344 <_ZNSbIcSt11char_traitsIcEN6glitch4core10SAllocatorIcLNS1_6memory13E_MEMORY_HINTE0EEEEC1EPKcRKS6_>
  3e5c50:	e1a0200a 	mov	r2, sl
  3e5c54:	e28d0040 	add	r0, sp, #64	; 0x40
  3e5c58:	e1a01005 	mov	r1, r5
  3e5c5c:	e12fff37 	blx	r7
  3e5c60:	e59f34e0 	ldr	r3, [pc, #1248]	; 3e6148 <_ZN16SceneNodeManager16findOrCreatePoolEPKciPN6glitch7collada15CColladaFactoryE+0x58c>
  3e5c64:	e59d703c 	ldr	r7, [sp, #60]
  3e5c68:	e7949003 	ldr	r9, [r4, r3]
  3e5c6c:	e247700c 	sub	r7, r7, #12	; 0xc
  3e5c70:	e1570009 	cmp	r7, r9
  3e5c74:	1a000124 	bne	3e610c <_ZN16SceneNodeManager16findOrCreatePoolEPKciPN6glitch7collada15CColladaFactoryE+0x550>
  3e5c78:	e59d1040 	ldr	r1, [sp, #64]
  3e5c7c:	e1a00006 	mov	r0, r6
  3e5c80:	ebfffef7 	bl	3e5864 <_ZNK16SceneNodeManager3crcEPKc>
  3e5c84:	e1a0a000 	mov	sl, r0
  3e5c88:	e1a00006 	mov	r0, r6
  3e5c8c:	e1a0100a 	mov	r1, sl
  3e5c90:	eb000184 	bl	3e62a8 <_ZNK16SceneNodeManager9getPoolIDEi>
  3e5c94:	e3700001 	cmn	r0, #1	; 0x1
  3e5c98:	e1a0b000 	mov	fp, r0
  3e5c9c:	0a00001d 	beq	3e5d18 <_ZN16SceneNodeManager16findOrCreatePoolEPKciPN6glitch7collada15CColladaFactoryE+0x15c>
  3e5ca0:	e5963018 	ldr	r3, [r6, #24]
  3e5ca4:	e7937100 	ldr	r7, [r3, r0, lsl #2]
  3e5ca8:	e5973014 	ldr	r3, [r7, #20]
  3e5cac:	e1580003 	cmp	r8, r3
  3e5cb0:	ca00000b 	bgt	3e5ce4 <_ZN16SceneNodeManager16findOrCreatePoolEPKciPN6glitch7collada15CColladaFactoryE+0x128>
  3e5cb4:	e59d4040 	ldr	r4, [sp, #64]
  3e5cb8:	e244400c 	sub	r4, r4, #12	; 0xc
  3e5cbc:	e1540009 	cmp	r4, r9
  3e5cc0:	1a000109 	bne	3e60ec <_ZN16SceneNodeManager16findOrCreatePoolEPKciPN6glitch7collada15CColladaFactoryE+0x530>
  3e5cc4:	e1a00005 	mov	r0, r5
  3e5cc8:	ebfe8e43 	bl	3895dc <_ZN6glitch21intrusive_ptr_releaseEPKNS_17IReferenceCountedE>
  3e5ccc:	e59f0478 	ldr	r0, [pc, #1144]	; 3e614c <_ZN16SceneNodeManager16findOrCreatePoolEPKciPN6glitch7collada15CColladaFactoryE+0x590>
  3e5cd0:	e08f0000 	add	r0, pc, r0
  3e5cd4:	eb145562 	bl	8fb264 <_ZN3glf5Mutex6UnlockEv>
  3e5cd8:	e1a0000b 	mov	r0, fp
  3e5cdc:	e28dd04c 	add	sp, sp, #76	; 0x4c
  3e5ce0:	e8bd8ff0 	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
  3e5ce4:	e1a00007 	mov	r0, r7
  3e5ce8:	e1a01008 	mov	r1, r8
  3e5cec:	ebfffd26 	bl	3e518c <_ZN4Pool6extendEi>
  3e5cf0:	eaffffef 	b	3e5cb4 <_ZN16SceneNodeManager16findOrCreatePoolEPKciPN6glitch7collada15CColladaFactoryE+0xf8>
  3e5cf4:	e59f0454 	ldr	r0, [pc, #1108]	; 3e6150 <_ZN16SceneNodeManager16findOrCreatePoolEPKciPN6glitch7collada15CColladaFactoryE+0x594>
  3e5cf8:	e3a010a6 	mov	r1, #166	; 0xa6
  3e5cfc:	e59f2450 	ldr	r2, [pc, #1104]	; 3e6154 <_ZN16SceneNodeManager16findOrCreatePoolEPKciPN6glitch7collada15CColladaFactoryE+0x598>
  3e5d00:	e59f3450 	ldr	r3, [pc, #1104]	; 3e6158 <_ZN16SceneNodeManager16findOrCreatePoolEPKciPN6glitch7collada15CColladaFactoryE+0x59c>
  3e5d04:	e08f0000 	add	r0, pc, r0
  3e5d08:	e08f2002 	add	r2, pc, r2
  3e5d0c:	e08f3003 	add	r3, pc, r3
  3e5d10:	ebfe2d9a 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  3e5d14:	eaffffc6 	b	3e5c34 <_ZN16SceneNodeManager16findOrCreatePoolEPKciPN6glitch7collada15CColladaFactoryE+0x78>
  3e5d18:	e2862018 	add	r2, r6, #24	; 0x18
  3e5d1c:	e58d2010 	str	r2, [sp, #16]
  3e5d20:	e1a00002 	mov	r0, r2
  3e5d24:	e3a0b000 	mov	fp, #0	; 0x0
  3e5d28:	eb004839 	bl	3f7e14 <_ZNKSt6vectorIP4Pool13GameAllocatorIS1_EE4sizeEv>
  3e5d2c:	e59dc040 	ldr	ip, [sp, #64]
  3e5d30:	e59f1424 	ldr	r1, [pc, #1060]	; 3e615c <_ZN16SceneNodeManager16findOrCreatePoolEPKciPN6glitch7collada15CColladaFactoryE+0x5a0>
  3e5d34:	e30021ef 	movw	r2, #495	; 0x1ef
  3e5d38:	e3a03001 	mov	r3, #1	; 0x1
  3e5d3c:	e08f1001 	add	r1, pc, r1
  3e5d40:	e58dc004 	str	ip, [sp, #4]
  3e5d44:	e58d0014 	str	r0, [sp, #20]
  3e5d48:	e3a00054 	mov	r0, #84	; 0x54
  3e5d4c:	ebfe9956 	bl	38c2ac <_Z11CustomAllocjPKcii>
  3e5d50:	e59f2408 	ldr	r2, [pc, #1032]	; 3e6160 <_ZN16SceneNodeManager16findOrCreatePoolEPKciPN6glitch7collada15CColladaFactoryE+0x5a4>
  3e5d54:	e3073abc 	movw	r3, #31420	; 0x7abc
  3e5d58:	e3403001 	movt	r3, #1	; 0x1
  3e5d5c:	e7942002 	ldr	r2, [r4, r2]
  3e5d60:	e282200c 	add	r2, r2, #12	; 0xc
  3e5d64:	e1a07000 	mov	r7, r0
  3e5d68:	e59d0008 	ldr	r0, [sp, #8]
  3e5d6c:	e7941000 	ldr	r1, [r4, r0]
  3e5d70:	e59d000c 	ldr	r0, [sp, #12]
  3e5d74:	e587b008 	str	fp, [r7, #8]
  3e5d78:	e5872000 	str	r2, [r7]
  3e5d7c:	e5870004 	str	r0, [r7, #4]
  3e5d80:	e5912000 	ldr	r2, [r1]
  3e5d84:	e7923003 	ldr	r3, [r2, r3]
  3e5d88:	e593301c 	ldr	r3, [r3, #28]
  3e5d8c:	e1a00003 	mov	r0, r3
  3e5d90:	e5933000 	ldr	r3, [r3]
  3e5d94:	e1a0e00f 	mov	lr, pc
  3e5d98:	e593f00c 	ldr	pc, [r3, #12]
  3e5d9c:	e587b020 	str	fp, [r7, #32]
  3e5da0:	e587b010 	str	fp, [r7, #16]
  3e5da4:	e3a01001 	mov	r1, #1	; 0x1
  3e5da8:	e587b014 	str	fp, [r7, #20]
  3e5dac:	e587b018 	str	fp, [r7, #24]
  3e5db0:	e587b01c 	str	fp, [r7, #28]
  3e5db4:	e587000c 	str	r0, [r7, #12]
  3e5db8:	e2870024 	add	r0, r7, #36	; 0x24
  3e5dbc:	eb1454fb 	bl	8fb1b0 <_ZN3glf5MutexC1ENS_9MutexTypeE>
  3e5dc0:	e59dc004 	ldr	ip, [sp, #4]
  3e5dc4:	e1a00007 	mov	r0, r7
  3e5dc8:	e1a0100c 	mov	r1, ip
  3e5dcc:	eb0040a9 	bl	3f6078 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEEaSEPKc>
  3e5dd0:	e5970000 	ldr	r0, [r7]
  3e5dd4:	eb021c53 	bl	46cf28 <_Z18GetFactoryFromNamePKc>
  3e5dd8:	e3500000 	cmp	r0, #0	; 0x0
  3e5ddc:	15870004 	strne	r0, [r7, #4]
  3e5de0:	e596b01c 	ldr	fp, [r6, #28]
  3e5de4:	e5963020 	ldr	r3, [r6, #32]
  3e5de8:	e15b0003 	cmp	fp, r3
  3e5dec:	0a000069 	beq	3e5f98 <_ZN16SceneNodeManager16findOrCreatePoolEPKciPN6glitch7collada15CColladaFactoryE+0x3dc>
  3e5df0:	e35b0000 	cmp	fp, #0	; 0x0
  3e5df4:	158b7000 	strne	r7, [fp]
  3e5df8:	1596b01c 	ldrne	fp, [r6, #28]
  3e5dfc:	e28bb004 	add	fp, fp, #4	; 0x4
  3e5e00:	e586b01c 	str	fp, [r6, #28]
  3e5e04:	e2861004 	add	r1, r6, #4	; 0x4
  3e5e08:	e5963008 	ldr	r3, [r6, #8]
  3e5e0c:	e1a04001 	mov	r4, r1
  3e5e10:	ea000004 	b	3e5e28 <_ZN16SceneNodeManager16findOrCreatePoolEPKciPN6glitch7collada15CColladaFactoryE+0x26c>
  3e5e14:	e5932010 	ldr	r2, [r3, #16]
  3e5e18:	e15a0002 	cmp	sl, r2
  3e5e1c:	d1a04003 	movle	r4, r3
  3e5e20:	c593300c 	ldrgt	r3, [r3, #12]
  3e5e24:	d5933008 	ldrle	r3, [r3, #8]
  3e5e28:	e3530000 	cmp	r3, #0	; 0x0
  3e5e2c:	1afffff8 	bne	3e5e14 <_ZN16SceneNodeManager16findOrCreatePoolEPKciPN6glitch7collada15CColladaFactoryE+0x258>
  3e5e30:	e1510004 	cmp	r1, r4
  3e5e34:	e1a00004 	mov	r0, r4
  3e5e38:	0a000002 	beq	3e5e48 <_ZN16SceneNodeManager16findOrCreatePoolEPKciPN6glitch7collada15CColladaFactoryE+0x28c>
  3e5e3c:	e5943010 	ldr	r3, [r4, #16]
  3e5e40:	e15a0003 	cmp	sl, r3
  3e5e44:	aa000019 	bge	3e5eb0 <_ZN16SceneNodeManager16findOrCreatePoolEPKciPN6glitch7collada15CColladaFactoryE+0x2f4>
  3e5e48:	e1510004 	cmp	r1, r4
  3e5e4c:	e58da01c 	str	sl, [sp, #28]
  3e5e50:	e3a01000 	mov	r1, #0	; 0x0
  3e5e54:	e58d1020 	str	r1, [sp, #32]
  3e5e58:	0a00002c 	beq	3e5f10 <_ZN16SceneNodeManager16findOrCreatePoolEPKciPN6glitch7collada15CColladaFactoryE+0x354>
  3e5e5c:	e5943010 	ldr	r3, [r4, #16]
  3e5e60:	e15a0003 	cmp	sl, r3
  3e5e64:	aa000014 	bge	3e5ebc <_ZN16SceneNodeManager16findOrCreatePoolEPKciPN6glitch7collada15CColladaFactoryE+0x300>
  3e5e68:	e596300c 	ldr	r3, [r6, #12]
  3e5e6c:	e1540003 	cmp	r4, r3
  3e5e70:	0a000009 	beq	3e5e9c <_ZN16SceneNodeManager16findOrCreatePoolEPKciPN6glitch7collada15CColladaFactoryE+0x2e0>
  3e5e74:	e1a00004 	mov	r0, r4
  3e5e78:	eb216530 	bl	c3f340 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x7204>
  3e5e7c:	e59d301c 	ldr	r3, [sp, #28]
  3e5e80:	e5901010 	ldr	r1, [r0, #16]
  3e5e84:	e1a02000 	mov	r2, r0
  3e5e88:	e1510003 	cmp	r1, r3
  3e5e8c:	aa000030 	bge	3e5f54 <_ZN16SceneNodeManager16findOrCreatePoolEPKciPN6glitch7collada15CColladaFactoryE+0x398>
  3e5e90:	e590100c 	ldr	r1, [r0, #12]
  3e5e94:	e3510000 	cmp	r1, #0	; 0x0
  3e5e98:	0a000023 	beq	3e5f2c <_ZN16SceneNodeManager16findOrCreatePoolEPKciPN6glitch7collada15CColladaFactoryE+0x370>
  3e5e9c:	e1a01004 	mov	r1, r4
  3e5ea0:	e1a00006 	mov	r0, r6
  3e5ea4:	e1a02004 	mov	r2, r4
  3e5ea8:	e28d301c 	add	r3, sp, #28	; 0x1c
  3e5eac:	eb00a8ae 	bl	41016c <_ZNSt8_Rb_treeIiSt4pairIKiiESt10_Select1stIS2_ESt4lessIiESaIS2_EE10_M_insert_EPKSt18_Rb_tree_node_baseSB_RKS2_>
  3e5eb0:	e59db014 	ldr	fp, [sp, #20]
  3e5eb4:	e580b014 	str	fp, [r0, #20]
  3e5eb8:	eaffff7a 	b	3e5ca8 <_ZN16SceneNodeManager16findOrCreatePoolEPKciPN6glitch7collada15CColladaFactoryE+0xec>
  3e5ebc:	dafffffb 	ble	3e5eb0 <_ZN16SceneNodeManager16findOrCreatePoolEPKciPN6glitch7collada15CColladaFactoryE+0x2f4>
  3e5ec0:	e5963010 	ldr	r3, [r6, #16]
  3e5ec4:	e1540003 	cmp	r4, r3
  3e5ec8:	0a00002d 	beq	3e5f84 <_ZN16SceneNodeManager16findOrCreatePoolEPKciPN6glitch7collada15CColladaFactoryE+0x3c8>
  3e5ecc:	e1a00004 	mov	r0, r4
  3e5ed0:	eb2164fb 	bl	c3f2c4 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x7188>
  3e5ed4:	e59d201c 	ldr	r2, [sp, #28]
  3e5ed8:	e5903010 	ldr	r3, [r0, #16]
  3e5edc:	e1520003 	cmp	r2, r3
  3e5ee0:	aa000021 	bge	3e5f6c <_ZN16SceneNodeManager16findOrCreatePoolEPKciPN6glitch7collada15CColladaFactoryE+0x3b0>
  3e5ee4:	e594300c 	ldr	r3, [r4, #12]
  3e5ee8:	e3530000 	cmp	r3, #0	; 0x0
  3e5eec:	11a01000 	movne	r1, r0
  3e5ef0:	01a01003 	moveq	r1, r3
  3e5ef4:	01a00006 	moveq	r0, r6
  3e5ef8:	01a02004 	moveq	r2, r4
  3e5efc:	11a00006 	movne	r0, r6
  3e5f00:	11a02001 	movne	r2, r1
  3e5f04:	e28d301c 	add	r3, sp, #28	; 0x1c
  3e5f08:	eb00a897 	bl	41016c <_ZNSt8_Rb_treeIiSt4pairIKiiESt10_Select1stIS2_ESt4lessIiESaIS2_EE10_M_insert_EPKSt18_Rb_tree_node_baseSB_RKS2_>
  3e5f0c:	eaffffe7 	b	3e5eb0 <_ZN16SceneNodeManager16findOrCreatePoolEPKciPN6glitch7collada15CColladaFactoryE+0x2f4>
  3e5f10:	e5963014 	ldr	r3, [r6, #20]
  3e5f14:	e1530001 	cmp	r3, r1
  3e5f18:	0a000007 	beq	3e5f3c <_ZN16SceneNodeManager16findOrCreatePoolEPKciPN6glitch7collada15CColladaFactoryE+0x380>
  3e5f1c:	e5962010 	ldr	r2, [r6, #16]
  3e5f20:	e5923010 	ldr	r3, [r2, #16]
  3e5f24:	e15a0003 	cmp	sl, r3
  3e5f28:	da000003 	ble	3e5f3c <_ZN16SceneNodeManager16findOrCreatePoolEPKciPN6glitch7collada15CColladaFactoryE+0x380>
  3e5f2c:	e1a00006 	mov	r0, r6
  3e5f30:	e28d301c 	add	r3, sp, #28	; 0x1c
  3e5f34:	eb00a88c 	bl	41016c <_ZNSt8_Rb_treeIiSt4pairIKiiESt10_Select1stIS2_ESt4lessIiESaIS2_EE10_M_insert_EPKSt18_Rb_tree_node_baseSB_RKS2_>
  3e5f38:	eaffffdc 	b	3e5eb0 <_ZN16SceneNodeManager16findOrCreatePoolEPKciPN6glitch7collada15CColladaFactoryE+0x2f4>
  3e5f3c:	e28d0024 	add	r0, sp, #36	; 0x24
  3e5f40:	e1a01006 	mov	r1, r6
  3e5f44:	e28d201c 	add	r2, sp, #28	; 0x1c
  3e5f48:	eb00a8a8 	bl	4101f0 <_ZNSt8_Rb_treeIiSt4pairIKiiESt10_Select1stIS2_ESt4lessIiESaIS2_EE16_M_insert_uniqueERKS2_>
  3e5f4c:	e59d0024 	ldr	r0, [sp, #36]
  3e5f50:	eaffffd6 	b	3e5eb0 <_ZN16SceneNodeManager16findOrCreatePoolEPKciPN6glitch7collada15CColladaFactoryE+0x2f4>
  3e5f54:	e28d002c 	add	r0, sp, #44	; 0x2c
  3e5f58:	e1a01006 	mov	r1, r6
  3e5f5c:	e28d201c 	add	r2, sp, #28	; 0x1c
  3e5f60:	eb00a8a2 	bl	4101f0 <_ZNSt8_Rb_treeIiSt4pairIKiiESt10_Select1stIS2_ESt4lessIiESaIS2_EE16_M_insert_uniqueERKS2_>
  3e5f64:	e59d002c 	ldr	r0, [sp, #44]
  3e5f68:	eaffffd0 	b	3e5eb0 <_ZN16SceneNodeManager16findOrCreatePoolEPKciPN6glitch7collada15CColladaFactoryE+0x2f4>
  3e5f6c:	e28d0034 	add	r0, sp, #52	; 0x34
  3e5f70:	e1a01006 	mov	r1, r6
  3e5f74:	e28d201c 	add	r2, sp, #28	; 0x1c
  3e5f78:	eb00a89c 	bl	4101f0 <_ZNSt8_Rb_treeIiSt4pairIKiiESt10_Select1stIS2_ESt4lessIiESaIS2_EE16_M_insert_uniqueERKS2_>
  3e5f7c:	e59d0034 	ldr	r0, [sp, #52]
  3e5f80:	eaffffca 	b	3e5eb0 <_ZN16SceneNodeManager16findOrCreatePoolEPKciPN6glitch7collada15CColladaFactoryE+0x2f4>
  3e5f84:	e1a00006 	mov	r0, r6
  3e5f88:	e1a02004 	mov	r2, r4
  3e5f8c:	e28d301c 	add	r3, sp, #28	; 0x1c
  3e5f90:	eb00a875 	bl	41016c <_ZNSt8_Rb_treeIiSt4pairIKiiESt10_Select1stIS2_ESt4lessIiESaIS2_EE10_M_insert_EPKSt18_Rb_tree_node_baseSB_RKS2_>
  3e5f94:	eaffffc5 	b	3e5eb0 <_ZN16SceneNodeManager16findOrCreatePoolEPKciPN6glitch7collada15CColladaFactoryE+0x2f4>
  3e5f98:	e59d0010 	ldr	r0, [sp, #16]
  3e5f9c:	eb00479c 	bl	3f7e14 <_ZNKSt6vectorIP4Pool13GameAllocatorIS1_EE4sizeEv>
  3e5fa0:	e3700107 	cmn	r0, #-1073741823	; 0xc0000001
  3e5fa4:	0a000060 	beq	3e612c <_ZN16SceneNodeManager16findOrCreatePoolEPKciPN6glitch7collada15CColladaFactoryE+0x570>
  3e5fa8:	e59d0010 	ldr	r0, [sp, #16]
  3e5fac:	eb004798 	bl	3f7e14 <_ZNKSt6vectorIP4Pool13GameAllocatorIS1_EE4sizeEv>
  3e5fb0:	e1a04000 	mov	r4, r0
  3e5fb4:	e59d0010 	ldr	r0, [sp, #16]
  3e5fb8:	eb004795 	bl	3f7e14 <_ZNKSt6vectorIP4Pool13GameAllocatorIS1_EE4sizeEv>
  3e5fbc:	e3500001 	cmp	r0, #1	; 0x1
  3e5fc0:	20844000 	addcs	r4, r4, r0
  3e5fc4:	32844001 	addcc	r4, r4, #1	; 0x1
  3e5fc8:	e59d0010 	ldr	r0, [sp, #16]
  3e5fcc:	eb004790 	bl	3f7e14 <_ZNKSt6vectorIP4Pool13GameAllocatorIS1_EE4sizeEv>
  3e5fd0:	e1540000 	cmp	r4, r0
  3e5fd4:	33e04103 	mvncc	r4, #-1073741824	; 0xc0000000
  3e5fd8:	3a000002 	bcc	3e5fe8 <_ZN16SceneNodeManager16findOrCreatePoolEPKciPN6glitch7collada15CColladaFactoryE+0x42c>
  3e5fdc:	e3e03103 	mvn	r3, #-1073741824	; 0xc0000000
  3e5fe0:	e1540003 	cmp	r4, r3
  3e5fe4:	21a04003 	movcs	r4, r3
  3e5fe8:	e5963018 	ldr	r3, [r6, #24]
  3e5fec:	e3540000 	cmp	r4, #0	; 0x0
  3e5ff0:	058d4008 	streq	r4, [sp, #8]
  3e5ff4:	e063300b 	rsb	r3, r3, fp
  3e5ff8:	e1a03143 	asr	r3, r3, #2
  3e5ffc:	0a000006 	beq	3e601c <_ZN16SceneNodeManager16findOrCreatePoolEPKciPN6glitch7collada15CColladaFactoryE+0x460>
  3e6000:	e1a04104 	lsl	r4, r4, #2
  3e6004:	e58d3004 	str	r3, [sp, #4]
  3e6008:	e1a00004 	mov	r0, r4
  3e600c:	e58d4008 	str	r4, [sp, #8]
  3e6010:	ebfe98d4 	bl	38c368 <_Z11CustomAllocj>
  3e6014:	e59d3004 	ldr	r3, [sp, #4]
  3e6018:	e1a04000 	mov	r4, r0
  3e601c:	e0842103 	add	r2, r4, r3, lsl #2
  3e6020:	e3520000 	cmp	r2, #0	; 0x0
  3e6024:	17847103 	strne	r7, [r4, r3, lsl #2]
  3e6028:	e5961018 	ldr	r1, [r6, #24]
  3e602c:	e15b0001 	cmp	fp, r1
  3e6030:	01a03004 	moveq	r3, r4
  3e6034:	0a00000d 	beq	3e6070 <_ZN16SceneNodeManager16findOrCreatePoolEPKciPN6glitch7collada15CColladaFactoryE+0x4b4>
  3e6038:	e2810004 	add	r0, r1, #4	; 0x4
  3e603c:	e3a03000 	mov	r3, #0	; 0x0
  3e6040:	e060000b 	rsb	r0, r0, fp
  3e6044:	e3c00003 	bic	r0, r0, #3	; 0x3
  3e6048:	e2800004 	add	r0, r0, #4	; 0x4
  3e604c:	e0842003 	add	r2, r4, r3
  3e6050:	e3520000 	cmp	r2, #0	; 0x0
  3e6054:	17912003 	ldrne	r2, [r1, r3]
  3e6058:	17842003 	strne	r2, [r4, r3]
  3e605c:	e2833004 	add	r3, r3, #4	; 0x4
  3e6060:	e1530000 	cmp	r3, r0
  3e6064:	1afffff8 	bne	3e604c <_ZN16SceneNodeManager16findOrCreatePoolEPKciPN6glitch7collada15CColladaFactoryE+0x490>
  3e6068:	e081b003 	add	fp, r1, r3
  3e606c:	e0843003 	add	r3, r4, r3
  3e6070:	e596c01c 	ldr	ip, [r6, #28]
  3e6074:	e2833004 	add	r3, r3, #4	; 0x4
  3e6078:	e15c000b 	cmp	ip, fp
  3e607c:	0a00000d 	beq	3e60b8 <_ZN16SceneNodeManager16findOrCreatePoolEPKciPN6glitch7collada15CColladaFactoryE+0x4fc>
  3e6080:	e1a0100b 	mov	r1, fp
  3e6084:	e1a02003 	mov	r2, r3
  3e6088:	e3520000 	cmp	r2, #0	; 0x0
  3e608c:	15910000 	ldrne	r0, [r1]
  3e6090:	e2811004 	add	r1, r1, #4	; 0x4
  3e6094:	15820000 	strne	r0, [r2]
  3e6098:	e15c0001 	cmp	ip, r1
  3e609c:	e2822004 	add	r2, r2, #4	; 0x4
  3e60a0:	1afffff8 	bne	3e6088 <_ZN16SceneNodeManager16findOrCreatePoolEPKciPN6glitch7collada15CColladaFactoryE+0x4cc>
  3e60a4:	e28b2004 	add	r2, fp, #4	; 0x4
  3e60a8:	e062200c 	rsb	r2, r2, ip
  3e60ac:	e3c22003 	bic	r2, r2, #3	; 0x3
  3e60b0:	e2822004 	add	r2, r2, #4	; 0x4
  3e60b4:	e0833002 	add	r3, r3, r2
  3e60b8:	e5960018 	ldr	r0, [r6, #24]
  3e60bc:	e3500000 	cmp	r0, #0	; 0x0
  3e60c0:	0a000003 	beq	3e60d4 <_ZN16SceneNodeManager16findOrCreatePoolEPKciPN6glitch7collada15CColladaFactoryE+0x518>
  3e60c4:	e3a01000 	mov	r1, #0	; 0x0
  3e60c8:	e58d3004 	str	r3, [sp, #4]
  3e60cc:	ebfe98ab 	bl	38c380 <_Z10CustomFreePvi>
  3e60d0:	e59d3004 	ldr	r3, [sp, #4]
  3e60d4:	e59d1008 	ldr	r1, [sp, #8]
  3e60d8:	e586301c 	str	r3, [r6, #28]
  3e60dc:	e0842001 	add	r2, r4, r1
  3e60e0:	e5864018 	str	r4, [r6, #24]
  3e60e4:	e5862020 	str	r2, [r6, #32]
  3e60e8:	eaffff45 	b	3e5e04 <_ZN16SceneNodeManager16findOrCreatePoolEPKciPN6glitch7collada15CColladaFactoryE+0x248>
  3e60ec:	e2840008 	add	r0, r4, #8	; 0x8
  3e60f0:	e3e01000 	mvn	r1, #0	; 0x0
  3e60f4:	eb227779 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  3e60f8:	e3500000 	cmp	r0, #0	; 0x0
  3e60fc:	cafffef0 	bgt	3e5cc4 <_ZN16SceneNodeManager16findOrCreatePoolEPKciPN6glitch7collada15CColladaFactoryE+0x108>
  3e6100:	e1a00004 	mov	r0, r4
  3e6104:	ebfe98fc 	bl	38c4fc <_Z10GlitchFreePv>
  3e6108:	eafffeed 	b	3e5cc4 <_ZN16SceneNodeManager16findOrCreatePoolEPKciPN6glitch7collada15CColladaFactoryE+0x108>
  3e610c:	e2870008 	add	r0, r7, #8	; 0x8
  3e6110:	e3e01000 	mvn	r1, #0	; 0x0
  3e6114:	eb227771 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  3e6118:	e3500000 	cmp	r0, #0	; 0x0
  3e611c:	cafffed5 	bgt	3e5c78 <_ZN16SceneNodeManager16findOrCreatePoolEPKciPN6glitch7collada15CColladaFactoryE+0xbc>
  3e6120:	e1a00007 	mov	r0, r7
  3e6124:	ebfe98f4 	bl	38c4fc <_Z10GlitchFreePv>
  3e6128:	eafffed2 	b	3e5c78 <_ZN16SceneNodeManager16findOrCreatePoolEPKciPN6glitch7collada15CColladaFactoryE+0xbc>
  3e612c:	e59f0030 	ldr	r0, [pc, #48]	; 3e6164 <_ZN16SceneNodeManager16findOrCreatePoolEPKciPN6glitch7collada15CColladaFactoryE+0x5a8>
  3e6130:	e08f0000 	add	r0, pc, r0
  3e6134:	eb214cfd 	bl	c39530 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x13f4>
  3e6138:	000047e0 	.word	0x000047e0
  3e613c:	00a9f8c4 	.word	0x00a9f8c4
  3e6140:	00ab8620 	.word	0x00ab8620
  3e6144:	0000202c 	.word	0x0000202c
  3e6148:	00002a74 	.word	0x00002a74
  3e614c:	00ab8538 	.word	0x00ab8538
  3e6150:	00944090 	.word	0x00944090
  3e6154:	0095011c 	.word	0x0095011c
  3e6158:	009440c4 	.word	0x009440c4
  3e615c:	00948254 	.word	0x00948254
  3e6160:	000041b8 	.word	0x000041b8
  3e6164:	00943d6c 	.word	0x00943d6c
