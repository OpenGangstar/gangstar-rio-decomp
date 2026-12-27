/* _ZN4Boat12playDriveSfxEj
 * Boat::playDriveSfx(unsigned int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 29488
 * Address: 0x004dc908  Size: 0xf4
 * Instruction mode: ARM
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Boat; source candidate from embedded path
 * Source file candidate: Boat.cpp
 * Section: .text
 * Alias symbol indices: 29488
 * Status: analysis listing
 */

004dc908 <_ZN4Boat12playDriveSfxEj>:
  4dc908:	e92d45f0 	push	{r4, r5, r6, r7, r8, sl, lr}
  4dc90c:	e5903518 	ldr	r3, [r0, #1304]
  4dc910:	e24dd04c 	sub	sp, sp, #76	; 0x4c
  4dc914:	e1a04000 	mov	r4, r0
  4dc918:	e3130010 	tst	r3, #16	; 0x10
  4dc91c:	e1a05001 	mov	r5, r1
  4dc920:	1a000001 	bne	4dc92c <_ZN4Boat12playDriveSfxEj+0x24>
  4dc924:	e28dd04c 	add	sp, sp, #76	; 0x4c
  4dc928:	e8bd85f0 	pop	{r4, r5, r6, r7, r8, sl, pc}
  4dc92c:	eb050caf 	bl	61fbf0 <_ZNK7Vehicle13isPlayerInCarEv>
  4dc930:	e3500000 	cmp	r0, #0	; 0x0
  4dc934:	0afffffa 	beq	4dc924 <_ZN4Boat12playDriveSfxEj+0x1c>
  4dc938:	e1a00004 	mov	r0, r4
  4dc93c:	eb05320b 	bl	629170 <_ZNK7Vehicle10isAirborneEv>
  4dc940:	e3500000 	cmp	r0, #0	; 0x0
  4dc944:	0a000026 	beq	4dc9e4 <_ZN4Boat12playDriveSfxEj+0xdc>
  4dc948:	e5d43544 	ldrb	r3, [r4, #1348]
  4dc94c:	e3530000 	cmp	r3, #0	; 0x0
  4dc950:	03a03001 	moveq	r3, #1	; 0x1
  4dc954:	05c43104 	strbeq	r3, [r4, #260]
  4dc958:	1a000021 	bne	4dc9e4 <_ZN4Boat12playDriveSfxEj+0xdc>
  4dc95c:	e1a00004 	mov	r0, r4
  4dc960:	eb053229 	bl	62920c <_ZNK7Vehicle13hasAWheelDownEv>
  4dc964:	e3500000 	cmp	r0, #0	; 0x0
  4dc968:	0a000017 	beq	4dc9cc <_ZN4Boat12playDriveSfxEj+0xc4>
  4dc96c:	e3a07000 	mov	r7, #0	; 0x0
  4dc970:	e5c47104 	strb	r7, [r4, #260]
  4dc974:	ebfad0ed 	bl	390d30 <_ZN12SoundManager11getInstanceEv>
  4dc978:	e28d803c 	add	r8, sp, #60	; 0x3c
  4dc97c:	e1a01004 	mov	r1, r4
  4dc980:	e5943000 	ldr	r3, [r4]
  4dc984:	e28d6010 	add	r6, sp, #16	; 0x10
  4dc988:	e1a0a000 	mov	sl, r0
  4dc98c:	e1a00008 	mov	r0, r8
  4dc990:	e1a0e00f 	mov	lr, pc
  4dc994:	e593f06c 	ldr	pc, [r3, #108]
  4dc998:	e59f2058 	ldr	r2, [pc, #88]	; 4dc9f8 <_ZN4Boat12playDriveSfxEj+0xf0>
  4dc99c:	e1a00006 	mov	r0, r6
  4dc9a0:	e1a0100a 	mov	r1, sl
  4dc9a4:	e08f2002 	add	r2, pc, r2
  4dc9a8:	e1a03008 	mov	r3, r8
  4dc9ac:	e3a0c001 	mov	ip, #1	; 0x1
  4dc9b0:	eddf7a0f 	flds	s15, [pc, #60]
  4dc9b4:	e58d7000 	str	r7, [sp]
  4dc9b8:	edcd7a02 	fsts	s15, [sp, #8]
  4dc9bc:	e58dc004 	str	ip, [sp, #4]
  4dc9c0:	eb010228 	bl	51d268 <_ZNSt6vectorIP8Teleport13GameAllocatorIS1_EED1Ev+0x23ac>
  4dc9c4:	e1a00006 	mov	r0, r6
  4dc9c8:	eb10ef8a 	bl	9187f8 <_ZN3vox13EmitterHandleD1Ev>
  4dc9cc:	e3550001 	cmp	r5, #1	; 0x1
  4dc9d0:	9affffd3 	bls	4dc924 <_ZN4Boat12playDriveSfxEj+0x1c>
  4dc9d4:	e1a00004 	mov	r0, r4
  4dc9d8:	e1a01005 	mov	r1, r5
  4dc9dc:	eb050e39 	bl	6202c8 <_ZN7Vehicle18_adjustEnginePitchEj>
  4dc9e0:	eaffffcf 	b	4dc924 <_ZN4Boat12playDriveSfxEj+0x1c>
  4dc9e4:	e5d43104 	ldrb	r3, [r4, #260]
  4dc9e8:	e3530000 	cmp	r3, #0	; 0x0
  4dc9ec:	0afffff6 	beq	4dc9cc <_ZN4Boat12playDriveSfxEj+0xc4>
  4dc9f0:	eaffffd9 	b	4dc95c <_ZN4Boat12playDriveSfxEj+0x54>
  4dc9f4:	00000000 	.word	0x00000000
  4dc9f8:	00866e1c 	.word	0x00866e1c
