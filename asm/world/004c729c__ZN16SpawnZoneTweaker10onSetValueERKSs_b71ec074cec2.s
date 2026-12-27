/* _ZN16SpawnZoneTweaker10onSetValueERKSs
 * SpawnZoneTweaker::onSetValue(std::basic_string<char, std::char_traits<char>, std::allocator<char> > const&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 21468
 * Address: 0x004c729c  Size: 0x1d0
 * Instruction mode: ARM
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:SpawnZoneTweaker
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 21468
 * Status: analysis listing
 */

004c729c <_ZN16SpawnZoneTweaker10onSetValueERKSs>:
  4c729c:	e92d4070 	push	{r4, r5, r6, lr}
  4c72a0:	e1a05001 	mov	r5, r1
  4c72a4:	e1a06000 	mov	r6, r0
  4c72a8:	e1a00001 	mov	r0, r1
  4c72ac:	e59f11a0 	ldr	r1, [pc, #416]	; 4c7454 <_ZN16SpawnZoneTweaker10onSetValueERKSs+0x1b8>
  4c72b0:	e24dd010 	sub	sp, sp, #16	; 0x10
  4c72b4:	e08f1001 	add	r1, pc, r1
  4c72b8:	eb1e9cf2 	bl	c6e688 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x3654c>
  4c72bc:	e2504000 	subs	r4, r0, #0	; 0x0
  4c72c0:	1a000019 	bne	4c732c <_ZN16SpawnZoneTweaker10onSetValueERKSs+0x90>
  4c72c4:	e5960058 	ldr	r0, [r6, #88]
  4c72c8:	e28d1004 	add	r1, sp, #4	; 0x4
  4c72cc:	e58d4004 	str	r4, [sp, #4]
  4c72d0:	e58d4008 	str	r4, [sp, #8]
  4c72d4:	e58d400c 	str	r4, [sp, #12]
  4c72d8:	ebffdb38 	bl	4bdfc0 <_ZN8SpawnMgr16GetAllSpawnZonesERSt6vectorIP9SpawnZone13GameAllocatorIS2_EE>
  4c72dc:	e99d0009 	ldmib	sp, {r0, r3}
  4c72e0:	e0603003 	rsb	r3, r0, r3
  4c72e4:	e1b03123 	lsrs	r3, r3, #2
  4c72e8:	0a000009 	beq	4c7314 <_ZN16SpawnZoneTweaker10onSetValueERKSs+0x78>
  4c72ec:	e1a03004 	mov	r3, r4
  4c72f0:	e1a01004 	mov	r1, r4
  4c72f4:	e7902104 	ldr	r2, [r0, r4, lsl #2]
  4c72f8:	e2833001 	add	r3, r3, #1	; 0x1
  4c72fc:	e1a04003 	mov	r4, r3
  4c7300:	e5c210e4 	strb	r1, [r2, #228]
  4c7304:	e99d0005 	ldmib	sp, {r0, r2}
  4c7308:	e0602002 	rsb	r2, r0, r2
  4c730c:	e1530142 	cmp	r3, r2, asr #2
  4c7310:	3afffff7 	bcc	4c72f4 <_ZN16SpawnZoneTweaker10onSetValueERKSs+0x58>
  4c7314:	e3500000 	cmp	r0, #0	; 0x0
  4c7318:	0a000001 	beq	4c7324 <_ZN16SpawnZoneTweaker10onSetValueERKSs+0x88>
  4c731c:	e3a01000 	mov	r1, #0	; 0x0
  4c7320:	ebfb1416 	bl	38c380 <_Z10CustomFreePvi>
  4c7324:	e28dd010 	add	sp, sp, #16	; 0x10
  4c7328:	e8bd8070 	pop	{r4, r5, r6, pc}
  4c732c:	e59f1124 	ldr	r1, [pc, #292]	; 4c7458 <_ZN16SpawnZoneTweaker10onSetValueERKSs+0x1bc>
  4c7330:	e1a00005 	mov	r0, r5
  4c7334:	e08f1001 	add	r1, pc, r1
  4c7338:	eb1e9cd2 	bl	c6e688 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x3654c>
  4c733c:	e2504000 	subs	r4, r0, #0	; 0x0
  4c7340:	1a000014 	bne	4c7398 <_ZN16SpawnZoneTweaker10onSetValueERKSs+0xfc>
  4c7344:	e5960058 	ldr	r0, [r6, #88]
  4c7348:	e28d1004 	add	r1, sp, #4	; 0x4
  4c734c:	e58d4004 	str	r4, [sp, #4]
  4c7350:	e58d4008 	str	r4, [sp, #8]
  4c7354:	e58d400c 	str	r4, [sp, #12]
  4c7358:	ebffdb18 	bl	4bdfc0 <_ZN8SpawnMgr16GetAllSpawnZonesERSt6vectorIP9SpawnZone13GameAllocatorIS2_EE>
  4c735c:	e99d0009 	ldmib	sp, {r0, r3}
  4c7360:	e0603003 	rsb	r3, r0, r3
  4c7364:	e1b03123 	lsrs	r3, r3, #2
  4c7368:	0affffe9 	beq	4c7314 <_ZN16SpawnZoneTweaker10onSetValueERKSs+0x78>
  4c736c:	e3a01001 	mov	r1, #1	; 0x1
  4c7370:	e1a03004 	mov	r3, r4
  4c7374:	e7902104 	ldr	r2, [r0, r4, lsl #2]
  4c7378:	e2833001 	add	r3, r3, #1	; 0x1
  4c737c:	e1a04003 	mov	r4, r3
  4c7380:	e5c210e4 	strb	r1, [r2, #228]
  4c7384:	e99d0005 	ldmib	sp, {r0, r2}
  4c7388:	e0602002 	rsb	r2, r0, r2
  4c738c:	e1530142 	cmp	r3, r2, asr #2
  4c7390:	3afffff7 	bcc	4c7374 <_ZN16SpawnZoneTweaker10onSetValueERKSs+0xd8>
  4c7394:	eaffffde 	b	4c7314 <_ZN16SpawnZoneTweaker10onSetValueERKSs+0x78>
  4c7398:	e59f10bc 	ldr	r1, [pc, #188]	; 4c745c <_ZN16SpawnZoneTweaker10onSetValueERKSs+0x1c0>
  4c739c:	e1a00005 	mov	r0, r5
  4c73a0:	e08f1001 	add	r1, pc, r1
  4c73a4:	eb1e9cb7 	bl	c6e688 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x3654c>
  4c73a8:	e2504000 	subs	r4, r0, #0	; 0x0
  4c73ac:	1a000011 	bne	4c73f8 <_ZN16SpawnZoneTweaker10onSetValueERKSs+0x15c>
  4c73b0:	e5960058 	ldr	r0, [r6, #88]
  4c73b4:	e28d1004 	add	r1, sp, #4	; 0x4
  4c73b8:	e58d4004 	str	r4, [sp, #4]
  4c73bc:	e58d4008 	str	r4, [sp, #8]
  4c73c0:	e58d400c 	str	r4, [sp, #12]
  4c73c4:	ebffdafd 	bl	4bdfc0 <_ZN8SpawnMgr16GetAllSpawnZonesERSt6vectorIP9SpawnZone13GameAllocatorIS2_EE>
  4c73c8:	e59f3090 	ldr	r3, [pc, #144]	; 4c7460 <_ZN16SpawnZoneTweaker10onSetValueERKSs+0x1c4>
  4c73cc:	e79f3003 	ldr	r3, [pc, r3]
  4c73d0:	e5932000 	ldr	r2, [r3]
  4c73d4:	e59d3004 	ldr	r3, [sp, #4]
  4c73d8:	e7933102 	ldr	r3, [r3, r2, lsl #2]
  4c73dc:	e5c340e4 	strb	r4, [r3, #228]
  4c73e0:	e59d0004 	ldr	r0, [sp, #4]
  4c73e4:	e3500000 	cmp	r0, #0	; 0x0
  4c73e8:	0affffcd 	beq	4c7324 <_ZN16SpawnZoneTweaker10onSetValueERKSs+0x88>
  4c73ec:	e1a01004 	mov	r1, r4
  4c73f0:	ebfb13e2 	bl	38c380 <_Z10CustomFreePvi>
  4c73f4:	eaffffca 	b	4c7324 <_ZN16SpawnZoneTweaker10onSetValueERKSs+0x88>
  4c73f8:	e59f1064 	ldr	r1, [pc, #100]	; 4c7464 <_ZN16SpawnZoneTweaker10onSetValueERKSs+0x1c8>
  4c73fc:	e1a00005 	mov	r0, r5
  4c7400:	e08f1001 	add	r1, pc, r1
  4c7404:	eb1e9c9f 	bl	c6e688 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x3654c>
  4c7408:	e2504000 	subs	r4, r0, #0	; 0x0
  4c740c:	1affffc4 	bne	4c7324 <_ZN16SpawnZoneTweaker10onSetValueERKSs+0x88>
  4c7410:	e5960058 	ldr	r0, [r6, #88]
  4c7414:	e28d1004 	add	r1, sp, #4	; 0x4
  4c7418:	e58d4004 	str	r4, [sp, #4]
  4c741c:	e58d4008 	str	r4, [sp, #8]
  4c7420:	e58d400c 	str	r4, [sp, #12]
  4c7424:	ebffdae5 	bl	4bdfc0 <_ZN8SpawnMgr16GetAllSpawnZonesERSt6vectorIP9SpawnZone13GameAllocatorIS2_EE>
  4c7428:	e59f3038 	ldr	r3, [pc, #56]	; 4c7468 <_ZN16SpawnZoneTweaker10onSetValueERKSs+0x1cc>
  4c742c:	e79f3003 	ldr	r3, [pc, r3]
  4c7430:	e5932000 	ldr	r2, [r3]
  4c7434:	e59d3004 	ldr	r3, [sp, #4]
  4c7438:	e7933102 	ldr	r3, [r3, r2, lsl #2]
  4c743c:	e3a02001 	mov	r2, #1	; 0x1
  4c7440:	e5c320e4 	strb	r2, [r3, #228]
  4c7444:	e59d0004 	ldr	r0, [sp, #4]
  4c7448:	e3500000 	cmp	r0, #0	; 0x0
  4c744c:	1affffe6 	bne	4c73ec <_ZN16SpawnZoneTweaker10onSetValueERKSs+0x150>
  4c7450:	eaffffb3 	b	4c7324 <_ZN16SpawnZoneTweaker10onSetValueERKSs+0x88>
  4c7454:	00873f84 	.word	0x00873f84
  4c7458:	00873f1c 	.word	0x00873f1c
  4c745c:	00873e20 	.word	0x00873e20
  4c7460:	009c0b10 	.word	0x009c0b10
  4c7464:	00873dd8 	.word	0x00873dd8
  4c7468:	009c0ab0 	.word	0x009c0ab0
