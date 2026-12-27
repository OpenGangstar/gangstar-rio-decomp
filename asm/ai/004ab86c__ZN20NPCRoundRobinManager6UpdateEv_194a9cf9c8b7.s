/* _ZN20NPCRoundRobinManager6UpdateEv
 * NPCRoundRobinManager::Update()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 3720
 * Address: 0x004ab86c  Size: 0x1f4
 * Instruction mode: ARM
 * Gameplay area: ai
 * Component: unassigned
 * Attribution evidence: symbol scope:NPCRoundRobinManager; source candidate from embedded path
 * Source file candidate: NPCRoundRobinManager.cpp
 * Section: .text
 * Alias symbol indices: 3720
 * Status: analysis listing
 */

004ab86c <_ZN20NPCRoundRobinManager6UpdateEv>:
  4ab86c:	e92d4ff0 	push	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
  4ab870:	ed2d8b02 	vstmdb	sp!, {d8}
  4ab874:	e59f61d0 	ldr	r6, [pc, #464]	; 4aba4c <_ZN20NPCRoundRobinManager6UpdateEv+0x1e0>
  4ab878:	e59f21d0 	ldr	r2, [pc, #464]	; 4aba50 <_ZN20NPCRoundRobinManager6UpdateEv+0x1e4>
  4ab87c:	e24dd01c 	sub	sp, sp, #28	; 0x1c
  4ab880:	e08f6006 	add	r6, pc, r6
  4ab884:	e1a04000 	mov	r4, r0
  4ab888:	e5903008 	ldr	r3, [r0, #8]
  4ab88c:	e7962002 	ldr	r2, [r6, r2]
  4ab890:	e5d22000 	ldrb	r2, [r2]
  4ab894:	e3520000 	cmp	r2, #0	; 0x0
  4ab898:	1a00000a 	bne	4ab8c8 <_ZN20NPCRoundRobinManager6UpdateEv+0x5c>
  4ab89c:	e5903000 	ldr	r3, [r0]
  4ab8a0:	e3a01001 	mov	r1, #1	; 0x1
  4ab8a4:	ea000002 	b	4ab8b4 <_ZN20NPCRoundRobinManager6UpdateEv+0x48>
  4ab8a8:	e5932008 	ldr	r2, [r3, #8]
  4ab8ac:	e5c21980 	strb	r1, [r2, #2432]
  4ab8b0:	e5933000 	ldr	r3, [r3]
  4ab8b4:	e1530004 	cmp	r3, r4
  4ab8b8:	1afffffa 	bne	4ab8a8 <_ZN20NPCRoundRobinManager6UpdateEv+0x3c>
  4ab8bc:	e28dd01c 	add	sp, sp, #28	; 0x1c
  4ab8c0:	ecbd8b02 	vldmia	sp!, {d8}
  4ab8c4:	e8bd8ff0 	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
  4ab8c8:	e5907000 	ldr	r7, [r0]
  4ab8cc:	e1500007 	cmp	r0, r7
  4ab8d0:	0afffff9 	beq	4ab8bc <_ZN20NPCRoundRobinManager6UpdateEv+0x50>
  4ab8d4:	e1a02007 	mov	r2, r7
  4ab8d8:	e5922000 	ldr	r2, [r2]
  4ab8dc:	e1540002 	cmp	r4, r2
  4ab8e0:	1afffffc 	bne	4ab8d8 <_ZN20NPCRoundRobinManager6UpdateEv+0x6c>
  4ab8e4:	e59f2168 	ldr	r2, [pc, #360]	; 4aba54 <_ZN20NPCRoundRobinManager6UpdateEv+0x1e8>
  4ab8e8:	e1530004 	cmp	r3, r4
  4ab8ec:	05837008 	streq	r7, [r3, #8]
  4ab8f0:	eddf7a54 	flds	s15, [pc, #336]
  4ab8f4:	11a07003 	movne	r7, r3
  4ab8f8:	01a03007 	moveq	r3, r7
  4ab8fc:	e58d2000 	str	r2, [sp]
  4ab900:	e3a08000 	mov	r8, #0	; 0x0
  4ab904:	e59f214c 	ldr	r2, [pc, #332]	; 4aba58 <_ZN20NPCRoundRobinManager6UpdateEv+0x1ec>
  4ab908:	e1a0b004 	mov	fp, r4
  4ab90c:	e28da00c 	add	sl, sp, #12	; 0xc
  4ab910:	e3a09001 	mov	r9, #1	; 0x1
  4ab914:	e58d2004 	str	r2, [sp, #4]
  4ab918:	e59f213c 	ldr	r2, [pc, #316]	; 4aba5c <_ZN20NPCRoundRobinManager6UpdateEv+0x1f0>
  4ab91c:	e7962002 	ldr	r2, [r6, r2]
  4ab920:	ed927a00 	flds	s14, [r2]
  4ab924:	ee277a07 	fmuls	s14, s14, s14
  4ab928:	ee277a27 	fmuls	s14, s14, s15
  4ab92c:	ee278a27 	fmuls	s16, s14, s15
  4ab930:	ea00000f 	b	4ab974 <_ZN20NPCRoundRobinManager6UpdateEv+0x108>
  4ab934:	e59d2000 	ldr	r2, [sp]
  4ab938:	e7963002 	ldr	r3, [r6, r2]
  4ab93c:	e5933000 	ldr	r3, [r3]
  4ab940:	e1580003 	cmp	r8, r3
  4ab944:	aa000031 	bge	4aba10 <_ZN20NPCRoundRobinManager6UpdateEv+0x1a4>
  4ab948:	e5c59980 	strb	r9, [r5, #2432]
  4ab94c:	e2888001 	add	r8, r8, #1	; 0x1
  4ab950:	e594b008 	ldr	fp, [r4, #8]
  4ab954:	e1a0300b 	mov	r3, fp
  4ab958:	e5933000 	ldr	r3, [r3]
  4ab95c:	e1530004 	cmp	r3, r4
  4ab960:	e5843008 	str	r3, [r4, #8]
  4ab964:	05943000 	ldreq	r3, [r4]
  4ab968:	05843008 	streq	r3, [r4, #8]
  4ab96c:	e1570003 	cmp	r7, r3
  4ab970:	0a00001f 	beq	4ab9f4 <_ZN20NPCRoundRobinManager6UpdateEv+0x188>
  4ab974:	e5935008 	ldr	r5, [r3, #8]
  4ab978:	e1a0000a 	mov	r0, sl
  4ab97c:	e1a01005 	mov	r1, r5
  4ab980:	e5953000 	ldr	r3, [r5]
  4ab984:	e1a0e00f 	mov	lr, pc
  4ab988:	e593f06c 	ldr	pc, [r3, #108]
  4ab98c:	eb015704 	bl	5015a4 <_ZN13CameraManager11getInstanceEv>
  4ab990:	eb0159d0 	bl	5020d8 <_ZNK13CameraManager11getPositionEv>
  4ab994:	ed9d6a04 	flds	s12, [sp, #16]
  4ab998:	edd07a01 	flds	s15, [r0, #4]
  4ab99c:	ee767a67 	fsubs	s15, s12, s15
  4ab9a0:	edd06a00 	flds	s13, [r0]
  4ab9a4:	ed9d6a03 	flds	s12, [sp, #12]
  4ab9a8:	ed907a02 	flds	s14, [r0, #8]
  4ab9ac:	ee677aa7 	fmuls	s15, s15, s15
  4ab9b0:	ee766a66 	fsubs	s13, s12, s13
  4ab9b4:	ee467aa6 	fmacs	s15, s13, s13
  4ab9b8:	eddd6a05 	flds	s13, [sp, #20]
  4ab9bc:	ee367ac7 	fsubs	s14, s13, s14
  4ab9c0:	ee477a07 	fmacs	s15, s14, s14
  4ab9c4:	eeb48ae7 	fcmpes	s16, s15
  4ab9c8:	eef1fa10 	fmstat
  4ab9cc:	9affffd8 	bls	4ab934 <_ZN20NPCRoundRobinManager6UpdateEv+0xc8>
  4ab9d0:	e5c59980 	strb	r9, [r5, #2432]
  4ab9d4:	e5943008 	ldr	r3, [r4, #8]
  4ab9d8:	e5933000 	ldr	r3, [r3]
  4ab9dc:	e1530004 	cmp	r3, r4
  4ab9e0:	e5843008 	str	r3, [r4, #8]
  4ab9e4:	05943000 	ldreq	r3, [r4]
  4ab9e8:	05843008 	streq	r3, [r4, #8]
  4ab9ec:	e1570003 	cmp	r7, r3
  4ab9f0:	1affffdf 	bne	4ab974 <_ZN20NPCRoundRobinManager6UpdateEv+0x108>
  4ab9f4:	e15b0004 	cmp	fp, r4
  4ab9f8:	0affffaf 	beq	4ab8bc <_ZN20NPCRoundRobinManager6UpdateEv+0x50>
  4ab9fc:	e59b3000 	ldr	r3, [fp]
  4aba00:	e1540003 	cmp	r4, r3
  4aba04:	05943000 	ldreq	r3, [r4]
  4aba08:	e5843008 	str	r3, [r4, #8]
  4aba0c:	eaffffaa 	b	4ab8bc <_ZN20NPCRoundRobinManager6UpdateEv+0x50>
  4aba10:	e59d2004 	ldr	r2, [sp, #4]
  4aba14:	e7963002 	ldr	r3, [r6, r2]
  4aba18:	e5d33000 	ldrb	r3, [r3]
  4aba1c:	e3530000 	cmp	r3, #0	; 0x0
  4aba20:	1a000003 	bne	4aba34 <_ZN20NPCRoundRobinManager6UpdateEv+0x1c8>
  4aba24:	e3a03000 	mov	r3, #0	; 0x0
  4aba28:	e5c53980 	strb	r3, [r5, #2432]
  4aba2c:	e5943008 	ldr	r3, [r4, #8]
  4aba30:	eaffffc8 	b	4ab958 <_ZN20NPCRoundRobinManager6UpdateEv+0xec>
  4aba34:	e1a00005 	mov	r0, r5
  4aba38:	eb039f09 	bl	593664 <_ZNK9Character31isCurrentMainAnimationSkippableEv>
  4aba3c:	e3500000 	cmp	r0, #0	; 0x0
  4aba40:	1afffff7 	bne	4aba24 <_ZN20NPCRoundRobinManager6UpdateEv+0x1b8>
  4aba44:	eaffffe1 	b	4ab9d0 <_ZN20NPCRoundRobinManager6UpdateEv+0x164>
  4aba48:	42c80000 	.word	0x42c80000
  4aba4c:	009d9c24 	.word	0x009d9c24
  4aba50:	00003cac 	.word	0x00003cac
  4aba54:	000037a4 	.word	0x000037a4
  4aba58:	00000fa0 	.word	0x00000fa0
  4aba5c:	00002a8c 	.word	0x00002a8c
