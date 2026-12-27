/* _ZN7Jetpack13grabSceneNodeEiPPPvb
 * Jetpack::grabSceneNode(int, void***, bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 35470
 * Address: 0x004ec01c  Size: 0xb44
 * Instruction mode: ARM
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Jetpack; source candidate from embedded path
 * Source file candidate: Jetpack.cpp
 * Section: .text
 * Alias symbol indices: 35470
 * Status: analysis listing
 */

004ec01c <_ZN7Jetpack13grabSceneNodeEiPPPvb>:
  4ec01c:	e92d4ff0 	push	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
  4ec020:	e3510000 	cmp	r1, #0	; 0x0
  4ec024:	e24dd03c 	sub	sp, sp, #60	; 0x3c
  4ec028:	03a0101b 	moveq	r1, #27	; 0x1b
  4ec02c:	e28d2030 	add	r2, sp, #48	; 0x30
  4ec030:	e1a04000 	mov	r4, r0
  4ec034:	eb04bf3e 	bl	61bd34 <_ZN7Vehicle13grabSceneNodeEiPPPvb>
  4ec038:	e59d2030 	ldr	r2, [sp, #48]
  4ec03c:	e59f8a98 	ldr	r8, [pc, #2712]	; 4ecadc <_ZN7Jetpack13grabSceneNodeEiPPPvb+0xac0>
  4ec040:	e08f8008 	add	r8, pc, r8
  4ec044:	e58d000c 	str	r0, [sp, #12]
  4ec048:	e5922060 	ldr	r2, [r2, #96]
  4ec04c:	e59432e0 	ldr	r3, [r4, #736]
  4ec050:	e5832000 	str	r2, [r3]
  4ec054:	e59d3030 	ldr	r3, [sp, #48]
  4ec058:	e5932064 	ldr	r2, [r3, #100]
  4ec05c:	e5842150 	str	r2, [r4, #336]
  4ec060:	e5933068 	ldr	r3, [r3, #104]
  4ec064:	e3530000 	cmp	r3, #0	; 0x0
  4ec068:	e584309c 	str	r3, [r4, #156]
  4ec06c:	0a00000c 	beq	4ec0a4 <_ZN7Jetpack13grabSceneNodeEiPPPvb+0x88>
  4ec070:	e28d502c 	add	r5, sp, #44	; 0x2c
  4ec074:	e1a01003 	mov	r1, r3
  4ec078:	e1a00005 	mov	r0, r5
  4ec07c:	e5933000 	ldr	r3, [r3]
  4ec080:	e1a0e00f 	mov	lr, pc
  4ec084:	e593f0f8 	ldr	pc, [r3, #248]
  4ec088:	e28400a0 	add	r0, r4, #160	; 0xa0
  4ec08c:	e1a01005 	mov	r1, r5
  4ec090:	ebfbdd73 	bl	3e3664 <_ZN13CollisionMesh7setMeshEN5boost13intrusive_ptrIN6glitch5scene5IMeshEEE>
  4ec094:	e59d002c 	ldr	r0, [sp, #44]
  4ec098:	e3500000 	cmp	r0, #0	; 0x0
  4ec09c:	0a000000 	beq	4ec0a4 <_ZN7Jetpack13grabSceneNodeEiPPPvb+0x88>
  4ec0a0:	ebfa754d 	bl	3895dc <_ZN6glitch21intrusive_ptr_releaseEPKNS_17IReferenceCountedE>
  4ec0a4:	e59432e0 	ldr	r3, [r4, #736]
  4ec0a8:	e28d5028 	add	r5, sp, #40	; 0x28
  4ec0ac:	e5933000 	ldr	r3, [r3]
  4ec0b0:	e1a00003 	mov	r0, r3
  4ec0b4:	e5933000 	ldr	r3, [r3]
  4ec0b8:	e1a0e00f 	mov	lr, pc
  4ec0bc:	e593f044 	ldr	pc, [r3, #68]
  4ec0c0:	e59f1a18 	ldr	r1, [pc, #2584]	; 4ecae0 <_ZN7Jetpack13grabSceneNodeEiPPPvb+0xac4>
  4ec0c4:	e5946024 	ldr	r6, [r4, #36]
  4ec0c8:	e28d2034 	add	r2, sp, #52	; 0x34
  4ec0cc:	e08f1001 	add	r1, pc, r1
  4ec0d0:	e1a00005 	mov	r0, r5
  4ec0d4:	ebfc23db 	bl	3f5048 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEEC1EPKcRKS2_>
  4ec0d8:	e1a01005 	mov	r1, r5
  4ec0dc:	e1a00006 	mov	r0, r6
  4ec0e0:	e3a02000 	mov	r2, #0	; 0x0
  4ec0e4:	ebfaf574 	bl	3a96bc <_ZN9GS3DStuff8SetAlphaEPN6glitch5scene10ISceneNodeESbIcSt11char_traitsIcE13GameAllocatorIcEEf>
  4ec0e8:	e59f39f4 	ldr	r3, [pc, #2548]	; 4ecae4 <_ZN7Jetpack13grabSceneNodeEiPPPvb+0xac8>
  4ec0ec:	e59d5028 	ldr	r5, [sp, #40]
  4ec0f0:	e7983003 	ldr	r3, [r8, r3]
  4ec0f4:	e245500c 	sub	r5, r5, #12	; 0xc
  4ec0f8:	e1550003 	cmp	r5, r3
  4ec0fc:	1a00026d 	bne	4ecab8 <_ZN7Jetpack13grabSceneNodeEiPPPvb+0xa9c>
  4ec100:	e3a01000 	mov	r1, #0	; 0x0
  4ec104:	e1a00004 	mov	r0, r4
  4ec108:	eb04e42e 	bl	6251c8 <_ZN7Vehicle14enableSkinningEb>
  4ec10c:	e1a00004 	mov	r0, r4
  4ec110:	e3a01001 	mov	r1, #1	; 0x1
  4ec114:	eb04e42f 	bl	6251d8 <_ZN7Vehicle21enableBackfaceCullingEb>
  4ec118:	e1a00004 	mov	r0, r4
  4ec11c:	e3a01000 	mov	r1, #0	; 0x0
  4ec120:	eb04e0b8 	bl	624408 <_ZN7Vehicle14toggleInteriorEb>
  4ec124:	e5943008 	ldr	r3, [r4, #8]
  4ec128:	e3130001 	tst	r3, #1	; 0x1
  4ec12c:	1a000207 	bne	4ec950 <_ZN7Jetpack13grabSceneNodeEiPPPvb+0x934>
  4ec130:	ebfbe5ac 	bl	3e57e8 <_ZN16SceneNodeManager11getInstanceEv>
  4ec134:	e5941024 	ldr	r1, [r4, #36]
  4ec138:	e59458d8 	ldr	r5, [r4, #2264]
  4ec13c:	e3510000 	cmp	r1, #0	; 0x0
  4ec140:	e1a06000 	mov	r6, r0
  4ec144:	0a00020b 	beq	4ec978 <_ZN7Jetpack13grabSceneNodeEiPPPvb+0x95c>
  4ec148:	e59f2998 	ldr	r2, [pc, #2456]	; 4ecae8 <_ZN7Jetpack13grabSceneNodeEiPPPvb+0xacc>
  4ec14c:	e28d0024 	add	r0, sp, #36	; 0x24
  4ec150:	e08f2002 	add	r2, pc, r2
  4ec154:	eb06b219 	bl	6989c0 <_ZN6glitch5scene10ISceneNode19getSceneNodeFromUIDEPKc>
  4ec158:	e59d3024 	ldr	r3, [sp, #36]
  4ec15c:	e5853000 	str	r3, [r5]
  4ec160:	e59d3024 	ldr	r3, [sp, #36]
  4ec164:	e3530000 	cmp	r3, #0	; 0x0
  4ec168:	0a000003 	beq	4ec17c <_ZN7Jetpack13grabSceneNodeEiPPPvb+0x160>
  4ec16c:	e5932000 	ldr	r2, [r3]
  4ec170:	e512000c 	ldr	r0, [r2, #-12]
  4ec174:	e0830000 	add	r0, r3, r0
  4ec178:	ebfa7517 	bl	3895dc <_ZN6glitch21intrusive_ptr_releaseEPKNS_17IReferenceCountedE>
  4ec17c:	e5941024 	ldr	r1, [r4, #36]
  4ec180:	e59458d8 	ldr	r5, [r4, #2264]
  4ec184:	e3510000 	cmp	r1, #0	; 0x0
  4ec188:	0a000236 	beq	4eca68 <_ZN7Jetpack13grabSceneNodeEiPPPvb+0xa4c>
  4ec18c:	e59f2958 	ldr	r2, [pc, #2392]	; 4ecaec <_ZN7Jetpack13grabSceneNodeEiPPPvb+0xad0>
  4ec190:	e28d0020 	add	r0, sp, #32	; 0x20
  4ec194:	e08f2002 	add	r2, pc, r2
  4ec198:	eb06b208 	bl	6989c0 <_ZN6glitch5scene10ISceneNode19getSceneNodeFromUIDEPKc>
  4ec19c:	e59d3020 	ldr	r3, [sp, #32]
  4ec1a0:	e5853004 	str	r3, [r5, #4]
  4ec1a4:	e59d3020 	ldr	r3, [sp, #32]
  4ec1a8:	e3530000 	cmp	r3, #0	; 0x0
  4ec1ac:	0a000003 	beq	4ec1c0 <_ZN7Jetpack13grabSceneNodeEiPPPvb+0x1a4>
  4ec1b0:	e5932000 	ldr	r2, [r3]
  4ec1b4:	e512000c 	ldr	r0, [r2, #-12]
  4ec1b8:	e0830000 	add	r0, r3, r0
  4ec1bc:	ebfa7506 	bl	3895dc <_ZN6glitch21intrusive_ptr_releaseEPKNS_17IReferenceCountedE>
  4ec1c0:	e59f1928 	ldr	r1, [pc, #2344]	; 4ecaf0 <_ZN7Jetpack13grabSceneNodeEiPPPvb+0xad4>
  4ec1c4:	e3a05000 	mov	r5, #0	; 0x0
  4ec1c8:	e3a0a001 	mov	sl, #1	; 0x1
  4ec1cc:	e58d5000 	str	r5, [sp]
  4ec1d0:	e1a02005 	mov	r2, r5
  4ec1d4:	e1a03005 	mov	r3, r5
  4ec1d8:	e7989001 	ldr	r9, [r8, r1]
  4ec1dc:	e1a00006 	mov	r0, r6
  4ec1e0:	e58da004 	str	sl, [sp, #4]
  4ec1e4:	e59478b4 	ldr	r7, [r4, #2228]
  4ec1e8:	e5991000 	ldr	r1, [r9]
  4ec1ec:	ebfbe886 	bl	3e640c <_ZN16SceneNodeManager4grabEiP11LevelObjectiPPPvb>
  4ec1f0:	e59f18fc 	ldr	r1, [pc, #2300]	; 4ecaf4 <_ZN7Jetpack13grabSceneNodeEiPPPvb+0xad8>
  4ec1f4:	e1a02005 	mov	r2, r5
  4ec1f8:	e1a03005 	mov	r3, r5
  4ec1fc:	e798b001 	ldr	fp, [r8, r1]
  4ec200:	e5870000 	str	r0, [r7]
  4ec204:	e1a00006 	mov	r0, r6
  4ec208:	e59b1000 	ldr	r1, [fp]
  4ec20c:	e88d0420 	stm	sp, {r5, sl}
  4ec210:	e59478c0 	ldr	r7, [r4, #2240]
  4ec214:	ebfbe87c 	bl	3e640c <_ZN16SceneNodeManager4grabEiP11LevelObjectiPPPvb>
  4ec218:	e59f18d8 	ldr	r1, [pc, #2264]	; 4ecaf8 <_ZN7Jetpack13grabSceneNodeEiPPPvb+0xadc>
  4ec21c:	e1a02005 	mov	r2, r5
  4ec220:	e1a03005 	mov	r3, r5
  4ec224:	e798c001 	ldr	ip, [r8, r1]
  4ec228:	e5870000 	str	r0, [r7]
  4ec22c:	e1a00006 	mov	r0, r6
  4ec230:	e59c1000 	ldr	r1, [ip]
  4ec234:	e88d0420 	stm	sp, {r5, sl}
  4ec238:	e59478cc 	ldr	r7, [r4, #2252]
  4ec23c:	e58dc008 	str	ip, [sp, #8]
  4ec240:	ebfbe871 	bl	3e640c <_ZN16SceneNodeManager4grabEiP11LevelObjectiPPPvb>
  4ec244:	e1a02005 	mov	r2, r5
  4ec248:	e1a03005 	mov	r3, r5
  4ec24c:	e5870000 	str	r0, [r7]
  4ec250:	e1a00006 	mov	r0, r6
  4ec254:	e5991000 	ldr	r1, [r9]
  4ec258:	e88d0420 	stm	sp, {r5, sl}
  4ec25c:	e59478b4 	ldr	r7, [r4, #2228]
  4ec260:	ebfbe869 	bl	3e640c <_ZN16SceneNodeManager4grabEiP11LevelObjectiPPPvb>
  4ec264:	e1a02005 	mov	r2, r5
  4ec268:	e1a03005 	mov	r3, r5
  4ec26c:	e5870004 	str	r0, [r7, #4]
  4ec270:	e1a00006 	mov	r0, r6
  4ec274:	e59b1000 	ldr	r1, [fp]
  4ec278:	e88d0420 	stm	sp, {r5, sl}
  4ec27c:	e59478c0 	ldr	r7, [r4, #2240]
  4ec280:	ebfbe861 	bl	3e640c <_ZN16SceneNodeManager4grabEiP11LevelObjectiPPPvb>
  4ec284:	e1a02005 	mov	r2, r5
  4ec288:	e1a03005 	mov	r3, r5
  4ec28c:	e5870004 	str	r0, [r7, #4]
  4ec290:	e1a00006 	mov	r0, r6
  4ec294:	e59dc008 	ldr	ip, [sp, #8]
  4ec298:	e59c1000 	ldr	r1, [ip]
  4ec29c:	e88d0420 	stm	sp, {r5, sl}
  4ec2a0:	e59478cc 	ldr	r7, [r4, #2252]
  4ec2a4:	ebfbe858 	bl	3e640c <_ZN16SceneNodeManager4grabEiP11LevelObjectiPPPvb>
  4ec2a8:	e1a01005 	mov	r1, r5
  4ec2ac:	e5870004 	str	r0, [r7, #4]
  4ec2b0:	e59438b4 	ldr	r3, [r4, #2228]
  4ec2b4:	e5933000 	ldr	r3, [r3]
  4ec2b8:	e1a00003 	mov	r0, r3
  4ec2bc:	e5933000 	ldr	r3, [r3]
  4ec2c0:	e1a0e00f 	mov	lr, pc
  4ec2c4:	e593f054 	ldr	pc, [r3, #84]
  4ec2c8:	e59438b4 	ldr	r3, [r4, #2228]
  4ec2cc:	e5930000 	ldr	r0, [r3]
  4ec2d0:	eb06b0ed 	bl	69868c <_ZNK6glitch5scene10ISceneNode12getAnimatorsEv>
  4ec2d4:	e5905000 	ldr	r5, [r0]
  4ec2d8:	e5953008 	ldr	r3, [r5, #8]
  4ec2dc:	e3530000 	cmp	r3, #0	; 0x0
  4ec2e0:	0a0001ea 	beq	4eca90 <_ZN7Jetpack13grabSceneNodeEiPPPvb+0xa74>
  4ec2e4:	e1a00003 	mov	r0, r3
  4ec2e8:	e5933000 	ldr	r3, [r3]
  4ec2ec:	e1a0e00f 	mov	lr, pc
  4ec2f0:	e593f044 	ldr	pc, [r3, #68]
  4ec2f4:	e5903000 	ldr	r3, [r0]
  4ec2f8:	e3530000 	cmp	r3, #0	; 0x0
  4ec2fc:	0a000004 	beq	4ec314 <_ZN7Jetpack13grabSceneNodeEiPPPvb+0x2f8>
  4ec300:	e1a00003 	mov	r0, r3
  4ec304:	e3a01000 	mov	r1, #0	; 0x0
  4ec308:	e5933000 	ldr	r3, [r3]
  4ec30c:	e1a0e00f 	mov	lr, pc
  4ec310:	e593f044 	ldr	pc, [r3, #68]
  4ec314:	e59428d8 	ldr	r2, [r4, #2264]
  4ec318:	e59438b4 	ldr	r3, [r4, #2228]
  4ec31c:	e5927000 	ldr	r7, [r2]
  4ec320:	e5933000 	ldr	r3, [r3]
  4ec324:	e5972000 	ldr	r2, [r7]
  4ec328:	e3530000 	cmp	r3, #0	; 0x0
  4ec32c:	e592a070 	ldr	sl, [r2, #112]
  4ec330:	e58d301c 	str	r3, [sp, #28]
  4ec334:	0a000005 	beq	4ec350 <_ZN7Jetpack13grabSceneNodeEiPPPvb+0x334>
  4ec338:	e5932000 	ldr	r2, [r3]
  4ec33c:	e3a01001 	mov	r1, #1	; 0x1
  4ec340:	e512000c 	ldr	r0, [r2, #-12]
  4ec344:	e2800004 	add	r0, r0, #4	; 0x4
  4ec348:	e0830000 	add	r0, r3, r0
  4ec34c:	ebfa6a3b 	bl	386c40 <__aeabi_uwrite8+0x610>
  4ec350:	e28d501c 	add	r5, sp, #28	; 0x1c
  4ec354:	e1a00007 	mov	r0, r7
  4ec358:	e1a01005 	mov	r1, r5
  4ec35c:	e12fff3a 	blx	sl
  4ec360:	e59d701c 	ldr	r7, [sp, #28]
  4ec364:	e3570000 	cmp	r7, #0	; 0x0
  4ec368:	0a000007 	beq	4ec38c <_ZN7Jetpack13grabSceneNodeEiPPPvb+0x370>
  4ec36c:	e5973000 	ldr	r3, [r7]
  4ec370:	e3a01001 	mov	r1, #1	; 0x1
  4ec374:	e513900c 	ldr	r9, [r3, #-12]
  4ec378:	e087a009 	add	sl, r7, r9
  4ec37c:	e28a0004 	add	r0, sl, #4	; 0x4
  4ec380:	ebfa6a3c 	bl	386c78 <__aeabi_uwrite8+0x648>
  4ec384:	e3500000 	cmp	r0, #0	; 0x0
  4ec388:	0a000167 	beq	4ec92c <_ZN7Jetpack13grabSceneNodeEiPPPvb+0x910>
  4ec38c:	e59438c0 	ldr	r3, [r4, #2240]
  4ec390:	e3a01000 	mov	r1, #0	; 0x0
  4ec394:	e5933000 	ldr	r3, [r3]
  4ec398:	e1a00003 	mov	r0, r3
  4ec39c:	e5933000 	ldr	r3, [r3]
  4ec3a0:	e1a0e00f 	mov	lr, pc
  4ec3a4:	e593f054 	ldr	pc, [r3, #84]
  4ec3a8:	e59438c0 	ldr	r3, [r4, #2240]
  4ec3ac:	e5930000 	ldr	r0, [r3]
  4ec3b0:	eb06b0b5 	bl	69868c <_ZNK6glitch5scene10ISceneNode12getAnimatorsEv>
  4ec3b4:	e5907000 	ldr	r7, [r0]
  4ec3b8:	e5973008 	ldr	r3, [r7, #8]
  4ec3bc:	e3530000 	cmp	r3, #0	; 0x0
  4ec3c0:	0a000176 	beq	4ec9a0 <_ZN7Jetpack13grabSceneNodeEiPPPvb+0x984>
  4ec3c4:	e1a00003 	mov	r0, r3
  4ec3c8:	e5933000 	ldr	r3, [r3]
  4ec3cc:	e1a0e00f 	mov	lr, pc
  4ec3d0:	e593f044 	ldr	pc, [r3, #68]
  4ec3d4:	e5903000 	ldr	r3, [r0]
  4ec3d8:	e3530000 	cmp	r3, #0	; 0x0
  4ec3dc:	0a000004 	beq	4ec3f4 <_ZN7Jetpack13grabSceneNodeEiPPPvb+0x3d8>
  4ec3e0:	e1a00003 	mov	r0, r3
  4ec3e4:	e3a01000 	mov	r1, #0	; 0x0
  4ec3e8:	e5933000 	ldr	r3, [r3]
  4ec3ec:	e1a0e00f 	mov	lr, pc
  4ec3f0:	e593f044 	ldr	pc, [r3, #68]
  4ec3f4:	e59428d8 	ldr	r2, [r4, #2264]
  4ec3f8:	e59438c0 	ldr	r3, [r4, #2240]
  4ec3fc:	e592a000 	ldr	sl, [r2]
  4ec400:	e5933000 	ldr	r3, [r3]
  4ec404:	e59a2000 	ldr	r2, [sl]
  4ec408:	e3530000 	cmp	r3, #0	; 0x0
  4ec40c:	e5929070 	ldr	r9, [r2, #112]
  4ec410:	e58d3018 	str	r3, [sp, #24]
  4ec414:	0a000005 	beq	4ec430 <_ZN7Jetpack13grabSceneNodeEiPPPvb+0x414>
  4ec418:	e5932000 	ldr	r2, [r3]
  4ec41c:	e3a01001 	mov	r1, #1	; 0x1
  4ec420:	e512000c 	ldr	r0, [r2, #-12]
  4ec424:	e2800004 	add	r0, r0, #4	; 0x4
  4ec428:	e0830000 	add	r0, r3, r0
  4ec42c:	ebfa6a03 	bl	386c40 <__aeabi_uwrite8+0x610>
  4ec430:	e28d7018 	add	r7, sp, #24	; 0x18
  4ec434:	e1a0000a 	mov	r0, sl
  4ec438:	e1a01007 	mov	r1, r7
  4ec43c:	e12fff39 	blx	r9
  4ec440:	e59da018 	ldr	sl, [sp, #24]
  4ec444:	e35a0000 	cmp	sl, #0	; 0x0
  4ec448:	0a000007 	beq	4ec46c <_ZN7Jetpack13grabSceneNodeEiPPPvb+0x450>
  4ec44c:	e59a3000 	ldr	r3, [sl]
  4ec450:	e3a01001 	mov	r1, #1	; 0x1
  4ec454:	e513b00c 	ldr	fp, [r3, #-12]
  4ec458:	e08a900b 	add	r9, sl, fp
  4ec45c:	e2890004 	add	r0, r9, #4	; 0x4
  4ec460:	ebfa6a04 	bl	386c78 <__aeabi_uwrite8+0x648>
  4ec464:	e3500000 	cmp	r0, #0	; 0x0
  4ec468:	0a000126 	beq	4ec908 <_ZN7Jetpack13grabSceneNodeEiPPPvb+0x8ec>
  4ec46c:	e59438cc 	ldr	r3, [r4, #2252]
  4ec470:	e3a01000 	mov	r1, #0	; 0x0
  4ec474:	e5933000 	ldr	r3, [r3]
  4ec478:	e1a00003 	mov	r0, r3
  4ec47c:	e5933000 	ldr	r3, [r3]
  4ec480:	e1a0e00f 	mov	lr, pc
  4ec484:	e593f054 	ldr	pc, [r3, #84]
  4ec488:	e59438cc 	ldr	r3, [r4, #2252]
  4ec48c:	e5930000 	ldr	r0, [r3]
  4ec490:	eb06b07d 	bl	69868c <_ZNK6glitch5scene10ISceneNode12getAnimatorsEv>
  4ec494:	e590a000 	ldr	sl, [r0]
  4ec498:	e59a3008 	ldr	r3, [sl, #8]
  4ec49c:	e3530000 	cmp	r3, #0	; 0x0
  4ec4a0:	0a00015c 	beq	4eca18 <_ZN7Jetpack13grabSceneNodeEiPPPvb+0x9fc>
  4ec4a4:	e1a00003 	mov	r0, r3
  4ec4a8:	e5933000 	ldr	r3, [r3]
  4ec4ac:	e1a0e00f 	mov	lr, pc
  4ec4b0:	e593f044 	ldr	pc, [r3, #68]
  4ec4b4:	e5903000 	ldr	r3, [r0]
  4ec4b8:	e3530000 	cmp	r3, #0	; 0x0
  4ec4bc:	0a000004 	beq	4ec4d4 <_ZN7Jetpack13grabSceneNodeEiPPPvb+0x4b8>
  4ec4c0:	e1a00003 	mov	r0, r3
  4ec4c4:	e3a01000 	mov	r1, #0	; 0x0
  4ec4c8:	e5933000 	ldr	r3, [r3]
  4ec4cc:	e1a0e00f 	mov	lr, pc
  4ec4d0:	e593f044 	ldr	pc, [r3, #68]
  4ec4d4:	e59428d8 	ldr	r2, [r4, #2264]
  4ec4d8:	e59438cc 	ldr	r3, [r4, #2252]
  4ec4dc:	e5929000 	ldr	r9, [r2]
  4ec4e0:	e5933000 	ldr	r3, [r3]
  4ec4e4:	e5992000 	ldr	r2, [r9]
  4ec4e8:	e3530000 	cmp	r3, #0	; 0x0
  4ec4ec:	e592b070 	ldr	fp, [r2, #112]
  4ec4f0:	e58d3014 	str	r3, [sp, #20]
  4ec4f4:	0a000005 	beq	4ec510 <_ZN7Jetpack13grabSceneNodeEiPPPvb+0x4f4>
  4ec4f8:	e5932000 	ldr	r2, [r3]
  4ec4fc:	e3a01001 	mov	r1, #1	; 0x1
  4ec500:	e512000c 	ldr	r0, [r2, #-12]
  4ec504:	e2800004 	add	r0, r0, #4	; 0x4
  4ec508:	e0830000 	add	r0, r3, r0
  4ec50c:	ebfa69cb 	bl	386c40 <__aeabi_uwrite8+0x610>
  4ec510:	e28da014 	add	sl, sp, #20	; 0x14
  4ec514:	e1a00009 	mov	r0, r9
  4ec518:	e1a0100a 	mov	r1, sl
  4ec51c:	e12fff3b 	blx	fp
  4ec520:	e59d9014 	ldr	r9, [sp, #20]
  4ec524:	e3590000 	cmp	r9, #0	; 0x0
  4ec528:	0a000009 	beq	4ec554 <_ZN7Jetpack13grabSceneNodeEiPPPvb+0x538>
  4ec52c:	e5993000 	ldr	r3, [r9]
  4ec530:	e3a01001 	mov	r1, #1	; 0x1
  4ec534:	e513b00c 	ldr	fp, [r3, #-12]
  4ec538:	e089300b 	add	r3, r9, fp
  4ec53c:	e58d3008 	str	r3, [sp, #8]
  4ec540:	e2830004 	add	r0, r3, #4	; 0x4
  4ec544:	ebfa69cb 	bl	386c78 <__aeabi_uwrite8+0x648>
  4ec548:	e59d3008 	ldr	r3, [sp, #8]
  4ec54c:	e3500000 	cmp	r0, #0	; 0x0
  4ec550:	0a0000e2 	beq	4ec8e0 <_ZN7Jetpack13grabSceneNodeEiPPPvb+0x8c4>
  4ec554:	e59438b4 	ldr	r3, [r4, #2228]
  4ec558:	e3a01000 	mov	r1, #0	; 0x0
  4ec55c:	e5933004 	ldr	r3, [r3, #4]
  4ec560:	e1a00003 	mov	r0, r3
  4ec564:	e5933000 	ldr	r3, [r3]
  4ec568:	e1a0e00f 	mov	lr, pc
  4ec56c:	e593f054 	ldr	pc, [r3, #84]
  4ec570:	e59438b4 	ldr	r3, [r4, #2228]
  4ec574:	e5930004 	ldr	r0, [r3, #4]
  4ec578:	eb06b043 	bl	69868c <_ZNK6glitch5scene10ISceneNode12getAnimatorsEv>
  4ec57c:	e5909000 	ldr	r9, [r0]
  4ec580:	e5993008 	ldr	r3, [r9, #8]
  4ec584:	e3530000 	cmp	r3, #0	; 0x0
  4ec588:	0a00012c 	beq	4eca40 <_ZN7Jetpack13grabSceneNodeEiPPPvb+0xa24>
  4ec58c:	e1a00003 	mov	r0, r3
  4ec590:	e5933000 	ldr	r3, [r3]
  4ec594:	e1a0e00f 	mov	lr, pc
  4ec598:	e593f044 	ldr	pc, [r3, #68]
  4ec59c:	e5903000 	ldr	r3, [r0]
  4ec5a0:	e3530000 	cmp	r3, #0	; 0x0
  4ec5a4:	0a000004 	beq	4ec5bc <_ZN7Jetpack13grabSceneNodeEiPPPvb+0x5a0>
  4ec5a8:	e1a00003 	mov	r0, r3
  4ec5ac:	e3a01000 	mov	r1, #0	; 0x0
  4ec5b0:	e5933000 	ldr	r3, [r3]
  4ec5b4:	e1a0e00f 	mov	lr, pc
  4ec5b8:	e593f044 	ldr	pc, [r3, #68]
  4ec5bc:	e59428d8 	ldr	r2, [r4, #2264]
  4ec5c0:	e59438b4 	ldr	r3, [r4, #2228]
  4ec5c4:	e5929004 	ldr	r9, [r2, #4]
  4ec5c8:	e5933004 	ldr	r3, [r3, #4]
  4ec5cc:	e5992000 	ldr	r2, [r9]
  4ec5d0:	e3530000 	cmp	r3, #0	; 0x0
  4ec5d4:	e592b070 	ldr	fp, [r2, #112]
  4ec5d8:	e58d301c 	str	r3, [sp, #28]
  4ec5dc:	0a000005 	beq	4ec5f8 <_ZN7Jetpack13grabSceneNodeEiPPPvb+0x5dc>
  4ec5e0:	e5932000 	ldr	r2, [r3]
  4ec5e4:	e3a01001 	mov	r1, #1	; 0x1
  4ec5e8:	e512000c 	ldr	r0, [r2, #-12]
  4ec5ec:	e2800004 	add	r0, r0, #4	; 0x4
  4ec5f0:	e0830000 	add	r0, r3, r0
  4ec5f4:	ebfa6991 	bl	386c40 <__aeabi_uwrite8+0x610>
  4ec5f8:	e1a01005 	mov	r1, r5
  4ec5fc:	e1a00009 	mov	r0, r9
  4ec600:	e12fff3b 	blx	fp
  4ec604:	e59d501c 	ldr	r5, [sp, #28]
  4ec608:	e3550000 	cmp	r5, #0	; 0x0
  4ec60c:	0a000007 	beq	4ec630 <_ZN7Jetpack13grabSceneNodeEiPPPvb+0x614>
  4ec610:	e5953000 	ldr	r3, [r5]
  4ec614:	e3a01001 	mov	r1, #1	; 0x1
  4ec618:	e513b00c 	ldr	fp, [r3, #-12]
  4ec61c:	e085900b 	add	r9, r5, fp
  4ec620:	e2890004 	add	r0, r9, #4	; 0x4
  4ec624:	ebfa6993 	bl	386c78 <__aeabi_uwrite8+0x648>
  4ec628:	e3500000 	cmp	r0, #0	; 0x0
  4ec62c:	0a0000a2 	beq	4ec8bc <_ZN7Jetpack13grabSceneNodeEiPPPvb+0x8a0>
  4ec630:	e59438c0 	ldr	r3, [r4, #2240]
  4ec634:	e3a01000 	mov	r1, #0	; 0x0
  4ec638:	e5933004 	ldr	r3, [r3, #4]
  4ec63c:	e1a00003 	mov	r0, r3
  4ec640:	e5933000 	ldr	r3, [r3]
  4ec644:	e1a0e00f 	mov	lr, pc
  4ec648:	e593f054 	ldr	pc, [r3, #84]
  4ec64c:	e59438c0 	ldr	r3, [r4, #2240]
  4ec650:	e5930004 	ldr	r0, [r3, #4]
  4ec654:	eb06b00c 	bl	69868c <_ZNK6glitch5scene10ISceneNode12getAnimatorsEv>
  4ec658:	e5905000 	ldr	r5, [r0]
  4ec65c:	e5953008 	ldr	r3, [r5, #8]
  4ec660:	e3530000 	cmp	r3, #0	; 0x0
  4ec664:	0a0000d7 	beq	4ec9c8 <_ZN7Jetpack13grabSceneNodeEiPPPvb+0x9ac>
  4ec668:	e1a00003 	mov	r0, r3
  4ec66c:	e5933000 	ldr	r3, [r3]
  4ec670:	e1a0e00f 	mov	lr, pc
  4ec674:	e593f044 	ldr	pc, [r3, #68]
  4ec678:	e5903000 	ldr	r3, [r0]
  4ec67c:	e3530000 	cmp	r3, #0	; 0x0
  4ec680:	0a000004 	beq	4ec698 <_ZN7Jetpack13grabSceneNodeEiPPPvb+0x67c>
  4ec684:	e1a00003 	mov	r0, r3
  4ec688:	e3a01000 	mov	r1, #0	; 0x0
  4ec68c:	e5933000 	ldr	r3, [r3]
  4ec690:	e1a0e00f 	mov	lr, pc
  4ec694:	e593f044 	ldr	pc, [r3, #68]
  4ec698:	e59428d8 	ldr	r2, [r4, #2264]
  4ec69c:	e59438c0 	ldr	r3, [r4, #2240]
  4ec6a0:	e5925004 	ldr	r5, [r2, #4]
  4ec6a4:	e5933004 	ldr	r3, [r3, #4]
  4ec6a8:	e5952000 	ldr	r2, [r5]
  4ec6ac:	e3530000 	cmp	r3, #0	; 0x0
  4ec6b0:	e5929070 	ldr	r9, [r2, #112]
  4ec6b4:	e58d3018 	str	r3, [sp, #24]
  4ec6b8:	0a000005 	beq	4ec6d4 <_ZN7Jetpack13grabSceneNodeEiPPPvb+0x6b8>
  4ec6bc:	e5932000 	ldr	r2, [r3]
  4ec6c0:	e3a01001 	mov	r1, #1	; 0x1
  4ec6c4:	e512000c 	ldr	r0, [r2, #-12]
  4ec6c8:	e2800004 	add	r0, r0, #4	; 0x4
  4ec6cc:	e0830000 	add	r0, r3, r0
  4ec6d0:	ebfa695a 	bl	386c40 <__aeabi_uwrite8+0x610>
  4ec6d4:	e1a00005 	mov	r0, r5
  4ec6d8:	e1a01007 	mov	r1, r7
  4ec6dc:	e12fff39 	blx	r9
  4ec6e0:	e59d5018 	ldr	r5, [sp, #24]
  4ec6e4:	e3550000 	cmp	r5, #0	; 0x0
  4ec6e8:	0a000007 	beq	4ec70c <_ZN7Jetpack13grabSceneNodeEiPPPvb+0x6f0>
  4ec6ec:	e5953000 	ldr	r3, [r5]
  4ec6f0:	e3a01001 	mov	r1, #1	; 0x1
  4ec6f4:	e513900c 	ldr	r9, [r3, #-12]
  4ec6f8:	e0857009 	add	r7, r5, r9
  4ec6fc:	e2870004 	add	r0, r7, #4	; 0x4
  4ec700:	ebfa695c 	bl	386c78 <__aeabi_uwrite8+0x648>
  4ec704:	e3500000 	cmp	r0, #0	; 0x0
  4ec708:	0a000062 	beq	4ec898 <_ZN7Jetpack13grabSceneNodeEiPPPvb+0x87c>
  4ec70c:	e59438cc 	ldr	r3, [r4, #2252]
  4ec710:	e3a01000 	mov	r1, #0	; 0x0
  4ec714:	e5933004 	ldr	r3, [r3, #4]
  4ec718:	e1a00003 	mov	r0, r3
  4ec71c:	e5933000 	ldr	r3, [r3]
  4ec720:	e1a0e00f 	mov	lr, pc
  4ec724:	e593f054 	ldr	pc, [r3, #84]
  4ec728:	e59438cc 	ldr	r3, [r4, #2252]
  4ec72c:	e5930004 	ldr	r0, [r3, #4]
  4ec730:	eb06afd5 	bl	69868c <_ZNK6glitch5scene10ISceneNode12getAnimatorsEv>
  4ec734:	e5905000 	ldr	r5, [r0]
  4ec738:	e5953008 	ldr	r3, [r5, #8]
  4ec73c:	e3530000 	cmp	r3, #0	; 0x0
  4ec740:	0a0000aa 	beq	4ec9f0 <_ZN7Jetpack13grabSceneNodeEiPPPvb+0x9d4>
  4ec744:	e1a00003 	mov	r0, r3
  4ec748:	e5933000 	ldr	r3, [r3]
  4ec74c:	e1a0e00f 	mov	lr, pc
  4ec750:	e593f044 	ldr	pc, [r3, #68]
  4ec754:	e5903000 	ldr	r3, [r0]
  4ec758:	e3530000 	cmp	r3, #0	; 0x0
  4ec75c:	0a000004 	beq	4ec774 <_ZN7Jetpack13grabSceneNodeEiPPPvb+0x758>
  4ec760:	e1a00003 	mov	r0, r3
  4ec764:	e3a01000 	mov	r1, #0	; 0x0
  4ec768:	e5933000 	ldr	r3, [r3]
  4ec76c:	e1a0e00f 	mov	lr, pc
  4ec770:	e593f044 	ldr	pc, [r3, #68]
  4ec774:	e59428d8 	ldr	r2, [r4, #2264]
  4ec778:	e59438cc 	ldr	r3, [r4, #2252]
  4ec77c:	e5925004 	ldr	r5, [r2, #4]
  4ec780:	e5933004 	ldr	r3, [r3, #4]
  4ec784:	e5952000 	ldr	r2, [r5]
  4ec788:	e3530000 	cmp	r3, #0	; 0x0
  4ec78c:	e5927070 	ldr	r7, [r2, #112]
  4ec790:	e58d3014 	str	r3, [sp, #20]
  4ec794:	0a000005 	beq	4ec7b0 <_ZN7Jetpack13grabSceneNodeEiPPPvb+0x794>
  4ec798:	e5932000 	ldr	r2, [r3]
  4ec79c:	e3a01001 	mov	r1, #1	; 0x1
  4ec7a0:	e512000c 	ldr	r0, [r2, #-12]
  4ec7a4:	e2800004 	add	r0, r0, #4	; 0x4
  4ec7a8:	e0830000 	add	r0, r3, r0
  4ec7ac:	ebfa6923 	bl	386c40 <__aeabi_uwrite8+0x610>
  4ec7b0:	e1a00005 	mov	r0, r5
  4ec7b4:	e1a0100a 	mov	r1, sl
  4ec7b8:	e12fff37 	blx	r7
  4ec7bc:	e59d5014 	ldr	r5, [sp, #20]
  4ec7c0:	e3550000 	cmp	r5, #0	; 0x0
  4ec7c4:	0a000007 	beq	4ec7e8 <_ZN7Jetpack13grabSceneNodeEiPPPvb+0x7cc>
  4ec7c8:	e5953000 	ldr	r3, [r5]
  4ec7cc:	e3a01001 	mov	r1, #1	; 0x1
  4ec7d0:	e513a00c 	ldr	sl, [r3, #-12]
  4ec7d4:	e085700a 	add	r7, r5, sl
  4ec7d8:	e2870004 	add	r0, r7, #4	; 0x4
  4ec7dc:	ebfa6925 	bl	386c78 <__aeabi_uwrite8+0x648>
  4ec7e0:	e3500000 	cmp	r0, #0	; 0x0
  4ec7e4:	0a000022 	beq	4ec874 <_ZN7Jetpack13grabSceneNodeEiPPPvb+0x858>
  4ec7e8:	e59f130c 	ldr	r1, [pc, #780]	; 4ecafc <_ZN7Jetpack13grabSceneNodeEiPPPvb+0xae0>
  4ec7ec:	e3a02000 	mov	r2, #0	; 0x0
  4ec7f0:	e1a03002 	mov	r3, r2
  4ec7f4:	e1a00006 	mov	r0, r6
  4ec7f8:	e7981001 	ldr	r1, [r8, r1]
  4ec7fc:	e591c008 	ldr	ip, [r1, #8]
  4ec800:	e584c8f0 	str	ip, [r4, #2288]
  4ec804:	e591c00c 	ldr	ip, [r1, #12]
  4ec808:	e584c8fc 	str	ip, [r4, #2300]
  4ec80c:	e5911000 	ldr	r1, [r1]
  4ec810:	ebfbe4e9 	bl	3e5bbc <_ZN16SceneNodeManager16findOrCreatePoolEPKciPN6glitch7collada15CColladaFactoryE>
  4ec814:	e5941024 	ldr	r1, [r4, #36]
  4ec818:	e58408e8 	str	r0, [r4, #2280]
  4ec81c:	e2840e8e 	add	r0, r4, #2272	; 0x8e0
  4ec820:	e2800008 	add	r0, r0, #8	; 0x8
  4ec824:	eb04b402 	bl	619834 <_ZN7Vehicle13LightNodeInfo8SetSceneEPN6glitch5scene10ISceneNodeE>
  4ec828:	e5940024 	ldr	r0, [r4, #36]
  4ec82c:	e3a03000 	mov	r3, #0	; 0x0
  4ec830:	e5843918 	str	r3, [r4, #2328]
  4ec834:	e1500003 	cmp	r0, r3
  4ec838:	0a00000a 	beq	4ec868 <_ZN7Jetpack13grabSceneNodeEiPPPvb+0x84c>
  4ec83c:	eb06af92 	bl	69868c <_ZNK6glitch5scene10ISceneNode12getAnimatorsEv>
  4ec840:	e5903000 	ldr	r3, [r0]
  4ec844:	e1530000 	cmp	r3, r0
  4ec848:	0a000006 	beq	4ec868 <_ZN7Jetpack13grabSceneNodeEiPPPvb+0x84c>
  4ec84c:	e5933008 	ldr	r3, [r3, #8]
  4ec850:	e1a00003 	mov	r0, r3
  4ec854:	e5933000 	ldr	r3, [r3]
  4ec858:	e1a0e00f 	mov	lr, pc
  4ec85c:	e593f044 	ldr	pc, [r3, #68]
  4ec860:	e5903000 	ldr	r3, [r0]
  4ec864:	e5843918 	str	r3, [r4, #2328]
  4ec868:	e59d000c 	ldr	r0, [sp, #12]
  4ec86c:	e28dd03c 	add	sp, sp, #60	; 0x3c
  4ec870:	e8bd8ff0 	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
  4ec874:	e1a00007 	mov	r0, r7
  4ec878:	e795300a 	ldr	r3, [r5, sl]
  4ec87c:	e1a0e00f 	mov	lr, pc
  4ec880:	e593f008 	ldr	pc, [r3, #8]
  4ec884:	e795300a 	ldr	r3, [r5, sl]
  4ec888:	e1a00007 	mov	r0, r7
  4ec88c:	e1a0e00f 	mov	lr, pc
  4ec890:	e593f004 	ldr	pc, [r3, #4]
  4ec894:	eaffffd3 	b	4ec7e8 <_ZN7Jetpack13grabSceneNodeEiPPPvb+0x7cc>
  4ec898:	e1a00007 	mov	r0, r7
  4ec89c:	e7953009 	ldr	r3, [r5, r9]
  4ec8a0:	e1a0e00f 	mov	lr, pc
  4ec8a4:	e593f008 	ldr	pc, [r3, #8]
  4ec8a8:	e7953009 	ldr	r3, [r5, r9]
  4ec8ac:	e1a00007 	mov	r0, r7
  4ec8b0:	e1a0e00f 	mov	lr, pc
  4ec8b4:	e593f004 	ldr	pc, [r3, #4]
  4ec8b8:	eaffff93 	b	4ec70c <_ZN7Jetpack13grabSceneNodeEiPPPvb+0x6f0>
  4ec8bc:	e1a00009 	mov	r0, r9
  4ec8c0:	e795300b 	ldr	r3, [r5, fp]
  4ec8c4:	e1a0e00f 	mov	lr, pc
  4ec8c8:	e593f008 	ldr	pc, [r3, #8]
  4ec8cc:	e795300b 	ldr	r3, [r5, fp]
  4ec8d0:	e1a00009 	mov	r0, r9
  4ec8d4:	e1a0e00f 	mov	lr, pc
  4ec8d8:	e593f004 	ldr	pc, [r3, #4]
  4ec8dc:	eaffff53 	b	4ec630 <_ZN7Jetpack13grabSceneNodeEiPPPvb+0x614>
  4ec8e0:	e1a00003 	mov	r0, r3
  4ec8e4:	e799200b 	ldr	r2, [r9, fp]
  4ec8e8:	e1a0e00f 	mov	lr, pc
  4ec8ec:	e592f008 	ldr	pc, [r2, #8]
  4ec8f0:	e59d3008 	ldr	r3, [sp, #8]
  4ec8f4:	e799200b 	ldr	r2, [r9, fp]
  4ec8f8:	e1a00003 	mov	r0, r3
  4ec8fc:	e1a0e00f 	mov	lr, pc
  4ec900:	e592f004 	ldr	pc, [r2, #4]
  4ec904:	eaffff12 	b	4ec554 <_ZN7Jetpack13grabSceneNodeEiPPPvb+0x538>
  4ec908:	e1a00009 	mov	r0, r9
  4ec90c:	e79a300b 	ldr	r3, [sl, fp]
  4ec910:	e1a0e00f 	mov	lr, pc
  4ec914:	e593f008 	ldr	pc, [r3, #8]
  4ec918:	e79a300b 	ldr	r3, [sl, fp]
  4ec91c:	e1a00009 	mov	r0, r9
  4ec920:	e1a0e00f 	mov	lr, pc
  4ec924:	e593f004 	ldr	pc, [r3, #4]
  4ec928:	eafffecf 	b	4ec46c <_ZN7Jetpack13grabSceneNodeEiPPPvb+0x450>
  4ec92c:	e1a0000a 	mov	r0, sl
  4ec930:	e7973009 	ldr	r3, [r7, r9]
  4ec934:	e1a0e00f 	mov	lr, pc
  4ec938:	e593f008 	ldr	pc, [r3, #8]
  4ec93c:	e7973009 	ldr	r3, [r7, r9]
  4ec940:	e1a0000a 	mov	r0, sl
  4ec944:	e1a0e00f 	mov	lr, pc
  4ec948:	e593f004 	ldr	pc, [r3, #4]
  4ec94c:	eafffe8e 	b	4ec38c <_ZN7Jetpack13grabSceneNodeEiPPPvb+0x370>
  4ec950:	e5943000 	ldr	r3, [r4]
  4ec954:	e1a00004 	mov	r0, r4
  4ec958:	e1a0e00f 	mov	lr, pc
  4ec95c:	e593f138 	ldr	pc, [r3, #312]
  4ec960:	ebfbe3a0 	bl	3e57e8 <_ZN16SceneNodeManager11getInstanceEv>
  4ec964:	e5941024 	ldr	r1, [r4, #36]
  4ec968:	e59458d8 	ldr	r5, [r4, #2264]
  4ec96c:	e3510000 	cmp	r1, #0	; 0x0
  4ec970:	e1a06000 	mov	r6, r0
  4ec974:	1afffdf3 	bne	4ec148 <_ZN7Jetpack13grabSceneNodeEiPPPvb+0x12c>
  4ec978:	e59f0180 	ldr	r0, [pc, #384]	; 4ecb00 <_ZN7Jetpack13grabSceneNodeEiPPPvb+0xae4>
  4ec97c:	e3a010a6 	mov	r1, #166	; 0xa6
  4ec980:	e59f217c 	ldr	r2, [pc, #380]	; 4ecb04 <_ZN7Jetpack13grabSceneNodeEiPPPvb+0xae8>
  4ec984:	e59f317c 	ldr	r3, [pc, #380]	; 4ecb08 <_ZN7Jetpack13grabSceneNodeEiPPPvb+0xaec>
  4ec988:	e08f0000 	add	r0, pc, r0
  4ec98c:	e08f2002 	add	r2, pc, r2
  4ec990:	e08f3003 	add	r3, pc, r3
  4ec994:	ebfa1279 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  4ec998:	e5941024 	ldr	r1, [r4, #36]
  4ec99c:	eafffde9 	b	4ec148 <_ZN7Jetpack13grabSceneNodeEiPPPvb+0x12c>
  4ec9a0:	e59f0164 	ldr	r0, [pc, #356]	; 4ecb0c <_ZN7Jetpack13grabSceneNodeEiPPPvb+0xaf0>
  4ec9a4:	e3a010a6 	mov	r1, #166	; 0xa6
  4ec9a8:	e59f2160 	ldr	r2, [pc, #352]	; 4ecb10 <_ZN7Jetpack13grabSceneNodeEiPPPvb+0xaf4>
  4ec9ac:	e59f3160 	ldr	r3, [pc, #352]	; 4ecb14 <_ZN7Jetpack13grabSceneNodeEiPPPvb+0xaf8>
  4ec9b0:	e08f0000 	add	r0, pc, r0
  4ec9b4:	e08f2002 	add	r2, pc, r2
  4ec9b8:	e08f3003 	add	r3, pc, r3
  4ec9bc:	ebfa126f 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  4ec9c0:	e5973008 	ldr	r3, [r7, #8]
  4ec9c4:	eafffe7e 	b	4ec3c4 <_ZN7Jetpack13grabSceneNodeEiPPPvb+0x3a8>
  4ec9c8:	e59f0148 	ldr	r0, [pc, #328]	; 4ecb18 <_ZN7Jetpack13grabSceneNodeEiPPPvb+0xafc>
  4ec9cc:	e3a010a6 	mov	r1, #166	; 0xa6
  4ec9d0:	e59f2144 	ldr	r2, [pc, #324]	; 4ecb1c <_ZN7Jetpack13grabSceneNodeEiPPPvb+0xb00>
  4ec9d4:	e59f3144 	ldr	r3, [pc, #324]	; 4ecb20 <_ZN7Jetpack13grabSceneNodeEiPPPvb+0xb04>
  4ec9d8:	e08f0000 	add	r0, pc, r0
  4ec9dc:	e08f2002 	add	r2, pc, r2
  4ec9e0:	e08f3003 	add	r3, pc, r3
  4ec9e4:	ebfa1265 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  4ec9e8:	e5953008 	ldr	r3, [r5, #8]
  4ec9ec:	eaffff1d 	b	4ec668 <_ZN7Jetpack13grabSceneNodeEiPPPvb+0x64c>
  4ec9f0:	e59f012c 	ldr	r0, [pc, #300]	; 4ecb24 <_ZN7Jetpack13grabSceneNodeEiPPPvb+0xb08>
  4ec9f4:	e3a010a6 	mov	r1, #166	; 0xa6
  4ec9f8:	e59f2128 	ldr	r2, [pc, #296]	; 4ecb28 <_ZN7Jetpack13grabSceneNodeEiPPPvb+0xb0c>
  4ec9fc:	e59f3128 	ldr	r3, [pc, #296]	; 4ecb2c <_ZN7Jetpack13grabSceneNodeEiPPPvb+0xb10>
  4eca00:	e08f0000 	add	r0, pc, r0
  4eca04:	e08f2002 	add	r2, pc, r2
  4eca08:	e08f3003 	add	r3, pc, r3
  4eca0c:	ebfa125b 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  4eca10:	e5953008 	ldr	r3, [r5, #8]
  4eca14:	eaffff4a 	b	4ec744 <_ZN7Jetpack13grabSceneNodeEiPPPvb+0x728>
  4eca18:	e59f0110 	ldr	r0, [pc, #272]	; 4ecb30 <_ZN7Jetpack13grabSceneNodeEiPPPvb+0xb14>
  4eca1c:	e3a010a6 	mov	r1, #166	; 0xa6
  4eca20:	e59f210c 	ldr	r2, [pc, #268]	; 4ecb34 <_ZN7Jetpack13grabSceneNodeEiPPPvb+0xb18>
  4eca24:	e59f310c 	ldr	r3, [pc, #268]	; 4ecb38 <_ZN7Jetpack13grabSceneNodeEiPPPvb+0xb1c>
  4eca28:	e08f0000 	add	r0, pc, r0
  4eca2c:	e08f2002 	add	r2, pc, r2
  4eca30:	e08f3003 	add	r3, pc, r3
  4eca34:	ebfa1251 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  4eca38:	e59a3008 	ldr	r3, [sl, #8]
  4eca3c:	eafffe98 	b	4ec4a4 <_ZN7Jetpack13grabSceneNodeEiPPPvb+0x488>
  4eca40:	e59f00f4 	ldr	r0, [pc, #244]	; 4ecb3c <_ZN7Jetpack13grabSceneNodeEiPPPvb+0xb20>
  4eca44:	e3a010a6 	mov	r1, #166	; 0xa6
  4eca48:	e59f20f0 	ldr	r2, [pc, #240]	; 4ecb40 <_ZN7Jetpack13grabSceneNodeEiPPPvb+0xb24>
  4eca4c:	e59f30f0 	ldr	r3, [pc, #240]	; 4ecb44 <_ZN7Jetpack13grabSceneNodeEiPPPvb+0xb28>
  4eca50:	e08f0000 	add	r0, pc, r0
  4eca54:	e08f2002 	add	r2, pc, r2
  4eca58:	e08f3003 	add	r3, pc, r3
  4eca5c:	ebfa1247 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  4eca60:	e5993008 	ldr	r3, [r9, #8]
  4eca64:	eafffec8 	b	4ec58c <_ZN7Jetpack13grabSceneNodeEiPPPvb+0x570>
  4eca68:	e59f00d8 	ldr	r0, [pc, #216]	; 4ecb48 <_ZN7Jetpack13grabSceneNodeEiPPPvb+0xb2c>
  4eca6c:	e3a010a6 	mov	r1, #166	; 0xa6
  4eca70:	e59f20d4 	ldr	r2, [pc, #212]	; 4ecb4c <_ZN7Jetpack13grabSceneNodeEiPPPvb+0xb30>
  4eca74:	e59f30d4 	ldr	r3, [pc, #212]	; 4ecb50 <_ZN7Jetpack13grabSceneNodeEiPPPvb+0xb34>
  4eca78:	e08f0000 	add	r0, pc, r0
  4eca7c:	e08f2002 	add	r2, pc, r2
  4eca80:	e08f3003 	add	r3, pc, r3
  4eca84:	ebfa123d 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  4eca88:	e5941024 	ldr	r1, [r4, #36]
  4eca8c:	eafffdbe 	b	4ec18c <_ZN7Jetpack13grabSceneNodeEiPPPvb+0x170>
  4eca90:	e59f00bc 	ldr	r0, [pc, #188]	; 4ecb54 <_ZN7Jetpack13grabSceneNodeEiPPPvb+0xb38>
  4eca94:	e3a010a6 	mov	r1, #166	; 0xa6
  4eca98:	e59f20b8 	ldr	r2, [pc, #184]	; 4ecb58 <_ZN7Jetpack13grabSceneNodeEiPPPvb+0xb3c>
  4eca9c:	e59f30b8 	ldr	r3, [pc, #184]	; 4ecb5c <_ZN7Jetpack13grabSceneNodeEiPPPvb+0xb40>
  4ecaa0:	e08f0000 	add	r0, pc, r0
  4ecaa4:	e08f2002 	add	r2, pc, r2
  4ecaa8:	e08f3003 	add	r3, pc, r3
  4ecaac:	ebfa1233 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  4ecab0:	e5953008 	ldr	r3, [r5, #8]
  4ecab4:	eafffe0a 	b	4ec2e4 <_ZN7Jetpack13grabSceneNodeEiPPPvb+0x2c8>
  4ecab8:	e2850008 	add	r0, r5, #8	; 0x8
  4ecabc:	e3e01000 	mvn	r1, #0	; 0x0
  4ecac0:	eb1e5d06 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  4ecac4:	e3500000 	cmp	r0, #0	; 0x0
  4ecac8:	cafffd8c 	bgt	4ec100 <_ZN7Jetpack13grabSceneNodeEiPPPvb+0xe4>
  4ecacc:	e1a00005 	mov	r0, r5
  4ecad0:	e3a01000 	mov	r1, #0	; 0x0
  4ecad4:	ebfa7e29 	bl	38c380 <_Z10CustomFreePvi>
  4ecad8:	eafffd88 	b	4ec100 <_ZN7Jetpack13grabSceneNodeEiPPPvb+0xe4>
  4ecadc:	00999464 	.word	0x00999464
  4ecae0:	00857350 	.word	0x00857350
  4ecae4:	000041b8 	.word	0x000041b8
  4ecae8:	00857994 	.word	0x00857994
  4ecaec:	00857968 	.word	0x00857968
  4ecaf0:	00002a3c 	.word	0x00002a3c
  4ecaf4:	000012f0 	.word	0x000012f0
  4ecaf8:	000013a8 	.word	0x000013a8
  4ecafc:	00004024 	.word	0x00004024
  4ecb00:	0083d40c 	.word	0x0083d40c
  4ecb04:	008580f4 	.word	0x008580f4
  4ecb08:	0083d440 	.word	0x0083d440
  4ecb0c:	0083d3e4 	.word	0x0083d3e4
  4ecb10:	008582cc 	.word	0x008582cc
  4ecb14:	0083d418 	.word	0x0083d418
  4ecb18:	0083d3bc 	.word	0x0083d3bc
  4ecb1c:	008582a4 	.word	0x008582a4
  4ecb20:	0083d3f0 	.word	0x0083d3f0
  4ecb24:	0083d394 	.word	0x0083d394
  4ecb28:	0085827c 	.word	0x0085827c
  4ecb2c:	0083d3c8 	.word	0x0083d3c8
  4ecb30:	0083d36c 	.word	0x0083d36c
  4ecb34:	00858254 	.word	0x00858254
  4ecb38:	0083d3a0 	.word	0x0083d3a0
  4ecb3c:	0083d344 	.word	0x0083d344
  4ecb40:	0085822c 	.word	0x0085822c
  4ecb44:	0083d378 	.word	0x0083d378
  4ecb48:	0083d31c 	.word	0x0083d31c
  4ecb4c:	00858004 	.word	0x00858004
  4ecb50:	0083d350 	.word	0x0083d350
  4ecb54:	0083d2f4 	.word	0x0083d2f4
  4ecb58:	008581dc 	.word	0x008581dc
  4ecb5c:	0083d328 	.word	0x0083d328
