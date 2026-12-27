/* _ZN16PhysicAttributes12getCarHeightERKN6glitch4core8vector3dIfEEfP7Vehiclef
 * PhysicAttributes::getCarHeight(glitch::core::vector3d<float> const&, float, Vehicle*, float)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 7717
 * Address: 0x003e10e8  Size: 0x104
 * Instruction mode: ARM
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:PhysicAttributes; source candidate from embedded path
 * Source file candidate: PhysicAttributes.cpp
 * Section: .text
 * Alias symbol indices: 7717
 * Status: analysis listing
 */

003e10e8 <_ZN16PhysicAttributes12getCarHeightERKN6glitch4core8vector3dIfEEfP7Vehiclef>:
  3e10e8:	e92d4070 	push	{r4, r5, r6, lr}
  3e10ec:	ed2d8b02 	vstmdb	sp!, {d8}
  3e10f0:	ee083a10 	fmsr	s16, r3
  3e10f4:	e592309c 	ldr	r3, [r2, #156]
  3e10f8:	e24dd030 	sub	sp, sp, #48	; 0x30
  3e10fc:	e1a05000 	mov	r5, r0
  3e1100:	e3530000 	cmp	r3, #0	; 0x0
  3e1104:	e1a04001 	mov	r4, r1
  3e1108:	0a00000a 	beq	3e1138 <_ZN16PhysicAttributes12getCarHeightERKN6glitch4core8vector3dIfEEfP7Vehiclef+0x50>
  3e110c:	e28260a0 	add	r6, r2, #160	; 0xa0
  3e1110:	e1a00006 	mov	r0, r6
  3e1114:	eb000d7a 	bl	3e4704 <_ZNK13CollisionMesh7getAABBEv>
  3e1118:	edd57a00 	flds	s15, [r5]
  3e111c:	ed907a03 	flds	s14, [r0, #12]
  3e1120:	eef47ac7 	fcmpes	s15, s14
  3e1124:	edd06a01 	flds	s13, [r0, #4]
  3e1128:	ed907a00 	flds	s14, [r0]
  3e112c:	ed906a04 	flds	s12, [r0, #16]
  3e1130:	eef1fa10 	fmstat
  3e1134:	da000004 	ble	3e114c <_ZN16PhysicAttributes12getCarHeightERKN6glitch4core8vector3dIfEEfP7Vehiclef+0x64>
  3e1138:	eddf7a28 	flds	s15, [pc, #160]
  3e113c:	ee170a90 	fmrs	r0, s15
  3e1140:	e28dd030 	add	sp, sp, #48	; 0x30
  3e1144:	ecbd8b02 	vldmia	sp!, {d8}
  3e1148:	e8bd8070 	pop	{r4, r5, r6, pc}
  3e114c:	eef47ac7 	fcmpes	s15, s14
  3e1150:	eef1fa10 	fmstat
  3e1154:	4afffff7 	bmi	3e1138 <_ZN16PhysicAttributes12getCarHeightERKN6glitch4core8vector3dIfEEfP7Vehiclef+0x50>
  3e1158:	ed957a01 	flds	s14, [r5, #4]
  3e115c:	eeb47ac6 	fcmpes	s14, s12
  3e1160:	eef1fa10 	fmstat
  3e1164:	cafffff3 	bgt	3e1138 <_ZN16PhysicAttributes12getCarHeightERKN6glitch4core8vector3dIfEEfP7Vehiclef+0x50>
  3e1168:	eeb47ae6 	fcmpes	s14, s13
  3e116c:	eef1fa10 	fmstat
  3e1170:	4afffff0 	bmi	3e1138 <_ZN16PhysicAttributes12getCarHeightERKN6glitch4core8vector3dIfEEfP7Vehiclef+0x50>
  3e1174:	eddf6a1a 	flds	s13, [pc, #104]
  3e1178:	ee388a66 	fsubs	s16, s16, s13
  3e117c:	e1a00006 	mov	r0, r6
  3e1180:	e28d1008 	add	r1, sp, #8	; 0x8
  3e1184:	e28d202c 	add	r2, sp, #44	; 0x2c
  3e1188:	e28d3020 	add	r3, sp, #32	; 0x20
  3e118c:	eddf6a15 	flds	s13, [pc, #84]
  3e1190:	e3a0c000 	mov	ip, #0	; 0x0
  3e1194:	e58d4010 	str	r4, [sp, #16]
  3e1198:	edcd7a05 	fsts	s15, [sp, #20]
  3e119c:	ed8d7a06 	fsts	s14, [sp, #24]
  3e11a0:	edcd6a0a 	fsts	s13, [sp, #40]
  3e11a4:	e58dc000 	str	ip, [sp]
  3e11a8:	edcd7a02 	fsts	s15, [sp, #8]
  3e11ac:	ed8d7a03 	fsts	s14, [sp, #12]
  3e11b0:	edcd6a08 	fsts	s13, [sp, #32]
  3e11b4:	edcd6a09 	fsts	s13, [sp, #36]
  3e11b8:	ed8d8a07 	fsts	s16, [sp, #28]
  3e11bc:	eb000c5f 	bl	3e4340 <_ZNK13CollisionMesh13intersectLineERKN6glitch4core6line3dIfEERfRNS1_8vector3dIfEEPS8_>
  3e11c0:	e3500000 	cmp	r0, #0	; 0x0
  3e11c4:	0affffdb 	beq	3e1138 <_ZN16PhysicAttributes12getCarHeightERKN6glitch4core8vector3dIfEEfP7Vehiclef+0x50>
  3e11c8:	eddd7a0a 	flds	s15, [sp, #40]
  3e11cc:	ed9f7a03 	flds	s14, [pc, #12]
  3e11d0:	eef47ac7 	fcmpes	s15, s14
  3e11d4:	eef1fa10 	fmstat
  3e11d8:	def07a47 	fcpysle	s15, s14
  3e11dc:	eaffffd6 	b	3e113c <_ZN16PhysicAttributes12getCarHeightERKN6glitch4core8vector3dIfEEfP7Vehiclef+0x54>
  3e11e0:	c97423f0 	.word	0xc97423f0
  3e11e4:	42c80000 	.word	0x42c80000
  3e11e8:	00000000 	.word	0x00000000
