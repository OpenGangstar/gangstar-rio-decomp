/* _ZN8Airplane17ResetBodyPositionEv
 * Airplane::ResetBodyPosition()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 15172
 * Address: 0x004d0d24  Size: 0x238
 * Instruction mode: ARM
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Airplane; source candidate from embedded path
 * Source file candidate: Airplane.cpp
 * Section: .text
 * Alias symbol indices: 15172
 * Status: analysis listing
 */

004d0d24 <_ZN8Airplane17ResetBodyPositionEv>:
  4d0d24:	e92d40f0 	push	{r4, r5, r6, r7, lr}
  4d0d28:	ed2d8b04 	vstmdb	sp!, {d8-d9}
  4d0d2c:	e24dd054 	sub	sp, sp, #84	; 0x54
  4d0d30:	e1a04000 	mov	r4, r0
  4d0d34:	ebfbed2e 	bl	3cc1f4 <_ZNK11LevelObject9isEnabledEv>
  4d0d38:	e3500000 	cmp	r0, #0	; 0x0
  4d0d3c:	0a00006f 	beq	4d0f00 <_ZN8Airplane17ResetBodyPositionEv+0x1dc>
  4d0d40:	eddf7a7e 	flds	s15, [pc, #504]
  4d0d44:	e1a00004 	mov	r0, r4
  4d0d48:	edcd7a11 	fsts	s15, [sp, #68]
  4d0d4c:	edcd7a0f 	fsts	s15, [sp, #60]
  4d0d50:	edcd7a10 	fsts	s15, [sp, #64]
  4d0d54:	e5943000 	ldr	r3, [r4]
  4d0d58:	e1a0e00f 	mov	lr, pc
  4d0d5c:	e593f070 	ldr	pc, [r3, #112]
  4d0d60:	e28d103c 	add	r1, sp, #60	; 0x3c
  4d0d64:	ebff49db 	bl	4a34d8 <_ZNK6glitch4core10quaternion13toEulerDegreeERNS0_8vector3dIfEE>
  4d0d68:	e5943000 	ldr	r3, [r4]
  4d0d6c:	e28d0030 	add	r0, sp, #48	; 0x30
  4d0d70:	e1a01004 	mov	r1, r4
  4d0d74:	e5945184 	ldr	r5, [r4, #388]
  4d0d78:	e1a0e00f 	mov	lr, pc
  4d0d7c:	e593f06c 	ldr	pc, [r3, #108]
  4d0d80:	e5943024 	ldr	r3, [r4, #36]
  4d0d84:	eddf7a6e 	flds	s15, [pc, #440]
  4d0d88:	ed9d7a0e 	flds	s14, [sp, #56]
  4d0d8c:	ee878a27 	fdivs	s16, s14, s15
  4d0d90:	e3530000 	cmp	r3, #0	; 0x0
  4d0d94:	0a00005c 	beq	4d0f0c <_ZN8Airplane17ResetBodyPositionEv+0x1e8>
  4d0d98:	e1a00003 	mov	r0, r3
  4d0d9c:	e5933000 	ldr	r3, [r3]
  4d0da0:	e1a0e00f 	mov	lr, pc
  4d0da4:	e593f050 	ldr	pc, [r3, #80]
  4d0da8:	e28d2024 	add	r2, sp, #36	; 0x24
  4d0dac:	ee181a10 	fmrs	r1, s16
  4d0db0:	eddf8a63 	flds	s17, [pc, #396]
  4d0db4:	e1a03000 	mov	r3, r0
  4d0db8:	e1a00005 	mov	r0, r5
  4d0dbc:	edd36a08 	flds	s13, [r3, #32]
  4d0dc0:	ed937a09 	flds	s14, [r3, #36]
  4d0dc4:	edd37a0a 	flds	s15, [r3, #40]
  4d0dc8:	edcd6a09 	fsts	s13, [sp, #36]
  4d0dcc:	ed8d7a0a 	fsts	s14, [sp, #40]
  4d0dd0:	edcd7a0b 	fsts	s15, [sp, #44]
  4d0dd4:	eb126443 	bl	969ee8 <_ZN6b2Body13SetTransformZEfPKf>
  4d0dd8:	e28d0018 	add	r0, sp, #24	; 0x18
  4d0ddc:	e1a01004 	mov	r1, r4
  4d0de0:	e5943000 	ldr	r3, [r4]
  4d0de4:	e5945184 	ldr	r5, [r4, #388]
  4d0de8:	e1a0e00f 	mov	lr, pc
  4d0dec:	e593f06c 	ldr	pc, [r3, #108]
  4d0df0:	e5943000 	ldr	r3, [r4]
  4d0df4:	e28d000c 	add	r0, sp, #12	; 0xc
  4d0df8:	e1a01004 	mov	r1, r4
  4d0dfc:	eddd7a06 	flds	s15, [sp, #24]
  4d0e00:	ee878aa8 	fdivs	s16, s15, s17
  4d0e04:	e1a0e00f 	mov	lr, pc
  4d0e08:	e593f06c 	ldr	pc, [r3, #108]
  4d0e0c:	eddd7a04 	flds	s15, [sp, #16]
  4d0e10:	ed9f7a4c 	flds	s14, [pc, #304]
  4d0e14:	eddd6a11 	flds	s13, [sp, #68]
  4d0e18:	e28d1048 	add	r1, sp, #72	; 0x48
  4d0e1c:	e1a00005 	mov	r0, r5
  4d0e20:	eec77aa8 	fdivs	s15, s15, s17
  4d0e24:	ed8d8a12 	fsts	s16, [sp, #72]
  4d0e28:	ee266a87 	fmuls	s12, s13, s14
  4d0e2c:	edcd7a13 	fsts	s15, [sp, #76]
  4d0e30:	ee162a10 	fmrs	r2, s12
  4d0e34:	eb126489 	bl	96a060 <_ZN6b2Body12SetTransformERK6b2Vec2f>
  4d0e38:	e1a00004 	mov	r0, r4
  4d0e3c:	eb056613 	bl	62a690 <_ZN7Vehicle16resetPreviousPosEv>
  4d0e40:	e5943000 	ldr	r3, [r4]
  4d0e44:	e1a0000d 	mov	r0, sp
  4d0e48:	e1a01004 	mov	r1, r4
  4d0e4c:	e1a0e00f 	mov	lr, pc
  4d0e50:	e593f06c 	ldr	pc, [r3, #108]
  4d0e54:	e59432dc 	ldr	r3, [r4, #732]
  4d0e58:	ed9d9a02 	flds	s18, [sp, #8]
  4d0e5c:	e3530000 	cmp	r3, #0	; 0x0
  4d0e60:	da000033 	ble	4d0f34 <_ZN8Airplane17ResetBodyPositionEv+0x210>
  4d0e64:	ed9f8a35 	flds	s16, [pc, #212]
  4d0e68:	eef08a48 	fcpys	s17, s16
  4d0e6c:	e3a06000 	mov	r6, #0	; 0x0
  4d0e70:	e1a07006 	mov	r7, r6
  4d0e74:	eef09a48 	fcpys	s19, s16
  4d0e78:	e59432e0 	ldr	r3, [r4, #736]
  4d0e7c:	e2877001 	add	r7, r7, #1	; 0x1
  4d0e80:	e0835006 	add	r5, r3, r6
  4d0e84:	e7933006 	ldr	r3, [r3, r6]
  4d0e88:	e2866050 	add	r6, r6, #80	; 0x50
  4d0e8c:	e1a00003 	mov	r0, r3
  4d0e90:	e5933000 	ldr	r3, [r3]
  4d0e94:	e1a0e00f 	mov	lr, pc
  4d0e98:	e593f0a4 	ldr	pc, [r3, #164]
  4d0e9c:	edd07a01 	flds	s15, [r0, #4]
  4d0ea0:	ed907a00 	flds	s14, [r0]
  4d0ea4:	ed859a05 	fsts	s18, [r5, #20]
  4d0ea8:	ed857a06 	fsts	s14, [r5, #24]
  4d0eac:	edc57a07 	fsts	s15, [r5, #28]
  4d0eb0:	edc59a08 	fsts	s19, [r5, #32]
  4d0eb4:	e59432dc 	ldr	r3, [r4, #732]
  4d0eb8:	ee388a07 	fadds	s16, s16, s14
  4d0ebc:	e1530007 	cmp	r3, r7
  4d0ec0:	ee788aa7 	fadds	s17, s17, s15
  4d0ec4:	caffffeb 	bgt	4d0e78 <_ZN8Airplane17ResetBodyPositionEv+0x154>
  4d0ec8:	eeb77a00 	fconsts	s14, #112
  4d0ecc:	eddf7a1e 	flds	s15, [pc, #120]
  4d0ed0:	ee063a10 	fmsr	s12, r3
  4d0ed4:	ee172a90 	fmrs	r2, s15
  4d0ed8:	e58426d4 	str	r2, [r4, #1748]
  4d0edc:	eef87ac6 	fsitos	s15, s12
  4d0ee0:	eec77a27 	fdivs	s15, s14, s15
  4d0ee4:	ed9f7a15 	flds	s14, [pc, #84]
  4d0ee8:	ee676a87 	fmuls	s13, s15, s14
  4d0eec:	ee277a88 	fmuls	s14, s15, s16
  4d0ef0:	edc46a60 	fsts	s13, [r4, #384]
  4d0ef4:	ee677aa8 	fmuls	s15, s15, s17
  4d0ef8:	ed847a5e 	fsts	s14, [r4, #376]
  4d0efc:	edc47a5f 	fsts	s15, [r4, #380]
  4d0f00:	e28dd054 	add	sp, sp, #84	; 0x54
  4d0f04:	ecbd8b04 	vldmia	sp!, {d8-d9}
  4d0f08:	e8bd80f0 	pop	{r4, r5, r6, r7, pc}
  4d0f0c:	e59f003c 	ldr	r0, [pc, #60]	; 4d0f50 <_ZN8Airplane17ResetBodyPositionEv+0x22c>
  4d0f10:	e3a010a6 	mov	r1, #166	; 0xa6
  4d0f14:	e59f2038 	ldr	r2, [pc, #56]	; 4d0f54 <_ZN8Airplane17ResetBodyPositionEv+0x230>
  4d0f18:	e59f3038 	ldr	r3, [pc, #56]	; 4d0f58 <_ZN8Airplane17ResetBodyPositionEv+0x234>
  4d0f1c:	e08f0000 	add	r0, pc, r0
  4d0f20:	e08f2002 	add	r2, pc, r2
  4d0f24:	e08f3003 	add	r3, pc, r3
  4d0f28:	ebfa8114 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  4d0f2c:	e5943024 	ldr	r3, [r4, #36]
  4d0f30:	eaffff98 	b	4d0d98 <_ZN8Airplane17ResetBodyPositionEv+0x74>
  4d0f34:	ed9f8a01 	flds	s16, [pc, #4]
  4d0f38:	eef08a48 	fcpys	s17, s16
  4d0f3c:	eaffffe1 	b	4d0ec8 <_ZN8Airplane17ResetBodyPositionEv+0x1a4>
  4d0f40:	00000000 	.word	0x00000000
  4d0f44:	42c80000 	.word	0x42c80000
  4d0f48:	3c8efa35 	.word	0x3c8efa35
  4d0f4c:	447a0000 	.word	0x447a0000
  4d0f50:	00858e78 	.word	0x00858e78
  4d0f54:	00873b60 	.word	0x00873b60
  4d0f58:	00858eac 	.word	0x00858eac
