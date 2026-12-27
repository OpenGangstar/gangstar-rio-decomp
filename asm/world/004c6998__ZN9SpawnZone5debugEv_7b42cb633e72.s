/* _ZN9SpawnZone5debugEv
 * SpawnZone::debug()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 142
 * Address: 0x004c6998  Size: 0x234
 * Instruction mode: ARM
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:SpawnZone
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 142
 * Status: analysis listing
 */

004c6998 <_ZN9SpawnZone5debugEv>:
  4c6998:	e92d4ff0 	push	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
  4c699c:	ed2d8b02 	vstmdb	sp!, {d8}
  4c69a0:	e59f721c 	ldr	r7, [pc, #540]	; 4c6bc4 <_ZN9SpawnZone5debugEv+0x22c>
  4c69a4:	e59f821c 	ldr	r8, [pc, #540]	; 4c6bc8 <_ZN9SpawnZone5debugEv+0x230>
  4c69a8:	e24dd074 	sub	sp, sp, #116	; 0x74
  4c69ac:	e08f7007 	add	r7, pc, r7
  4c69b0:	e1a05000 	mov	r5, r0
  4c69b4:	e7973008 	ldr	r3, [r7, r8]
  4c69b8:	e5933000 	ldr	r3, [r3]
  4c69bc:	e3530000 	cmp	r3, #0	; 0x0
  4c69c0:	0a00007a 	beq	4c6bb0 <_ZN9SpawnZone5debugEv+0x218>
  4c69c4:	e5d010e4 	ldrb	r1, [r0, #228]
  4c69c8:	e3e02000 	mvn	r2, #0	; 0x0
  4c69cc:	e5cd206d 	strb	r2, [sp, #109]
  4c69d0:	e28d606c 	add	r6, sp, #108	; 0x6c
  4c69d4:	e3510000 	cmp	r1, #0	; 0x0
  4c69d8:	e5cd206e 	strb	r2, [sp, #110]
  4c69dc:	05cd106d 	strbeq	r1, [sp, #109]
  4c69e0:	e28da048 	add	sl, sp, #72	; 0x48
  4c69e4:	05cd106e 	strbeq	r1, [sp, #110]
  4c69e8:	e1a01003 	mov	r1, r3
  4c69ec:	e5cd206f 	strb	r2, [sp, #111]
  4c69f0:	e3a04000 	mov	r4, #0	; 0x0
  4c69f4:	e5cd206c 	strb	r2, [sp, #108]
  4c69f8:	edd07a1b 	flds	s15, [r0, #108]
  4c69fc:	edcd7a18 	fsts	s15, [sp, #96]
  4c6a00:	edd07a1c 	flds	s15, [r0, #112]
  4c6a04:	edcd7a19 	fsts	s15, [sp, #100]
  4c6a08:	edd07a1d 	flds	s15, [r0, #116]
  4c6a0c:	e28d0054 	add	r0, sp, #84	; 0x54
  4c6a10:	edcd7a1a 	fsts	s15, [sp, #104]
  4c6a14:	e5933000 	ldr	r3, [r3]
  4c6a18:	e1a0e00f 	mov	lr, pc
  4c6a1c:	e593f06c 	ldr	pc, [r3, #108]
  4c6a20:	ed9d7a17 	flds	s14, [sp, #92]
  4c6a24:	eddf7a64 	flds	s15, [pc, #400]
  4c6a28:	ee777a27 	fadds	s15, s14, s15
  4c6a2c:	e3001000 	movw	r1, #0	; 0x0
  4c6a30:	e3a02f5a 	mov	r2, #360	; 0x168
  4c6a34:	e1a03006 	mov	r3, r6
  4c6a38:	e28d0060 	add	r0, sp, #96	; 0x60
  4c6a3c:	e3441248 	movt	r1, #16968	; 0x4248
  4c6a40:	edcd7a1a 	fsts	s15, [sp, #104]
  4c6a44:	ebfbb13c 	bl	3b2f3c <_ZN9GS3DStuff10drawCircleERKN6glitch4core8vector3dIfEEfjRKNS0_5video6SColorE>
  4c6a48:	e2850098 	add	r0, r5, #152	; 0x98
  4c6a4c:	e59d106c 	ldr	r1, [sp, #108]
  4c6a50:	ebfbb0db 	bl	3b2dc4 <_ZN9GS3DStuff10draw3dAABBERKN6glitch4core8aabbox3dIfEENS0_5video6SColorE>
  4c6a54:	e7977008 	ldr	r7, [r7, r8]
  4c6a58:	eddd7a18 	flds	s15, [sp, #96]
  4c6a5c:	e1a0000a 	mov	r0, sl
  4c6a60:	edcd7a0f 	fsts	s15, [sp, #60]
  4c6a64:	eddd7a19 	flds	s15, [sp, #100]
  4c6a68:	e5973000 	ldr	r3, [r7]
  4c6a6c:	edcd7a10 	fsts	s15, [sp, #64]
  4c6a70:	eddd7a1a 	flds	s15, [sp, #104]
  4c6a74:	edcd7a11 	fsts	s15, [sp, #68]
  4c6a78:	e1a01003 	mov	r1, r3
  4c6a7c:	e3088ba3 	movw	r8, #35747	; 0x8ba3
  4c6a80:	e5933000 	ldr	r3, [r3]
  4c6a84:	e34b8a2e 	movt	r8, #47662	; 0xba2e
  4c6a88:	e1a0e00f 	mov	lr, pc
  4c6a8c:	e593f06c 	ldr	pc, [r3, #108]
  4c6a90:	e1a02004 	mov	r2, r4
  4c6a94:	e59d306c 	ldr	r3, [sp, #108]
  4c6a98:	e1a0100a 	mov	r1, sl
  4c6a9c:	e28d003c 	add	r0, sp, #60	; 0x3c
  4c6aa0:	ebfbb229 	bl	3b334c <_ZN9GS3DStuff8drawLineEN6glitch4core8vector3dIfEES3_fNS0_5video6SColorE>
  4c6aa4:	e59530c0 	ldr	r3, [r5, #192]
  4c6aa8:	e59520c4 	ldr	r2, [r5, #196]
  4c6aac:	e58d4038 	str	r4, [sp, #56]
  4c6ab0:	e0632002 	rsb	r2, r3, r2
  4c6ab4:	e58d4030 	str	r4, [sp, #48]
  4c6ab8:	e58d4034 	str	r4, [sp, #52]
  4c6abc:	e1a02142 	asr	r2, r2, #2
  4c6ac0:	e0020298 	mul	r2, r8, r2
  4c6ac4:	e3520000 	cmp	r2, #0	; 0x0
  4c6ac8:	0a000038 	beq	4c6bb0 <_ZN9SpawnZone5debugEv+0x218>
  4c6acc:	e3a01000 	mov	r1, #0	; 0x0
  4c6ad0:	e28da024 	add	sl, sp, #36	; 0x24
  4c6ad4:	e1a04001 	mov	r4, r1
  4c6ad8:	e28d9030 	add	r9, sp, #48	; 0x30
  4c6adc:	e28db018 	add	fp, sp, #24	; 0x18
  4c6ae0:	e28d200c 	add	r2, sp, #12	; 0xc
  4c6ae4:	ed9f8a35 	flds	s16, [pc, #212]
  4c6ae8:	e58d2004 	str	r2, [sp, #4]
  4c6aec:	e5972000 	ldr	r2, [r7]
  4c6af0:	e3a0c02c 	mov	ip, #44	; 0x2c
  4c6af4:	e1a0000a 	mov	r0, sl
  4c6af8:	e2844001 	add	r4, r4, #1	; 0x1
  4c6afc:	e023319c 	mla	r3, ip, r1, r3
  4c6b00:	edd37a01 	flds	s15, [r3, #4]
  4c6b04:	e1a01002 	mov	r1, r2
  4c6b08:	edcd7a0c 	fsts	s15, [sp, #48]
  4c6b0c:	edd37a02 	flds	s15, [r3, #8]
  4c6b10:	edcd7a0d 	fsts	s15, [sp, #52]
  4c6b14:	edd37a03 	flds	s15, [r3, #12]
  4c6b18:	edcd7a0e 	fsts	s15, [sp, #56]
  4c6b1c:	e5923000 	ldr	r3, [r2]
  4c6b20:	e1a0e00f 	mov	lr, pc
  4c6b24:	e593f06c 	ldr	pc, [r3, #108]
  4c6b28:	eddd7a0b 	flds	s15, [sp, #44]
  4c6b2c:	ee777a88 	fadds	s15, s15, s16
  4c6b30:	e3001000 	movw	r1, #0	; 0x0
  4c6b34:	e1a00009 	mov	r0, r9
  4c6b38:	e3441248 	movt	r1, #16968	; 0x4248
  4c6b3c:	e3a02f5a 	mov	r2, #360	; 0x168
  4c6b40:	e1a03006 	mov	r3, r6
  4c6b44:	edcd7a0e 	fsts	s15, [sp, #56]
  4c6b48:	ebfbb0fb 	bl	3b2f3c <_ZN9GS3DStuff10drawCircleERKN6glitch4core8vector3dIfEEfjRKNS0_5video6SColorE>
  4c6b4c:	e59d1004 	ldr	r1, [sp, #4]
  4c6b50:	e3a02000 	mov	r2, #0	; 0x0
  4c6b54:	e59d306c 	ldr	r3, [sp, #108]
  4c6b58:	e1a0000b 	mov	r0, fp
  4c6b5c:	eddd7a0c 	flds	s15, [sp, #48]
  4c6b60:	edcd7a06 	fsts	s15, [sp, #24]
  4c6b64:	eddd7a0d 	flds	s15, [sp, #52]
  4c6b68:	edcd7a07 	fsts	s15, [sp, #28]
  4c6b6c:	eddd7a0e 	flds	s15, [sp, #56]
  4c6b70:	edcd7a08 	fsts	s15, [sp, #32]
  4c6b74:	eddd7a18 	flds	s15, [sp, #96]
  4c6b78:	edcd7a03 	fsts	s15, [sp, #12]
  4c6b7c:	eddd7a19 	flds	s15, [sp, #100]
  4c6b80:	edcd7a04 	fsts	s15, [sp, #16]
  4c6b84:	eddd7a1a 	flds	s15, [sp, #104]
  4c6b88:	edcd7a05 	fsts	s15, [sp, #20]
  4c6b8c:	ebfbb1ee 	bl	3b334c <_ZN9GS3DStuff8drawLineEN6glitch4core8vector3dIfEES3_fNS0_5video6SColorE>
  4c6b90:	e59530c0 	ldr	r3, [r5, #192]
  4c6b94:	e59520c4 	ldr	r2, [r5, #196]
  4c6b98:	e1a01004 	mov	r1, r4
  4c6b9c:	e0632002 	rsb	r2, r3, r2
  4c6ba0:	e1a02142 	asr	r2, r2, #2
  4c6ba4:	e0020298 	mul	r2, r8, r2
  4c6ba8:	e1520004 	cmp	r2, r4
  4c6bac:	8affffce 	bhi	4c6aec <_ZN9SpawnZone5debugEv+0x154>
  4c6bb0:	e28dd074 	add	sp, sp, #116	; 0x74
  4c6bb4:	ecbd8b02 	vldmia	sp!, {d8}
  4c6bb8:	e8bd8ff0 	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
  4c6bbc:	42c80000 	.word	0x42c80000
  4c6bc0:	42480000 	.word	0x42480000
  4c6bc4:	009beaf8 	.word	0x009beaf8
  4c6bc8:	00003748 	.word	0x00003748
