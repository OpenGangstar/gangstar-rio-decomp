/* _ZNK8SpawnMgr24GetClosestFreeSpawnPointERKN6glitch4core8vector3dIfEEiib
 * SpawnMgr::GetClosestFreeSpawnPoint(glitch::core::vector3d<float> const&, int, int, bool) const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 19274
 * Address: 0x004c50ac  Size: 0x1f8
 * Instruction mode: ARM
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:SpawnMgr
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 19274
 * Status: analysis listing
 */

004c50ac <_ZNK8SpawnMgr24GetClosestFreeSpawnPointERKN6glitch4core8vector3dIfEEiib>:
  4c50ac:	e92d4ff0 	push	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
  4c50b0:	ed2d8b04 	vstmdb	sp!, {d8-d9}
  4c50b4:	e1a05000 	mov	r5, r0
  4c50b8:	e59f01dc 	ldr	r0, [pc, #476]	; 4c529c <_ZNK8SpawnMgr24GetClosestFreeSpawnPointERKN6glitch4core8vector3dIfEEiib+0x1f0>
  4c50bc:	e24dd03c 	sub	sp, sp, #60	; 0x3c
  4c50c0:	e30e70ac 	movw	r7, #57516	; 0xe0ac
  4c50c4:	e1a0b001 	mov	fp, r1
  4c50c8:	e30e10b0 	movw	r1, #57520	; 0xe0b0
  4c50cc:	e1a0a002 	mov	sl, r2
  4c50d0:	e58d0008 	str	r0, [sp, #8]
  4c50d4:	e1a0c003 	mov	ip, r3
  4c50d8:	e7956001 	ldr	r6, [r5, r1]
  4c50dc:	e7950007 	ldr	r0, [r5, r7]
  4c50e0:	e5dd2070 	ldrb	r2, [sp, #112]
  4c50e4:	e0606006 	rsb	r6, r0, r6
  4c50e8:	e59d1008 	ldr	r1, [sp, #8]
  4c50ec:	e1b06146 	asrs	r6, r6, #2
  4c50f0:	e08f1001 	add	r1, pc, r1
  4c50f4:	e58d2010 	str	r2, [sp, #16]
  4c50f8:	e58d1008 	str	r1, [sp, #8]
  4c50fc:	058d600c 	streq	r6, [sp, #12]
  4c5100:	0a000060 	beq	4c5288 <_ZNK8SpawnMgr24GetClosestFreeSpawnPointERKN6glitch4core8vector3dIfEEiib+0x1dc>
  4c5104:	e59f3194 	ldr	r3, [pc, #404]	; 4c52a0 <_ZNK8SpawnMgr24GetClosestFreeSpawnPointERKN6glitch4core8vector3dIfEEiib+0x1f4>
  4c5108:	ed9f8a62 	flds	s16, [pc, #392]
  4c510c:	e3a04000 	mov	r4, #0	; 0x0
  4c5110:	e28d102c 	add	r1, sp, #44	; 0x2c
  4c5114:	e28d2020 	add	r2, sp, #32	; 0x20
  4c5118:	e58d400c 	str	r4, [sp, #12]
  4c511c:	e58d301c 	str	r3, [sp, #28]
  4c5120:	eef08a48 	fcpys	s17, s16
  4c5124:	e58d1014 	str	r1, [sp, #20]
  4c5128:	e58d2018 	str	r2, [sp, #24]
  4c512c:	eeb09a48 	fcpys	s18, s16
  4c5130:	ea000009 	b	4c515c <_ZNK8SpawnMgr24GetClosestFreeSpawnPointERKN6glitch4core8vector3dIfEEiib+0xb0>
  4c5134:	e2844001 	add	r4, r4, #1	; 0x1
  4c5138:	eef07a49 	fcpys	s15, s18
  4c513c:	e1540006 	cmp	r4, r6
  4c5140:	eeb07a68 	fcpys	s14, s17
  4c5144:	eef06a48 	fcpys	s13, s16
  4c5148:	0a00004e 	beq	4c5288 <_ZNK8SpawnMgr24GetClosestFreeSpawnPointERKN6glitch4core8vector3dIfEEiib+0x1dc>
  4c514c:	eeb08a66 	fcpys	s16, s13
  4c5150:	e7950007 	ldr	r0, [r5, r7]
  4c5154:	eef08a47 	fcpys	s17, s14
  4c5158:	eeb09a67 	fcpys	s18, s15
  4c515c:	e7909104 	ldr	r9, [r0, r4, lsl #2]
  4c5160:	e1a08104 	lsl	r8, r4, #2
  4c5164:	e5993088 	ldr	r3, [r9, #136]
  4c5168:	e153000a 	cmp	r3, sl
  4c516c:	1afffff0 	bne	4c5134 <_ZNK8SpawnMgr24GetClosestFreeSpawnPointERKN6glitch4core8vector3dIfEEiib+0x88>
  4c5170:	e37c0001 	cmn	ip, #1	; 0x1
  4c5174:	0a000002 	beq	4c5184 <_ZNK8SpawnMgr24GetClosestFreeSpawnPointERKN6glitch4core8vector3dIfEEiib+0xd8>
  4c5178:	e599308c 	ldr	r3, [r9, #140]
  4c517c:	e153000c 	cmp	r3, ip
  4c5180:	1affffeb 	bne	4c5134 <_ZNK8SpawnMgr24GetClosestFreeSpawnPointERKN6glitch4core8vector3dIfEEiib+0x88>
  4c5184:	e5993000 	ldr	r3, [r9]
  4c5188:	e1a01009 	mov	r1, r9
  4c518c:	e58dc004 	str	ip, [sp, #4]
  4c5190:	e59d0014 	ldr	r0, [sp, #20]
  4c5194:	e1a0e00f 	mov	lr, pc
  4c5198:	e593f06c 	ldr	pc, [r3, #108]
  4c519c:	e7952007 	ldr	r2, [r5, r7]
  4c51a0:	e1a00009 	mov	r0, r9
  4c51a4:	e59d1014 	ldr	r1, [sp, #20]
  4c51a8:	e3a03000 	mov	r3, #0	; 0x0
  4c51ac:	e7922008 	ldr	r2, [r2, r8]
  4c51b0:	e5922088 	ldr	r2, [r2, #136]
  4c51b4:	ebfff19c 	bl	4c182c <_ZNK10SpawnPoint17getCloseNeighborsERKN6glitch4core8vector3dIfEEN9SpawnType4EnumEPK11LevelObject>
  4c51b8:	e59dc004 	ldr	ip, [sp, #4]
  4c51bc:	e2509000 	subs	r9, r0, #0	; 0x0
  4c51c0:	0a00000c 	beq	4c51f8 <_ZNK8SpawnMgr24GetClosestFreeSpawnPointERKN6glitch4core8vector3dIfEEiib+0x14c>
  4c51c4:	e59d3010 	ldr	r3, [sp, #16]
  4c51c8:	e3530000 	cmp	r3, #0	; 0x0
  4c51cc:	0affffd8 	beq	4c5134 <_ZNK8SpawnMgr24GetClosestFreeSpawnPointERKN6glitch4core8vector3dIfEEiib+0x88>
  4c51d0:	ebfc1a11 	bl	3cba1c <_ZNK11LevelObject7isActorEv>
  4c51d4:	e59dc004 	ldr	ip, [sp, #4]
  4c51d8:	e3500000 	cmp	r0, #0	; 0x0
  4c51dc:	1affffd4 	bne	4c5134 <_ZNK8SpawnMgr24GetClosestFreeSpawnPointERKN6glitch4core8vector3dIfEEiib+0x88>
  4c51e0:	e59d3008 	ldr	r3, [sp, #8]
  4c51e4:	e1a01009 	mov	r1, r9
  4c51e8:	e59d201c 	ldr	r2, [sp, #28]
  4c51ec:	e7930002 	ldr	r0, [r3, r2]
  4c51f0:	eb04697f 	bl	5df7f4 <_ZN17GameObjectManager7despawnEP11LevelObject>
  4c51f4:	e59dc004 	ldr	ip, [sp, #4]
  4c51f8:	e7953007 	ldr	r3, [r5, r7]
  4c51fc:	e59d0018 	ldr	r0, [sp, #24]
  4c5200:	e7933008 	ldr	r3, [r3, r8]
  4c5204:	e1a01003 	mov	r1, r3
  4c5208:	e5933000 	ldr	r3, [r3]
  4c520c:	e58dc004 	str	ip, [sp, #4]
  4c5210:	e1a0e00f 	mov	lr, pc
  4c5214:	e593f06c 	ldr	pc, [r3, #108]
  4c5218:	e59d000c 	ldr	r0, [sp, #12]
  4c521c:	ed9d7a08 	flds	s14, [sp, #32]
  4c5220:	ed9d6a09 	flds	s12, [sp, #36]
  4c5224:	e3500000 	cmp	r0, #0	; 0x0
  4c5228:	eddb7a00 	flds	s15, [fp]
  4c522c:	eddb6a02 	flds	s13, [fp, #8]
  4c5230:	ee777a67 	fsubs	s15, s14, s15
  4c5234:	e59dc004 	ldr	ip, [sp, #4]
  4c5238:	ed9b7a01 	flds	s14, [fp, #4]
  4c523c:	ee367a47 	fsubs	s14, s12, s14
  4c5240:	ed9d6a0a 	flds	s12, [sp, #40]
  4c5244:	ee766a66 	fsubs	s13, s12, s13
  4c5248:	0a000008 	beq	4c5270 <_ZNK8SpawnMgr24GetClosestFreeSpawnPointERKN6glitch4core8vector3dIfEEiib+0x1c4>
  4c524c:	ee685aa8 	fmuls	s11, s17, s17
  4c5250:	ee276a07 	fmuls	s12, s14, s14
  4c5254:	ee495a09 	fmacs	s11, s18, s18
  4c5258:	ee076aa7 	fmacs	s12, s15, s15
  4c525c:	ee485a08 	fmacs	s11, s16, s16
  4c5260:	ee066aa6 	fmacs	s12, s13, s13
  4c5264:	eef45ac6 	fcmpes	s11, s12
  4c5268:	eef1fa10 	fmstat
  4c526c:	daffffb0 	ble	4c5134 <_ZNK8SpawnMgr24GetClosestFreeSpawnPointERKN6glitch4core8vector3dIfEEiib+0x88>
  4c5270:	e7953007 	ldr	r3, [r5, r7]
  4c5274:	e2844001 	add	r4, r4, #1	; 0x1
  4c5278:	e1540006 	cmp	r4, r6
  4c527c:	e7933008 	ldr	r3, [r3, r8]
  4c5280:	e58d300c 	str	r3, [sp, #12]
  4c5284:	1affffb0 	bne	4c514c <_ZNK8SpawnMgr24GetClosestFreeSpawnPointERKN6glitch4core8vector3dIfEEiib+0xa0>
  4c5288:	e59d000c 	ldr	r0, [sp, #12]
  4c528c:	e28dd03c 	add	sp, sp, #60	; 0x3c
  4c5290:	ecbd8b04 	vldmia	sp!, {d8-d9}
  4c5294:	e8bd8ff0 	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
  4c5298:	00000000 	.word	0x00000000
  4c529c:	009c03b4 	.word	0x009c03b4
  4c52a0:	00003600 	.word	0x00003600
