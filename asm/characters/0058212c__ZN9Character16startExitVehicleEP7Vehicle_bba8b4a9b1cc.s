/* _ZN9Character16startExitVehicleEP7Vehicle
 * Character::startExitVehicle(Vehicle*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 23973
 * Address: 0x0058212c  Size: 0x1c8
 * Instruction mode: ARM
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Character; source candidate from embedded path
 * Source file candidate: Character.cpp
 * Section: .text
 * Alias symbol indices: 23973
 * Status: analysis listing
 */

0058212c <_ZN9Character16startExitVehicleEP7Vehicle>:
  58212c:	e92d40f0 	push	{r4, r5, r6, r7, lr}
  582130:	ed2d8b02 	vstmdb	sp!, {d8}
  582134:	e1a04000 	mov	r4, r0
  582138:	e5903000 	ldr	r3, [r0]
  58213c:	e24dd024 	sub	sp, sp, #36	; 0x24
  582140:	e1a05001 	mov	r5, r1
  582144:	e1a0e00f 	mov	lr, pc
  582148:	e593f13c 	ldr	pc, [r3, #316]
  58214c:	e59438a8 	ldr	r3, [r4, #2216]
  582150:	e3530000 	cmp	r3, #0	; 0x0
  582154:	da000021 	ble	5821e0 <_ZN9Character16startExitVehicleEP7Vehicle+0xb4>
  582158:	e5950050 	ldr	r0, [r5, #80]
  58215c:	e59f218c 	ldr	r2, [pc, #396]	; 5822f0 <_ZN9Character16startExitVehicleEP7Vehicle+0x1c4>
  582160:	e79f2002 	ldr	r2, [pc, r2]
  582164:	e1a03300 	lsl	r3, r0, #6
  582168:	e5922010 	ldr	r2, [r2, #16]
  58216c:	e0433180 	sub	r3, r3, r0, lsl #3
  582170:	e0823003 	add	r3, r2, r3
  582174:	e5933010 	ldr	r3, [r3, #16]
  582178:	e3530005 	cmp	r3, #5	; 0x5
  58217c:	0a000004 	beq	582194 <_ZN9Character16startExitVehicleEP7Vehicle+0x68>
  582180:	e3500005 	cmp	r0, #5	; 0x5
  582184:	0a000002 	beq	582194 <_ZN9Character16startExitVehicleEP7Vehicle+0x68>
  582188:	eb01621d 	bl	5daa04 <_ZN17GameObjectManager9isJetpackEi>
  58218c:	e3500000 	cmp	r0, #0	; 0x0
  582190:	0a000051 	beq	5822dc <_ZN9Character16startExitVehicleEP7Vehicle+0x1b0>
  582194:	e5943814 	ldr	r3, [r4, #2068]
  582198:	ed9f8a53 	flds	s16, [pc, #332]
  58219c:	e28d1014 	add	r1, sp, #20	; 0x14
  5821a0:	e1a00003 	mov	r0, r3
  5821a4:	e5933000 	ldr	r3, [r3]
  5821a8:	e59330a8 	ldr	r3, [r3, #168]
  5821ac:	ed8d8a05 	fsts	s16, [sp, #20]
  5821b0:	ed8d8a06 	fsts	s16, [sp, #24]
  5821b4:	ed8d8a07 	fsts	s16, [sp, #28]
  5821b8:	e12fff33 	blx	r3
  5821bc:	e5943824 	ldr	r3, [r4, #2084]
  5821c0:	e28d1008 	add	r1, sp, #8	; 0x8
  5821c4:	e1a00003 	mov	r0, r3
  5821c8:	e5933000 	ldr	r3, [r3]
  5821cc:	e59330a8 	ldr	r3, [r3, #168]
  5821d0:	ed8d8a04 	fsts	s16, [sp, #16]
  5821d4:	ed8d8a02 	fsts	s16, [sp, #8]
  5821d8:	ed8d8a03 	fsts	s16, [sp, #12]
  5821dc:	e12fff33 	blx	r3
  5821e0:	e1a01005 	mov	r1, r5
  5821e4:	e1a00004 	mov	r0, r4
  5821e8:	eb0044e5 	bl	593584 <_ZNK9Character22hasAssignedVehicleDoorEP7Vehicle>
  5821ec:	e3500000 	cmp	r0, #0	; 0x0
  5821f0:	15941704 	ldrne	r1, [r4, #1796]
  5821f4:	1a000006 	bne	582214 <_ZN9Character16startExitVehicleEP7Vehicle+0xe8>
  5821f8:	e5943708 	ldr	r3, [r4, #1800]
  5821fc:	e3530000 	cmp	r3, #0	; 0x0
  582200:	ba000002 	blt	582210 <_ZN9Character16startExitVehicleEP7Vehicle+0xe4>
  582204:	e59527d0 	ldr	r2, [r5, #2000]
  582208:	e1530002 	cmp	r3, r2
  58220c:	ba00002d 	blt	5822c8 <_ZN9Character16startExitVehicleEP7Vehicle+0x19c>
  582210:	e3e01000 	mvn	r1, #0	; 0x0
  582214:	e1a02005 	mov	r2, r5
  582218:	e1a00004 	mov	r0, r4
  58221c:	eb0044c9 	bl	593548 <_ZN9Character22setAssignedVehicleDoorEiP7Vehicle>
  582220:	e5947704 	ldr	r7, [r4, #1796]
  582224:	e1a00005 	mov	r0, r5
  582228:	eb02984e 	bl	628368 <_ZN7Vehicle10immobilizeEv>
  58222c:	e1a01007 	mov	r1, r7
  582230:	e1a00005 	mov	r0, r5
  582234:	eb029b7d 	bl	629030 <_ZNK7Vehicle16getExitAnimationEi>
  582238:	e1a06000 	mov	r6, r0
  58223c:	e1a00004 	mov	r0, r4
  582240:	e1a01006 	mov	r1, r6
  582244:	ebffd3b8 	bl	57712c <_ZNK9Character16isAnimationValidEi>
  582248:	e3500000 	cmp	r0, #0	; 0x0
  58224c:	1a000006 	bne	58226c <_ZN9Character16startExitVehicleEP7Vehicle+0x140>
  582250:	e3a03000 	mov	r3, #0	; 0x0
  582254:	e1a00004 	mov	r0, r4
  582258:	e5c4361f 	strb	r3, [r4, #1567]
  58225c:	ebff911c 	bl	5666d4 <_ZN9Character23resetAnimationToMonitorEv>
  582260:	e28dd024 	add	sp, sp, #36	; 0x24
  582264:	ecbd8b02 	vldmia	sp!, {d8}
  582268:	e8bd80f0 	pop	{r4, r5, r6, r7, pc}
  58226c:	e1a00005 	mov	r0, r5
  582270:	eb029c15 	bl	6292cc <_ZNK7Vehicle9isOnWaterEv>
  582274:	e3500000 	cmp	r0, #0	; 0x0
  582278:	1afffff4 	bne	582250 <_ZN9Character16startExitVehicleEP7Vehicle+0x124>
  58227c:	e1a01007 	mov	r1, r7
  582280:	e1a00005 	mov	r0, r5
  582284:	eb02a2a1 	bl	62ad10 <_ZNK7Vehicle12getDoorDummyEi>
  582288:	e2501000 	subs	r1, r0, #0	; 0x0
  58228c:	0a000001 	beq	582298 <_ZN9Character16startExitVehicleEP7Vehicle+0x16c>
  582290:	e1a00004 	mov	r0, r4
  582294:	ebffc534 	bl	57376c <_ZN9Character33reparentNodeAndInheritOrientationEPN6glitch5scene10ISceneNodeE>
  582298:	e1a02006 	mov	r2, r6
  58229c:	e1a00004 	mov	r0, r4
  5822a0:	e3a010bb 	mov	r1, #187	; 0xbb
  5822a4:	e3a035fe 	mov	r3, #1065353216	; 0x3f800000
  5822a8:	eddf7a0f 	flds	s15, [pc, #60]
  5822ac:	edcd7a00 	fsts	s15, [sp]
  5822b0:	ebffd3dd 	bl	57722c <_ZN9Character15setAnimationSetEiiff>
  5822b4:	e1a00004 	mov	r0, r4
  5822b8:	e3a010bb 	mov	r1, #187	; 0xbb
  5822bc:	e3a02000 	mov	r2, #0	; 0x0
  5822c0:	ebff90fe 	bl	5666c0 <_ZN9Character21setAnimationToMonitorEib>
  5822c4:	eaffffe5 	b	582260 <_ZN9Character16startExitVehicleEP7Vehicle+0x134>
  5822c8:	e0833103 	add	r3, r3, r3, lsl #2
  5822cc:	e59527dc 	ldr	r2, [r5, #2012]
  5822d0:	e0823103 	add	r3, r2, r3, lsl #2
  5822d4:	e5931008 	ldr	r1, [r3, #8]
  5822d8:	eaffffcd 	b	582214 <_ZN9Character16startExitVehicleEP7Vehicle+0xe8>
  5822dc:	e5953050 	ldr	r3, [r5, #80]
  5822e0:	e3530f66 	cmp	r3, #408	; 0x198
  5822e4:	1affffbd 	bne	5821e0 <_ZN9Character16startExitVehicleEP7Vehicle+0xb4>
  5822e8:	eaffffa9 	b	582194 <_ZN9Character16startExitVehicleEP7Vehicle+0x68>
  5822ec:	00000000 	.word	0x00000000
  5822f0:	00906944 	.word	0x00906944
