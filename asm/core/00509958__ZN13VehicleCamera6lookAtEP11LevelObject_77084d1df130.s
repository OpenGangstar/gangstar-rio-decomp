/* _ZN13VehicleCamera6lookAtEP11LevelObject
 * VehicleCamera::lookAt(LevelObject*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 4503
 * Address: 0x00509958  Size: 0x18c
 * Instruction mode: ARM
 * Gameplay area: core
 * Component: unassigned
 * Attribution evidence: symbol scope:VehicleCamera
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 4503
 * Status: analysis listing
 */

00509958 <_ZN13VehicleCamera6lookAtEP11LevelObject>:
  509958:	e92d41f0 	push	{r4, r5, r6, r7, r8, lr}
  50995c:	e24dd058 	sub	sp, sp, #88	; 0x58
  509960:	e3a08000 	mov	r8, #0	; 0x0
  509964:	e28d7004 	add	r7, sp, #4	; 0x4
  509968:	e1a06001 	mov	r6, r1
  50996c:	e3a02040 	mov	r2, #64	; 0x40
  509970:	e1a04000 	mov	r4, r0
  509974:	e1a01008 	mov	r1, r8
  509978:	e1a00007 	mov	r0, r7
  50997c:	e59f5154 	ldr	r5, [pc, #340]	; 509ad8 <_ZN13VehicleCamera6lookAtEP11LevelObject+0x180>
  509980:	ebf99c7a 	bl	370b70 <_ZN3glf11GlobalsBaseD1Ev-0x9d8>
  509984:	eef77a00 	fconsts	s15, #112
  509988:	e596304c 	ldr	r3, [r6, #76]
  50998c:	e3a02001 	mov	r2, #1	; 0x1
  509990:	e5cd2044 	strb	r2, [sp, #68]
  509994:	e08f5005 	add	r5, pc, r5
  509998:	edcd7a10 	fsts	s15, [sp, #64]
  50999c:	edcd7a01 	fsts	s15, [sp, #4]
  5099a0:	edcd7a06 	fsts	s15, [sp, #24]
  5099a4:	edcd7a0b 	fsts	s15, [sp, #44]
  5099a8:	e5d33020 	ldrb	r3, [r3, #32]
  5099ac:	e1530008 	cmp	r3, r8
  5099b0:	1a000036 	bne	509a90 <_ZN13VehicleCamera6lookAtEP11LevelObject+0x138>
  5099b4:	e5cd3044 	strb	r3, [sp, #68]
  5099b8:	e59f311c 	ldr	r3, [pc, #284]	; 509adc <_ZN13VehicleCamera6lookAtEP11LevelObject+0x184>
  5099bc:	e7953003 	ldr	r3, [r5, r3]
  5099c0:	edd37a00 	flds	s15, [r3]
  5099c4:	eef17a67 	fnegs	s15, s15
  5099c8:	e59f3110 	ldr	r3, [pc, #272]	; 509ae0 <_ZN13VehicleCamera6lookAtEP11LevelObject+0x188>
  5099cc:	e7953003 	ldr	r3, [r5, r3]
  5099d0:	ed937a00 	flds	s14, [r3]
  5099d4:	edcd7a0e 	fsts	s15, [sp, #56]
  5099d8:	ed8d7a0f 	fsts	s14, [sp, #60]
  5099dc:	e5943040 	ldr	r3, [r4, #64]
  5099e0:	e1a01007 	mov	r1, r7
  5099e4:	e5930000 	ldr	r0, [r3]
  5099e8:	eb063915 	bl	697e44 <_ZN6glitch5scene10ISceneNode25setRelativeTransformationERKNS_4core8CMatrix4IfEE>
  5099ec:	e5943040 	ldr	r3, [r4, #64]
  5099f0:	e5965024 	ldr	r5, [r6, #36]
  5099f4:	e5933000 	ldr	r3, [r3]
  5099f8:	e5952000 	ldr	r2, [r5]
  5099fc:	e3530000 	cmp	r3, #0	; 0x0
  509a00:	e5927070 	ldr	r7, [r2, #112]
  509a04:	e58d3054 	str	r3, [sp, #84]
  509a08:	0a000005 	beq	509a24 <_ZN13VehicleCamera6lookAtEP11LevelObject+0xcc>
  509a0c:	e5932000 	ldr	r2, [r3]
  509a10:	e3a01001 	mov	r1, #1	; 0x1
  509a14:	e512000c 	ldr	r0, [r2, #-12]
  509a18:	e2800004 	add	r0, r0, #4	; 0x4
  509a1c:	e0830000 	add	r0, r3, r0
  509a20:	ebf9f486 	bl	386c40 <__aeabi_uwrite8+0x610>
  509a24:	e1a00005 	mov	r0, r5
  509a28:	e28d1054 	add	r1, sp, #84	; 0x54
  509a2c:	e12fff37 	blx	r7
  509a30:	e59d3054 	ldr	r3, [sp, #84]
  509a34:	e3530000 	cmp	r3, #0	; 0x0
  509a38:	0a000003 	beq	509a4c <_ZN13VehicleCamera6lookAtEP11LevelObject+0xf4>
  509a3c:	e5932000 	ldr	r2, [r3]
  509a40:	e512000c 	ldr	r0, [r2, #-12]
  509a44:	e0830000 	add	r0, r3, r0
  509a48:	ebf9fee3 	bl	3895dc <_ZN6glitch21intrusive_ptr_releaseEPKNS_17IReferenceCountedE>
  509a4c:	e5943040 	ldr	r3, [r4, #64]
  509a50:	e3a01001 	mov	r1, #1	; 0x1
  509a54:	e5933000 	ldr	r3, [r3]
  509a58:	e1a00003 	mov	r0, r3
  509a5c:	e5933000 	ldr	r3, [r3]
  509a60:	e1a0e00f 	mov	lr, pc
  509a64:	e593f054 	ldr	pc, [r3, #84]
  509a68:	e5960024 	ldr	r0, [r6, #36]
  509a6c:	e3a01001 	mov	r1, #1	; 0x1
  509a70:	eb063ca2 	bl	698d00 <_ZN6glitch5scene10ISceneNode22updateAbsolutePositionEb>
  509a74:	e28d0048 	add	r0, sp, #72	; 0x48
  509a78:	e5941040 	ldr	r1, [r4, #64]
  509a7c:	ebfa1acc 	bl	3905b4 <_ZNK6Camera6LookAt11getPositionEv>
  509a80:	eddd7a14 	flds	s15, [sp, #80]
  509a84:	edc47a16 	fsts	s15, [r4, #88]
  509a88:	e28dd058 	add	sp, sp, #88	; 0x58
  509a8c:	e8bd81f0 	pop	{r4, r5, r6, r7, r8, pc}
  509a90:	e59636a8 	ldr	r3, [r6, #1704]
  509a94:	e59626a4 	ldr	r2, [r6, #1700]
  509a98:	ee072a90 	fmsr	s15, r2
  509a9c:	e2633000 	rsb	r3, r3, #0	; 0x0
  509aa0:	ee073a10 	fmsr	s14, r3
  509aa4:	eeb87ac7 	fsitos	s14, s14
  509aa8:	e59f302c 	ldr	r3, [pc, #44]	; 509adc <_ZN13VehicleCamera6lookAtEP11LevelObject+0x184>
  509aac:	e59f202c 	ldr	r2, [pc, #44]	; 509ae0 <_ZN13VehicleCamera6lookAtEP11LevelObject+0x188>
  509ab0:	e5cd8044 	strb	r8, [sp, #68]
  509ab4:	e7953003 	ldr	r3, [r5, r3]
  509ab8:	e7952002 	ldr	r2, [r5, r2]
  509abc:	eef87ae7 	fsitos	s15, s15
  509ac0:	ed8d7a0e 	fsts	s14, [sp, #56]
  509ac4:	eeb17a47 	fnegs	s14, s14
  509ac8:	edc27a00 	fsts	s15, [r2]
  509acc:	edcd7a0f 	fsts	s15, [sp, #60]
  509ad0:	ed837a00 	fsts	s14, [r3]
  509ad4:	eaffffc0 	b	5099dc <_ZN13VehicleCamera6lookAtEP11LevelObject+0x84>
  509ad8:	0097bb10 	.word	0x0097bb10
  509adc:	0000359c 	.word	0x0000359c
  509ae0:	000019bc 	.word	0x000019bc
