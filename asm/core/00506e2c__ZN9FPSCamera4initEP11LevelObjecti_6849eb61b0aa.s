/* _ZN9FPSCamera4initEP11LevelObjecti
 * FPSCamera::init(LevelObject*, int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 16648
 * Address: 0x00506e2c  Size: 0x184
 * Instruction mode: ARM
 * Gameplay area: core
 * Component: unassigned
 * Attribution evidence: symbol scope:FPSCamera
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 16648
 * Status: analysis listing
 */

00506e2c <_ZN9FPSCamera4initEP11LevelObjecti>:
  506e2c:	e92d40f0 	push	{r4, r5, r6, r7, lr}
  506e30:	ed2d8b02 	vstmdb	sp!, {d8}
  506e34:	e1a04000 	mov	r4, r0
  506e38:	e24dd05c 	sub	sp, sp, #92	; 0x5c
  506e3c:	e3a02000 	mov	r2, #0	; 0x0
  506e40:	ebffe873 	bl	501014 <_ZN6Camera4initEP11LevelObjecti>
  506e44:	e5943004 	ldr	r3, [r4, #4]
  506e48:	e3530000 	cmp	r3, #0	; 0x0
  506e4c:	0a000036 	beq	506f2c <_ZN9FPSCamera4initEP11LevelObjecti+0x100>
  506e50:	e28d504c 	add	r5, sp, #76	; 0x4c
  506e54:	e1a01003 	mov	r1, r3
  506e58:	e1a00005 	mov	r0, r5
  506e5c:	e5933000 	ldr	r3, [r3]
  506e60:	e1a0e00f 	mov	lr, pc
  506e64:	e593f06c 	ldr	pc, [r3, #108]
  506e68:	e5943004 	ldr	r3, [r4, #4]
  506e6c:	e1a00003 	mov	r0, r3
  506e70:	e5933000 	ldr	r3, [r3]
  506e74:	e1a0e00f 	mov	lr, pc
  506e78:	e593f164 	ldr	pc, [r3, #356]
  506e7c:	e3500000 	cmp	r0, #0	; 0x0
  506e80:	0a000006 	beq	506ea0 <_ZN9FPSCamera4initEP11LevelObjecti+0x74>
  506e84:	e5901168 	ldr	r1, [r0, #360]
  506e88:	e3510000 	cmp	r1, #0	; 0x0
  506e8c:	0a000042 	beq	506f9c <_ZN9FPSCamera4initEP11LevelObjecti+0x170>
  506e90:	e28d0040 	add	r0, sp, #64	; 0x40
  506e94:	eb064691 	bl	6988e0 <_ZNK6glitch5scene10ISceneNode19getAbsolutePositionEv>
  506e98:	eddd7a12 	flds	s15, [sp, #72]
  506e9c:	edcd7a15 	fsts	s15, [sp, #84]
  506ea0:	e5942004 	ldr	r2, [r4, #4]
  506ea4:	eddf7a40 	flds	s15, [pc, #256]
  506ea8:	edcd7a0f 	fsts	s15, [sp, #60]
  506eac:	edcd7a0d 	fsts	s15, [sp, #52]
  506eb0:	edcd7a0e 	fsts	s15, [sp, #56]
  506eb4:	e5923960 	ldr	r3, [r2, #2400]
  506eb8:	e3530000 	cmp	r3, #0	; 0x0
  506ebc:	0a00001f 	beq	506f40 <_ZN9FPSCamera4initEP11LevelObjecti+0x114>
  506ec0:	e1a01003 	mov	r1, r3
  506ec4:	e28d0028 	add	r0, sp, #40	; 0x28
  506ec8:	e5933000 	ldr	r3, [r3]
  506ecc:	e1a0e00f 	mov	lr, pc
  506ed0:	e593f06c 	ldr	pc, [r3, #108]
  506ed4:	e5943004 	ldr	r3, [r4, #4]
  506ed8:	ed9d8a0c 	flds	s16, [sp, #48]
  506edc:	eddd7a0a 	flds	s15, [sp, #40]
  506ee0:	ed8d8a0f 	fsts	s16, [sp, #60]
  506ee4:	edcd7a0d 	fsts	s15, [sp, #52]
  506ee8:	eddd7a0b 	flds	s15, [sp, #44]
  506eec:	edcd7a0e 	fsts	s15, [sp, #56]
  506ef0:	e5933960 	ldr	r3, [r3, #2400]
  506ef4:	e1a00003 	mov	r0, r3
  506ef8:	e5933000 	ldr	r3, [r3]
  506efc:	e1a0e00f 	mov	lr, pc
  506f00:	e593f034 	ldr	pc, [r3, #52]
  506f04:	ee070a10 	fmsr	s14, r0
  506f08:	eef87ac7 	fsitos	s15, s14
  506f0c:	ee378a88 	fadds	s16, s15, s16
  506f10:	ed8d8a0f 	fsts	s16, [sp, #60]
  506f14:	e1a01005 	mov	r1, r5
  506f18:	e1a00004 	mov	r0, r4
  506f1c:	ebffe862 	bl	5010ac <_ZN6Camera11setPositionERKN6glitch4core8vector3dIfEE>
  506f20:	e1a00004 	mov	r0, r4
  506f24:	e28d1034 	add	r1, sp, #52	; 0x34
  506f28:	ebffe866 	bl	5010c8 <_ZN6Camera9setLookAtERKN6glitch4core8vector3dIfEE>
  506f2c:	e3a03000 	mov	r3, #0	; 0x0
  506f30:	e5c43020 	strb	r3, [r4, #32]
  506f34:	e28dd05c 	add	sp, sp, #92	; 0x5c
  506f38:	ecbd8b02 	vldmia	sp!, {d8}
  506f3c:	e8bd80f0 	pop	{r4, r5, r6, r7, pc}
  506f40:	e28d701c 	add	r7, sp, #28	; 0x1c
  506f44:	e5923000 	ldr	r3, [r2]
  506f48:	e1a01002 	mov	r1, r2
  506f4c:	e1a00007 	mov	r0, r7
  506f50:	e1a0e00f 	mov	lr, pc
  506f54:	e593f078 	ldr	pc, [r3, #120]
  506f58:	e28d6010 	add	r6, sp, #16	; 0x10
  506f5c:	e3002000 	movw	r2, #0	; 0x0
  506f60:	e1a01007 	mov	r1, r7
  506f64:	e1a00006 	mov	r0, r6
  506f68:	e3442396 	movt	r2, #17302	; 0x4396
  506f6c:	ebfbb632 	bl	3f483c <_ZNK6glitch4core8vector3dIfEmlEf>
  506f70:	e1a02006 	mov	r2, r6
  506f74:	e28d0004 	add	r0, sp, #4	; 0x4
  506f78:	e1a01005 	mov	r1, r5
  506f7c:	ebfbb605 	bl	3f4798 <_ZNK6glitch4core8vector3dIfEplERKS2_>
  506f80:	eddd7a01 	flds	s15, [sp, #4]
  506f84:	edcd7a0d 	fsts	s15, [sp, #52]
  506f88:	eddd7a02 	flds	s15, [sp, #8]
  506f8c:	edcd7a0e 	fsts	s15, [sp, #56]
  506f90:	eddd7a03 	flds	s15, [sp, #12]
  506f94:	edcd7a0f 	fsts	s15, [sp, #60]
  506f98:	eaffffdd 	b	506f14 <_ZN9FPSCamera4initEP11LevelObjecti+0xe8>
  506f9c:	e5901024 	ldr	r1, [r0, #36]
  506fa0:	e3510000 	cmp	r1, #0	; 0x0
  506fa4:	0affffbd 	beq	506ea0 <_ZN9FPSCamera4initEP11LevelObjecti+0x74>
  506fa8:	eaffffb8 	b	506e90 <_ZN9FPSCamera4initEP11LevelObjecti+0x64>
  506fac:	00000000 	.word	0x00000000
