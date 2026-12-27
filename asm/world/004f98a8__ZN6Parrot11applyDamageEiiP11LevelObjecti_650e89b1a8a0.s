/* _ZN6Parrot11applyDamageEiiP11LevelObjecti
 * Parrot::applyDamage(int, int, LevelObject*, int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 26414
 * Address: 0x004f98a8  Size: 0x14c
 * Instruction mode: ARM
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:Parrot
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 26414
 * Status: analysis listing
 */

004f98a8 <_ZN6Parrot11applyDamageEiiP11LevelObjecti>:
  4f98a8:	e3510000 	cmp	r1, #0	; 0x0
  4f98ac:	e92d45f0 	push	{r4, r5, r6, r7, r8, sl, lr}
  4f98b0:	ed2d8b02 	vstmdb	sp!, {d8}
  4f98b4:	e1a04000 	mov	r4, r0
  4f98b8:	e24dd04c 	sub	sp, sp, #76	; 0x4c
  4f98bc:	e1a05003 	mov	r5, r3
  4f98c0:	ba00003c 	blt	4f99b8 <_ZN6Parrot11applyDamageEiiP11LevelObjecti+0x110>
  4f98c4:	e352000e 	cmp	r2, #14	; 0xe
  4f98c8:	03a03000 	moveq	r3, #0	; 0x0
  4f98cc:	059010bc 	ldreq	r1, [r0, #188]
  4f98d0:	058030bc 	streq	r3, [r0, #188]
  4f98d4:	e5943008 	ldr	r3, [r4, #8]
  4f98d8:	e1a00004 	mov	r0, r4
  4f98dc:	e1a02005 	mov	r2, r5
  4f98e0:	e3130902 	tst	r3, #32768	; 0x8000
  4f98e4:	059430b8 	ldreq	r3, [r4, #184]
  4f98e8:	00611003 	rsbeq	r1, r1, r3
  4f98ec:	e5943000 	ldr	r3, [r4]
  4f98f0:	01c11fc1 	biceq	r1, r1, r1, asr #31
  4f98f4:	058410b8 	streq	r1, [r4, #184]
  4f98f8:	e3a01002 	mov	r1, #2	; 0x2
  4f98fc:	e1a0e00f 	mov	lr, pc
  4f9900:	e593f128 	ldr	pc, [r3, #296]
  4f9904:	e5845104 	str	r5, [r4, #260]
  4f9908:	e5943000 	ldr	r3, [r4]
  4f990c:	e1a00004 	mov	r0, r4
  4f9910:	e1a0e00f 	mov	lr, pc
  4f9914:	e593f098 	ldr	pc, [r3, #152]
  4f9918:	e3500000 	cmp	r0, #0	; 0x0
  4f991c:	0a000021 	beq	4f99a8 <_ZN6Parrot11applyDamageEiiP11LevelObjecti+0x100>
  4f9920:	e5d460ec 	ldrb	r6, [r4, #236]
  4f9924:	e3560000 	cmp	r6, #0	; 0x0
  4f9928:	1a00001e 	bne	4f99a8 <_ZN6Parrot11applyDamageEiiP11LevelObjecti+0x100>
  4f992c:	ebfa5cff 	bl	390d30 <_ZN12SoundManager11getInstanceEv>
  4f9930:	e28da03c 	add	sl, sp, #60	; 0x3c
  4f9934:	e1a01004 	mov	r1, r4
  4f9938:	e5943000 	ldr	r3, [r4]
  4f993c:	e28d7010 	add	r7, sp, #16	; 0x10
  4f9940:	ed9f8a28 	flds	s16, [pc, #160]
  4f9944:	e1a08000 	mov	r8, r0
  4f9948:	e1a0000a 	mov	r0, sl
  4f994c:	e1a0e00f 	mov	lr, pc
  4f9950:	e593f06c 	ldr	pc, [r3, #108]
  4f9954:	e59f2090 	ldr	r2, [pc, #144]	; 4f99ec <_ZN6Parrot11applyDamageEiiP11LevelObjecti+0x144>
  4f9958:	e1a0300a 	mov	r3, sl
  4f995c:	e1a01008 	mov	r1, r8
  4f9960:	e08f2002 	add	r2, pc, r2
  4f9964:	e1a00007 	mov	r0, r7
  4f9968:	e3a08001 	mov	r8, #1	; 0x1
  4f996c:	e88d0140 	stm	sp, {r6, r8}
  4f9970:	ed8d8a02 	fsts	s16, [sp, #8]
  4f9974:	eb008e3b 	bl	51d268 <_ZNSt6vectorIP8Teleport13GameAllocatorIS1_EED1Ev+0x23ac>
  4f9978:	e1a01007 	mov	r1, r7
  4f997c:	e2840e11 	add	r0, r4, #272	; 0x110
  4f9980:	eb107bff 	bl	918984 <_ZN3vox13EmitterHandleaSERKS0_>
  4f9984:	e1a00007 	mov	r0, r7
  4f9988:	eb107b9a 	bl	9187f8 <_ZN3vox13EmitterHandleD1Ev>
  4f998c:	e59f305c 	ldr	r3, [pc, #92]	; 4f99f0 <_ZN6Parrot11applyDamageEiiP11LevelObjecti+0x148>
  4f9990:	ed848a4e 	fsts	s16, [r4, #312]
  4f9994:	e5c480ec 	strb	r8, [r4, #236]
  4f9998:	e79f3003 	ldr	r3, [pc, r3]
  4f999c:	e5933000 	ldr	r3, [r3]
  4f99a0:	e1550003 	cmp	r5, r3
  4f99a4:	0a000008 	beq	4f99cc <_ZN6Parrot11applyDamageEiiP11LevelObjecti+0x124>
  4f99a8:	e3a00001 	mov	r0, #1	; 0x1
  4f99ac:	e28dd04c 	add	sp, sp, #76	; 0x4c
  4f99b0:	ecbd8b02 	vldmia	sp!, {d8}
  4f99b4:	e8bd85f0 	pop	{r4, r5, r6, r7, r8, sl, pc}
  4f99b8:	e59030bc 	ldr	r3, [r0, #188]
  4f99bc:	e2611000 	rsb	r1, r1, #0	; 0x0
  4f99c0:	e0833001 	add	r3, r3, r1
  4f99c4:	e58030bc 	str	r3, [r0, #188]
  4f99c8:	eaffffc1 	b	4f98d4 <_ZN6Parrot11applyDamageEiiP11LevelObjecti+0x2c>
  4f99cc:	e1a00004 	mov	r0, r4
  4f99d0:	e1a02006 	mov	r2, r6
  4f99d4:	e5943000 	ldr	r3, [r4]
  4f99d8:	e3a01003 	mov	r1, #3	; 0x3
  4f99dc:	e1a0e00f 	mov	lr, pc
  4f99e0:	e593f128 	ldr	pc, [r3, #296]
  4f99e4:	eaffffef 	b	4f99a8 <_ZN6Parrot11applyDamageEiiP11LevelObjecti+0x100>
  4f99e8:	00000000 	.word	0x00000000
  4f99ec:	0084a3a0 	.word	0x0084a3a0
  4f99f0:	0098f254 	.word	0x0098f254
