/* _ZN16PhysicAttributes15QueryAABBKdTreeEP10KDTreeNode
 * PhysicAttributes::QueryAABBKdTree(KDTreeNode*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 10430
 * Address: 0x003e11ec  Size: 0x184
 * Instruction mode: ARM
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:PhysicAttributes; source candidate from embedded path
 * Source file candidate: PhysicAttributes.cpp
 * Section: .text
 * Alias symbol indices: 10430
 * Status: analysis listing
 */

003e11ec <_ZN16PhysicAttributes15QueryAABBKdTreeEP10KDTreeNode>:
  3e11ec:	e92d4ff0 	push	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
  3e11f0:	e5d03000 	ldrb	r3, [r0]
  3e11f4:	e59f6160 	ldr	r6, [pc, #352]	; 3e135c <_ZN16PhysicAttributes15QueryAABBKdTreeEP10KDTreeNode+0x170>
  3e11f8:	e24dd014 	sub	sp, sp, #20	; 0x14
  3e11fc:	e2134001 	ands	r4, r3, #1	; 0x1
  3e1200:	e1a05000 	mov	r5, r0
  3e1204:	e08f6006 	add	r6, pc, r6
  3e1208:	0a000010 	beq	3e1250 <_ZN16PhysicAttributes15QueryAABBKdTreeEP10KDTreeNode+0x64>
  3e120c:	e59f114c 	ldr	r1, [pc, #332]	; 3e1360 <_ZN16PhysicAttributes15QueryAABBKdTreeEP10KDTreeNode+0x174>
  3e1210:	e1a030a3 	lsr	r3, r3, #1
  3e1214:	edd07a01 	flds	s15, [r0, #4]
  3e1218:	e7962001 	ldr	r2, [r6, r1]
  3e121c:	e0820103 	add	r0, r2, r3, lsl #2
  3e1220:	ed907a00 	flds	s14, [r0]
  3e1224:	eeb47ae7 	fcmpes	s14, s15
  3e1228:	eef1fa10 	fmstat
  3e122c:	da000038 	ble	3e1314 <_ZN16PhysicAttributes15QueryAABBKdTreeEP10KDTreeNode+0x128>
  3e1230:	edd06a03 	flds	s13, [r0, #12]
  3e1234:	eef47ae6 	fcmpes	s15, s13
  3e1238:	eef1fa10 	fmstat
  3e123c:	5a000034 	bpl	3e1314 <_ZN16PhysicAttributes15QueryAABBKdTreeEP10KDTreeNode+0x128>
  3e1240:	e595000c 	ldr	r0, [r5, #12]
  3e1244:	ebffffe8 	bl	3e11ec <_ZN16PhysicAttributes15QueryAABBKdTreeEP10KDTreeNode>
  3e1248:	e28dd014 	add	sp, sp, #20	; 0x14
  3e124c:	e8bd8ff0 	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
  3e1250:	e59f310c 	ldr	r3, [pc, #268]	; 3e1364 <_ZN16PhysicAttributes15QueryAABBKdTreeEP10KDTreeNode+0x178>
  3e1254:	e1d070bc 	ldrh	r7, [r0, #12]
  3e1258:	e5908008 	ldr	r8, [r0, #8]
  3e125c:	e7963003 	ldr	r3, [r6, r3]
  3e1260:	e3570000 	cmp	r7, #0	; 0x0
  3e1264:	e5933000 	ldr	r3, [r3]
  3e1268:	e0838108 	add	r8, r3, r8, lsl #2
  3e126c:	0afffff5 	beq	3e1248 <_ZN16PhysicAttributes15QueryAABBKdTreeEP10KDTreeNode+0x5c>
  3e1270:	e28d300c 	add	r3, sp, #12	; 0xc
  3e1274:	e58d3004 	str	r3, [sp, #4]
  3e1278:	e59f30e8 	ldr	r3, [pc, #232]	; 3e1368 <_ZN16PhysicAttributes15QueryAABBKdTreeEP10KDTreeNode+0x17c>
  3e127c:	e1a09006 	mov	r9, r6
  3e1280:	e59fb0e4 	ldr	fp, [pc, #228]	; 3e136c <_ZN16PhysicAttributes15QueryAABBKdTreeEP10KDTreeNode+0x180>
  3e1284:	e7965003 	ldr	r5, [r6, r3]
  3e1288:	ea000002 	b	3e1298 <_ZN16PhysicAttributes15QueryAABBKdTreeEP10KDTreeNode+0xac>
  3e128c:	e2844001 	add	r4, r4, #1	; 0x1
  3e1290:	e1570004 	cmp	r7, r4
  3e1294:	9affffeb 	bls	3e1248 <_ZN16PhysicAttributes15QueryAABBKdTreeEP10KDTreeNode+0x5c>
  3e1298:	e7983104 	ldr	r3, [r8, r4, lsl #2]
  3e129c:	e595600c 	ldr	r6, [r5, #12]
  3e12a0:	e7e22853 	ubfx	r2, r3, #16, #3
  3e12a4:	e595002c 	ldr	r0, [r5, #44]
  3e12a8:	e1a019a3 	lsr	r1, r3, #19
  3e12ac:	e58d300c 	str	r3, [sp, #12]
  3e12b0:	e1a0a282 	lsl	sl, r2, #5
  3e12b4:	e1ddc0bc 	ldrh	ip, [sp, #12]
  3e12b8:	e0811181 	add	r1, r1, r1, lsl #3
  3e12bc:	e04a2102 	sub	r2, sl, r2, lsl #2
  3e12c0:	e0861101 	add	r1, r6, r1, lsl #2
  3e12c4:	e1a0c0ac 	lsr	ip, ip, #1
  3e12c8:	e5911008 	ldr	r1, [r1, #8]
  3e12cc:	e7912002 	ldr	r2, [r1, r2]
  3e12d0:	e082c28c 	add	ip, r2, ip, lsl #5
  3e12d4:	e59c2014 	ldr	r2, [ip, #20]
  3e12d8:	e7d02082 	ldrb	r2, [r0, r2, lsl #1]
  3e12dc:	e2022006 	and	r2, r2, #6	; 0x6
  3e12e0:	e3520002 	cmp	r2, #2	; 0x2
  3e12e4:	1affffe8 	bne	3e128c <_ZN16PhysicAttributes15QueryAABBKdTreeEP10KDTreeNode+0xa0>
  3e12e8:	e799000b 	ldr	r0, [r9, fp]
  3e12ec:	e9900006 	ldmib	r0, {r1, r2}
  3e12f0:	e1510002 	cmp	r1, r2
  3e12f4:	0a000015 	beq	3e1350 <_ZN16PhysicAttributes15QueryAABBKdTreeEP10KDTreeNode+0x164>
  3e12f8:	e3510000 	cmp	r1, #0	; 0x0
  3e12fc:	15813000 	strne	r3, [r1]
  3e1300:	e799300b 	ldr	r3, [r9, fp]
  3e1304:	15901004 	ldrne	r1, [r0, #4]
  3e1308:	e2811004 	add	r1, r1, #4	; 0x4
  3e130c:	e5831004 	str	r1, [r3, #4]
  3e1310:	eaffffdd 	b	3e128c <_ZN16PhysicAttributes15QueryAABBKdTreeEP10KDTreeNode+0xa0>
  3e1314:	eeb47ae7 	fcmpes	s14, s15
  3e1318:	eef1fa10 	fmstat
  3e131c:	9a000004 	bls	3e1334 <_ZN16PhysicAttributes15QueryAABBKdTreeEP10KDTreeNode+0x148>
  3e1320:	e595000c 	ldr	r0, [r5, #12]
  3e1324:	ebffffb0 	bl	3e11ec <_ZN16PhysicAttributes15QueryAABBKdTreeEP10KDTreeNode>
  3e1328:	e5950008 	ldr	r0, [r5, #8]
  3e132c:	ebffffae 	bl	3e11ec <_ZN16PhysicAttributes15QueryAABBKdTreeEP10KDTreeNode>
  3e1330:	eaffffc4 	b	3e1248 <_ZN16PhysicAttributes15QueryAABBKdTreeEP10KDTreeNode+0x5c>
  3e1334:	e7962001 	ldr	r2, [r6, r1]
  3e1338:	e0823103 	add	r3, r2, r3, lsl #2
  3e133c:	ed937a03 	flds	s14, [r3, #12]
  3e1340:	eef47ac7 	fcmpes	s15, s14
  3e1344:	eef1fa10 	fmstat
  3e1348:	bafffff4 	blt	3e1320 <_ZN16PhysicAttributes15QueryAABBKdTreeEP10KDTreeNode+0x134>
  3e134c:	eafffff5 	b	3e1328 <_ZN16PhysicAttributes15QueryAABBKdTreeEP10KDTreeNode+0x13c>
  3e1350:	e59d2004 	ldr	r2, [sp, #4]
  3e1354:	eb0092a8 	bl	405dfc <_ZNSt6vectorI11TriangleUID13GameAllocatorIS0_EE13_M_insert_auxEN9__gnu_cxx17__normal_iteratorIPS0_S3_EERKS0_>
  3e1358:	eaffffcb 	b	3e128c <_ZN16PhysicAttributes15QueryAABBKdTreeEP10KDTreeNode+0xa0>
  3e135c:	00aa42a0 	.word	0x00aa42a0
  3e1360:	00004448 	.word	0x00004448
  3e1364:	000006f0 	.word	0x000006f0
  3e1368:	00004680 	.word	0x00004680
  3e136c:	00002c1c 	.word	0x00002c1c
