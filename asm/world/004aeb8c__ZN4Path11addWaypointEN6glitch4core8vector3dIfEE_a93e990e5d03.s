/* _ZN4Path11addWaypointEN6glitch4core8vector3dIfEE
 * Path::addWaypoint(glitch::core::vector3d<float>)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 34853
 * Address: 0x004aeb8c  Size: 0x218
 * Instruction mode: ARM
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:Path
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 34853
 * Status: analysis listing
 */

004aeb8c <_ZN4Path11addWaypointEN6glitch4core8vector3dIfEE>:
  4aeb8c:	e92d41f0 	push	{r4, r5, r6, r7, r8, lr}
  4aeb90:	ed2d8b02 	vstmdb	sp!, {d8}
  4aeb94:	e1a05001 	mov	r5, r1
  4aeb98:	e59030a8 	ldr	r3, [r0, #168]
  4aeb9c:	e24dd008 	sub	sp, sp, #8	; 0x8
  4aeba0:	e59010a4 	ldr	r1, [r0, #164]
  4aeba4:	e1a04000 	mov	r4, r0
  4aeba8:	e0613003 	rsb	r3, r1, r3
  4aebac:	e1a03143 	asr	r3, r3, #2
  4aebb0:	e0832103 	add	r2, r3, r3, lsl #2
  4aebb4:	e0822202 	add	r2, r2, r2, lsl #4
  4aebb8:	e0822402 	add	r2, r2, r2, lsl #8
  4aebbc:	e0822802 	add	r2, r2, r2, lsl #16
  4aebc0:	e0933082 	adds	r3, r3, r2, lsl #1
  4aebc4:	1a00000f 	bne	4aec08 <_ZN4Path11addWaypointEN6glitch4core8vector3dIfEE+0x7c>
  4aebc8:	e59030b4 	ldr	r3, [r0, #180]
  4aebcc:	ed9f8a72 	flds	s16, [pc, #456]
  4aebd0:	e59420b8 	ldr	r2, [r4, #184]
  4aebd4:	e1530002 	cmp	r3, r2
  4aebd8:	0a000025 	beq	4aec74 <_ZN4Path11addWaypointEN6glitch4core8vector3dIfEE+0xe8>
  4aebdc:	e3530000 	cmp	r3, #0	; 0x0
  4aebe0:	1d838a00 	fstsne	s16, [r3]
  4aebe4:	159430b4 	ldrne	r3, [r4, #180]
  4aebe8:	e2833004 	add	r3, r3, #4	; 0x4
  4aebec:	e58430b4 	str	r3, [r4, #180]
  4aebf0:	e28400a4 	add	r0, r4, #164	; 0xa4
  4aebf4:	e1a01005 	mov	r1, r5
  4aebf8:	ebfd1f01 	bl	3f6804 <_ZNSt6vectorIN6glitch4core8vector3dIfEE13GameAllocatorIS3_EE9push_backERKS3_>
  4aebfc:	e28dd008 	add	sp, sp, #8	; 0x8
  4aec00:	ecbd8b02 	vldmia	sp!, {d8}
  4aec04:	e8bd81f0 	pop	{r4, r5, r6, r7, r8, pc}
  4aec08:	e2432001 	sub	r2, r3, #1	; 0x1
  4aec0c:	ed957a01 	flds	s14, [r5, #4]
  4aec10:	edd55a00 	flds	s11, [r5]
  4aec14:	ed956a02 	flds	s12, [r5, #8]
  4aec18:	e0822082 	add	r2, r2, r2, lsl #1
  4aec1c:	e59000b0 	ldr	r0, [r0, #176]
  4aec20:	e59430b4 	ldr	r3, [r4, #180]
  4aec24:	e081c102 	add	ip, r1, r2, lsl #2
  4aec28:	eddc7a01 	flds	s15, [ip, #4]
  4aec2c:	ee777a67 	fsubs	s15, s14, s15
  4aec30:	eddc6a00 	flds	s13, [ip]
  4aec34:	ed9c7a02 	flds	s14, [ip, #8]
  4aec38:	e0602003 	rsb	r2, r0, r3
  4aec3c:	e1a02142 	asr	r2, r2, #2
  4aec40:	e2422001 	sub	r2, r2, #1	; 0x1
  4aec44:	e0802102 	add	r2, r0, r2, lsl #2
  4aec48:	ed928a00 	flds	s16, [r2]
  4aec4c:	e59420b8 	ldr	r2, [r4, #184]
  4aec50:	e1530002 	cmp	r3, r2
  4aec54:	ee677aa7 	fmuls	s15, s15, s15
  4aec58:	ee756ae6 	fsubs	s13, s11, s13
  4aec5c:	ee467aa6 	fmacs	s15, s13, s13
  4aec60:	ee367a47 	fsubs	s14, s12, s14
  4aec64:	ee477a07 	fmacs	s15, s14, s14
  4aec68:	eef17ae7 	fsqrts	s15, s15
  4aec6c:	ee388a27 	fadds	s16, s16, s15
  4aec70:	1affffd9 	bne	4aebdc <_ZN4Path11addWaypointEN6glitch4core8vector3dIfEE+0x50>
  4aec74:	e59f2124 	ldr	r2, [pc, #292]	; 4aeda0 <_ZN4Path11addWaypointEN6glitch4core8vector3dIfEE+0x214>
  4aec78:	e3a01001 	mov	r1, #1	; 0x1
  4aec7c:	e28400b0 	add	r0, r4, #176	; 0xb0
  4aec80:	e58d3004 	str	r3, [sp, #4]
  4aec84:	e08f2002 	add	r2, pc, r2
  4aec88:	eb01a772 	bl	518a58 <_ZNKSt6vectorIf13GameAllocatorIfEE12_M_check_lenEjPKc>
  4aec8c:	e59430b0 	ldr	r3, [r4, #176]
  4aec90:	e1a0100d 	mov	r1, sp
  4aec94:	e58d3000 	str	r3, [sp]
  4aec98:	e1a06000 	mov	r6, r0
  4aec9c:	e28d0004 	add	r0, sp, #4	; 0x4
  4aeca0:	eb01a781 	bl	518aac <_ZN9__gnu_cxxmiIPfSt6vectorIf13GameAllocatorIfEEEENS_17__normal_iteratorIT_T0_E15difference_typeERKS9_SC_>
  4aeca4:	e3560000 	cmp	r6, #0	; 0x0
  4aeca8:	01a07006 	moveq	r7, r6
  4aecac:	e1a08000 	mov	r8, r0
  4aecb0:	1a000034 	bne	4aed88 <_ZN4Path11addWaypointEN6glitch4core8vector3dIfEE+0x1fc>
  4aecb4:	e0873108 	add	r3, r7, r8, lsl #2
  4aecb8:	e3530000 	cmp	r3, #0	; 0x0
  4aecbc:	1e182a10 	fmrsne	r2, s16
  4aecc0:	17872108 	strne	r2, [r7, r8, lsl #2]
  4aecc4:	e59410b0 	ldr	r1, [r4, #176]
  4aecc8:	e59d0004 	ldr	r0, [sp, #4]
  4aeccc:	e1510000 	cmp	r1, r0
  4aecd0:	01a03007 	moveq	r3, r7
  4aecd4:	0a00000f 	beq	4aed18 <_ZN4Path11addWaypointEN6glitch4core8vector3dIfEE+0x18c>
  4aecd8:	e2812004 	add	r2, r1, #4	; 0x4
  4aecdc:	e3a03000 	mov	r3, #0	; 0x0
  4aece0:	e0620000 	rsb	r0, r2, r0
  4aece4:	e3c00003 	bic	r0, r0, #3	; 0x3
  4aece8:	e2800004 	add	r0, r0, #4	; 0x4
  4aecec:	e0872003 	add	r2, r7, r3
  4aecf0:	e3520000 	cmp	r2, #0	; 0x0
  4aecf4:	10812003 	addne	r2, r1, r3
  4aecf8:	1dd27a00 	fldsne	s15, [r2]
  4aecfc:	1e172a90 	fmrsne	r2, s15
  4aed00:	17872003 	strne	r2, [r7, r3]
  4aed04:	e2833004 	add	r3, r3, #4	; 0x4
  4aed08:	e1530000 	cmp	r3, r0
  4aed0c:	1afffff6 	bne	4aecec <_ZN4Path11addWaypointEN6glitch4core8vector3dIfEE+0x160>
  4aed10:	e59d0004 	ldr	r0, [sp, #4]
  4aed14:	e0873003 	add	r3, r7, r3
  4aed18:	e59410b4 	ldr	r1, [r4, #180]
  4aed1c:	e2838004 	add	r8, r3, #4	; 0x4
  4aed20:	e1500001 	cmp	r0, r1
  4aed24:	0a00000d 	beq	4aed60 <_ZN4Path11addWaypointEN6glitch4core8vector3dIfEE+0x1d4>
  4aed28:	e1a02000 	mov	r2, r0
  4aed2c:	e1a03008 	mov	r3, r8
  4aed30:	e3530000 	cmp	r3, #0	; 0x0
  4aed34:	1dd27a00 	fldsne	s15, [r2]
  4aed38:	e2822004 	add	r2, r2, #4	; 0x4
  4aed3c:	1dc37a00 	fstsne	s15, [r3]
  4aed40:	e1510002 	cmp	r1, r2
  4aed44:	e2833004 	add	r3, r3, #4	; 0x4
  4aed48:	1afffff8 	bne	4aed30 <_ZN4Path11addWaypointEN6glitch4core8vector3dIfEE+0x1a4>
  4aed4c:	e2803004 	add	r3, r0, #4	; 0x4
  4aed50:	e0633001 	rsb	r3, r3, r1
  4aed54:	e3c33003 	bic	r3, r3, #3	; 0x3
  4aed58:	e2833004 	add	r3, r3, #4	; 0x4
  4aed5c:	e0888003 	add	r8, r8, r3
  4aed60:	e59400b0 	ldr	r0, [r4, #176]
  4aed64:	e3500000 	cmp	r0, #0	; 0x0
  4aed68:	0a000001 	beq	4aed74 <_ZN4Path11addWaypointEN6glitch4core8vector3dIfEE+0x1e8>
  4aed6c:	e3a01000 	mov	r1, #0	; 0x0
  4aed70:	ebfb7582 	bl	38c380 <_Z10CustomFreePvi>
  4aed74:	e0876006 	add	r6, r7, r6
  4aed78:	e58480b4 	str	r8, [r4, #180]
  4aed7c:	e58460b8 	str	r6, [r4, #184]
  4aed80:	e58470b0 	str	r7, [r4, #176]
  4aed84:	eaffff99 	b	4aebf0 <_ZN4Path11addWaypointEN6glitch4core8vector3dIfEE+0x64>
  4aed88:	e1a06106 	lsl	r6, r6, #2
  4aed8c:	e1a00006 	mov	r0, r6
  4aed90:	ebfb7574 	bl	38c368 <_Z11CustomAllocj>
  4aed94:	e1a07000 	mov	r7, r0
  4aed98:	eaffffc5 	b	4aecb4 <_ZN4Path11addWaypointEN6glitch4core8vector3dIfEE+0x128>
  4aed9c:	00000000 	.word	0x00000000
  4aeda0:	0087b218 	.word	0x0087b218
