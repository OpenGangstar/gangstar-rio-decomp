/* _ZN11SpawnDebugs10onSetValueERKSs
 * SpawnDebugs::onSetValue(std::basic_string<char, std::char_traits<char>, std::allocator<char> > const&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 19525
 * Address: 0x003a29a4  Size: 0x5d4
 * Instruction mode: ARM
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:SpawnDebugs
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 19525
 * Status: analysis listing
 */

003a29a4 <_ZN11SpawnDebugs10onSetValueERKSs>:
  3a29a4:	e92d4ff0 	push	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
  3a29a8:	e1a0a001 	mov	sl, r1
  3a29ac:	e1a05000 	mov	r5, r0
  3a29b0:	e1a00001 	mov	r0, r1
  3a29b4:	e59f157c 	ldr	r1, [pc, #1404]	; 3a2f38 <_ZN11SpawnDebugs10onSetValueERKSs+0x594>
  3a29b8:	e24dd07c 	sub	sp, sp, #124	; 0x7c
  3a29bc:	e59f6578 	ldr	r6, [pc, #1400]	; 3a2f3c <_ZN11SpawnDebugs10onSetValueERKSs+0x598>
  3a29c0:	e08f1001 	add	r1, pc, r1
  3a29c4:	eb232f2f 	bl	c6e688 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x3654c>
  3a29c8:	e08f6006 	add	r6, pc, r6
  3a29cc:	e3500000 	cmp	r0, #0	; 0x0
  3a29d0:	13a04000 	movne	r4, #0	; 0x0
  3a29d4:	13a07001 	movne	r7, #1	; 0x1
  3a29d8:	11a08004 	movne	r8, r4
  3a29dc:	0a00006a 	beq	3a2b8c <_ZN11SpawnDebugs10onSetValueERKSs+0x1e8>
  3a29e0:	e59f1558 	ldr	r1, [pc, #1368]	; 3a2f40 <_ZN11SpawnDebugs10onSetValueERKSs+0x59c>
  3a29e4:	e1a0000a 	mov	r0, sl
  3a29e8:	e08f1001 	add	r1, pc, r1
  3a29ec:	eb232f25 	bl	c6e688 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x3654c>
  3a29f0:	e3500000 	cmp	r0, #0	; 0x0
  3a29f4:	1a000046 	bne	3a2b14 <_ZN11SpawnDebugs10onSetValueERKSs+0x170>
  3a29f8:	e5950060 	ldr	r0, [r5, #96]
  3a29fc:	eb0477c0 	bl	4c0904 <_ZN10SpawnPoint5spawnEi>
  3a2a00:	e5d58086 	ldrb	r8, [r5, #134]
  3a2a04:	e5d5708b 	ldrb	r7, [r5, #139]
  3a2a08:	e1a04000 	mov	r4, r0
  3a2a0c:	e3540000 	cmp	r4, #0	; 0x0
  3a2a10:	0a000033 	beq	3a2ae4 <_ZN11SpawnDebugs10onSetValueERKSs+0x140>
  3a2a14:	e5943008 	ldr	r3, [r4, #8]
  3a2a18:	e3570000 	cmp	r7, #0	; 0x0
  3a2a1c:	13833080 	orrne	r3, r3, #128	; 0x80
  3a2a20:	03c33080 	biceq	r3, r3, #128	; 0x80
  3a2a24:	e5843008 	str	r3, [r4, #8]
  3a2a28:	e594304c 	ldr	r3, [r4, #76]
  3a2a2c:	e5d33020 	ldrb	r3, [r3, #32]
  3a2a30:	e3530000 	cmp	r3, #0	; 0x0
  3a2a34:	0a00002c 	beq	3a2aec <_ZN11SpawnDebugs10onSetValueERKSs+0x148>
  3a2a38:	e5d5308f 	ldrb	r3, [r5, #143]
  3a2a3c:	e3530000 	cmp	r3, #0	; 0x0
  3a2a40:	0a000029 	beq	3a2aec <_ZN11SpawnDebugs10onSetValueERKSs+0x148>
  3a2a44:	e59f04f8 	ldr	r0, [pc, #1272]	; 3a2f44 <_ZN11SpawnDebugs10onSetValueERKSs+0x5a0>
  3a2a48:	e1a01004 	mov	r1, r4
  3a2a4c:	e3e02000 	mvn	r2, #0	; 0x0
  3a2a50:	e3a03000 	mov	r3, #0	; 0x0
  3a2a54:	e7960000 	ldr	r0, [r6, r0]
  3a2a58:	eb08ee24 	bl	5de2f0 <_ZN17GameObjectManager17spawnNPCInVehicleEP7VehicleiP3NPC>
  3a2a5c:	e5903000 	ldr	r3, [r0]
  3a2a60:	e1a0a000 	mov	sl, r0
  3a2a64:	e1a0e00f 	mov	lr, pc
  3a2a68:	e593f17c 	ldr	pc, [r3, #380]
  3a2a6c:	e59f34d4 	ldr	r3, [pc, #1236]	; 3a2f48 <_ZN11SpawnDebugs10onSetValueERKSs+0x5a4>
  3a2a70:	e7963003 	ldr	r3, [r6, r3]
  3a2a74:	e5931000 	ldr	r1, [r3]
  3a2a78:	eb02af07 	bl	44e69c <_ZN12AIController11setBehaviorEPK8Behavior>
  3a2a7c:	e59a3008 	ldr	r3, [sl, #8]
  3a2a80:	e3570000 	cmp	r7, #0	; 0x0
  3a2a84:	13833080 	orrne	r3, r3, #128	; 0x80
  3a2a88:	03c33080 	biceq	r3, r3, #128	; 0x80
  3a2a8c:	e3580000 	cmp	r8, #0	; 0x0
  3a2a90:	e58a3008 	str	r3, [sl, #8]
  3a2a94:	1a000048 	bne	3a2bbc <_ZN11SpawnDebugs10onSetValueERKSs+0x218>
  3a2a98:	e5d53084 	ldrb	r3, [r5, #132]
  3a2a9c:	e3530000 	cmp	r3, #0	; 0x0
  3a2aa0:	0a00000f 	beq	3a2ae4 <_ZN11SpawnDebugs10onSetValueERKSs+0x140>
  3a2aa4:	e594304c 	ldr	r3, [r4, #76]
  3a2aa8:	e3a00002 	mov	r0, #2	; 0x2
  3a2aac:	e3a01000 	mov	r1, #0	; 0x0
  3a2ab0:	e1c381d8 	ldrd	r8, [r3, #24]
  3a2ab4:	e0082000 	and	r2, r8, r0
  3a2ab8:	e0093001 	and	r3, r9, r1
  3a2abc:	e192c003 	orrs	ip, r2, r3
  3a2ac0:	0a000007 	beq	3a2ae4 <_ZN11SpawnDebugs10onSetValueERKSs+0x140>
  3a2ac4:	e5943000 	ldr	r3, [r4]
  3a2ac8:	e1a00004 	mov	r0, r4
  3a2acc:	e1a0e00f 	mov	lr, pc
  3a2ad0:	e593f17c 	ldr	pc, [r3, #380]
  3a2ad4:	e59f346c 	ldr	r3, [pc, #1132]	; 3a2f48 <_ZN11SpawnDebugs10onSetValueERKSs+0x5a4>
  3a2ad8:	e7963003 	ldr	r3, [r6, r3]
  3a2adc:	e5931000 	ldr	r1, [r3]
  3a2ae0:	eb02aeed 	bl	44e69c <_ZN12AIController11setBehaviorEPK8Behavior>
  3a2ae4:	e28dd07c 	add	sp, sp, #124	; 0x7c
  3a2ae8:	e8bd8ff0 	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
  3a2aec:	e3580000 	cmp	r8, #0	; 0x0
  3a2af0:	0affffe8 	beq	3a2a98 <_ZN11SpawnDebugs10onSetValueERKSs+0xf4>
  3a2af4:	e5943000 	ldr	r3, [r4]
  3a2af8:	e1a00004 	mov	r0, r4
  3a2afc:	e1a0e00f 	mov	lr, pc
  3a2b00:	e593f0fc 	ldr	pc, [r3, #252]
  3a2b04:	e5d53084 	ldrb	r3, [r5, #132]
  3a2b08:	e3530000 	cmp	r3, #0	; 0x0
  3a2b0c:	0afffff4 	beq	3a2ae4 <_ZN11SpawnDebugs10onSetValueERKSs+0x140>
  3a2b10:	eaffffe3 	b	3a2aa4 <_ZN11SpawnDebugs10onSetValueERKSs+0x100>
  3a2b14:	e59f1430 	ldr	r1, [pc, #1072]	; 3a2f4c <_ZN11SpawnDebugs10onSetValueERKSs+0x5a8>
  3a2b18:	e1a0000a 	mov	r0, sl
  3a2b1c:	e08f1001 	add	r1, pc, r1
  3a2b20:	eb232ed8 	bl	c6e688 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x3654c>
  3a2b24:	e3500000 	cmp	r0, #0	; 0x0
  3a2b28:	1a000005 	bne	3a2b44 <_ZN11SpawnDebugs10onSetValueERKSs+0x1a0>
  3a2b2c:	e5950064 	ldr	r0, [r5, #100]
  3a2b30:	eb047773 	bl	4c0904 <_ZN10SpawnPoint5spawnEi>
  3a2b34:	e5d58087 	ldrb	r8, [r5, #135]
  3a2b38:	e5d5708c 	ldrb	r7, [r5, #140]
  3a2b3c:	e1a04000 	mov	r4, r0
  3a2b40:	eaffffb1 	b	3a2a0c <_ZN11SpawnDebugs10onSetValueERKSs+0x68>
  3a2b44:	e59f1404 	ldr	r1, [pc, #1028]	; 3a2f50 <_ZN11SpawnDebugs10onSetValueERKSs+0x5ac>
  3a2b48:	e1a0000a 	mov	r0, sl
  3a2b4c:	e08f1001 	add	r1, pc, r1
  3a2b50:	eb232ecc 	bl	c6e688 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x3654c>
  3a2b54:	e3500000 	cmp	r0, #0	; 0x0
  3a2b58:	0a000011 	beq	3a2ba4 <_ZN11SpawnDebugs10onSetValueERKSs+0x200>
  3a2b5c:	e59f13f0 	ldr	r1, [pc, #1008]	; 3a2f54 <_ZN11SpawnDebugs10onSetValueERKSs+0x5b0>
  3a2b60:	e1a0000a 	mov	r0, sl
  3a2b64:	e08f1001 	add	r1, pc, r1
  3a2b68:	eb232ec6 	bl	c6e688 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x3654c>
  3a2b6c:	e3500000 	cmp	r0, #0	; 0x0
  3a2b70:	1a000016 	bne	3a2bd0 <_ZN11SpawnDebugs10onSetValueERKSs+0x22c>
  3a2b74:	e595006c 	ldr	r0, [r5, #108]
  3a2b78:	eb047761 	bl	4c0904 <_ZN10SpawnPoint5spawnEi>
  3a2b7c:	e5d58087 	ldrb	r8, [r5, #135]
  3a2b80:	e5d5708c 	ldrb	r7, [r5, #140]
  3a2b84:	e1a04000 	mov	r4, r0
  3a2b88:	eaffff9f 	b	3a2a0c <_ZN11SpawnDebugs10onSetValueERKSs+0x68>
  3a2b8c:	e595005c 	ldr	r0, [r5, #92]
  3a2b90:	eb04775b 	bl	4c0904 <_ZN10SpawnPoint5spawnEi>
  3a2b94:	e5d58086 	ldrb	r8, [r5, #134]
  3a2b98:	e5d5708b 	ldrb	r7, [r5, #139]
  3a2b9c:	e1a04000 	mov	r4, r0
  3a2ba0:	eaffff8e 	b	3a29e0 <_ZN11SpawnDebugs10onSetValueERKSs+0x3c>
  3a2ba4:	e5950068 	ldr	r0, [r5, #104]
  3a2ba8:	eb047755 	bl	4c0904 <_ZN10SpawnPoint5spawnEi>
  3a2bac:	e5d58087 	ldrb	r8, [r5, #135]
  3a2bb0:	e5d5708c 	ldrb	r7, [r5, #140]
  3a2bb4:	e1a04000 	mov	r4, r0
  3a2bb8:	eaffff93 	b	3a2a0c <_ZN11SpawnDebugs10onSetValueERKSs+0x68>
  3a2bbc:	e1a0000a 	mov	r0, sl
  3a2bc0:	e59a3000 	ldr	r3, [sl]
  3a2bc4:	e1a0e00f 	mov	lr, pc
  3a2bc8:	e593f0fc 	ldr	pc, [r3, #252]
  3a2bcc:	eaffffc8 	b	3a2af4 <_ZN11SpawnDebugs10onSetValueERKSs+0x150>
  3a2bd0:	e59f1380 	ldr	r1, [pc, #896]	; 3a2f58 <_ZN11SpawnDebugs10onSetValueERKSs+0x5b4>
  3a2bd4:	e1a0000a 	mov	r0, sl
  3a2bd8:	e08f1001 	add	r1, pc, r1
  3a2bdc:	eb232ea9 	bl	c6e688 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x3654c>
  3a2be0:	e3500000 	cmp	r0, #0	; 0x0
  3a2be4:	0a00000e 	beq	3a2c24 <_ZN11SpawnDebugs10onSetValueERKSs+0x280>
  3a2be8:	e59f136c 	ldr	r1, [pc, #876]	; 3a2f5c <_ZN11SpawnDebugs10onSetValueERKSs+0x5b8>
  3a2bec:	e1a0000a 	mov	r0, sl
  3a2bf0:	e08f1001 	add	r1, pc, r1
  3a2bf4:	eb232ea3 	bl	c6e688 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x3654c>
  3a2bf8:	e2509000 	subs	r9, r0, #0	; 0x0
  3a2bfc:	1a00009b 	bne	3a2e70 <_ZN11SpawnDebugs10onSetValueERKSs+0x4cc>
  3a2c00:	e5d53090 	ldrb	r3, [r5, #144]
  3a2c04:	e3530000 	cmp	r3, #0	; 0x0
  3a2c08:	1a00000b 	bne	3a2c3c <_ZN11SpawnDebugs10onSetValueERKSs+0x298>
  3a2c0c:	e5950074 	ldr	r0, [r5, #116]
  3a2c10:	eb04773b 	bl	4c0904 <_ZN10SpawnPoint5spawnEi>
  3a2c14:	e1a04000 	mov	r4, r0
  3a2c18:	e5d58087 	ldrb	r8, [r5, #135]
  3a2c1c:	e5d5708c 	ldrb	r7, [r5, #140]
  3a2c20:	eaffff79 	b	3a2a0c <_ZN11SpawnDebugs10onSetValueERKSs+0x68>
  3a2c24:	e5950070 	ldr	r0, [r5, #112]
  3a2c28:	eb047735 	bl	4c0904 <_ZN10SpawnPoint5spawnEi>
  3a2c2c:	e5d58087 	ldrb	r8, [r5, #135]
  3a2c30:	e5d5708c 	ldrb	r7, [r5, #140]
  3a2c34:	e1a04000 	mov	r4, r0
  3a2c38:	eaffff73 	b	3a2a0c <_ZN11SpawnDebugs10onSetValueERKSs+0x68>
  3a2c3c:	e59f331c 	ldr	r3, [pc, #796]	; 3a2f60 <_ZN11SpawnDebugs10onSetValueERKSs+0x5bc>
  3a2c40:	e28d7060 	add	r7, sp, #96	; 0x60
  3a2c44:	eddf7aba 	flds	s15, [pc, #744]
  3a2c48:	e1a00007 	mov	r0, r7
  3a2c4c:	edcd7a1d 	fsts	s15, [sp, #116]
  3a2c50:	e28d103c 	add	r1, sp, #60	; 0x3c
  3a2c54:	e796a003 	ldr	sl, [r6, r3]
  3a2c58:	e28d8054 	add	r8, sp, #84	; 0x54
  3a2c5c:	e58d1008 	str	r1, [sp, #8]
  3a2c60:	e28db048 	add	fp, sp, #72	; 0x48
  3a2c64:	e59a3000 	ldr	r3, [sl]
  3a2c68:	e1a01003 	mov	r1, r3
  3a2c6c:	e5933000 	ldr	r3, [r3]
  3a2c70:	e1a0e00f 	mov	lr, pc
  3a2c74:	e593f06c 	ldr	pc, [r3, #108]
  3a2c78:	e59a3000 	ldr	r3, [sl]
  3a2c7c:	e1a00008 	mov	r0, r8
  3a2c80:	e1a01003 	mov	r1, r3
  3a2c84:	e5933000 	ldr	r3, [r3]
  3a2c88:	e1a0e00f 	mov	lr, pc
  3a2c8c:	e593f078 	ldr	pc, [r3, #120]
  3a2c90:	e3002000 	movw	r2, #0	; 0x0
  3a2c94:	e1a01008 	mov	r1, r8
  3a2c98:	e1a0000b 	mov	r0, fp
  3a2c9c:	e34423fa 	movt	r2, #17402	; 0x43fa
  3a2ca0:	eb0146e5 	bl	3f483c <_ZNK6glitch4core8vector3dIfEmlEf>
  3a2ca4:	e1a01007 	mov	r1, r7
  3a2ca8:	e1a0200b 	mov	r2, fp
  3a2cac:	e59d0008 	ldr	r0, [sp, #8]
  3a2cb0:	eb0146b8 	bl	3f4798 <_ZNK6glitch4core8vector3dIfEplERKS2_>
  3a2cb4:	e28d2074 	add	r2, sp, #116	; 0x74
  3a2cb8:	e59d1008 	ldr	r1, [sp, #8]
  3a2cbc:	e28d0070 	add	r0, sp, #112	; 0x70
  3a2cc0:	eb00d57a 	bl	3d82b0 <_ZN16PhysicAttributes18GetTriangleFromPosERKN6glitch4core8vector3dIfEERf>
  3a2cc4:	e59f3298 	ldr	r3, [pc, #664]	; 3a2f64 <_ZN11SpawnDebugs10onSetValueERKSs+0x5c0>
  3a2cc8:	e28d1030 	add	r1, sp, #48	; 0x30
  3a2ccc:	e58d9030 	str	r9, [sp, #48]
  3a2cd0:	e58d9034 	str	r9, [sp, #52]
  3a2cd4:	e7960003 	ldr	r0, [r6, r3]
  3a2cd8:	e58d9038 	str	r9, [sp, #56]
  3a2cdc:	eb046c3f 	bl	4bdde0 <_ZN8SpawnMgr20GetVisibleSpawnZonesERSt6vectorIP9SpawnZone13GameAllocatorIS2_EE>
  3a2ce0:	e59d2030 	ldr	r2, [sp, #48]
  3a2ce4:	e59d3034 	ldr	r3, [sp, #52]
  3a2ce8:	e0623003 	rsb	r3, r2, r3
  3a2cec:	e58d2008 	str	r2, [sp, #8]
  3a2cf0:	e1b03143 	asrs	r3, r3, #2
  3a2cf4:	e58d300c 	str	r3, [sp, #12]
  3a2cf8:	0a000055 	beq	3a2e54 <_ZN11SpawnDebugs10onSetValueERKSs+0x4b0>
  3a2cfc:	e1dd17b0 	ldrh	r1, [sp, #112]
  3a2d00:	e3082ba3 	movw	r2, #35747	; 0x8ba3
  3a2d04:	e5dd3072 	ldrb	r3, [sp, #114]
  3a2d08:	e34b2a2e 	movt	r2, #47662	; 0xba2e
  3a2d0c:	e58d5014 	str	r5, [sp, #20]
  3a2d10:	e1ddc7b2 	ldrh	ip, [sp, #114]
  3a2d14:	e1a05003 	mov	r5, r3
  3a2d18:	e58d101c 	str	r1, [sp, #28]
  3a2d1c:	e58d2018 	str	r2, [sp, #24]
  3a2d20:	e58d4010 	str	r4, [sp, #16]
  3a2d24:	ea000003 	b	3a2d38 <_ZN11SpawnDebugs10onSetValueERKSs+0x394>
  3a2d28:	e59d200c 	ldr	r2, [sp, #12]
  3a2d2c:	e2899001 	add	r9, r9, #1	; 0x1
  3a2d30:	e1590002 	cmp	r9, r2
  3a2d34:	0a000059 	beq	3a2ea0 <_ZN11SpawnDebugs10onSetValueERKSs+0x4fc>
  3a2d38:	e59d3008 	ldr	r3, [sp, #8]
  3a2d3c:	e793b109 	ldr	fp, [r3, r9, lsl #2]
  3a2d40:	e59b3088 	ldr	r3, [fp, #136]
  3a2d44:	e3530001 	cmp	r3, #1	; 0x1
  3a2d48:	1afffff6 	bne	3a2d28 <_ZN11SpawnDebugs10onSetValueERKSs+0x384>
  3a2d4c:	e59b308c 	ldr	r3, [fp, #140]
  3a2d50:	e3530001 	cmp	r3, #1	; 0x1
  3a2d54:	1afffff3 	bne	3a2d28 <_ZN11SpawnDebugs10onSetValueERKSs+0x384>
  3a2d58:	e59b00c0 	ldr	r0, [fp, #192]
  3a2d5c:	e59b40c4 	ldr	r4, [fp, #196]
  3a2d60:	e59d1018 	ldr	r1, [sp, #24]
  3a2d64:	e0604004 	rsb	r4, r0, r4
  3a2d68:	e1a04144 	asr	r4, r4, #2
  3a2d6c:	e0040491 	mul	r4, r1, r4
  3a2d70:	e3540000 	cmp	r4, #0	; 0x0
  3a2d74:	0affffeb 	beq	3a2d28 <_ZN11SpawnDebugs10onSetValueERKSs+0x384>
  3a2d78:	e3a02000 	mov	r2, #0	; 0x0
  3a2d7c:	e59d701c 	ldr	r7, [sp, #28]
  3a2d80:	e1a01002 	mov	r1, r2
  3a2d84:	ea000001 	b	3a2d90 <_ZN11SpawnDebugs10onSetValueERKSs+0x3ec>
  3a2d88:	e1510004 	cmp	r1, r4
  3a2d8c:	0affffe5 	beq	3a2d28 <_ZN11SpawnDebugs10onSetValueERKSs+0x384>
  3a2d90:	e0808002 	add	r8, r0, r2
  3a2d94:	e30f3ff8 	movw	r3, #65528	; 0xfff8
  3a2d98:	e3403000 	movt	r3, #0	; 0x0
  3a2d9c:	e2811001 	add	r1, r1, #1	; 0x1
  3a2da0:	e1d8a2b6 	ldrh	sl, [r8, #38]
  3a2da4:	e282202c 	add	r2, r2, #44	; 0x2c
  3a2da8:	e02ca00a 	eor	sl, ip, sl
  3a2dac:	e00a3003 	and	r3, sl, r3
  3a2db0:	e3530000 	cmp	r3, #0	; 0x0
  3a2db4:	1afffff3 	bne	3a2d88 <_ZN11SpawnDebugs10onSetValueERKSs+0x3e4>
  3a2db8:	e5d83026 	ldrb	r3, [r8, #38]
  3a2dbc:	e30faffe 	movw	sl, #65534	; 0xfffe
  3a2dc0:	e340a000 	movt	sl, #0	; 0x0
  3a2dc4:	e0253003 	eor	r3, r5, r3
  3a2dc8:	e3130007 	tst	r3, #7	; 0x7
  3a2dcc:	1affffed 	bne	3a2d88 <_ZN11SpawnDebugs10onSetValueERKSs+0x3e4>
  3a2dd0:	e1d832b4 	ldrh	r3, [r8, #36]
  3a2dd4:	e0273003 	eor	r3, r7, r3
  3a2dd8:	e003a00a 	and	sl, r3, sl
  3a2ddc:	e35a0000 	cmp	sl, #0	; 0x0
  3a2de0:	1affffe8 	bne	3a2d88 <_ZN11SpawnDebugs10onSetValueERKSs+0x3e4>
  3a2de4:	e5983024 	ldr	r3, [r8, #36]
  3a2de8:	e28d1078 	add	r1, sp, #120	; 0x78
  3a2dec:	e59d4010 	ldr	r4, [sp, #16]
  3a2df0:	e1a0000b 	mov	r0, fp
  3a2df4:	e59d5014 	ldr	r5, [sp, #20]
  3a2df8:	e28d9024 	add	r9, sp, #36	; 0x24
  3a2dfc:	e521300c 	str	r3, [r1, #-12]!
  3a2e00:	eb048cf3 	bl	4c61d4 <_ZN9SpawnZone16ComputeLaneCountE11TriangleUID>
  3a2e04:	e58d0008 	str	r0, [sp, #8]
  3a2e08:	eb11e25d 	bl	81b784 <_ZN6glitch2os10Randomizer4randEv>
  3a2e0c:	e59d1008 	ldr	r1, [sp, #8]
  3a2e10:	ebff79fd 	bl	38160c <__aeabi_idivmod>
  3a2e14:	e1a00009 	mov	r0, r9
  3a2e18:	e1a02008 	mov	r2, r8
  3a2e1c:	e2817001 	add	r7, r1, #1	; 0x1
  3a2e20:	e1a0100b 	mov	r1, fp
  3a2e24:	e1a03007 	mov	r3, r7
  3a2e28:	eb048591 	bl	4c4474 <_ZN9SpawnZone15GetMovingCarPosERK14SpawnPointInfoi>
  3a2e2c:	e59dc008 	ldr	ip, [sp, #8]
  3a2e30:	e1a01008 	mov	r1, r8
  3a2e34:	e1a0000b 	mov	r0, fp
  3a2e38:	e1a02009 	mov	r2, r9
  3a2e3c:	e1a03007 	mov	r3, r7
  3a2e40:	e58dc000 	str	ip, [sp]
  3a2e44:	e58da004 	str	sl, [sp, #4]
  3a2e48:	eb048c6a 	bl	4c5ff8 <_ZN9SpawnZone5SpawnERK14SpawnPointInfoRKN6glitch4core8vector3dIfEEiib>
  3a2e4c:	e59d1030 	ldr	r1, [sp, #48]
  3a2e50:	e58d1008 	str	r1, [sp, #8]
  3a2e54:	e59d3008 	ldr	r3, [sp, #8]
  3a2e58:	e3530000 	cmp	r3, #0	; 0x0
  3a2e5c:	0affff6d 	beq	3a2c18 <_ZN11SpawnDebugs10onSetValueERKSs+0x274>
  3a2e60:	e1a00003 	mov	r0, r3
  3a2e64:	e3a01000 	mov	r1, #0	; 0x0
  3a2e68:	ebffa544 	bl	38c380 <_Z10CustomFreePvi>
  3a2e6c:	eaffff69 	b	3a2c18 <_ZN11SpawnDebugs10onSetValueERKSs+0x274>
  3a2e70:	e59f10f0 	ldr	r1, [pc, #240]	; 3a2f68 <_ZN11SpawnDebugs10onSetValueERKSs+0x5c4>
  3a2e74:	e1a0000a 	mov	r0, sl
  3a2e78:	e08f1001 	add	r1, pc, r1
  3a2e7c:	eb232e01 	bl	c6e688 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x3654c>
  3a2e80:	e3500000 	cmp	r0, #0	; 0x0
  3a2e84:	1a000008 	bne	3a2eac <_ZN11SpawnDebugs10onSetValueERKSs+0x508>
  3a2e88:	e5950078 	ldr	r0, [r5, #120]
  3a2e8c:	eb04769c 	bl	4c0904 <_ZN10SpawnPoint5spawnEi>
  3a2e90:	e5d58088 	ldrb	r8, [r5, #136]
  3a2e94:	e5d5708d 	ldrb	r7, [r5, #141]
  3a2e98:	e1a04000 	mov	r4, r0
  3a2e9c:	eafffeda 	b	3a2a0c <_ZN11SpawnDebugs10onSetValueERKSs+0x68>
  3a2ea0:	e59d4010 	ldr	r4, [sp, #16]
  3a2ea4:	e59d5014 	ldr	r5, [sp, #20]
  3a2ea8:	eaffffe9 	b	3a2e54 <_ZN11SpawnDebugs10onSetValueERKSs+0x4b0>
  3a2eac:	e59f10b8 	ldr	r1, [pc, #184]	; 3a2f6c <_ZN11SpawnDebugs10onSetValueERKSs+0x5c8>
  3a2eb0:	e1a0000a 	mov	r0, sl
  3a2eb4:	e08f1001 	add	r1, pc, r1
  3a2eb8:	eb232df2 	bl	c6e688 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x3654c>
  3a2ebc:	e3500000 	cmp	r0, #0	; 0x0
  3a2ec0:	1a000005 	bne	3a2edc <_ZN11SpawnDebugs10onSetValueERKSs+0x538>
  3a2ec4:	e595007c 	ldr	r0, [r5, #124]
  3a2ec8:	eb04768d 	bl	4c0904 <_ZN10SpawnPoint5spawnEi>
  3a2ecc:	e5d58089 	ldrb	r8, [r5, #137]
  3a2ed0:	e5d5708e 	ldrb	r7, [r5, #142]
  3a2ed4:	e1a04000 	mov	r4, r0
  3a2ed8:	eafffecb 	b	3a2a0c <_ZN11SpawnDebugs10onSetValueERKSs+0x68>
  3a2edc:	e59f108c 	ldr	r1, [pc, #140]	; 3a2f70 <_ZN11SpawnDebugs10onSetValueERKSs+0x5cc>
  3a2ee0:	e1a0000a 	mov	r0, sl
  3a2ee4:	e08f1001 	add	r1, pc, r1
  3a2ee8:	eb232de6 	bl	c6e688 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x3654c>
  3a2eec:	e3500000 	cmp	r0, #0	; 0x0
  3a2ef0:	1a000005 	bne	3a2f0c <_ZN11SpawnDebugs10onSetValueERKSs+0x568>
  3a2ef4:	e5950058 	ldr	r0, [r5, #88]
  3a2ef8:	eb047681 	bl	4c0904 <_ZN10SpawnPoint5spawnEi>
  3a2efc:	e5d58085 	ldrb	r8, [r5, #133]
  3a2f00:	e5d5708a 	ldrb	r7, [r5, #138]
  3a2f04:	e1a04000 	mov	r4, r0
  3a2f08:	eafffebf 	b	3a2a0c <_ZN11SpawnDebugs10onSetValueERKSs+0x68>
  3a2f0c:	e59f1060 	ldr	r1, [pc, #96]	; 3a2f74 <_ZN11SpawnDebugs10onSetValueERKSs+0x5d0>
  3a2f10:	e1a0000a 	mov	r0, sl
  3a2f14:	e08f1001 	add	r1, pc, r1
  3a2f18:	eb232dda 	bl	c6e688 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x3654c>
  3a2f1c:	e3500000 	cmp	r0, #0	; 0x0
  3a2f20:	1afffeb9 	bne	3a2a0c <_ZN11SpawnDebugs10onSetValueERKSs+0x68>
  3a2f24:	e1a00005 	mov	r0, r5
  3a2f28:	e5951080 	ldr	r1, [r5, #128]
  3a2f2c:	ebfffe4e 	bl	3a286c <_ZN11SpawnDebugs17activateSpawnTypeEi>
  3a2f30:	eafffeb5 	b	3a2a0c <_ZN11SpawnDebugs10onSetValueERKSs+0x68>
  3a2f34:	00000000 	.word	0x00000000
  3a2f38:	00988c8c 	.word	0x00988c8c
  3a2f3c:	00ae2adc 	.word	0x00ae2adc
  3a2f40:	00988c74 	.word	0x00988c74
  3a2f44:	00003600 	.word	0x00003600
  3a2f48:	000005f8 	.word	0x000005f8
  3a2f4c:	00988ba4 	.word	0x00988ba4
  3a2f50:	00988b80 	.word	0x00988b80
  3a2f54:	00988b80 	.word	0x00988b80
  3a2f58:	00988b2c 	.word	0x00988b2c
  3a2f5c:	00988b24 	.word	0x00988b24
  3a2f60:	00003748 	.word	0x00003748
  3a2f64:	000029f4 	.word	0x000029f4
  3a2f68:	009888cc 	.word	0x009888cc
  3a2f6c:	009888c4 	.word	0x009888c4
  3a2f70:	009888f4 	.word	0x009888f4
  3a2f74:	00988700 	.word	0x00988700
