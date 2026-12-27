/* _ZNK12StoryManager17LockAllSafeHousesEv
 * StoryManager::LockAllSafeHouses() const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 20375
 * Address: 0x00463de4  Size: 0x1fc
 * Instruction mode: ARM
 * Gameplay area: missions
 * Component: unassigned
 * Attribution evidence: symbol scope:StoryManager; source candidate from embedded path
 * Source file candidate: StoryManager.cpp
 * Section: .text
 * Alias symbol indices: 20375
 * Status: analysis listing
 */

00463de4 <_ZNK12StoryManager17LockAllSafeHousesEv>:
  463de4:	e92d4ff0 	push	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
  463de8:	e59f41cc 	ldr	r4, [pc, #460]	; 463fbc <_ZNK12StoryManager17LockAllSafeHousesEv+0x1d8>
  463dec:	e59f71cc 	ldr	r7, [pc, #460]	; 463fc0 <_ZNK12StoryManager17LockAllSafeHousesEv+0x1dc>
  463df0:	e24dd02c 	sub	sp, sp, #44	; 0x2c
  463df4:	e08f4004 	add	r4, pc, r4
  463df8:	e3a02701 	mov	r2, #262144	; 0x40000
  463dfc:	e28d101c 	add	r1, sp, #28	; 0x1c
  463e00:	e3a03000 	mov	r3, #0	; 0x0
  463e04:	e7940007 	ldr	r0, [r4, r7]
  463e08:	e58d3024 	str	r3, [sp, #36]
  463e0c:	e58d301c 	str	r3, [sp, #28]
  463e10:	e58d3020 	str	r3, [sp, #32]
  463e14:	eb05e6ac 	bl	5dd8cc <_ZNK17GameObjectManager26GetGameObjectsWithThatFlagERSt6vectorIP11LevelObject13GameAllocatorIS2_EEi>
  463e18:	e59f21a4 	ldr	r2, [pc, #420]	; 463fc4 <_ZNK12StoryManager17LockAllSafeHousesEv+0x1e0>
  463e1c:	e59f81a4 	ldr	r8, [pc, #420]	; 463fc8 <_ZNK12StoryManager17LockAllSafeHousesEv+0x1e4>
  463e20:	e59d3020 	ldr	r3, [sp, #32]
  463e24:	e58d2008 	str	r2, [sp, #8]
  463e28:	e59f219c 	ldr	r2, [pc, #412]	; 463fcc <_ZNK12StoryManager17LockAllSafeHousesEv+0x1e8>
  463e2c:	e59d501c 	ldr	r5, [sp, #28]
  463e30:	e59f6198 	ldr	r6, [pc, #408]	; 463fd0 <_ZNK12StoryManager17LockAllSafeHousesEv+0x1ec>
  463e34:	e58d2010 	str	r2, [sp, #16]
  463e38:	e59f2194 	ldr	r2, [pc, #404]	; 463fd4 <_ZNK12StoryManager17LockAllSafeHousesEv+0x1f0>
  463e3c:	e59fa194 	ldr	sl, [pc, #404]	; 463fd8 <_ZNK12StoryManager17LockAllSafeHousesEv+0x1f4>
  463e40:	e58d200c 	str	r2, [sp, #12]
  463e44:	e59f2190 	ldr	r2, [pc, #400]	; 463fdc <_ZNK12StoryManager17LockAllSafeHousesEv+0x1f8>
  463e48:	e58d2014 	str	r2, [sp, #20]
  463e4c:	e1550003 	cmp	r5, r3
  463e50:	0a00002a 	beq	463f00 <_ZNK12StoryManager17LockAllSafeHousesEv+0x11c>
  463e54:	e4950004 	ldr	r0, [r5], #4
  463e58:	e3500000 	cmp	r0, #0	; 0x0
  463e5c:	0afffffa 	beq	463e4c <_ZNK12StoryManager17LockAllSafeHousesEv+0x68>
  463e60:	ebfda0e3 	bl	3cc1f4 <_ZNK11LevelObject9isEnabledEv>
  463e64:	e3500000 	cmp	r0, #0	; 0x0
  463e68:	0a000021 	beq	463ef4 <_ZNK12StoryManager17LockAllSafeHousesEv+0x110>
  463e6c:	e7949008 	ldr	r9, [r4, r8]
  463e70:	e5993000 	ldr	r3, [r9]
  463e74:	e3130001 	tst	r3, #1	; 0x1
  463e78:	0a00003f 	beq	463f7c <_ZNK12StoryManager17LockAllSafeHousesEv+0x198>
  463e7c:	e794300a 	ldr	r3, [r4, sl]
  463e80:	e5151004 	ldr	r1, [r5, #-4]
  463e84:	e59300c8 	ldr	r0, [r3, #200]
  463e88:	e3500000 	cmp	r0, #0	; 0x0
  463e8c:	0a000000 	beq	463e94 <_ZNK12StoryManager17LockAllSafeHousesEv+0xb0>
  463e90:	ebff43f4 	bl	434e68 <_ZN7MiniMap24deregisterForMapTrackingEP11LevelObject>
  463e94:	e59d2008 	ldr	r2, [sp, #8]
  463e98:	e7949002 	ldr	r9, [r4, r2]
  463e9c:	e5993000 	ldr	r3, [r9]
  463ea0:	e3130001 	tst	r3, #1	; 0x1
  463ea4:	0a000024 	beq	463f3c <_ZNK12StoryManager17LockAllSafeHousesEv+0x158>
  463ea8:	e7942006 	ldr	r2, [r4, r6]
  463eac:	e515b004 	ldr	fp, [r5, #-4]
  463eb0:	e5b230fc 	ldr	r3, [r2, #252]!
  463eb4:	e1530002 	cmp	r3, r2
  463eb8:	0a000009 	beq	463ee4 <_ZNK12StoryManager17LockAllSafeHousesEv+0x100>
  463ebc:	e5932008 	ldr	r2, [r3, #8]
  463ec0:	e5939000 	ldr	r9, [r3]
  463ec4:	e15b0002 	cmp	fp, r2
  463ec8:	0a000013 	beq	463f1c <_ZNK12StoryManager17LockAllSafeHousesEv+0x138>
  463ecc:	e7942006 	ldr	r2, [r4, r6]
  463ed0:	e1a03009 	mov	r3, r9
  463ed4:	e28220fc 	add	r2, r2, #252	; 0xfc
  463ed8:	e1590002 	cmp	r9, r2
  463edc:	1afffff6 	bne	463ebc <_ZNK12StoryManager17LockAllSafeHousesEv+0xd8>
  463ee0:	e515b004 	ldr	fp, [r5, #-4]
  463ee4:	e1a0100b 	mov	r1, fp
  463ee8:	e7940007 	ldr	r0, [r4, r7]
  463eec:	e3a02001 	mov	r2, #1	; 0x1
  463ef0:	eb05ec4f 	bl	5df034 <_ZN17GameObjectManager7disableEP11LevelObjectb>
  463ef4:	e59d3020 	ldr	r3, [sp, #32]
  463ef8:	e1550003 	cmp	r5, r3
  463efc:	1affffd4 	bne	463e54 <_ZNK12StoryManager17LockAllSafeHousesEv+0x70>
  463f00:	e59d001c 	ldr	r0, [sp, #28]
  463f04:	e3500000 	cmp	r0, #0	; 0x0
  463f08:	0a000001 	beq	463f14 <_ZNK12StoryManager17LockAllSafeHousesEv+0x130>
  463f0c:	e3a01000 	mov	r1, #0	; 0x0
  463f10:	ebfca11a 	bl	38c380 <_Z10CustomFreePvi>
  463f14:	e28dd02c 	add	sp, sp, #44	; 0x2c
  463f18:	e8bd8ff0 	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
  463f1c:	e1a00003 	mov	r0, r3
  463f20:	e58d3004 	str	r3, [sp, #4]
  463f24:	eb1f5d43 	bl	c3b438 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x32fc>
  463f28:	e59d3004 	ldr	r3, [sp, #4]
  463f2c:	e3a01000 	mov	r1, #0	; 0x0
  463f30:	e1a00003 	mov	r0, r3
  463f34:	ebfca111 	bl	38c380 <_Z10CustomFreePvi>
  463f38:	eaffffe3 	b	463ecc <_ZNK12StoryManager17LockAllSafeHousesEv+0xe8>
  463f3c:	e1a00009 	mov	r0, r9
  463f40:	ebfc33dc 	bl	370eb8 <_ZN3glf11GlobalsBaseD1Ev-0x690>
  463f44:	e3500000 	cmp	r0, #0	; 0x0
  463f48:	0affffd6 	beq	463ea8 <_ZNK12StoryManager17LockAllSafeHousesEv+0xc4>
  463f4c:	e794b006 	ldr	fp, [r4, r6]
  463f50:	e1a0000b 	mov	r0, fp
  463f54:	eb05583b 	bl	5ba048 <_ZN7MenuMgrC1Ev>
  463f58:	e1a00009 	mov	r0, r9
  463f5c:	ebfc3483 	bl	371170 <_ZN3glf11GlobalsBaseD1Ev-0x3d8>
  463f60:	e59d3010 	ldr	r3, [sp, #16]
  463f64:	e1a0000b 	mov	r0, fp
  463f68:	e7941003 	ldr	r1, [r4, r3]
  463f6c:	e59d300c 	ldr	r3, [sp, #12]
  463f70:	e7942003 	ldr	r2, [r4, r3]
  463f74:	ebfc32a9 	bl	370a20 <_ZN3glf11GlobalsBaseD1Ev-0xb28>
  463f78:	eaffffca 	b	463ea8 <_ZNK12StoryManager17LockAllSafeHousesEv+0xc4>
  463f7c:	e1a00009 	mov	r0, r9
  463f80:	ebfc33cc 	bl	370eb8 <_ZN3glf11GlobalsBaseD1Ev-0x690>
  463f84:	e3500000 	cmp	r0, #0	; 0x0
  463f88:	0affffbb 	beq	463e7c <_ZNK12StoryManager17LockAllSafeHousesEv+0x98>
  463f8c:	e794b00a 	ldr	fp, [r4, sl]
  463f90:	e1a0000b 	mov	r0, fp
  463f94:	ebfef0d7 	bl	4202f8 <_ZN11CHudManagerC1Ev>
  463f98:	e1a00009 	mov	r0, r9
  463f9c:	ebfc3473 	bl	371170 <_ZN3glf11GlobalsBaseD1Ev-0x3d8>
  463fa0:	e59d3014 	ldr	r3, [sp, #20]
  463fa4:	e1a0000b 	mov	r0, fp
  463fa8:	e7941003 	ldr	r1, [r4, r3]
  463fac:	e59d300c 	ldr	r3, [sp, #12]
  463fb0:	e7942003 	ldr	r2, [r4, r3]
  463fb4:	ebfc3299 	bl	370a20 <_ZN3glf11GlobalsBaseD1Ev-0xb28>
  463fb8:	eaffffaf 	b	463e7c <_ZNK12StoryManager17LockAllSafeHousesEv+0x98>
  463fbc:	00a216b0 	.word	0x00a216b0
  463fc0:	00003600 	.word	0x00003600
  463fc4:	00000fd4 	.word	0x00000fd4
  463fc8:	00002200 	.word	0x00002200
  463fcc:	00003998 	.word	0x00003998
  463fd0:	00002a7c 	.word	0x00002a7c
  463fd4:	00001838 	.word	0x00001838
  463fd8:	00002558 	.word	0x00002558
  463fdc:	00002714 	.word	0x00002714
