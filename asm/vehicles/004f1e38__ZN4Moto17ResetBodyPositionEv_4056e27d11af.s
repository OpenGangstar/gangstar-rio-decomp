/* _ZN4Moto17ResetBodyPositionEv
 * Moto::ResetBodyPosition()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 12075
 * Address: 0x004f1e38  Size: 0x24c
 * Instruction mode: ARM
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Moto; source candidate from embedded path
 * Source file candidate: Moto.cpp
 * Section: .text
 * Alias symbol indices: 12075
 * Status: analysis listing
 */

004f1e38 <_ZN4Moto17ResetBodyPositionEv>:
  4f1e38:	e92d4030 	push	{r4, r5, lr}
  4f1e3c:	ed2d8b02 	vstmdb	sp!, {d8}
  4f1e40:	e24dd04c 	sub	sp, sp, #76	; 0x4c
  4f1e44:	e1a04000 	mov	r4, r0
  4f1e48:	ebfb68e9 	bl	3cc1f4 <_ZNK11LevelObject9isEnabledEv>
  4f1e4c:	e3500000 	cmp	r0, #0	; 0x0
  4f1e50:	0a000077 	beq	4f2034 <_ZN4Moto17ResetBodyPositionEv+0x1fc>
  4f1e54:	eddf7a83 	flds	s15, [pc, #524]
  4f1e58:	e1a00004 	mov	r0, r4
  4f1e5c:	edcd7a0f 	fsts	s15, [sp, #60]
  4f1e60:	edcd7a0d 	fsts	s15, [sp, #52]
  4f1e64:	edcd7a0e 	fsts	s15, [sp, #56]
  4f1e68:	e5943000 	ldr	r3, [r4]
  4f1e6c:	e1a0e00f 	mov	lr, pc
  4f1e70:	e593f070 	ldr	pc, [r3, #112]
  4f1e74:	e28d1034 	add	r1, sp, #52	; 0x34
  4f1e78:	ebfec596 	bl	4a34d8 <_ZNK6glitch4core10quaternion13toEulerDegreeERNS0_8vector3dIfEE>
  4f1e7c:	e5943000 	ldr	r3, [r4]
  4f1e80:	e28d0028 	add	r0, sp, #40	; 0x28
  4f1e84:	e1a01004 	mov	r1, r4
  4f1e88:	e5945184 	ldr	r5, [r4, #388]
  4f1e8c:	e1a0e00f 	mov	lr, pc
  4f1e90:	e593f06c 	ldr	pc, [r3, #108]
  4f1e94:	e5943024 	ldr	r3, [r4, #36]
  4f1e98:	eddf7a73 	flds	s15, [pc, #460]
  4f1e9c:	ed9d7a0c 	flds	s14, [sp, #48]
  4f1ea0:	ee878a27 	fdivs	s16, s14, s15
  4f1ea4:	e3530000 	cmp	r3, #0	; 0x0
  4f1ea8:	0a000064 	beq	4f2040 <_ZN4Moto17ResetBodyPositionEv+0x208>
  4f1eac:	e1a00003 	mov	r0, r3
  4f1eb0:	e5933000 	ldr	r3, [r3]
  4f1eb4:	e1a0e00f 	mov	lr, pc
  4f1eb8:	e593f050 	ldr	pc, [r3, #80]
  4f1ebc:	e28d201c 	add	r2, sp, #28	; 0x1c
  4f1ec0:	ee181a10 	fmrs	r1, s16
  4f1ec4:	eddf8a68 	flds	s17, [pc, #416]
  4f1ec8:	e1a03000 	mov	r3, r0
  4f1ecc:	e1a00005 	mov	r0, r5
  4f1ed0:	edd36a08 	flds	s13, [r3, #32]
  4f1ed4:	ed937a09 	flds	s14, [r3, #36]
  4f1ed8:	edd37a0a 	flds	s15, [r3, #40]
  4f1edc:	edcd6a07 	fsts	s13, [sp, #28]
  4f1ee0:	ed8d7a08 	fsts	s14, [sp, #32]
  4f1ee4:	edcd7a09 	fsts	s15, [sp, #36]
  4f1ee8:	eb11dffe 	bl	969ee8 <_ZN6b2Body13SetTransformZEfPKf>
  4f1eec:	e28d0010 	add	r0, sp, #16	; 0x10
  4f1ef0:	e1a01004 	mov	r1, r4
  4f1ef4:	e5943000 	ldr	r3, [r4]
  4f1ef8:	e5945184 	ldr	r5, [r4, #388]
  4f1efc:	e1a0e00f 	mov	lr, pc
  4f1f00:	e593f06c 	ldr	pc, [r3, #108]
  4f1f04:	e5943000 	ldr	r3, [r4]
  4f1f08:	e28d0004 	add	r0, sp, #4	; 0x4
  4f1f0c:	e1a01004 	mov	r1, r4
  4f1f10:	eddd7a04 	flds	s15, [sp, #16]
  4f1f14:	ee878aa8 	fdivs	s16, s15, s17
  4f1f18:	e1a0e00f 	mov	lr, pc
  4f1f1c:	e593f06c 	ldr	pc, [r3, #108]
  4f1f20:	eddd7a02 	flds	s15, [sp, #8]
  4f1f24:	ed9f7a51 	flds	s14, [pc, #324]
  4f1f28:	eddd6a0f 	flds	s13, [sp, #60]
  4f1f2c:	e1a00005 	mov	r0, r5
  4f1f30:	e28d1040 	add	r1, sp, #64	; 0x40
  4f1f34:	eec77aa8 	fdivs	s15, s15, s17
  4f1f38:	ed8d8a10 	fsts	s16, [sp, #64]
  4f1f3c:	ee266a87 	fmuls	s12, s13, s14
  4f1f40:	edcd7a11 	fsts	s15, [sp, #68]
  4f1f44:	ee162a10 	fmrs	r2, s12
  4f1f48:	eb11e044 	bl	96a060 <_ZN6b2Body12SetTransformERK6b2Vec2f>
  4f1f4c:	e1a00004 	mov	r0, r4
  4f1f50:	eb04e1ce 	bl	62a690 <_ZN7Vehicle16resetPreviousPosEv>
  4f1f54:	e59452e0 	ldr	r5, [r4, #736]
  4f1f58:	e5953000 	ldr	r3, [r5]
  4f1f5c:	e3530000 	cmp	r3, #0	; 0x0
  4f1f60:	0a000030 	beq	4f2028 <_ZN4Moto17ResetBodyPositionEv+0x1f0>
  4f1f64:	e1a00003 	mov	r0, r3
  4f1f68:	e5933000 	ldr	r3, [r3]
  4f1f6c:	e1a0e00f 	mov	lr, pc
  4f1f70:	e593f0a4 	ldr	pc, [r3, #164]
  4f1f74:	ed9f8a3b 	flds	s16, [pc, #236]
  4f1f78:	edd06a02 	flds	s13, [r0, #8]
  4f1f7c:	ed907a00 	flds	s14, [r0]
  4f1f80:	edd07a01 	flds	s15, [r0, #4]
  4f1f84:	edc56a08 	fsts	s13, [r5, #32]
  4f1f88:	ed857a06 	fsts	s14, [r5, #24]
  4f1f8c:	edc57a07 	fsts	s15, [r5, #28]
  4f1f90:	e59432e0 	ldr	r3, [r4, #736]
  4f1f94:	ed838a08 	fsts	s16, [r3, #32]
  4f1f98:	e59432e0 	ldr	r3, [r4, #736]
  4f1f9c:	e2835050 	add	r5, r3, #80	; 0x50
  4f1fa0:	e5933050 	ldr	r3, [r3, #80]
  4f1fa4:	e1a00003 	mov	r0, r3
  4f1fa8:	e5933000 	ldr	r3, [r3]
  4f1fac:	e1a0e00f 	mov	lr, pc
  4f1fb0:	e593f0a4 	ldr	pc, [r3, #164]
  4f1fb4:	eeb74a00 	fconsts	s8, #112
  4f1fb8:	edd06a02 	flds	s13, [r0, #8]
  4f1fbc:	ed907a00 	flds	s14, [r0]
  4f1fc0:	edd07a01 	flds	s15, [r0, #4]
  4f1fc4:	edc56a08 	fsts	s13, [r5, #32]
  4f1fc8:	ed857a06 	fsts	s14, [r5, #24]
  4f1fcc:	edc57a07 	fsts	s15, [r5, #28]
  4f1fd0:	e59432e0 	ldr	r3, [r4, #736]
  4f1fd4:	ed838a1c 	fsts	s16, [r3, #112]
  4f1fd8:	edd47ab7 	flds	s15, [r4, #732]
  4f1fdc:	eef87ae7 	fsitos	s15, s15
  4f1fe0:	e59432e0 	ldr	r3, [r4, #736]
  4f1fe4:	edd35a08 	flds	s11, [r3, #32]
  4f1fe8:	edd34a06 	flds	s9, [r3, #24]
  4f1fec:	ed935a07 	flds	s10, [r3, #28]
  4f1ff0:	e2833050 	add	r3, r3, #80	; 0x50
  4f1ff4:	ed936a08 	flds	s12, [r3, #32]
  4f1ff8:	ed937a06 	flds	s14, [r3, #24]
  4f1ffc:	edd36a07 	flds	s13, [r3, #28]
  4f2000:	eec47a27 	fdivs	s15, s8, s15
  4f2004:	ee347a87 	fadds	s14, s9, s14
  4f2008:	ee756a26 	fadds	s13, s10, s13
  4f200c:	ee356a86 	fadds	s12, s11, s12
  4f2010:	ee277a27 	fmuls	s14, s14, s15
  4f2014:	ee266a27 	fmuls	s12, s12, s15
  4f2018:	ed847a5e 	fsts	s14, [r4, #376]
  4f201c:	ee667aa7 	fmuls	s15, s13, s15
  4f2020:	ed846a60 	fsts	s12, [r4, #384]
  4f2024:	edc47a5f 	fsts	s15, [r4, #380]
  4f2028:	eddf7a11 	flds	s15, [pc, #68]
  4f202c:	ee173a90 	fmrs	r3, s15
  4f2030:	e58436d4 	str	r3, [r4, #1748]
  4f2034:	e28dd04c 	add	sp, sp, #76	; 0x4c
  4f2038:	ecbd8b02 	vldmia	sp!, {d8}
  4f203c:	e8bd8030 	pop	{r4, r5, pc}
  4f2040:	e59f0030 	ldr	r0, [pc, #48]	; 4f2078 <_ZN4Moto17ResetBodyPositionEv+0x240>
  4f2044:	e3a010a6 	mov	r1, #166	; 0xa6
  4f2048:	e59f202c 	ldr	r2, [pc, #44]	; 4f207c <_ZN4Moto17ResetBodyPositionEv+0x244>
  4f204c:	e59f302c 	ldr	r3, [pc, #44]	; 4f2080 <_ZN4Moto17ResetBodyPositionEv+0x248>
  4f2050:	e08f0000 	add	r0, pc, r0
  4f2054:	e08f2002 	add	r2, pc, r2
  4f2058:	e08f3003 	add	r3, pc, r3
  4f205c:	ebf9fcc7 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  4f2060:	e5943024 	ldr	r3, [r4, #36]
  4f2064:	eaffff90 	b	4f1eac <_ZN4Moto17ResetBodyPositionEv+0x74>
  4f2068:	00000000 	.word	0x00000000
  4f206c:	42c80000 	.word	0x42c80000
  4f2070:	3c8efa35 	.word	0x3c8efa35
  4f2074:	447a0000 	.word	0x447a0000
  4f2078:	00837d44 	.word	0x00837d44
  4f207c:	00852a2c 	.word	0x00852a2c
  4f2080:	00837d78 	.word	0x00837d78
