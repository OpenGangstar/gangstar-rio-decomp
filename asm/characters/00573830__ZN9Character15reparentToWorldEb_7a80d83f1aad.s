/* _ZN9Character15reparentToWorldEb
 * Character::reparentToWorld(bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 13396
 * Address: 0x00573830  Size: 0x284
 * Instruction mode: ARM
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Character; source candidate from embedded path
 * Source file candidate: Character.cpp
 * Section: .text
 * Alias symbol indices: 13396
 * Status: analysis listing
 */

00573830 <_ZN9Character15reparentToWorldEb>:
  573830:	e92d41f0 	push	{r4, r5, r6, r7, r8, lr}
  573834:	ed2d8b02 	vstmdb	sp!, {d8}
  573838:	e5905024 	ldr	r5, [r0, #36]
  57383c:	e1a04000 	mov	r4, r0
  573840:	e24dd040 	sub	sp, sp, #64	; 0x40
  573844:	e1a07001 	mov	r7, r1
  573848:	e59500d8 	ldr	r0, [r5, #216]
  57384c:	e3500000 	cmp	r0, #0	; 0x0
  573850:	0a000001 	beq	57385c <_ZN9Character15reparentToWorldEb+0x2c>
  573854:	e3510000 	cmp	r1, #0	; 0x0
  573858:	1a000080 	bne	573a60 <_ZN9Character15reparentToWorldEb+0x230>
  57385c:	e5953000 	ldr	r3, [r5]
  573860:	e1a00005 	mov	r0, r5
  573864:	e1a0e00f 	mov	lr, pc
  573868:	e593f050 	ldr	pc, [r3, #80]
  57386c:	e1a01000 	mov	r1, r0
  573870:	e1a00005 	mov	r0, r5
  573874:	eb049172 	bl	697e44 <_ZN6glitch5scene10ISceneNode25setRelativeTransformationERKNS_4core8CMatrix4IfEE>
  573878:	e59f3224 	ldr	r3, [pc, #548]	; 573aa4 <_ZN9Character15reparentToWorldEb+0x274>
  57387c:	e5945024 	ldr	r5, [r4, #36]
  573880:	e79f0003 	ldr	r0, [pc, r3]
  573884:	ebf9ea5b 	bl	3ee1f8 <_ZN5World13GetObjectRootEv>
  573888:	e3550000 	cmp	r5, #0	; 0x0
  57388c:	e5903000 	ldr	r3, [r0]
  573890:	e1a06000 	mov	r6, r0
  573894:	e5938070 	ldr	r8, [r3, #112]
  573898:	e58d503c 	str	r5, [sp, #60]
  57389c:	0a000005 	beq	5738b8 <_ZN9Character15reparentToWorldEb+0x88>
  5738a0:	e5953000 	ldr	r3, [r5]
  5738a4:	e3a01001 	mov	r1, #1	; 0x1
  5738a8:	e513000c 	ldr	r0, [r3, #-12]
  5738ac:	e2800004 	add	r0, r0, #4	; 0x4
  5738b0:	e0850000 	add	r0, r5, r0
  5738b4:	ebf84ce1 	bl	386c40 <__aeabi_uwrite8+0x610>
  5738b8:	e1a00006 	mov	r0, r6
  5738bc:	e28d103c 	add	r1, sp, #60	; 0x3c
  5738c0:	e12fff38 	blx	r8
  5738c4:	e59d503c 	ldr	r5, [sp, #60]
  5738c8:	e3550000 	cmp	r5, #0	; 0x0
  5738cc:	0a000007 	beq	5738f0 <_ZN9Character15reparentToWorldEb+0xc0>
  5738d0:	e5953000 	ldr	r3, [r5]
  5738d4:	e3a01001 	mov	r1, #1	; 0x1
  5738d8:	e513800c 	ldr	r8, [r3, #-12]
  5738dc:	e0856008 	add	r6, r5, r8
  5738e0:	e2860004 	add	r0, r6, #4	; 0x4
  5738e4:	ebf84ce3 	bl	386c78 <__aeabi_uwrite8+0x648>
  5738e8:	e3500000 	cmp	r0, #0	; 0x0
  5738ec:	0a00004e 	beq	573a2c <_ZN9Character15reparentToWorldEb+0x1fc>
  5738f0:	e5943024 	ldr	r3, [r4, #36]
  5738f4:	eddf7a67 	flds	s15, [pc, #412]
  5738f8:	edcd7a0c 	fsts	s15, [sp, #48]
  5738fc:	edcd7a0a 	fsts	s15, [sp, #40]
  573900:	edcd7a0b 	fsts	s15, [sp, #44]
  573904:	e1a00003 	mov	r0, r3
  573908:	e5933000 	ldr	r3, [r3]
  57390c:	e1a0e00f 	mov	lr, pc
  573910:	e593f09c 	ldr	pc, [r3, #156]
  573914:	e28d1028 	add	r1, sp, #40	; 0x28
  573918:	ebffb16c 	bl	55fed0 <_ZNK6glitch4core10quaternion7toEulerERNS0_8vector3dIfEE>
  57391c:	e5946024 	ldr	r6, [r4, #36]
  573920:	e59d1030 	ldr	r1, [sp, #48]
  573924:	e1a0000d 	mov	r0, sp
  573928:	e5963000 	ldr	r3, [r6]
  57392c:	e59380a0 	ldr	r8, [r3, #160]
  573930:	eb00954e 	bl	598e70 <_ZSt22__uninitialized_move_aIPN12CharacterTab10ModuleInfoES2_13GameAllocatorIS1_EET0_T_S6_S5_RT1_+0xbfc>
  573934:	e1a00006 	mov	r0, r6
  573938:	e1a0100d 	mov	r1, sp
  57393c:	e12fff38 	blx	r8
  573940:	e3570000 	cmp	r7, #0	; 0x0
  573944:	1a000041 	bne	573a50 <_ZN9Character15reparentToWorldEb+0x220>
  573948:	e594302c 	ldr	r3, [r4, #44]
  57394c:	e3530000 	cmp	r3, #0	; 0x0
  573950:	0a000005 	beq	57396c <_ZN9Character15reparentToWorldEb+0x13c>
  573954:	e5933094 	ldr	r3, [r3, #148]
  573958:	eddf7a4e 	flds	s15, [pc, #312]
  57395c:	edc37a0f 	fsts	s15, [r3, #60]
  573960:	edc37a0e 	fsts	s15, [r3, #56]
  573964:	eddf7a4c 	flds	s15, [pc, #304]
  573968:	edc37a10 	fsts	s15, [r3, #64]
  57396c:	e28d001c 	add	r0, sp, #28	; 0x1c
  573970:	e1a01004 	mov	r1, r4
  573974:	e5943000 	ldr	r3, [r4]
  573978:	e1a0e00f 	mov	lr, pc
  57397c:	e593f06c 	ldr	pc, [r3, #108]
  573980:	e5943000 	ldr	r3, [r4]
  573984:	e1a00004 	mov	r0, r4
  573988:	e1a0e00f 	mov	lr, pc
  57398c:	e593f08c 	ldr	pc, [r3, #140]
  573990:	e5943024 	ldr	r3, [r4, #36]
  573994:	eddf7a41 	flds	s15, [pc, #260]
  573998:	ed9d7a09 	flds	s14, [sp, #36]
  57399c:	e3530000 	cmp	r3, #0	; 0x0
  5739a0:	ee878a27 	fdivs	s16, s14, s15
  5739a4:	e1a05000 	mov	r5, r0
  5739a8:	0a000030 	beq	573a70 <_ZN9Character15reparentToWorldEb+0x240>
  5739ac:	e1a00003 	mov	r0, r3
  5739b0:	e5933000 	ldr	r3, [r3]
  5739b4:	e1a0e00f 	mov	lr, pc
  5739b8:	e593f050 	ldr	pc, [r3, #80]
  5739bc:	ee181a10 	fmrs	r1, s16
  5739c0:	e28d2010 	add	r2, sp, #16	; 0x10
  5739c4:	e1a03000 	mov	r3, r0
  5739c8:	e1a00005 	mov	r0, r5
  5739cc:	edd36a08 	flds	s13, [r3, #32]
  5739d0:	ed937a09 	flds	s14, [r3, #36]
  5739d4:	edd37a0a 	flds	s15, [r3, #40]
  5739d8:	edcd6a04 	fsts	s13, [sp, #16]
  5739dc:	ed8d7a05 	fsts	s14, [sp, #20]
  5739e0:	edcd7a06 	fsts	s15, [sp, #24]
  5739e4:	eb0fd93f 	bl	969ee8 <_ZN6b2Body13SetTransformZEfPKf>
  5739e8:	e1a00004 	mov	r0, r4
  5739ec:	e5943000 	ldr	r3, [r4]
  5739f0:	e1a0e00f 	mov	lr, pc
  5739f4:	e593f08c 	ldr	pc, [r3, #140]
  5739f8:	eddf7a28 	flds	s15, [pc, #160]
  5739fc:	ed9d7a08 	flds	s14, [sp, #32]
  573a00:	eddd6a07 	flds	s13, [sp, #28]
  573a04:	ee877a27 	fdivs	s14, s14, s15
  573a08:	e28d1034 	add	r1, sp, #52	; 0x34
  573a0c:	e3a02000 	mov	r2, #0	; 0x0
  573a10:	eec67aa7 	fdivs	s15, s13, s15
  573a14:	ed8d7a0e 	fsts	s14, [sp, #56]
  573a18:	edcd7a0d 	fsts	s15, [sp, #52]
  573a1c:	eb0fd98f 	bl	96a060 <_ZN6b2Body12SetTransformERK6b2Vec2f>
  573a20:	e28dd040 	add	sp, sp, #64	; 0x40
  573a24:	ecbd8b02 	vldmia	sp!, {d8}
  573a28:	e8bd81f0 	pop	{r4, r5, r6, r7, r8, pc}
  573a2c:	e1a00006 	mov	r0, r6
  573a30:	e7953008 	ldr	r3, [r5, r8]
  573a34:	e1a0e00f 	mov	lr, pc
  573a38:	e593f008 	ldr	pc, [r3, #8]
  573a3c:	e7953008 	ldr	r3, [r5, r8]
  573a40:	e1a00006 	mov	r0, r6
  573a44:	e1a0e00f 	mov	lr, pc
  573a48:	e593f004 	ldr	pc, [r3, #4]
  573a4c:	eaffffa7 	b	5738f0 <_ZN9Character15reparentToWorldEb+0xc0>
  573a50:	e5940024 	ldr	r0, [r4, #36]
  573a54:	e3a01001 	mov	r1, #1	; 0x1
  573a58:	eb0494a8 	bl	698d00 <_ZN6glitch5scene10ISceneNode22updateAbsolutePositionEb>
  573a5c:	eaffffb9 	b	573948 <_ZN9Character15reparentToWorldEb+0x118>
  573a60:	e3a01001 	mov	r1, #1	; 0x1
  573a64:	eb0494a5 	bl	698d00 <_ZN6glitch5scene10ISceneNode22updateAbsolutePositionEb>
  573a68:	e5945024 	ldr	r5, [r4, #36]
  573a6c:	eaffff7a 	b	57385c <_ZN9Character15reparentToWorldEb+0x2c>
  573a70:	e59f0030 	ldr	r0, [pc, #48]	; 573aa8 <_ZN9Character15reparentToWorldEb+0x278>
  573a74:	e3a010a6 	mov	r1, #166	; 0xa6
  573a78:	e59f202c 	ldr	r2, [pc, #44]	; 573aac <_ZN9Character15reparentToWorldEb+0x27c>
  573a7c:	e59f302c 	ldr	r3, [pc, #44]	; 573ab0 <_ZN9Character15reparentToWorldEb+0x280>
  573a80:	e08f0000 	add	r0, pc, r0
  573a84:	e08f2002 	add	r2, pc, r2
  573a88:	e08f3003 	add	r3, pc, r3
  573a8c:	ebf7f63b 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  573a90:	e5943024 	ldr	r3, [r4, #36]
  573a94:	eaffffc4 	b	5739ac <_ZN9Character15reparentToWorldEb+0x17c>
  573a98:	00000000 	.word	0x00000000
  573a9c:	497423f0 	.word	0x497423f0
  573aa0:	42c80000 	.word	0x42c80000
  573aa4:	009141d8 	.word	0x009141d8
  573aa8:	007b6314 	.word	0x007b6314
  573aac:	007dbefc 	.word	0x007dbefc
  573ab0:	007b6348 	.word	0x007b6348
