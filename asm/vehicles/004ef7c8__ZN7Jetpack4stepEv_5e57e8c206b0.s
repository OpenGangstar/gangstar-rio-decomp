/* _ZN7Jetpack4stepEv
 * Jetpack::step()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 33876
 * Address: 0x004ef7c8  Size: 0x260
 * Instruction mode: ARM
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Jetpack; source candidate from embedded path
 * Source file candidate: Jetpack.cpp
 * Section: .text
 * Alias symbol indices: 33876
 * Status: analysis listing
 */

004ef7c8 <_ZN7Jetpack4stepEv>:
  4ef7c8:	e92d41f0 	push	{r4, r5, r6, r7, r8, lr}
  4ef7cc:	e24dd070 	sub	sp, sp, #112	; 0x70
  4ef7d0:	e1a04000 	mov	r4, r0
  4ef7d4:	ebfb7286 	bl	3cc1f4 <_ZNK11LevelObject9isEnabledEv>
  4ef7d8:	e3500000 	cmp	r0, #0	; 0x0
  4ef7dc:	0a000032 	beq	4ef8ac <_ZN7Jetpack4stepEv+0xe4>
  4ef7e0:	e5943518 	ldr	r3, [r4, #1304]
  4ef7e4:	edd47a51 	flds	s15, [r4, #324]
  4ef7e8:	e28d0064 	add	r0, sp, #100	; 0x64
  4ef7ec:	edc47a4e 	fsts	s15, [r4, #312]
  4ef7f0:	e3c3300f 	bic	r3, r3, #15	; 0xf
  4ef7f4:	edd47a52 	flds	s15, [r4, #328]
  4ef7f8:	e5843518 	str	r3, [r4, #1304]
  4ef7fc:	edc47a4f 	fsts	s15, [r4, #316]
  4ef800:	e5943184 	ldr	r3, [r4, #388]
  4ef804:	edd47a53 	flds	s15, [r4, #332]
  4ef808:	e1a01004 	mov	r1, r4
  4ef80c:	edc47a50 	fsts	s15, [r4, #320]
  4ef810:	ed937a15 	flds	s14, [r3, #84]
  4ef814:	edd36a16 	flds	s13, [r3, #88]
  4ef818:	ed847a51 	fsts	s14, [r4, #324]
  4ef81c:	edc46a52 	fsts	s13, [r4, #328]
  4ef820:	e5943000 	ldr	r3, [r4]
  4ef824:	e1a0e00f 	mov	lr, pc
  4ef828:	e593f06c 	ldr	pc, [r3, #108]
  4ef82c:	ed9d7a1b 	flds	s14, [sp, #108]
  4ef830:	edd47a67 	flds	s15, [r4, #412]
  4ef834:	eeb47ae7 	fcmpes	s14, s15
  4ef838:	eef1fa10 	fmstat
  4ef83c:	ca00001c 	bgt	4ef8b4 <_ZN7Jetpack4stepEv+0xec>
  4ef840:	e59430e0 	ldr	r3, [r4, #224]
  4ef844:	e3a01000 	mov	r1, #0	; 0x0
  4ef848:	e1a00003 	mov	r0, r3
  4ef84c:	e5933000 	ldr	r3, [r3]
  4ef850:	e1a0e00f 	mov	lr, pc
  4ef854:	e593f054 	ldr	pc, [r3, #84]
  4ef858:	e5943024 	ldr	r3, [r4, #36]
  4ef85c:	e3530000 	cmp	r3, #0	; 0x0
  4ef860:	0a000009 	beq	4ef88c <_ZN7Jetpack4stepEv+0xc4>
  4ef864:	e594209c 	ldr	r2, [r4, #156]
  4ef868:	e3520000 	cmp	r2, #0	; 0x0
  4ef86c:	0a000006 	beq	4ef88c <_ZN7Jetpack4stepEv+0xc4>
  4ef870:	e1a00003 	mov	r0, r3
  4ef874:	e5933000 	ldr	r3, [r3]
  4ef878:	e1a0e00f 	mov	lr, pc
  4ef87c:	e593f050 	ldr	pc, [r3, #80]
  4ef880:	e1a01000 	mov	r1, r0
  4ef884:	e28400a0 	add	r0, r4, #160	; 0xa0
  4ef888:	ebfbd240 	bl	3e4190 <_ZN13CollisionMesh9transformERKN6glitch4core8CMatrix4IfEE>
  4ef88c:	eddf7a63 	flds	s15, [pc, #396]
  4ef890:	ee173a90 	fmrs	r3, s15
  4ef894:	e5843888 	str	r3, [r4, #2184]
  4ef898:	e5843510 	str	r3, [r4, #1296]
  4ef89c:	e5843524 	str	r3, [r4, #1316]
  4ef8a0:	e584352c 	str	r3, [r4, #1324]
  4ef8a4:	e5843880 	str	r3, [r4, #2176]
  4ef8a8:	e5843884 	str	r3, [r4, #2180]
  4ef8ac:	e28dd070 	add	sp, sp, #112	; 0x70
  4ef8b0:	e8bd81f0 	pop	{r4, r5, r6, r7, r8, pc}
  4ef8b4:	ee777a67 	fsubs	s15, s14, s15
  4ef8b8:	eddf6a59 	flds	s13, [pc, #356]
  4ef8bc:	eef47ae6 	fcmpes	s15, s13
  4ef8c0:	eef1fa10 	fmstat
  4ef8c4:	8affffdd 	bhi	4ef840 <_ZN7Jetpack4stepEv+0x78>
  4ef8c8:	e5d4391c 	ldrb	r3, [r4, #2332]
  4ef8cc:	e3530000 	cmp	r3, #0	; 0x0
  4ef8d0:	1affffda 	bne	4ef840 <_ZN7Jetpack4stepEv+0x78>
  4ef8d4:	e59430e0 	ldr	r3, [r4, #224]
  4ef8d8:	e3a01001 	mov	r1, #1	; 0x1
  4ef8dc:	e1a00003 	mov	r0, r3
  4ef8e0:	e5933000 	ldr	r3, [r3]
  4ef8e4:	e1a0e00f 	mov	lr, pc
  4ef8e8:	e593f054 	ldr	pc, [r3, #84]
  4ef8ec:	ed947a67 	flds	s14, [r4, #412]
  4ef8f0:	e59430e0 	ldr	r3, [r4, #224]
  4ef8f4:	eddd7a19 	flds	s15, [sp, #100]
  4ef8f8:	edcd7a16 	fsts	s15, [sp, #88]
  4ef8fc:	eddd7a1a 	flds	s15, [sp, #104]
  4ef900:	edcd7a17 	fsts	s15, [sp, #92]
  4ef904:	eef07a08 	fconsts	s15, #8
  4ef908:	e1a00003 	mov	r0, r3
  4ef90c:	e28d1058 	add	r1, sp, #88	; 0x58
  4ef910:	ee777a27 	fadds	s15, s14, s15
  4ef914:	edcd7a18 	fsts	s15, [sp, #96]
  4ef918:	e5933000 	ldr	r3, [r3]
  4ef91c:	e1a0e00f 	mov	lr, pc
  4ef920:	e593f0a8 	ldr	pc, [r3, #168]
  4ef924:	e594302c 	ldr	r3, [r4, #44]
  4ef928:	eddf7a3c 	flds	s15, [pc, #240]
  4ef92c:	e5932094 	ldr	r2, [r3, #148]
  4ef930:	ed927a0b 	flds	s14, [r2, #44]
  4ef934:	ee277a27 	fmuls	s14, s14, s15
  4ef938:	edd26a0a 	flds	s13, [r2, #40]
  4ef93c:	ed926a0c 	flds	s12, [r2, #48]
  4ef940:	edcd7a09 	fsts	s15, [sp, #36]
  4ef944:	edcd7a0a 	fsts	s15, [sp, #40]
  4ef948:	edcd7a0b 	fsts	s15, [sp, #44]
  4ef94c:	edcd7a05 	fsts	s15, [sp, #20]
  4ef950:	edcd7a06 	fsts	s15, [sp, #24]
  4ef954:	edcd7a07 	fsts	s15, [sp, #28]
  4ef958:	ee067aa7 	fmacs	s14, s13, s15
  4ef95c:	eeff6a00 	fconsts	s13, #240
  4ef960:	ee366a07 	fadds	s12, s12, s14
  4ef964:	eeb77a00 	fconsts	s14, #112
  4ef968:	eeb46ae6 	fcmpes	s12, s13
  4ef96c:	ed8d7a0c 	fsts	s14, [sp, #48]
  4ef970:	ed8d7a08 	fsts	s14, [sp, #32]
  4ef974:	eef1fa10 	fmstat
  4ef978:	9a00001e 	bls	4ef9f8 <_ZN7Jetpack4stepEv+0x230>
  4ef97c:	edcd7a11 	fsts	s15, [sp, #68]
  4ef980:	ed8d7a12 	fsts	s14, [sp, #72]
  4ef984:	edcd7a10 	fsts	s15, [sp, #64]
  4ef988:	e5932094 	ldr	r2, [r3, #148]
  4ef98c:	e28d8014 	add	r8, sp, #20	; 0x14
  4ef990:	e28d1040 	add	r1, sp, #64	; 0x40
  4ef994:	e1a00008 	mov	r0, r8
  4ef998:	e2822028 	add	r2, r2, #40	; 0x28
  4ef99c:	ebfa666a 	bl	38934c <_ZN6glitch4core10quaternion14rotationFromToERKNS0_8vector3dIfEES5_>
  4ef9a0:	eef77a00 	fconsts	s15, #112
  4ef9a4:	e3a03000 	mov	r3, #0	; 0x0
  4ef9a8:	e28d7024 	add	r7, sp, #36	; 0x24
  4ef9ac:	e1a01003 	mov	r1, r3
  4ef9b0:	e28d2034 	add	r2, sp, #52	; 0x34
  4ef9b4:	e1a00007 	mov	r0, r7
  4ef9b8:	e58d3034 	str	r3, [sp, #52]
  4ef9bc:	e28d5004 	add	r5, sp, #4	; 0x4
  4ef9c0:	e58d3038 	str	r3, [sp, #56]
  4ef9c4:	edcd7a0f 	fsts	s15, [sp, #60]
  4ef9c8:	ebfecea9 	bl	4a3474 <_ZN6glitch4core10quaternion13fromAngleAxisEfRKNS0_8vector3dIfEE>
  4ef9cc:	e59460e0 	ldr	r6, [r4, #224]
  4ef9d0:	e1a01008 	mov	r1, r8
  4ef9d4:	e1a02007 	mov	r2, r7
  4ef9d8:	e1a00005 	mov	r0, r5
  4ef9dc:	e5963000 	ldr	r3, [r6]
  4ef9e0:	e59370a0 	ldr	r7, [r3, #160]
  4ef9e4:	ebfecdca 	bl	4a3114 <_ZNK6glitch4core10quaternionmlERKS1_>
  4ef9e8:	e1a00006 	mov	r0, r6
  4ef9ec:	e1a01005 	mov	r1, r5
  4ef9f0:	e12fff37 	blx	r7
  4ef9f4:	eaffff97 	b	4ef858 <_ZN7Jetpack4stepEv+0x90>
  4ef9f8:	e28d8014 	add	r8, sp, #20	; 0x14
  4ef9fc:	e3001fdb 	movw	r1, #4059	; 0xfdb
  4efa00:	e34c1049 	movt	r1, #49225	; 0xc049
  4efa04:	e1a00008 	mov	r0, r8
  4efa08:	e28d204c 	add	r2, sp, #76	; 0x4c
  4efa0c:	edcd7a14 	fsts	s15, [sp, #80]
  4efa10:	ed8d7a15 	fsts	s14, [sp, #84]
  4efa14:	edcd7a13 	fsts	s15, [sp, #76]
  4efa18:	ebfece95 	bl	4a3474 <_ZN6glitch4core10quaternion13fromAngleAxisEfRKNS0_8vector3dIfEE>
  4efa1c:	eaffffdf 	b	4ef9a0 <_ZN7Jetpack4stepEv+0x1d8>
  4efa20:	00000000 	.word	0x00000000
  4efa24:	447a0000 	.word	0x447a0000
