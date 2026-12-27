/* _ZN12FollowCamera15setClimbingModeEb
 * FollowCamera::setClimbingMode(bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 25766
 * Address: 0x00506a98  Size: 0x1c8
 * Instruction mode: ARM
 * Gameplay area: core
 * Component: unassigned
 * Attribution evidence: symbol scope:FollowCamera; source candidate from embedded path
 * Source file candidate: FollowCamera.cpp
 * Section: .text
 * Alias symbol indices: 25766
 * Status: analysis listing
 */

00506a98 <_ZN12FollowCamera15setClimbingModeEb>:
  506a98:	e92d40f0 	push	{r4, r5, r6, r7, lr}
  506a9c:	e5d0306c 	ldrb	r3, [r0, #108]
  506aa0:	e24dd014 	sub	sp, sp, #20	; 0x14
  506aa4:	e1a04000 	mov	r4, r0
  506aa8:	e1530001 	cmp	r3, r1
  506aac:	0a00004c 	beq	506be4 <_ZN12FollowCamera15setClimbingModeEb+0x14c>
  506ab0:	e5903004 	ldr	r3, [r0, #4]
  506ab4:	e28d000c 	add	r0, sp, #12	; 0xc
  506ab8:	e59f217c 	ldr	r2, [pc, #380]	; 506c3c <_ZN12FollowCamera15setClimbingModeEb+0x1a4>
  506abc:	e5c4106c 	strb	r1, [r4, #108]
  506ac0:	e08f2002 	add	r2, pc, r2
  506ac4:	e5931024 	ldr	r1, [r3, #36]
  506ac8:	eb0647bc 	bl	6989c0 <_ZN6glitch5scene10ISceneNode19getSceneNodeFromUIDEPKc>
  506acc:	e5d4306c 	ldrb	r3, [r4, #108]
  506ad0:	e3530000 	cmp	r3, #0	; 0x0
  506ad4:	0a000022 	beq	506b64 <_ZN12FollowCamera15setClimbingModeEb+0xcc>
  506ad8:	e59d500c 	ldr	r5, [sp, #12]
  506adc:	e3550000 	cmp	r5, #0	; 0x0
  506ae0:	0a000041 	beq	506bec <_ZN12FollowCamera15setClimbingModeEb+0x154>
  506ae4:	e5942040 	ldr	r2, [r4, #64]
  506ae8:	e28d6008 	add	r6, sp, #8	; 0x8
  506aec:	e5953000 	ldr	r3, [r5]
  506af0:	e1a00006 	mov	r0, r6
  506af4:	e5921000 	ldr	r1, [r2]
  506af8:	e5937070 	ldr	r7, [r3, #112]
  506afc:	eb005abe 	bl	51d5fc <_ZNSt6vectorIP8Teleport13GameAllocatorIS1_EED1Ev+0x2740>
  506b00:	e1a00005 	mov	r0, r5
  506b04:	e1a01006 	mov	r1, r6
  506b08:	e12fff37 	blx	r7
  506b0c:	e59d3008 	ldr	r3, [sp, #8]
  506b10:	e3530000 	cmp	r3, #0	; 0x0
  506b14:	0a000003 	beq	506b28 <_ZN12FollowCamera15setClimbingModeEb+0x90>
  506b18:	e5932000 	ldr	r2, [r3]
  506b1c:	e512000c 	ldr	r0, [r2, #-12]
  506b20:	e0830000 	add	r0, r3, r0
  506b24:	ebfa0aac 	bl	3895dc <_ZN6glitch21intrusive_ptr_releaseEPKNS_17IReferenceCountedE>
  506b28:	e59d300c 	ldr	r3, [sp, #12]
  506b2c:	e3530000 	cmp	r3, #0	; 0x0
  506b30:	0a000037 	beq	506c14 <_ZN12FollowCamera15setClimbingModeEb+0x17c>
  506b34:	e1a00003 	mov	r0, r3
  506b38:	e5933000 	ldr	r3, [r3]
  506b3c:	e1a0e00f 	mov	lr, pc
  506b40:	e593f0a4 	ldr	pc, [r3, #164]
  506b44:	e59f30f4 	ldr	r3, [pc, #244]	; 506c40 <_ZN12FollowCamera15setClimbingModeEb+0x1a8>
  506b48:	e79f3003 	ldr	r3, [pc, r3]
  506b4c:	edd07a02 	flds	s15, [r0, #8]
  506b50:	edc47a1a 	fsts	s15, [r4, #104]
  506b54:	ed937a00 	flds	s14, [r3]
  506b58:	ee777a67 	fsubs	s15, s14, s15
  506b5c:	edc37a00 	fsts	s15, [r3]
  506b60:	ea000018 	b	506bc8 <_ZN12FollowCamera15setClimbingModeEb+0x130>
  506b64:	e5942004 	ldr	r2, [r4, #4]
  506b68:	e28d5004 	add	r5, sp, #4	; 0x4
  506b6c:	e5943040 	ldr	r3, [r4, #64]
  506b70:	e1a00005 	mov	r0, r5
  506b74:	e5926024 	ldr	r6, [r2, #36]
  506b78:	e5931000 	ldr	r1, [r3]
  506b7c:	e5963000 	ldr	r3, [r6]
  506b80:	e5937070 	ldr	r7, [r3, #112]
  506b84:	eb005a9c 	bl	51d5fc <_ZNSt6vectorIP8Teleport13GameAllocatorIS1_EED1Ev+0x2740>
  506b88:	e1a00006 	mov	r0, r6
  506b8c:	e1a01005 	mov	r1, r5
  506b90:	e12fff37 	blx	r7
  506b94:	e59d3004 	ldr	r3, [sp, #4]
  506b98:	e3530000 	cmp	r3, #0	; 0x0
  506b9c:	0a000003 	beq	506bb0 <_ZN12FollowCamera15setClimbingModeEb+0x118>
  506ba0:	e5932000 	ldr	r2, [r3]
  506ba4:	e512000c 	ldr	r0, [r2, #-12]
  506ba8:	e0830000 	add	r0, r3, r0
  506bac:	ebfa0a8a 	bl	3895dc <_ZN6glitch21intrusive_ptr_releaseEPKNS_17IReferenceCountedE>
  506bb0:	e59f308c 	ldr	r3, [pc, #140]	; 506c44 <_ZN12FollowCamera15setClimbingModeEb+0x1ac>
  506bb4:	ed947a1a 	flds	s14, [r4, #104]
  506bb8:	e79f3003 	ldr	r3, [pc, r3]
  506bbc:	edd37a00 	flds	s15, [r3]
  506bc0:	ee777a27 	fadds	s15, s14, s15
  506bc4:	edc37a00 	fsts	s15, [r3]
  506bc8:	e59d300c 	ldr	r3, [sp, #12]
  506bcc:	e3530000 	cmp	r3, #0	; 0x0
  506bd0:	0a000003 	beq	506be4 <_ZN12FollowCamera15setClimbingModeEb+0x14c>
  506bd4:	e5932000 	ldr	r2, [r3]
  506bd8:	e512000c 	ldr	r0, [r2, #-12]
  506bdc:	e0830000 	add	r0, r3, r0
  506be0:	ebfa0a7d 	bl	3895dc <_ZN6glitch21intrusive_ptr_releaseEPKNS_17IReferenceCountedE>
  506be4:	e28dd014 	add	sp, sp, #20	; 0x14
  506be8:	e8bd80f0 	pop	{r4, r5, r6, r7, pc}
  506bec:	e59f0054 	ldr	r0, [pc, #84]	; 506c48 <_ZN12FollowCamera15setClimbingModeEb+0x1b0>
  506bf0:	e3a010a6 	mov	r1, #166	; 0xa6
  506bf4:	e59f2050 	ldr	r2, [pc, #80]	; 506c4c <_ZN12FollowCamera15setClimbingModeEb+0x1b4>
  506bf8:	e59f3050 	ldr	r3, [pc, #80]	; 506c50 <_ZN12FollowCamera15setClimbingModeEb+0x1b8>
  506bfc:	e08f0000 	add	r0, pc, r0
  506c00:	e08f2002 	add	r2, pc, r2
  506c04:	e08f3003 	add	r3, pc, r3
  506c08:	ebf9a9dc 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  506c0c:	e59d500c 	ldr	r5, [sp, #12]
  506c10:	eaffffb3 	b	506ae4 <_ZN12FollowCamera15setClimbingModeEb+0x4c>
  506c14:	e59f0038 	ldr	r0, [pc, #56]	; 506c54 <_ZN12FollowCamera15setClimbingModeEb+0x1bc>
  506c18:	e3a010a6 	mov	r1, #166	; 0xa6
  506c1c:	e59f2034 	ldr	r2, [pc, #52]	; 506c58 <_ZN12FollowCamera15setClimbingModeEb+0x1c0>
  506c20:	e59f3034 	ldr	r3, [pc, #52]	; 506c5c <_ZN12FollowCamera15setClimbingModeEb+0x1c4>
  506c24:	e08f0000 	add	r0, pc, r0
  506c28:	e08f2002 	add	r2, pc, r2
  506c2c:	e08f3003 	add	r3, pc, r3
  506c30:	ebf9a9d2 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  506c34:	e59d300c 	ldr	r3, [sp, #12]
  506c38:	eaffffbd 	b	506b34 <_ZN12FollowCamera15setClimbingModeEb+0x9c>
  506c3c:	00831420 	.word	0x00831420
  506c40:	00980318 	.word	0x00980318
  506c44:	009802a8 	.word	0x009802a8
  506c48:	00823198 	.word	0x00823198
  506c4c:	0083de80 	.word	0x0083de80
  506c50:	008231cc 	.word	0x008231cc
  506c54:	00823170 	.word	0x00823170
  506c58:	0083de58 	.word	0x0083de58
  506c5c:	008231a4 	.word	0x008231a4
