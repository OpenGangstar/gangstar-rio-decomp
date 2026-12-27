/* _ZN8SpawnMgr26spawnSingleAlliedZombieForEP9CharacterRKN6glitch4core8vector3dIfEEi
 * SpawnMgr::spawnSingleAlliedZombieFor(Character*, glitch::core::vector3d<float> const&, int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 23348
 * Address: 0x004c5814  Size: 0x2b8
 * Instruction mode: ARM
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:SpawnMgr
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 23348
 * Status: analysis listing
 */

004c5814 <_ZN8SpawnMgr26spawnSingleAlliedZombieForEP9CharacterRKN6glitch4core8vector3dIfEEi>:
  4c5814:	e92d40f0 	push	{r4, r5, r6, r7, lr}
  4c5818:	e59f428c 	ldr	r4, [pc, #652]	; 4c5aac <_ZN8SpawnMgr26spawnSingleAlliedZombieForEP9CharacterRKN6glitch4core8vector3dIfEEi+0x298>
  4c581c:	e1a07003 	mov	r7, r3
  4c5820:	e24dd024 	sub	sp, sp, #36	; 0x24
  4c5824:	e08f4004 	add	r4, pc, r4
  4c5828:	e1a05001 	mov	r5, r1
  4c582c:	e1a06002 	mov	r6, r2
  4c5830:	e5943000 	ldr	r3, [r4]
  4c5834:	e3130001 	tst	r3, #1	; 0x1
  4c5838:	0a000074 	beq	4c5a10 <_ZN8SpawnMgr26spawnSingleAlliedZombieForEP9CharacterRKN6glitch4core8vector3dIfEEi+0x1fc>
  4c583c:	e3570000 	cmp	r7, #0	; 0x0
  4c5840:	0a00007f 	beq	4c5a44 <_ZN8SpawnMgr26spawnSingleAlliedZombieForEP9CharacterRKN6glitch4core8vector3dIfEEi+0x230>
  4c5844:	e3570001 	cmp	r7, #1	; 0x1
  4c5848:	0a000088 	beq	4c5a70 <_ZN8SpawnMgr26spawnSingleAlliedZombieForEP9CharacterRKN6glitch4core8vector3dIfEEi+0x25c>
  4c584c:	ebfaaf25 	bl	3714e8 <_ZN3glf11GlobalsBaseD1Ev-0x60>
  4c5850:	e30c2ccd 	movw	r2, #52429	; 0xcccd
  4c5854:	e34c2ccc 	movt	r2, #52428	; 0xcccc
  4c5858:	e59f3250 	ldr	r3, [pc, #592]	; 4c5ab0 <_ZN8SpawnMgr26spawnSingleAlliedZombieForEP9CharacterRKN6glitch4core8vector3dIfEEi+0x29c>
  4c585c:	e08f3003 	add	r3, pc, r3
  4c5860:	e0821092 	umull	r1, r2, r2, r0
  4c5864:	e1a02122 	lsr	r2, r2, #2
  4c5868:	e0822102 	add	r2, r2, r2, lsl #2
  4c586c:	e0620000 	rsb	r0, r2, r0
  4c5870:	e7931100 	ldr	r1, [r3, r0, lsl #2]
  4c5874:	e59f3238 	ldr	r3, [pc, #568]	; 4c5ab4 <_ZN8SpawnMgr26spawnSingleAlliedZombieForEP9CharacterRKN6glitch4core8vector3dIfEEi+0x2a0>
  4c5878:	e79f0003 	ldr	r0, [pc, r3]
  4c587c:	eb045f3f 	bl	5dd580 <_ZN17GameObjectManager15SpawnGameObjectEi>
  4c5880:	e2504000 	subs	r4, r0, #0	; 0x0
  4c5884:	0a00005f 	beq	4c5a08 <_ZN8SpawnMgr26spawnSingleAlliedZombieForEP9CharacterRKN6glitch4core8vector3dIfEEi+0x1f4>
  4c5888:	e594204c 	ldr	r2, [r4, #76]
  4c588c:	e5941008 	ldr	r1, [r4, #8]
  4c5890:	e5943000 	ldr	r3, [r4]
  4c5894:	e3811c01 	orr	r1, r1, #256	; 0x100
  4c5898:	e5841008 	str	r1, [r4, #8]
  4c589c:	e5921010 	ldr	r1, [r2, #16]
  4c58a0:	e1a0e00f 	mov	lr, pc
  4c58a4:	e593f048 	ldr	pc, [r3, #72]
  4c58a8:	e1a00004 	mov	r0, r4
  4c58ac:	e5943000 	ldr	r3, [r4]
  4c58b0:	e1a0e00f 	mov	lr, pc
  4c58b4:	e593f040 	ldr	pc, [r3, #64]
  4c58b8:	e5953000 	ldr	r3, [r5]
  4c58bc:	e1a00005 	mov	r0, r5
  4c58c0:	e1a0e00f 	mov	lr, pc
  4c58c4:	e593f070 	ldr	pc, [r3, #112]
  4c58c8:	e28dc004 	add	ip, sp, #4	; 0x4
  4c58cc:	e890000f 	ldm	r0, {r0, r1, r2, r3}
  4c58d0:	e88c000f 	stm	ip, {r0, r1, r2, r3}
  4c58d4:	e1a0100c 	mov	r1, ip
  4c58d8:	e1a00004 	mov	r0, r4
  4c58dc:	e5943000 	ldr	r3, [r4]
  4c58e0:	e1a0e00f 	mov	lr, pc
  4c58e4:	e593f084 	ldr	pc, [r3, #132]
  4c58e8:	e1a01006 	mov	r1, r6
  4c58ec:	e5943000 	ldr	r3, [r4]
  4c58f0:	e1a00004 	mov	r0, r4
  4c58f4:	e1a0e00f 	mov	lr, pc
  4c58f8:	e593f07c 	ldr	pc, [r3, #124]
  4c58fc:	e594602c 	ldr	r6, [r4, #44]
  4c5900:	e3560000 	cmp	r6, #0	; 0x0
  4c5904:	0a000011 	beq	4c5950 <_ZN8SpawnMgr26spawnSingleAlliedZombieForEP9CharacterRKN6glitch4core8vector3dIfEEi+0x13c>
  4c5908:	e28d7014 	add	r7, sp, #20	; 0x14
  4c590c:	e1a01004 	mov	r1, r4
  4c5910:	e1a00007 	mov	r0, r7
  4c5914:	e5943000 	ldr	r3, [r4]
  4c5918:	e1a0e00f 	mov	lr, pc
  4c591c:	e593f06c 	ldr	pc, [r3, #108]
  4c5920:	e5943000 	ldr	r3, [r4]
  4c5924:	e1a00004 	mov	r0, r4
  4c5928:	e1a0e00f 	mov	lr, pc
  4c592c:	e593f0bc 	ldr	pc, [r3, #188]
  4c5930:	e1a01007 	mov	r1, r7
  4c5934:	e1a03000 	mov	r3, r0
  4c5938:	edd07a02 	flds	s15, [r0, #8]
  4c593c:	ed937a05 	flds	s14, [r3, #20]
  4c5940:	ee777a67 	fsubs	s15, s14, s15
  4c5944:	e1a00006 	mov	r0, r6
  4c5948:	ee172a90 	fmrs	r2, s15
  4c594c:	ebfc458f 	bl	3d6f90 <_ZN16PhysicAttributes4InitERKN6glitch4core8vector3dIfEEf>
  4c5950:	e59f3160 	ldr	r3, [pc, #352]	; 4c5ab8 <_ZN8SpawnMgr26spawnSingleAlliedZombieForEP9CharacterRKN6glitch4core8vector3dIfEEi+0x2a4>
  4c5954:	e79f3003 	ldr	r3, [pc, r3]
  4c5958:	e283200c 	add	r2, r3, #12	; 0xc
  4c595c:	e5931008 	ldr	r1, [r3, #8]
  4c5960:	e3510000 	cmp	r1, #0	; 0x0
  4c5964:	b3a01000 	movlt	r1, #0	; 0x0
  4c5968:	b5831008 	strlt	r1, [r3, #8]
  4c596c:	e5946030 	ldr	r6, [r4, #48]
  4c5970:	e246600c 	sub	r6, r6, #12	; 0xc
  4c5974:	e5963008 	ldr	r3, [r6, #8]
  4c5978:	e3530000 	cmp	r3, #0	; 0x0
  4c597c:	b3a03000 	movlt	r3, #0	; 0x0
  4c5980:	b5863008 	strlt	r3, [r6, #8]
  4c5984:	b5946030 	ldrlt	r6, [r4, #48]
  4c5988:	e242300c 	sub	r3, r2, #12	; 0xc
  4c598c:	e5842030 	str	r2, [r4, #48]
  4c5990:	b246600c 	sublt	r6, r6, #12	; 0xc
  4c5994:	e1560003 	cmp	r6, r3
  4c5998:	1a00003a 	bne	4c5a88 <_ZN8SpawnMgr26spawnSingleAlliedZombieForEP9CharacterRKN6glitch4core8vector3dIfEEi+0x274>
  4c599c:	e1a01005 	mov	r1, r5
  4c59a0:	e1a00004 	mov	r0, r4
  4c59a4:	eb0330a8 	bl	591c4c <_ZN9Character15setFollowTargetEP11LevelObject>
  4c59a8:	e1a00004 	mov	r0, r4
  4c59ac:	e3a03003 	mov	r3, #3	; 0x3
  4c59b0:	e58438d0 	str	r3, [r4, #2256]
  4c59b4:	e3093c40 	movw	r3, #40000	; 0x9c40
  4c59b8:	e5843b08 	str	r3, [r4, #2824]
  4c59bc:	eb02be4d 	bl	5752f8 <_ZN9Character22triggerVoodooParticlesEv>
  4c59c0:	e3a01055 	mov	r1, #85	; 0x55
  4c59c4:	e5943000 	ldr	r3, [r4]
  4c59c8:	e1a00004 	mov	r0, r4
  4c59cc:	e1a0e00f 	mov	lr, pc
  4c59d0:	e593f0d8 	ldr	pc, [r3, #216]
  4c59d4:	e5943000 	ldr	r3, [r4]
  4c59d8:	e1a00004 	mov	r0, r4
  4c59dc:	e1a0e00f 	mov	lr, pc
  4c59e0:	e593f164 	ldr	pc, [r3, #356]
  4c59e4:	e59030e4 	ldr	r3, [r0, #228]
  4c59e8:	e3530000 	cmp	r3, #0	; 0x0
  4c59ec:	da000005 	ble	4c5a08 <_ZN8SpawnMgr26spawnSingleAlliedZombieForEP9CharacterRKN6glitch4core8vector3dIfEEi+0x1f4>
  4c59f0:	ee073a10 	fmsr	s14, r3
  4c59f4:	eef87ac7 	fsitos	s15, s14
  4c59f8:	ee377aa7 	fadds	s14, s15, s15
  4c59fc:	ee777a67 	fsubs	s15, s14, s15
  4c5a00:	eefd7ae7 	ftosizs	s15, s15
  4c5a04:	edc07a3a 	fsts	s15, [r0, #232]
  4c5a08:	e28dd024 	add	sp, sp, #36	; 0x24
  4c5a0c:	e8bd80f0 	pop	{r4, r5, r6, r7, pc}
  4c5a10:	e1a00004 	mov	r0, r4
  4c5a14:	ebfaad27 	bl	370eb8 <_ZN3glf11GlobalsBaseD1Ev-0x690>
  4c5a18:	e3500000 	cmp	r0, #0	; 0x0
  4c5a1c:	0affff86 	beq	4c583c <_ZN8SpawnMgr26spawnSingleAlliedZombieForEP9CharacterRKN6glitch4core8vector3dIfEEi+0x28>
  4c5a20:	e59f3094 	ldr	r3, [pc, #148]	; 4c5abc <_ZN8SpawnMgr26spawnSingleAlliedZombieForEP9CharacterRKN6glitch4core8vector3dIfEEi+0x2a8>
  4c5a24:	e1a00004 	mov	r0, r4
  4c5a28:	e59f2090 	ldr	r2, [pc, #144]	; 4c5ac0 <_ZN8SpawnMgr26spawnSingleAlliedZombieForEP9CharacterRKN6glitch4core8vector3dIfEEi+0x2ac>
  4c5a2c:	e08f3003 	add	r3, pc, r3
  4c5a30:	e08f2002 	add	r2, pc, r2
  4c5a34:	e2822008 	add	r2, r2, #8	; 0x8
  4c5a38:	e5832000 	str	r2, [r3]
  4c5a3c:	ebfaadcb 	bl	371170 <_ZN3glf11GlobalsBaseD1Ev-0x3d8>
  4c5a40:	eaffff7d 	b	4c583c <_ZN8SpawnMgr26spawnSingleAlliedZombieForEP9CharacterRKN6glitch4core8vector3dIfEEi+0x28>
  4c5a44:	e59f3078 	ldr	r3, [pc, #120]	; 4c5ac4 <_ZN8SpawnMgr26spawnSingleAlliedZombieForEP9CharacterRKN6glitch4core8vector3dIfEEi+0x2b0>
  4c5a48:	e79f4003 	ldr	r4, [pc, r3]
  4c5a4c:	ebfaaea5 	bl	3714e8 <_ZN3glf11GlobalsBaseD1Ev-0x60>
  4c5a50:	e30a3aab 	movw	r3, #43691	; 0xaaab
  4c5a54:	e34a3aaa 	movt	r3, #43690	; 0xaaaa
  4c5a58:	e0831093 	umull	r1, r3, r3, r0
  4c5a5c:	e1a030a3 	lsr	r3, r3, #1
  4c5a60:	e0833083 	add	r3, r3, r3, lsl #1
  4c5a64:	e0630000 	rsb	r0, r3, r0
  4c5a68:	e7941100 	ldr	r1, [r4, r0, lsl #2]
  4c5a6c:	eaffff80 	b	4c5874 <_ZN8SpawnMgr26spawnSingleAlliedZombieForEP9CharacterRKN6glitch4core8vector3dIfEEi+0x60>
  4c5a70:	e59f3050 	ldr	r3, [pc, #80]	; 4c5ac8 <_ZN8SpawnMgr26spawnSingleAlliedZombieForEP9CharacterRKN6glitch4core8vector3dIfEEi+0x2b4>
  4c5a74:	e79f4003 	ldr	r4, [pc, r3]
  4c5a78:	ebfaae9a 	bl	3714e8 <_ZN3glf11GlobalsBaseD1Ev-0x60>
  4c5a7c:	e2000001 	and	r0, r0, #1	; 0x1
  4c5a80:	e7941100 	ldr	r1, [r4, r0, lsl #2]
  4c5a84:	eaffff7a 	b	4c5874 <_ZN8SpawnMgr26spawnSingleAlliedZombieForEP9CharacterRKN6glitch4core8vector3dIfEEi+0x60>
  4c5a88:	e2860008 	add	r0, r6, #8	; 0x8
  4c5a8c:	e3e01000 	mvn	r1, #0	; 0x0
  4c5a90:	eb1ef912 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  4c5a94:	e3500000 	cmp	r0, #0	; 0x0
  4c5a98:	caffffbf 	bgt	4c599c <_ZN8SpawnMgr26spawnSingleAlliedZombieForEP9CharacterRKN6glitch4core8vector3dIfEEi+0x188>
  4c5a9c:	e1a00006 	mov	r0, r6
  4c5aa0:	e3a01000 	mov	r1, #0	; 0x0
  4c5aa4:	ebfb1a35 	bl	38c380 <_Z10CustomFreePvi>
  4c5aa8:	eaffffbb 	b	4c599c <_ZN8SpawnMgr26spawnSingleAlliedZombieForEP9CharacterRKN6glitch4core8vector3dIfEEi+0x188>
  4c5aac:	00b6894c 	.word	0x00b6894c
  4c5ab0:	0087f7e8 	.word	0x0087f7e8
  4c5ab4:	009c322c 	.word	0x009c322c
  4c5ab8:	009c3d08 	.word	0x009c3d08
  4c5abc:	00b68ae4 	.word	0x00b68ae4
  4c5ac0:	0087f614 	.word	0x0087f614
  4c5ac4:	00b68ac8 	.word	0x00b68ac8
  4c5ac8:	00963d4c 	.word	0x00963d4c
