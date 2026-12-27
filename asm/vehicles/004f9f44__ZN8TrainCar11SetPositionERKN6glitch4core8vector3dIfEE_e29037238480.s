/* _ZN8TrainCar11SetPositionERKN6glitch4core8vector3dIfEE
 * TrainCar::SetPosition(glitch::core::vector3d<float> const&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 9400
 * Address: 0x004f9f44  Size: 0x128
 * Instruction mode: ARM
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:TrainCar
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 9400
 * Status: analysis listing
 */

004f9f44 <_ZN8TrainCar11SetPositionERKN6glitch4core8vector3dIfEE>:
  4f9f44:	e92d4030 	push	{r4, r5, lr}
  4f9f48:	ed2d8b02 	vstmdb	sp!, {d8}
  4f9f4c:	e1a04000 	mov	r4, r0
  4f9f50:	e24dd03c 	sub	sp, sp, #60	; 0x3c
  4f9f54:	ebfb4dcb 	bl	3cd688 <_ZN11LevelObject11SetPositionERKN6glitch4core8vector3dIfEE>
  4f9f58:	e59450b0 	ldr	r5, [r4, #176]
  4f9f5c:	e3a03000 	mov	r3, #0	; 0x0
  4f9f60:	e584306c 	str	r3, [r4, #108]
  4f9f64:	e1550003 	cmp	r5, r3
  4f9f68:	0a00002e 	beq	4fa028 <_ZN8TrainCar11SetPositionERKN6glitch4core8vector3dIfEE+0xe4>
  4f9f6c:	e5943000 	ldr	r3, [r4]
  4f9f70:	e28d0024 	add	r0, sp, #36	; 0x24
  4f9f74:	e1a01004 	mov	r1, r4
  4f9f78:	e1a0e00f 	mov	lr, pc
  4f9f7c:	e593f06c 	ldr	pc, [r3, #108]
  4f9f80:	e5943024 	ldr	r3, [r4, #36]
  4f9f84:	eddf7a34 	flds	s15, [pc, #208]
  4f9f88:	ed9d7a0b 	flds	s14, [sp, #44]
  4f9f8c:	e3530000 	cmp	r3, #0	; 0x0
  4f9f90:	ee878a27 	fdivs	s16, s14, s15
  4f9f94:	0a000026 	beq	4fa034 <_ZN8TrainCar11SetPositionERKN6glitch4core8vector3dIfEE+0xf0>
  4f9f98:	e1a00003 	mov	r0, r3
  4f9f9c:	e5933000 	ldr	r3, [r3]
  4f9fa0:	e1a0e00f 	mov	lr, pc
  4f9fa4:	e593f050 	ldr	pc, [r3, #80]
  4f9fa8:	e28d2018 	add	r2, sp, #24	; 0x18
  4f9fac:	ee181a10 	fmrs	r1, s16
  4f9fb0:	eddf8a29 	flds	s17, [pc, #164]
  4f9fb4:	e1a03000 	mov	r3, r0
  4f9fb8:	e1a00005 	mov	r0, r5
  4f9fbc:	edd36a08 	flds	s13, [r3, #32]
  4f9fc0:	ed937a09 	flds	s14, [r3, #36]
  4f9fc4:	edd37a0a 	flds	s15, [r3, #40]
  4f9fc8:	edcd6a06 	fsts	s13, [sp, #24]
  4f9fcc:	ed8d7a07 	fsts	s14, [sp, #28]
  4f9fd0:	edcd7a08 	fsts	s15, [sp, #32]
  4f9fd4:	eb11bfc3 	bl	969ee8 <_ZN6b2Body13SetTransformZEfPKf>
  4f9fd8:	e28d000c 	add	r0, sp, #12	; 0xc
  4f9fdc:	e1a01004 	mov	r1, r4
  4f9fe0:	e5943000 	ldr	r3, [r4]
  4f9fe4:	e1a0e00f 	mov	lr, pc
  4f9fe8:	e593f06c 	ldr	pc, [r3, #108]
  4f9fec:	e1a0000d 	mov	r0, sp
  4f9ff0:	e1a01004 	mov	r1, r4
  4f9ff4:	e5943000 	ldr	r3, [r4]
  4f9ff8:	eddd7a03 	flds	s15, [sp, #12]
  4f9ffc:	ee878aa8 	fdivs	s16, s15, s17
  4fa000:	e1a0e00f 	mov	lr, pc
  4fa004:	e593f06c 	ldr	pc, [r3, #108]
  4fa008:	eddd7a01 	flds	s15, [sp, #4]
  4fa00c:	e59400b0 	ldr	r0, [r4, #176]
  4fa010:	e28d1030 	add	r1, sp, #48	; 0x30
  4fa014:	eec77aa8 	fdivs	s15, s15, s17
  4fa018:	ed8d8a0c 	fsts	s16, [sp, #48]
  4fa01c:	edcd7a0d 	fsts	s15, [sp, #52]
  4fa020:	e5902050 	ldr	r2, [r0, #80]
  4fa024:	eb11c00d 	bl	96a060 <_ZN6b2Body12SetTransformERK6b2Vec2f>
  4fa028:	e28dd03c 	add	sp, sp, #60	; 0x3c
  4fa02c:	ecbd8b02 	vldmia	sp!, {d8}
  4fa030:	e8bd8030 	pop	{r4, r5, pc}
  4fa034:	e59f0024 	ldr	r0, [pc, #36]	; 4fa060 <_ZN8TrainCar11SetPositionERKN6glitch4core8vector3dIfEE+0x11c>
  4fa038:	e3a010a6 	mov	r1, #166	; 0xa6
  4fa03c:	e59f2020 	ldr	r2, [pc, #32]	; 4fa064 <_ZN8TrainCar11SetPositionERKN6glitch4core8vector3dIfEE+0x120>
  4fa040:	e59f3020 	ldr	r3, [pc, #32]	; 4fa068 <_ZN8TrainCar11SetPositionERKN6glitch4core8vector3dIfEE+0x124>
  4fa044:	e08f0000 	add	r0, pc, r0
  4fa048:	e08f2002 	add	r2, pc, r2
  4fa04c:	e08f3003 	add	r3, pc, r3
  4fa050:	ebf9dcca 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  4fa054:	e5943024 	ldr	r3, [r4, #36]
  4fa058:	eaffffce 	b	4f9f98 <_ZN8TrainCar11SetPositionERKN6glitch4core8vector3dIfEE+0x54>
  4fa05c:	42c80000 	.word	0x42c80000
  4fa060:	0082fd50 	.word	0x0082fd50
  4fa064:	0084aa38 	.word	0x0084aa38
  4fa068:	0082fd84 	.word	0x0082fd84
