/* _ZN21CustomSkyBoxSceneNode10updateAnimEx
 * CustomSkyBoxSceneNode::updateAnim(long long)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 32809
 * Address: 0x00474984  Size: 0x14c
 * Instruction mode: ARM
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:CustomSkyBoxSceneNode; source candidate from embedded path
 * Source file candidate: CustomSkyBoxSceneNode.cpp
 * Section: .text
 * Alias symbol indices: 32809
 * Status: analysis listing
 */

00474984 <_ZN21CustomSkyBoxSceneNode10updateAnimEx>:
  474984:	e92d41f0 	push	{r4, r5, r6, r7, r8, lr}
  474988:	ed2d8b02 	vstmdb	sp!, {d8}
  47498c:	e59f4120 	ldr	r4, [pc, #288]	; 474ab4 <_ZN21CustomSkyBoxSceneNode10updateAnimEx+0x130>
  474990:	e1a05000 	mov	r5, r0
  474994:	e1a06002 	mov	r6, r2
  474998:	e08f4004 	add	r4, pc, r4
  47499c:	e1a07003 	mov	r7, r3
  4749a0:	e5948000 	ldr	r8, [r4]
  4749a4:	e2188001 	ands	r8, r8, #1	; 0x1
  4749a8:	0a000025 	beq	474a44 <_ZN21CustomSkyBoxSceneNode10updateAnimEx+0xc0>
  4749ac:	e1a01007 	mov	r1, r7
  4749b0:	e1a00006 	mov	r0, r6
  4749b4:	ebfc37aa 	bl	382864 <__aeabi_l2f>
  4749b8:	e59f30f8 	ldr	r3, [pc, #248]	; 474ab8 <_ZN21CustomSkyBoxSceneNode10updateAnimEx+0x134>
  4749bc:	e59fc0f8 	ldr	ip, [pc, #248]	; 474abc <_ZN21CustomSkyBoxSceneNode10updateAnimEx+0x138>
  4749c0:	e3a01000 	mov	r1, #0	; 0x0
  4749c4:	e79f3003 	ldr	r3, [pc, r3]
  4749c8:	ee073a10 	fmsr	s14, r3
  4749cc:	e79fc00c 	ldr	ip, [pc, ip]
  4749d0:	eef87ac7 	fsitos	s15, s14
  4749d4:	ed9c7a00 	flds	s14, [ip]
  4749d8:	e5952188 	ldr	r2, [r5, #392]
  4749dc:	e5923000 	ldr	r3, [r2]
  4749e0:	eeb87ac7 	fsitos	s14, s14
  4749e4:	ee060a90 	fmsr	s13, r0
  4749e8:	ee867a87 	fdivs	s14, s13, s14
  4749ec:	e1a00002 	mov	r0, r2
  4749f0:	ee278a27 	fmuls	s16, s14, s15
  4749f4:	e1a0e00f 	mov	lr, pc
  4749f8:	e593f04c 	ldr	pc, [r3, #76]
  4749fc:	e5953188 	ldr	r3, [r5, #392]
  474a00:	e1a00003 	mov	r0, r3
  474a04:	e5933000 	ldr	r3, [r3]
  474a08:	eebd8ac8 	ftosizs	s16, s16
  474a0c:	eeb88ac8 	fsitos	s16, s16
  474a10:	ee181a10 	fmrs	r1, s16
  474a14:	e1a0e00f 	mov	lr, pc
  474a18:	e593f010 	ldr	pc, [r3, #16]
  474a1c:	e5953184 	ldr	r3, [r5, #388]
  474a20:	e3530000 	cmp	r3, #0	; 0x0
  474a24:	0a000018 	beq	474a8c <_ZN21CustomSkyBoxSceneNode10updateAnimEx+0x108>
  474a28:	e1a00003 	mov	r0, r3
  474a2c:	e3a01000 	mov	r1, #0	; 0x0
  474a30:	e5933000 	ldr	r3, [r3]
  474a34:	e1a0e00f 	mov	lr, pc
  474a38:	e593f018 	ldr	pc, [r3, #24]
  474a3c:	ecbd8b02 	vldmia	sp!, {d8}
  474a40:	e8bd81f0 	pop	{r4, r5, r6, r7, r8, pc}
  474a44:	e1a00004 	mov	r0, r4
  474a48:	ebfbf11a 	bl	370eb8 <_ZN3glf11GlobalsBaseD1Ev-0x690>
  474a4c:	e3500000 	cmp	r0, #0	; 0x0
  474a50:	0affffd5 	beq	4749ac <_ZN21CustomSkyBoxSceneNode10updateAnimEx+0x28>
  474a54:	e5953188 	ldr	r3, [r5, #392]
  474a58:	e1a01008 	mov	r1, r8
  474a5c:	e1a00003 	mov	r0, r3
  474a60:	e5933000 	ldr	r3, [r3]
  474a64:	e1a0e00f 	mov	lr, pc
  474a68:	e593f02c 	ldr	pc, [r3, #44]
  474a6c:	e59f304c 	ldr	r3, [pc, #76]	; 474ac0 <_ZN21CustomSkyBoxSceneNode10updateAnimEx+0x13c>
  474a70:	e08f3003 	add	r3, pc, r3
  474a74:	ee060a90 	fmsr	s13, r0
  474a78:	eefd7ae6 	ftosizs	s15, s13
  474a7c:	e1a00004 	mov	r0, r4
  474a80:	edc37a00 	fsts	s15, [r3]
  474a84:	ebfbf1b9 	bl	371170 <_ZN3glf11GlobalsBaseD1Ev-0x3d8>
  474a88:	eaffffc7 	b	4749ac <_ZN21CustomSkyBoxSceneNode10updateAnimEx+0x28>
  474a8c:	e59f0030 	ldr	r0, [pc, #48]	; 474ac4 <_ZN21CustomSkyBoxSceneNode10updateAnimEx+0x140>
  474a90:	e3a010a6 	mov	r1, #166	; 0xa6
  474a94:	e59f202c 	ldr	r2, [pc, #44]	; 474ac8 <_ZN21CustomSkyBoxSceneNode10updateAnimEx+0x144>
  474a98:	e59f302c 	ldr	r3, [pc, #44]	; 474acc <_ZN21CustomSkyBoxSceneNode10updateAnimEx+0x148>
  474a9c:	e08f0000 	add	r0, pc, r0
  474aa0:	e08f2002 	add	r2, pc, r2
  474aa4:	e08f3003 	add	r3, pc, r3
  474aa8:	ebfbf234 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  474aac:	e5953184 	ldr	r3, [r5, #388]
  474ab0:	eaffffdc 	b	474a28 <_ZN21CustomSkyBoxSceneNode10updateAnimEx+0xa4>
  474ab4:	00baaff8 	.word	0x00baaff8
  474ab8:	00bab10c 	.word	0x00bab10c
  474abc:	00a120e8 	.word	0x00a120e8
  474ac0:	00bab060 	.word	0x00bab060
  474ac4:	008b52f8 	.word	0x008b52f8
  474ac8:	008c4a60 	.word	0x008c4a60
  474acc:	008b532c 	.word	0x008b532c
