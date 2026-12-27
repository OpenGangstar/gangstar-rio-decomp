/* _ZN17GameObjectManagerD2Ev
 * GameObjectManager::~GameObjectManager()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 12832
 * Address: 0x005da0a0  Size: 0x480
 * Instruction mode: ARM
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:GameObjectManager; source candidate from embedded path
 * Source file candidate: GameObjectManager.cpp
 * Section: .text
 * Alias symbol indices: 12832
 * Status: analysis listing
 */

005da0a0 <_ZN17GameObjectManagerD2Ev>:
  5da0a0:	e92d47f0 	push	{r4, r5, r6, r7, r8, r9, sl, lr}
  5da0a4:	e59f8468 	ldr	r8, [pc, #1128]	; 5da514 <_ZN17GameObjectManagerD2Ev+0x474>
  5da0a8:	e59f3468 	ldr	r3, [pc, #1128]	; 5da518 <_ZN17GameObjectManagerD2Ev+0x478>
  5da0ac:	e1a07000 	mov	r7, r0
  5da0b0:	e08f8008 	add	r8, pc, r8
  5da0b4:	e59060d0 	ldr	r6, [r0, #208]
  5da0b8:	e590a0d4 	ldr	sl, [r0, #212]
  5da0bc:	e7983003 	ldr	r3, [r8, r3]
  5da0c0:	e156000a 	cmp	r6, sl
  5da0c4:	e2833008 	add	r3, r3, #8	; 0x8
  5da0c8:	e5803000 	str	r3, [r0]
  5da0cc:	0a000013 	beq	5da120 <_ZN17GameObjectManagerD2Ev+0x80>
  5da0d0:	e8960030 	ldm	r6, {r4, r5}
  5da0d4:	e1540005 	cmp	r4, r5
  5da0d8:	0a000008 	beq	5da100 <_ZN17GameObjectManagerD2Ev+0x60>
  5da0dc:	e5943000 	ldr	r3, [r4]
  5da0e0:	e3a01000 	mov	r1, #0	; 0x0
  5da0e4:	e284400c 	add	r4, r4, #12	; 0xc
  5da0e8:	e1530001 	cmp	r3, r1
  5da0ec:	e1a00003 	mov	r0, r3
  5da0f0:	0a000000 	beq	5da0f8 <_ZN17GameObjectManagerD2Ev+0x58>
  5da0f4:	ebf6c8a1 	bl	38c380 <_Z10CustomFreePvi>
  5da0f8:	e1550004 	cmp	r5, r4
  5da0fc:	1afffff6 	bne	5da0dc <_ZN17GameObjectManagerD2Ev+0x3c>
  5da100:	e5960000 	ldr	r0, [r6]
  5da104:	e3500000 	cmp	r0, #0	; 0x0
  5da108:	0a000001 	beq	5da114 <_ZN17GameObjectManagerD2Ev+0x74>
  5da10c:	e3a01000 	mov	r1, #0	; 0x0
  5da110:	ebf6c89a 	bl	38c380 <_Z10CustomFreePvi>
  5da114:	e286600c 	add	r6, r6, #12	; 0xc
  5da118:	e15a0006 	cmp	sl, r6
  5da11c:	1affffeb 	bne	5da0d0 <_ZN17GameObjectManagerD2Ev+0x30>
  5da120:	e59700d0 	ldr	r0, [r7, #208]
  5da124:	e3500000 	cmp	r0, #0	; 0x0
  5da128:	0a000001 	beq	5da134 <_ZN17GameObjectManagerD2Ev+0x94>
  5da12c:	e3a01000 	mov	r1, #0	; 0x0
  5da130:	ebf6c892 	bl	38c380 <_Z10CustomFreePvi>
  5da134:	e59740c0 	ldr	r4, [r7, #192]
  5da138:	e59760c4 	ldr	r6, [r7, #196]
  5da13c:	e1540006 	cmp	r4, r6
  5da140:	0a000026 	beq	5da1e0 <_ZN17GameObjectManagerD2Ev+0x140>
  5da144:	e59f33d0 	ldr	r3, [pc, #976]	; 5da51c <_ZN17GameObjectManagerD2Ev+0x47c>
  5da148:	e798a003 	ldr	sl, [r8, r3]
  5da14c:	e5940054 	ldr	r0, [r4, #84]
  5da150:	e3500000 	cmp	r0, #0	; 0x0
  5da154:	0a000001 	beq	5da160 <_ZN17GameObjectManagerD2Ev+0xc0>
  5da158:	e3a01000 	mov	r1, #0	; 0x0
  5da15c:	ebf6c887 	bl	38c380 <_Z10CustomFreePvi>
  5da160:	e5940040 	ldr	r0, [r4, #64]
  5da164:	e3500000 	cmp	r0, #0	; 0x0
  5da168:	0a000001 	beq	5da174 <_ZN17GameObjectManagerD2Ev+0xd4>
  5da16c:	e3a01000 	mov	r1, #0	; 0x0
  5da170:	ebf6c882 	bl	38c380 <_Z10CustomFreePvi>
  5da174:	e594002c 	ldr	r0, [r4, #44]
  5da178:	e3500000 	cmp	r0, #0	; 0x0
  5da17c:	0a000001 	beq	5da188 <_ZN17GameObjectManagerD2Ev+0xe8>
  5da180:	e3a01000 	mov	r1, #0	; 0x0
  5da184:	ebf6c87d 	bl	38c380 <_Z10CustomFreePvi>
  5da188:	e5940020 	ldr	r0, [r4, #32]
  5da18c:	e3500000 	cmp	r0, #0	; 0x0
  5da190:	0a000001 	beq	5da19c <_ZN17GameObjectManagerD2Ev+0xfc>
  5da194:	e3a01000 	mov	r1, #0	; 0x0
  5da198:	ebf6c878 	bl	38c380 <_Z10CustomFreePvi>
  5da19c:	e5940014 	ldr	r0, [r4, #20]
  5da1a0:	e3500000 	cmp	r0, #0	; 0x0
  5da1a4:	0a000001 	beq	5da1b0 <_ZN17GameObjectManagerD2Ev+0x110>
  5da1a8:	e3a01000 	mov	r1, #0	; 0x0
  5da1ac:	ebf6c873 	bl	38c380 <_Z10CustomFreePvi>
  5da1b0:	e5945010 	ldr	r5, [r4, #16]
  5da1b4:	e245500c 	sub	r5, r5, #12	; 0xc
  5da1b8:	e155000a 	cmp	r5, sl
  5da1bc:	1a00009e 	bne	5da43c <_ZN17GameObjectManagerD2Ev+0x39c>
  5da1c0:	e5940004 	ldr	r0, [r4, #4]
  5da1c4:	e3500000 	cmp	r0, #0	; 0x0
  5da1c8:	0a000001 	beq	5da1d4 <_ZN17GameObjectManagerD2Ev+0x134>
  5da1cc:	e3a01000 	mov	r1, #0	; 0x0
  5da1d0:	ebf6c86a 	bl	38c380 <_Z10CustomFreePvi>
  5da1d4:	e2844060 	add	r4, r4, #96	; 0x60
  5da1d8:	e1560004 	cmp	r6, r4
  5da1dc:	1affffda 	bne	5da14c <_ZN17GameObjectManagerD2Ev+0xac>
  5da1e0:	e59700c0 	ldr	r0, [r7, #192]
  5da1e4:	e3500000 	cmp	r0, #0	; 0x0
  5da1e8:	0a000001 	beq	5da1f4 <_ZN17GameObjectManagerD2Ev+0x154>
  5da1ec:	e3a01000 	mov	r1, #0	; 0x0
  5da1f0:	ebf6c862 	bl	38c380 <_Z10CustomFreePvi>
  5da1f4:	e59740b4 	ldr	r4, [r7, #180]
  5da1f8:	e59760b8 	ldr	r6, [r7, #184]
  5da1fc:	e1540006 	cmp	r4, r6
  5da200:	0a000026 	beq	5da2a0 <_ZN17GameObjectManagerD2Ev+0x200>
  5da204:	e59f3310 	ldr	r3, [pc, #784]	; 5da51c <_ZN17GameObjectManagerD2Ev+0x47c>
  5da208:	e798a003 	ldr	sl, [r8, r3]
  5da20c:	e5940054 	ldr	r0, [r4, #84]
  5da210:	e3500000 	cmp	r0, #0	; 0x0
  5da214:	0a000001 	beq	5da220 <_ZN17GameObjectManagerD2Ev+0x180>
  5da218:	e3a01000 	mov	r1, #0	; 0x0
  5da21c:	ebf6c857 	bl	38c380 <_Z10CustomFreePvi>
  5da220:	e5940040 	ldr	r0, [r4, #64]
  5da224:	e3500000 	cmp	r0, #0	; 0x0
  5da228:	0a000001 	beq	5da234 <_ZN17GameObjectManagerD2Ev+0x194>
  5da22c:	e3a01000 	mov	r1, #0	; 0x0
  5da230:	ebf6c852 	bl	38c380 <_Z10CustomFreePvi>
  5da234:	e594002c 	ldr	r0, [r4, #44]
  5da238:	e3500000 	cmp	r0, #0	; 0x0
  5da23c:	0a000001 	beq	5da248 <_ZN17GameObjectManagerD2Ev+0x1a8>
  5da240:	e3a01000 	mov	r1, #0	; 0x0
  5da244:	ebf6c84d 	bl	38c380 <_Z10CustomFreePvi>
  5da248:	e5940020 	ldr	r0, [r4, #32]
  5da24c:	e3500000 	cmp	r0, #0	; 0x0
  5da250:	0a000001 	beq	5da25c <_ZN17GameObjectManagerD2Ev+0x1bc>
  5da254:	e3a01000 	mov	r1, #0	; 0x0
  5da258:	ebf6c848 	bl	38c380 <_Z10CustomFreePvi>
  5da25c:	e5940014 	ldr	r0, [r4, #20]
  5da260:	e3500000 	cmp	r0, #0	; 0x0
  5da264:	0a000001 	beq	5da270 <_ZN17GameObjectManagerD2Ev+0x1d0>
  5da268:	e3a01000 	mov	r1, #0	; 0x0
  5da26c:	ebf6c843 	bl	38c380 <_Z10CustomFreePvi>
  5da270:	e5945010 	ldr	r5, [r4, #16]
  5da274:	e245500c 	sub	r5, r5, #12	; 0xc
  5da278:	e155000a 	cmp	r5, sl
  5da27c:	1a000077 	bne	5da460 <_ZN17GameObjectManagerD2Ev+0x3c0>
  5da280:	e5940004 	ldr	r0, [r4, #4]
  5da284:	e3500000 	cmp	r0, #0	; 0x0
  5da288:	0a000001 	beq	5da294 <_ZN17GameObjectManagerD2Ev+0x1f4>
  5da28c:	e3a01000 	mov	r1, #0	; 0x0
  5da290:	ebf6c83a 	bl	38c380 <_Z10CustomFreePvi>
  5da294:	e2844060 	add	r4, r4, #96	; 0x60
  5da298:	e1560004 	cmp	r6, r4
  5da29c:	1affffda 	bne	5da20c <_ZN17GameObjectManagerD2Ev+0x16c>
  5da2a0:	e59700b4 	ldr	r0, [r7, #180]
  5da2a4:	e3500000 	cmp	r0, #0	; 0x0
  5da2a8:	0a000001 	beq	5da2b4 <_ZN17GameObjectManagerD2Ev+0x214>
  5da2ac:	e3a01000 	mov	r1, #0	; 0x0
  5da2b0:	ebf6c832 	bl	38c380 <_Z10CustomFreePvi>
  5da2b4:	e59700a8 	ldr	r0, [r7, #168]
  5da2b8:	e3500000 	cmp	r0, #0	; 0x0
  5da2bc:	0a000001 	beq	5da2c8 <_ZN17GameObjectManagerD2Ev+0x228>
  5da2c0:	e3a01000 	mov	r1, #0	; 0x0
  5da2c4:	ebf6c82d 	bl	38c380 <_Z10CustomFreePvi>
  5da2c8:	e287009c 	add	r0, r7, #156	; 0x9c
  5da2cc:	e287404c 	add	r4, r7, #76	; 0x4c
  5da2d0:	eb0015bb 	bl	5df9c4 <_ZNSt6vectorIN17GameObjectManager5AliasE13GameAllocatorIS1_EED1Ev>
  5da2d4:	e597308c 	ldr	r3, [r7, #140]
  5da2d8:	e287008c 	add	r0, r7, #140	; 0x8c
  5da2dc:	e1a0e00f 	mov	lr, pc
  5da2e0:	e593f000 	ldr	pc, [r3]
  5da2e4:	e597307c 	ldr	r3, [r7, #124]
  5da2e8:	e287007c 	add	r0, r7, #124	; 0x7c
  5da2ec:	e1a0e00f 	mov	lr, pc
  5da2f0:	e593f000 	ldr	pc, [r3]
  5da2f4:	e597306c 	ldr	r3, [r7, #108]
  5da2f8:	e287006c 	add	r0, r7, #108	; 0x6c
  5da2fc:	e1a0e00f 	mov	lr, pc
  5da300:	e593f000 	ldr	pc, [r3]
  5da304:	e597305c 	ldr	r3, [r7, #92]
  5da308:	e287005c 	add	r0, r7, #92	; 0x5c
  5da30c:	e1a0e00f 	mov	lr, pc
  5da310:	e593f000 	ldr	pc, [r3]
  5da314:	e1a00004 	mov	r0, r4
  5da318:	e597304c 	ldr	r3, [r7, #76]
  5da31c:	e1a0e00f 	mov	lr, pc
  5da320:	e593f000 	ldr	pc, [r3]
  5da324:	e5970040 	ldr	r0, [r7, #64]
  5da328:	e3500000 	cmp	r0, #0	; 0x0
  5da32c:	0a000001 	beq	5da338 <_ZN17GameObjectManagerD2Ev+0x298>
  5da330:	e3a01000 	mov	r1, #0	; 0x0
  5da334:	ebf6c811 	bl	38c380 <_Z10CustomFreePvi>
  5da338:	e5970034 	ldr	r0, [r7, #52]
  5da33c:	e3500000 	cmp	r0, #0	; 0x0
  5da340:	0a000001 	beq	5da34c <_ZN17GameObjectManagerD2Ev+0x2ac>
  5da344:	e3a01000 	mov	r1, #0	; 0x0
  5da348:	ebf6c80c 	bl	38c380 <_Z10CustomFreePvi>
  5da34c:	e5970028 	ldr	r0, [r7, #40]
  5da350:	e3500000 	cmp	r0, #0	; 0x0
  5da354:	0a000001 	beq	5da360 <_ZN17GameObjectManagerD2Ev+0x2c0>
  5da358:	e3a01000 	mov	r1, #0	; 0x0
  5da35c:	ebf6c807 	bl	38c380 <_Z10CustomFreePvi>
  5da360:	e597001c 	ldr	r0, [r7, #28]
  5da364:	e3500000 	cmp	r0, #0	; 0x0
  5da368:	0a000001 	beq	5da374 <_ZN17GameObjectManagerD2Ev+0x2d4>
  5da36c:	e3a01000 	mov	r1, #0	; 0x0
  5da370:	ebf6c802 	bl	38c380 <_Z10CustomFreePvi>
  5da374:	e5974010 	ldr	r4, [r7, #16]
  5da378:	e5975014 	ldr	r5, [r7, #20]
  5da37c:	e1540005 	cmp	r4, r5
  5da380:	0a000004 	beq	5da398 <_ZN17GameObjectManagerD2Ev+0x2f8>
  5da384:	e1a00004 	mov	r0, r4
  5da388:	e2844038 	add	r4, r4, #56	; 0x38
  5da38c:	ebfffc00 	bl	5d9394 <_ZN12MetatypeInfoD1Ev>
  5da390:	e1550004 	cmp	r5, r4
  5da394:	1afffffa 	bne	5da384 <_ZN17GameObjectManagerD2Ev+0x2e4>
  5da398:	e5970010 	ldr	r0, [r7, #16]
  5da39c:	e3500000 	cmp	r0, #0	; 0x0
  5da3a0:	0a000001 	beq	5da3ac <_ZN17GameObjectManagerD2Ev+0x30c>
  5da3a4:	e3a01000 	mov	r1, #0	; 0x0
  5da3a8:	ebf6c7f4 	bl	38c380 <_Z10CustomFreePvi>
  5da3ac:	e9970410 	ldmib	r7, {r4, sl}
  5da3b0:	e154000a 	cmp	r4, sl
  5da3b4:	0a000019 	beq	5da420 <_ZN17GameObjectManagerD2Ev+0x380>
  5da3b8:	e59f315c 	ldr	r3, [pc, #348]	; 5da51c <_ZN17GameObjectManagerD2Ev+0x47c>
  5da3bc:	e7985003 	ldr	r5, [r8, r3]
  5da3c0:	e5946034 	ldr	r6, [r4, #52]
  5da3c4:	e246600c 	sub	r6, r6, #12	; 0xc
  5da3c8:	e1560005 	cmp	r6, r5
  5da3cc:	1a00002c 	bne	5da484 <_ZN17GameObjectManagerD2Ev+0x3e4>
  5da3d0:	e5946030 	ldr	r6, [r4, #48]
  5da3d4:	e246600c 	sub	r6, r6, #12	; 0xc
  5da3d8:	e1560005 	cmp	r6, r5
  5da3dc:	1a000031 	bne	5da4a8 <_ZN17GameObjectManagerD2Ev+0x408>
  5da3e0:	e5946028 	ldr	r6, [r4, #40]
  5da3e4:	e246600c 	sub	r6, r6, #12	; 0xc
  5da3e8:	e1560005 	cmp	r6, r5
  5da3ec:	1a000036 	bne	5da4cc <_ZN17GameObjectManagerD2Ev+0x42c>
  5da3f0:	e594000c 	ldr	r0, [r4, #12]
  5da3f4:	e3500000 	cmp	r0, #0	; 0x0
  5da3f8:	0a000001 	beq	5da404 <_ZN17GameObjectManagerD2Ev+0x364>
  5da3fc:	e3a01000 	mov	r1, #0	; 0x0
  5da400:	ebf6c7de 	bl	38c380 <_Z10CustomFreePvi>
  5da404:	e5946004 	ldr	r6, [r4, #4]
  5da408:	e246600c 	sub	r6, r6, #12	; 0xc
  5da40c:	e1560005 	cmp	r6, r5
  5da410:	1a000036 	bne	5da4f0 <_ZN17GameObjectManagerD2Ev+0x450>
  5da414:	e2844064 	add	r4, r4, #100	; 0x64
  5da418:	e15a0004 	cmp	sl, r4
  5da41c:	1affffe7 	bne	5da3c0 <_ZN17GameObjectManagerD2Ev+0x320>
  5da420:	e5970004 	ldr	r0, [r7, #4]
  5da424:	e3500000 	cmp	r0, #0	; 0x0
  5da428:	0a000001 	beq	5da434 <_ZN17GameObjectManagerD2Ev+0x394>
  5da42c:	e3a01000 	mov	r1, #0	; 0x0
  5da430:	ebf6c7d2 	bl	38c380 <_Z10CustomFreePvi>
  5da434:	e1a00007 	mov	r0, r7
  5da438:	e8bd87f0 	pop	{r4, r5, r6, r7, r8, r9, sl, pc}
  5da43c:	e2850008 	add	r0, r5, #8	; 0x8
  5da440:	e3e01000 	mvn	r1, #0	; 0x0
  5da444:	eb1aa6a5 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  5da448:	e3500000 	cmp	r0, #0	; 0x0
  5da44c:	caffff5b 	bgt	5da1c0 <_ZN17GameObjectManagerD2Ev+0x120>
  5da450:	e1a00005 	mov	r0, r5
  5da454:	e3a01000 	mov	r1, #0	; 0x0
  5da458:	ebf6c7c8 	bl	38c380 <_Z10CustomFreePvi>
  5da45c:	eaffff57 	b	5da1c0 <_ZN17GameObjectManagerD2Ev+0x120>
  5da460:	e2850008 	add	r0, r5, #8	; 0x8
  5da464:	e3e01000 	mvn	r1, #0	; 0x0
  5da468:	eb1aa69c 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  5da46c:	e3500000 	cmp	r0, #0	; 0x0
  5da470:	caffff82 	bgt	5da280 <_ZN17GameObjectManagerD2Ev+0x1e0>
  5da474:	e1a00005 	mov	r0, r5
  5da478:	e3a01000 	mov	r1, #0	; 0x0
  5da47c:	ebf6c7bf 	bl	38c380 <_Z10CustomFreePvi>
  5da480:	eaffff7e 	b	5da280 <_ZN17GameObjectManagerD2Ev+0x1e0>
  5da484:	e2860008 	add	r0, r6, #8	; 0x8
  5da488:	e3e01000 	mvn	r1, #0	; 0x0
  5da48c:	eb1aa693 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  5da490:	e3500000 	cmp	r0, #0	; 0x0
  5da494:	caffffcd 	bgt	5da3d0 <_ZN17GameObjectManagerD2Ev+0x330>
  5da498:	e1a00006 	mov	r0, r6
  5da49c:	e3a01000 	mov	r1, #0	; 0x0
  5da4a0:	ebf6c7b6 	bl	38c380 <_Z10CustomFreePvi>
  5da4a4:	eaffffc9 	b	5da3d0 <_ZN17GameObjectManagerD2Ev+0x330>
  5da4a8:	e2860008 	add	r0, r6, #8	; 0x8
  5da4ac:	e3e01000 	mvn	r1, #0	; 0x0
  5da4b0:	eb1aa68a 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  5da4b4:	e3500000 	cmp	r0, #0	; 0x0
  5da4b8:	caffffc8 	bgt	5da3e0 <_ZN17GameObjectManagerD2Ev+0x340>
  5da4bc:	e1a00006 	mov	r0, r6
  5da4c0:	e3a01000 	mov	r1, #0	; 0x0
  5da4c4:	ebf6c7ad 	bl	38c380 <_Z10CustomFreePvi>
  5da4c8:	eaffffc4 	b	5da3e0 <_ZN17GameObjectManagerD2Ev+0x340>
  5da4cc:	e2860008 	add	r0, r6, #8	; 0x8
  5da4d0:	e3e01000 	mvn	r1, #0	; 0x0
  5da4d4:	eb1aa681 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  5da4d8:	e3500000 	cmp	r0, #0	; 0x0
  5da4dc:	caffffc3 	bgt	5da3f0 <_ZN17GameObjectManagerD2Ev+0x350>
  5da4e0:	e1a00006 	mov	r0, r6
  5da4e4:	e3a01000 	mov	r1, #0	; 0x0
  5da4e8:	ebf6c7a4 	bl	38c380 <_Z10CustomFreePvi>
  5da4ec:	eaffffbf 	b	5da3f0 <_ZN17GameObjectManagerD2Ev+0x350>
  5da4f0:	e2860008 	add	r0, r6, #8	; 0x8
  5da4f4:	e3e01000 	mvn	r1, #0	; 0x0
  5da4f8:	eb1aa678 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  5da4fc:	e3500000 	cmp	r0, #0	; 0x0
  5da500:	caffffc3 	bgt	5da414 <_ZN17GameObjectManagerD2Ev+0x374>
  5da504:	e1a00006 	mov	r0, r6
  5da508:	e3a01000 	mov	r1, #0	; 0x0
  5da50c:	ebf6c79b 	bl	38c380 <_Z10CustomFreePvi>
  5da510:	eaffffbf 	b	5da414 <_ZN17GameObjectManagerD2Ev+0x374>
  5da514:	008ab3f4 	.word	0x008ab3f4
  5da518:	000022a0 	.word	0x000022a0
  5da51c:	000041b8 	.word	0x000041b8
