/* _ZN9Character22teleportShapeToVehicleEv
 * Character::teleportShapeToVehicle()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 23450
 * Address: 0x0057df80  Size: 0x130
 * Instruction mode: ARM
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Character; source candidate from embedded path
 * Source file candidate: Character.cpp
 * Section: .text
 * Alias symbol indices: 23450
 * Status: analysis listing
 */

0057df80 <_ZN9Character22teleportShapeToVehicleEv>:
  57df80:	e92d4030 	push	{r4, r5, lr}
  57df84:	ed2d8b02 	vstmdb	sp!, {d8}
  57df88:	e24dd024 	sub	sp, sp, #36	; 0x24
  57df8c:	e5903000 	ldr	r3, [r0]
  57df90:	e1a04000 	mov	r4, r0
  57df94:	e1a0e00f 	mov	lr, pc
  57df98:	e593f08c 	ldr	pc, [r3, #140]
  57df9c:	e3500000 	cmp	r0, #0	; 0x0
  57dfa0:	0a000031 	beq	57e06c <_ZN9Character22teleportShapeToVehicleEv+0xec>
  57dfa4:	e5943000 	ldr	r3, [r4]
  57dfa8:	e1a00004 	mov	r0, r4
  57dfac:	e1a0e00f 	mov	lr, pc
  57dfb0:	e593f140 	ldr	pc, [r3, #320]
  57dfb4:	e3500000 	cmp	r0, #0	; 0x0
  57dfb8:	0a00002b 	beq	57e06c <_ZN9Character22teleportShapeToVehicleEv+0xec>
  57dfbc:	e28d000c 	add	r0, sp, #12	; 0xc
  57dfc0:	e5941884 	ldr	r1, [r4, #2180]
  57dfc4:	e3a02000 	mov	r2, #0	; 0x0
  57dfc8:	eb02b308 	bl	62abf0 <_ZNK7Vehicle15getDoorPositionEi>
  57dfcc:	e5943000 	ldr	r3, [r4]
  57dfd0:	e1a00004 	mov	r0, r4
  57dfd4:	e1a0e00f 	mov	lr, pc
  57dfd8:	e593f08c 	ldr	pc, [r3, #140]
  57dfdc:	e5943024 	ldr	r3, [r4, #36]
  57dfe0:	eddf7a2e 	flds	s15, [pc, #184]
  57dfe4:	ed9d7a05 	flds	s14, [sp, #20]
  57dfe8:	e3530000 	cmp	r3, #0	; 0x0
  57dfec:	ee878a27 	fdivs	s16, s14, s15
  57dff0:	e1a05000 	mov	r5, r0
  57dff4:	0a00001f 	beq	57e078 <_ZN9Character22teleportShapeToVehicleEv+0xf8>
  57dff8:	e1a00003 	mov	r0, r3
  57dffc:	e5933000 	ldr	r3, [r3]
  57e000:	e1a0e00f 	mov	lr, pc
  57e004:	e593f050 	ldr	pc, [r3, #80]
  57e008:	ee181a10 	fmrs	r1, s16
  57e00c:	e1a0200d 	mov	r2, sp
  57e010:	e1a03000 	mov	r3, r0
  57e014:	e1a00005 	mov	r0, r5
  57e018:	edd36a08 	flds	s13, [r3, #32]
  57e01c:	ed937a09 	flds	s14, [r3, #36]
  57e020:	edd37a0a 	flds	s15, [r3, #40]
  57e024:	edcd6a00 	fsts	s13, [sp]
  57e028:	ed8d7a01 	fsts	s14, [sp, #4]
  57e02c:	edcd7a02 	fsts	s15, [sp, #8]
  57e030:	eb0fafac 	bl	969ee8 <_ZN6b2Body13SetTransformZEfPKf>
  57e034:	e1a00004 	mov	r0, r4
  57e038:	e5943000 	ldr	r3, [r4]
  57e03c:	e1a0e00f 	mov	lr, pc
  57e040:	e593f08c 	ldr	pc, [r3, #140]
  57e044:	eddf7a15 	flds	s15, [pc, #84]
  57e048:	ed9d7a04 	flds	s14, [sp, #16]
  57e04c:	eddd6a03 	flds	s13, [sp, #12]
  57e050:	ee877a27 	fdivs	s14, s14, s15
  57e054:	e28d1018 	add	r1, sp, #24	; 0x18
  57e058:	e3a02000 	mov	r2, #0	; 0x0
  57e05c:	eec67aa7 	fdivs	s15, s13, s15
  57e060:	ed8d7a07 	fsts	s14, [sp, #28]
  57e064:	edcd7a06 	fsts	s15, [sp, #24]
  57e068:	eb0faffc 	bl	96a060 <_ZN6b2Body12SetTransformERK6b2Vec2f>
  57e06c:	e28dd024 	add	sp, sp, #36	; 0x24
  57e070:	ecbd8b02 	vldmia	sp!, {d8}
  57e074:	e8bd8030 	pop	{r4, r5, pc}
  57e078:	e59f0024 	ldr	r0, [pc, #36]	; 57e0a4 <_ZN9Character22teleportShapeToVehicleEv+0x124>
  57e07c:	e3a010a6 	mov	r1, #166	; 0xa6
  57e080:	e59f2020 	ldr	r2, [pc, #32]	; 57e0a8 <_ZN9Character22teleportShapeToVehicleEv+0x128>
  57e084:	e59f3020 	ldr	r3, [pc, #32]	; 57e0ac <_ZN9Character22teleportShapeToVehicleEv+0x12c>
  57e088:	e08f0000 	add	r0, pc, r0
  57e08c:	e08f2002 	add	r2, pc, r2
  57e090:	e08f3003 	add	r3, pc, r3
  57e094:	ebf7ccb9 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  57e098:	e5943024 	ldr	r3, [r4, #36]
  57e09c:	eaffffd5 	b	57dff8 <_ZN9Character22teleportShapeToVehicleEv+0x78>
  57e0a0:	42c80000 	.word	0x42c80000
  57e0a4:	007abd0c 	.word	0x007abd0c
  57e0a8:	007d18f4 	.word	0x007d18f4
  57e0ac:	007abd40 	.word	0x007abd40
