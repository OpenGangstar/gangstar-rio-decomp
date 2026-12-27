/* _ZN9EngineCar17updatePostPhysicsEv
 * EngineCar::updatePostPhysics()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 15419
 * Address: 0x004fcb34  Size: 0x1b4
 * Instruction mode: ARM
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:EngineCar
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 15419
 * Status: analysis listing
 */

004fcb34 <_ZN9EngineCar17updatePostPhysicsEv>:
  4fcb34:	e92d4ff0 	push	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
  4fcb38:	ed2d8b02 	vstmdb	sp!, {d8}
  4fcb3c:	e1a05000 	mov	r5, r0
  4fcb40:	e24dd05c 	sub	sp, sp, #92	; 0x5c
  4fcb44:	e3a01000 	mov	r1, #0	; 0x0
  4fcb48:	ebfb3cb0 	bl	3cbe10 <_ZN11LevelObject6UpdateEi>
  4fcb4c:	e59530b0 	ldr	r3, [r5, #176]
  4fcb50:	e3530000 	cmp	r3, #0	; 0x0
  4fcb54:	0a00005e 	beq	4fccd4 <_ZN9EngineCar17updatePostPhysicsEv+0x1a0>
  4fcb58:	edd37a03 	flds	s15, [r3, #12]
  4fcb5c:	ed937a04 	flds	s14, [r3, #16]
  4fcb60:	ed9f8a5e 	flds	s16, [pc, #376]
  4fcb64:	ee277a08 	fmuls	s14, s14, s16
  4fcb68:	e5959158 	ldr	r9, [r5, #344]
  4fcb6c:	e28d801c 	add	r8, sp, #28	; 0x1c
  4fcb70:	e28d704c 	add	r7, sp, #76	; 0x4c
  4fcb74:	e28da040 	add	sl, sp, #64	; 0x40
  4fcb78:	e1a0300a 	mov	r3, sl
  4fcb7c:	e1a01009 	mov	r1, r9
  4fcb80:	e1a02007 	mov	r2, r7
  4fcb84:	e1a00008 	mov	r0, r8
  4fcb88:	eddf8a55 	flds	s17, [pc, #340]
  4fcb8c:	edcd8a15 	fsts	s17, [sp, #84]
  4fcb90:	edcd8a10 	fsts	s17, [sp, #64]
  4fcb94:	edcd8a11 	fsts	s17, [sp, #68]
  4fcb98:	edcd8a12 	fsts	s17, [sp, #72]
  4fcb9c:	ee677a88 	fmuls	s15, s15, s16
  4fcba0:	ed8d7a14 	fsts	s14, [sp, #80]
  4fcba4:	edcd7a13 	fsts	s15, [sp, #76]
  4fcba8:	ebfec970 	bl	4af170 <_ZN4Path17getClosestSegmentERKN6glitch4core8vector3dIfEERS3_>
  4fcbac:	ed9d7a0a 	flds	s14, [sp, #40]
  4fcbb0:	eddd7a07 	flds	s15, [sp, #28]
  4fcbb4:	ee777a67 	fsubs	s15, s14, s15
  4fcbb8:	eddd6a0b 	flds	s13, [sp, #44]
  4fcbbc:	ed9d7a08 	flds	s14, [sp, #32]
  4fcbc0:	e28d0034 	add	r0, sp, #52	; 0x34
  4fcbc4:	ee367ac7 	fsubs	s14, s13, s14
  4fcbc8:	edcd7a0d 	fsts	s15, [sp, #52]
  4fcbcc:	eddd6a0c 	flds	s13, [sp, #48]
  4fcbd0:	eddd7a09 	flds	s15, [sp, #36]
  4fcbd4:	ee767ae7 	fsubs	s15, s13, s15
  4fcbd8:	ed8d7a0e 	fsts	s14, [sp, #56]
  4fcbdc:	edcd7a0f 	fsts	s15, [sp, #60]
  4fcbe0:	ebfbdefc 	bl	3f47d8 <_ZN6glitch4core8vector3dIfE9normalizeEv>
  4fcbe4:	e1a02007 	mov	r2, r7
  4fcbe8:	e1a00005 	mov	r0, r5
  4fcbec:	e1a01008 	mov	r1, r8
  4fcbf0:	eddd7a12 	flds	s15, [sp, #72]
  4fcbf4:	edcd7a15 	fsts	s15, [sp, #84]
  4fcbf8:	ebfff78a 	bl	4faa28 <_ZN8TrainCar17updatePostPhysicsERKN6glitch4core6line3dIfEERKNS1_8vector3dIfEE>
  4fcbfc:	e5953170 	ldr	r3, [r5, #368]
  4fcc00:	e5952174 	ldr	r2, [r5, #372]
  4fcc04:	e0632002 	rsb	r2, r3, r2
  4fcc08:	e1b02122 	lsrs	r2, r2, #2
  4fcc0c:	0a000030 	beq	4fccd4 <_ZN9EngineCar17updatePostPhysicsEv+0x1a0>
  4fcc10:	e3a06000 	mov	r6, #0	; 0x0
  4fcc14:	e28db004 	add	fp, sp, #4	; 0x4
  4fcc18:	e1a04006 	mov	r4, r6
  4fcc1c:	e7933106 	ldr	r3, [r3, r6, lsl #2]
  4fcc20:	e2844001 	add	r4, r4, #1	; 0x1
  4fcc24:	e1a00003 	mov	r0, r3
  4fcc28:	e5933000 	ldr	r3, [r3]
  4fcc2c:	e1a0e00f 	mov	lr, pc
  4fcc30:	e593f154 	ldr	pc, [r3, #340]
  4fcc34:	e1a01009 	mov	r1, r9
  4fcc38:	e1a02007 	mov	r2, r7
  4fcc3c:	e1a0300a 	mov	r3, sl
  4fcc40:	edd07a03 	flds	s15, [r0, #12]
  4fcc44:	ee277a88 	fmuls	s14, s15, s16
  4fcc48:	edd07a04 	flds	s15, [r0, #16]
  4fcc4c:	e1a0000b 	mov	r0, fp
  4fcc50:	edcd8a15 	fsts	s17, [sp, #84]
  4fcc54:	ee677a88 	fmuls	s15, s15, s16
  4fcc58:	ed8d7a13 	fsts	s14, [sp, #76]
  4fcc5c:	edcd7a14 	fsts	s15, [sp, #80]
  4fcc60:	ebfec942 	bl	4af170 <_ZN4Path17getClosestSegmentERKN6glitch4core8vector3dIfEERS3_>
  4fcc64:	e5953170 	ldr	r3, [r5, #368]
  4fcc68:	eddd7a01 	flds	s15, [sp, #4]
  4fcc6c:	edcd7a07 	fsts	s15, [sp, #28]
  4fcc70:	eddd7a02 	flds	s15, [sp, #8]
  4fcc74:	edcd7a08 	fsts	s15, [sp, #32]
  4fcc78:	eddd7a03 	flds	s15, [sp, #12]
  4fcc7c:	edcd7a09 	fsts	s15, [sp, #36]
  4fcc80:	eddd7a04 	flds	s15, [sp, #16]
  4fcc84:	edcd7a0a 	fsts	s15, [sp, #40]
  4fcc88:	eddd7a05 	flds	s15, [sp, #20]
  4fcc8c:	edcd7a0b 	fsts	s15, [sp, #44]
  4fcc90:	eddd7a06 	flds	s15, [sp, #24]
  4fcc94:	edcd7a0c 	fsts	s15, [sp, #48]
  4fcc98:	eddd7a12 	flds	s15, [sp, #72]
  4fcc9c:	edcd7a15 	fsts	s15, [sp, #84]
  4fcca0:	e7933106 	ldr	r3, [r3, r6, lsl #2]
  4fcca4:	e1a02007 	mov	r2, r7
  4fcca8:	e1a01008 	mov	r1, r8
  4fccac:	e1a00003 	mov	r0, r3
  4fccb0:	e1a06004 	mov	r6, r4
  4fccb4:	e5933000 	ldr	r3, [r3]
  4fccb8:	e1a0e00f 	mov	lr, pc
  4fccbc:	e593f158 	ldr	pc, [r3, #344]
  4fccc0:	e5953170 	ldr	r3, [r5, #368]
  4fccc4:	e5952174 	ldr	r2, [r5, #372]
  4fccc8:	e0632002 	rsb	r2, r3, r2
  4fcccc:	e1540142 	cmp	r4, r2, asr #2
  4fccd0:	3affffd1 	bcc	4fcc1c <_ZN9EngineCar17updatePostPhysicsEv+0xe8>
  4fccd4:	e28dd05c 	add	sp, sp, #92	; 0x5c
  4fccd8:	ecbd8b02 	vldmia	sp!, {d8}
  4fccdc:	e8bd8ff0 	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
  4fcce0:	42c80000 	.word	0x42c80000
  4fcce4:	00000000 	.word	0x00000000
