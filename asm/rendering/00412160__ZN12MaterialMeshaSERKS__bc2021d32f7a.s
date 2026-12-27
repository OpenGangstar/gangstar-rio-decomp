/* _ZN12MaterialMeshaSERKS_
 * MaterialMesh::operator=(MaterialMesh const&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 10462
 * Address: 0x00412160  Size: 0x414
 * Instruction mode: ARM
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:MaterialMesh
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 10462
 * Status: analysis listing
 */

00412160 <_ZN12MaterialMeshaSERKS_>:
  412160:	e1500001 	cmp	r0, r1
  412164:	e92d47f0 	push	{r4, r5, r6, r7, r8, r9, sl, lr}
  412168:	e1a05001 	mov	r5, r1
  41216c:	e1a04000 	mov	r4, r0
  412170:	0a000059 	beq	4122dc <_ZN12MaterialMeshaSERKS_+0x17c>
  412174:	e5916004 	ldr	r6, [r1, #4]
  412178:	e591a000 	ldr	sl, [r1]
  41217c:	e5902008 	ldr	r2, [r0, #8]
  412180:	e5903000 	ldr	r3, [r0]
  412184:	e06a7006 	rsb	r7, sl, r6
  412188:	e0633002 	rsb	r3, r3, r2
  41218c:	e1a072c7 	asr	r7, r7, #5
  412190:	e15702c3 	cmp	r7, r3, asr #5
  412194:	9a000054 	bls	4122ec <_ZN12MaterialMeshaSERKS_+0x18c>
  412198:	e3570000 	cmp	r7, #0	; 0x0
  41219c:	01a08007 	moveq	r8, r7
  4121a0:	1a0000ee 	bne	412560 <_ZN12MaterialMeshaSERKS_+0x400>
  4121a4:	e156000a 	cmp	r6, sl
  4121a8:	0a00001d 	beq	412224 <_ZN12MaterialMeshaSERKS_+0xc4>
  4121ac:	e1a0200a 	mov	r2, sl
  4121b0:	e1a03008 	mov	r3, r8
  4121b4:	e3530000 	cmp	r3, #0	; 0x0
  4121b8:	e1a00002 	mov	r0, r2
  4121bc:	e1a01003 	mov	r1, r3
  4121c0:	e282c00c 	add	ip, r2, #12	; 0xc
  4121c4:	0a000012 	beq	412214 <_ZN12MaterialMeshaSERKS_+0xb4>
  4121c8:	e490a004 	ldr	sl, [r0], #4
  4121cc:	e481a004 	str	sl, [r1], #4
  4121d0:	e592a004 	ldr	sl, [r2, #4]
  4121d4:	e583a004 	str	sl, [r3, #4]
  4121d8:	e5900004 	ldr	r0, [r0, #4]
  4121dc:	e5810004 	str	r0, [r1, #4]
  4121e0:	e89c0003 	ldm	ip, {r0, r1}
  4121e4:	e583000c 	str	r0, [r3, #12]
  4121e8:	e1c311b0 	strh	r1, [r3, #16]
  4121ec:	e5d21012 	ldrb	r1, [r2, #18]
  4121f0:	e5c31012 	strb	r1, [r3, #18]
  4121f4:	e5d21013 	ldrb	r1, [r2, #19]
  4121f8:	e5c31013 	strb	r1, [r3, #19]
  4121fc:	e5921014 	ldr	r1, [r2, #20]
  412200:	e5831014 	str	r1, [r3, #20]
  412204:	e5921018 	ldr	r1, [r2, #24]
  412208:	e5831018 	str	r1, [r3, #24]
  41220c:	e1d211bc 	ldrh	r1, [r2, #28]
  412210:	e1c311bc 	strh	r1, [r3, #28]
  412214:	e2822020 	add	r2, r2, #32	; 0x20
  412218:	e2833020 	add	r3, r3, #32	; 0x20
  41221c:	e1560002 	cmp	r6, r2
  412220:	1affffe3 	bne	4121b4 <_ZN12MaterialMeshaSERKS_+0x54>
  412224:	e5940000 	ldr	r0, [r4]
  412228:	e3500000 	cmp	r0, #0	; 0x0
  41222c:	0a000001 	beq	412238 <_ZN12MaterialMeshaSERKS_+0xd8>
  412230:	e3a01000 	mov	r1, #0	; 0x0
  412234:	ebfde851 	bl	38c380 <_Z10CustomFreePvi>
  412238:	e0887007 	add	r7, r8, r7
  41223c:	e5848000 	str	r8, [r4]
  412240:	e5847008 	str	r7, [r4, #8]
  412244:	e1540005 	cmp	r4, r5
  412248:	e5847004 	str	r7, [r4, #4]
  41224c:	0a000022 	beq	4122dc <_ZN12MaterialMeshaSERKS_+0x17c>
  412250:	e595a010 	ldr	sl, [r5, #16]
  412254:	e595800c 	ldr	r8, [r5, #12]
  412258:	e594200c 	ldr	r2, [r4, #12]
  41225c:	e5943014 	ldr	r3, [r4, #20]
  412260:	e068600a 	rsb	r6, r8, sl
  412264:	e0623003 	rsb	r3, r2, r3
  412268:	e1a060c6 	asr	r6, r6, #1
  41226c:	e15600c3 	cmp	r6, r3, asr #1
  412270:	9a000043 	bls	412384 <_ZN12MaterialMeshaSERKS_+0x224>
  412274:	e3560000 	cmp	r6, #0	; 0x0
  412278:	01a07006 	moveq	r7, r6
  41227c:	1a0000b2 	bne	41254c <_ZN12MaterialMeshaSERKS_+0x3ec>
  412280:	e15a0008 	cmp	sl, r8
  412284:	0a00000b 	beq	4122b8 <_ZN12MaterialMeshaSERKS_+0x158>
  412288:	e2881002 	add	r1, r8, #2	; 0x2
  41228c:	e3a03000 	mov	r3, #0	; 0x0
  412290:	e061100a 	rsb	r1, r1, sl
  412294:	e3c11001 	bic	r1, r1, #1	; 0x1
  412298:	e2811002 	add	r1, r1, #2	; 0x2
  41229c:	e0872003 	add	r2, r7, r3
  4122a0:	e3520000 	cmp	r2, #0	; 0x0
  4122a4:	119820b3 	ldrhne	r2, [r8, r3]
  4122a8:	118720b3 	strhne	r2, [r7, r3]
  4122ac:	e2833002 	add	r3, r3, #2	; 0x2
  4122b0:	e1530001 	cmp	r3, r1
  4122b4:	1afffff8 	bne	41229c <_ZN12MaterialMeshaSERKS_+0x13c>
  4122b8:	e594000c 	ldr	r0, [r4, #12]
  4122bc:	e3500000 	cmp	r0, #0	; 0x0
  4122c0:	0a000001 	beq	4122cc <_ZN12MaterialMeshaSERKS_+0x16c>
  4122c4:	e3a01000 	mov	r1, #0	; 0x0
  4122c8:	ebfde82c 	bl	38c380 <_Z10CustomFreePvi>
  4122cc:	e0876006 	add	r6, r7, r6
  4122d0:	e584700c 	str	r7, [r4, #12]
  4122d4:	e5846014 	str	r6, [r4, #20]
  4122d8:	e5846010 	str	r6, [r4, #16]
  4122dc:	e5d53018 	ldrb	r3, [r5, #24]
  4122e0:	e1a00004 	mov	r0, r4
  4122e4:	e5c43018 	strb	r3, [r4, #24]
  4122e8:	e8bd87f0 	pop	{r4, r5, r6, r7, r8, r9, sl, pc}
  4122ec:	ebff8fbe 	bl	3f61ec <_ZNKSt6vectorI8Neighbor13GameAllocatorIS0_EE4sizeEv>
  4122f0:	e1500007 	cmp	r0, r7
  4122f4:	3a00004d 	bcc	412430 <_ZN12MaterialMeshaSERKS_+0x2d0>
  4122f8:	e8951004 	ldm	r5, {r2, ip}
  4122fc:	e5943000 	ldr	r3, [r4]
  412300:	e062c00c 	rsb	ip, r2, ip
  412304:	e1a0c2cc 	asr	ip, ip, #5
  412308:	e35c0000 	cmp	ip, #0	; 0x0
  41230c:	da00001a 	ble	41237c <_ZN12MaterialMeshaSERKS_+0x21c>
  412310:	e1a00002 	mov	r0, r2
  412314:	e1a01003 	mov	r1, r3
  412318:	e282600c 	add	r6, r2, #12	; 0xc
  41231c:	e25cc001 	subs	ip, ip, #1	; 0x1
  412320:	e4908004 	ldr	r8, [r0], #4
  412324:	e4818004 	str	r8, [r1], #4
  412328:	e5928004 	ldr	r8, [r2, #4]
  41232c:	e5838004 	str	r8, [r3, #4]
  412330:	e5900004 	ldr	r0, [r0, #4]
  412334:	e5810004 	str	r0, [r1, #4]
  412338:	e8960003 	ldm	r6, {r0, r1}
  41233c:	e583000c 	str	r0, [r3, #12]
  412340:	e1c311b0 	strh	r1, [r3, #16]
  412344:	e5d21012 	ldrb	r1, [r2, #18]
  412348:	e5c31012 	strb	r1, [r3, #18]
  41234c:	e5d21013 	ldrb	r1, [r2, #19]
  412350:	e5c31013 	strb	r1, [r3, #19]
  412354:	e5921014 	ldr	r1, [r2, #20]
  412358:	e5831014 	str	r1, [r3, #20]
  41235c:	e5921018 	ldr	r1, [r2, #24]
  412360:	e5831018 	str	r1, [r3, #24]
  412364:	e1d211bc 	ldrh	r1, [r2, #28]
  412368:	e2822020 	add	r2, r2, #32	; 0x20
  41236c:	e1c311bc 	strh	r1, [r3, #28]
  412370:	e2833020 	add	r3, r3, #32	; 0x20
  412374:	1affffe5 	bne	412310 <_ZN12MaterialMeshaSERKS_+0x1b0>
  412378:	e5943000 	ldr	r3, [r4]
  41237c:	e0837287 	add	r7, r3, r7, lsl #5
  412380:	eaffffaf 	b	412244 <_ZN12MaterialMeshaSERKS_+0xe4>
  412384:	e5941010 	ldr	r1, [r4, #16]
  412388:	e0621001 	rsb	r1, r2, r1
  41238c:	e1a010c1 	asr	r1, r1, #1
  412390:	e1560001 	cmp	r6, r1
  412394:	8a00000b 	bhi	4123c8 <_ZN12MaterialMeshaSERKS_+0x268>
  412398:	e1a00008 	mov	r0, r8
  41239c:	e1a0100a 	mov	r1, sl
  4123a0:	eb00036d 	bl	41315c <_ZNSt11__copy_moveILb0ELb1ESt26random_access_iterator_tagE8__copy_mItEEPT_PKS3_S6_S4_>
  4123a4:	e5943010 	ldr	r3, [r4, #16]
  4123a8:	e1530000 	cmp	r3, r0
  4123ac:	0594300c 	ldreq	r3, [r4, #12]
  4123b0:	00836086 	addeq	r6, r3, r6, lsl #1
  4123b4:	0affffc7 	beq	4122d8 <_ZN12MaterialMeshaSERKS_+0x178>
  4123b8:	e594300c 	ldr	r3, [r4, #12]
  4123bc:	e0836086 	add	r6, r3, r6, lsl #1
  4123c0:	e5846010 	str	r6, [r4, #16]
  4123c4:	eaffffc4 	b	4122dc <_ZN12MaterialMeshaSERKS_+0x17c>
  4123c8:	e0881081 	add	r1, r8, r1, lsl #1
  4123cc:	e1a00008 	mov	r0, r8
  4123d0:	eb000361 	bl	41315c <_ZNSt11__copy_moveILb0ELb1ESt26random_access_iterator_tagE8__copy_mItEEPT_PKS3_S6_S4_>
  4123d4:	e5942010 	ldr	r2, [r4, #16]
  4123d8:	e594300c 	ldr	r3, [r4, #12]
  4123dc:	e595c00c 	ldr	ip, [r5, #12]
  4123e0:	e0630002 	rsb	r0, r3, r2
  4123e4:	e5951010 	ldr	r1, [r5, #16]
  4123e8:	e3c00001 	bic	r0, r0, #1	; 0x1
  4123ec:	e08cc000 	add	ip, ip, r0
  4123f0:	e15c0001 	cmp	ip, r1
  4123f4:	0afffff0 	beq	4123bc <_ZN12MaterialMeshaSERKS_+0x25c>
  4123f8:	e28c0002 	add	r0, ip, #2	; 0x2
  4123fc:	e3a03000 	mov	r3, #0	; 0x0
  412400:	e0601001 	rsb	r1, r0, r1
  412404:	e3c10001 	bic	r0, r1, #1	; 0x1
  412408:	e2800002 	add	r0, r0, #2	; 0x2
  41240c:	e0821003 	add	r1, r2, r3
  412410:	e3510000 	cmp	r1, #0	; 0x0
  412414:	119c10b3 	ldrhne	r1, [ip, r3]
  412418:	118210b3 	strhne	r1, [r2, r3]
  41241c:	e2833002 	add	r3, r3, #2	; 0x2
  412420:	e1530000 	cmp	r3, r0
  412424:	1afffff8 	bne	41240c <_ZN12MaterialMeshaSERKS_+0x2ac>
  412428:	e594300c 	ldr	r3, [r4, #12]
  41242c:	eaffffe2 	b	4123bc <_ZN12MaterialMeshaSERKS_+0x25c>
  412430:	e1a00004 	mov	r0, r4
  412434:	e5956000 	ldr	r6, [r5]
  412438:	ebff8f6b 	bl	3f61ec <_ZNKSt6vectorI8Neighbor13GameAllocatorIS0_EE4sizeEv>
  41243c:	e5943000 	ldr	r3, [r4]
  412440:	e7ba2050 	sbfx	r2, r0, #0, #27
  412444:	e3520000 	cmp	r2, #0	; 0x0
  412448:	da000019 	ble	4124b4 <_ZN12MaterialMeshaSERKS_+0x354>
  41244c:	e1a00006 	mov	r0, r6
  412450:	e1a01003 	mov	r1, r3
  412454:	e286c00c 	add	ip, r6, #12	; 0xc
  412458:	e2522001 	subs	r2, r2, #1	; 0x1
  41245c:	e490e004 	ldr	lr, [r0], #4
  412460:	e481e004 	str	lr, [r1], #4
  412464:	e596e004 	ldr	lr, [r6, #4]
  412468:	e583e004 	str	lr, [r3, #4]
  41246c:	e5900004 	ldr	r0, [r0, #4]
  412470:	e5810004 	str	r0, [r1, #4]
  412474:	e89c0003 	ldm	ip, {r0, r1}
  412478:	e583000c 	str	r0, [r3, #12]
  41247c:	e1c311b0 	strh	r1, [r3, #16]
  412480:	e5d61012 	ldrb	r1, [r6, #18]
  412484:	e5c31012 	strb	r1, [r3, #18]
  412488:	e5d61013 	ldrb	r1, [r6, #19]
  41248c:	e5c31013 	strb	r1, [r3, #19]
  412490:	e5961014 	ldr	r1, [r6, #20]
  412494:	e5831014 	str	r1, [r3, #20]
  412498:	e5961018 	ldr	r1, [r6, #24]
  41249c:	e5831018 	str	r1, [r3, #24]
  4124a0:	e1d611bc 	ldrh	r1, [r6, #28]
  4124a4:	e2866020 	add	r6, r6, #32	; 0x20
  4124a8:	e1c311bc 	strh	r1, [r3, #28]
  4124ac:	e2833020 	add	r3, r3, #32	; 0x20
  4124b0:	1affffe5 	bne	41244c <_ZN12MaterialMeshaSERKS_+0x2ec>
  4124b4:	e1a00004 	mov	r0, r4
  4124b8:	e5956000 	ldr	r6, [r5]
  4124bc:	ebff8f4a 	bl	3f61ec <_ZNKSt6vectorI8Neighbor13GameAllocatorIS0_EE4sizeEv>
  4124c0:	e595c004 	ldr	ip, [r5, #4]
  4124c4:	e5943004 	ldr	r3, [r4, #4]
  4124c8:	e0862280 	add	r2, r6, r0, lsl #5
  4124cc:	e152000c 	cmp	r2, ip
  4124d0:	0affffa8 	beq	412378 <_ZN12MaterialMeshaSERKS_+0x218>
  4124d4:	e3530000 	cmp	r3, #0	; 0x0
  4124d8:	e1a00002 	mov	r0, r2
  4124dc:	e1a01003 	mov	r1, r3
  4124e0:	e282600c 	add	r6, r2, #12	; 0xc
  4124e4:	0a000012 	beq	412534 <_ZN12MaterialMeshaSERKS_+0x3d4>
  4124e8:	e4908004 	ldr	r8, [r0], #4
  4124ec:	e4818004 	str	r8, [r1], #4
  4124f0:	e5928004 	ldr	r8, [r2, #4]
  4124f4:	e5838004 	str	r8, [r3, #4]
  4124f8:	e5900004 	ldr	r0, [r0, #4]
  4124fc:	e5810004 	str	r0, [r1, #4]
  412500:	e8960003 	ldm	r6, {r0, r1}
  412504:	e583000c 	str	r0, [r3, #12]
  412508:	e1c311b0 	strh	r1, [r3, #16]
  41250c:	e5d21012 	ldrb	r1, [r2, #18]
  412510:	e5c31012 	strb	r1, [r3, #18]
  412514:	e5d21013 	ldrb	r1, [r2, #19]
  412518:	e5c31013 	strb	r1, [r3, #19]
  41251c:	e5921014 	ldr	r1, [r2, #20]
  412520:	e5831014 	str	r1, [r3, #20]
  412524:	e5921018 	ldr	r1, [r2, #24]
  412528:	e5831018 	str	r1, [r3, #24]
  41252c:	e1d211bc 	ldrh	r1, [r2, #28]
  412530:	e1c311bc 	strh	r1, [r3, #28]
  412534:	e2822020 	add	r2, r2, #32	; 0x20
  412538:	e2833020 	add	r3, r3, #32	; 0x20
  41253c:	e15c0002 	cmp	ip, r2
  412540:	1affffe3 	bne	4124d4 <_ZN12MaterialMeshaSERKS_+0x374>
  412544:	e5943000 	ldr	r3, [r4]
  412548:	eaffff8b 	b	41237c <_ZN12MaterialMeshaSERKS_+0x21c>
  41254c:	e1a06086 	lsl	r6, r6, #1
  412550:	e1a00006 	mov	r0, r6
  412554:	ebfde783 	bl	38c368 <_Z11CustomAllocj>
  412558:	e1a07000 	mov	r7, r0
  41255c:	eaffff47 	b	412280 <_ZN12MaterialMeshaSERKS_+0x120>
  412560:	e1a07287 	lsl	r7, r7, #5
  412564:	e1a00007 	mov	r0, r7
  412568:	ebfde77e 	bl	38c368 <_Z11CustomAllocj>
  41256c:	e1a08000 	mov	r8, r0
  412570:	eaffff0b 	b	4121a4 <_ZN12MaterialMeshaSERKS_+0x44>
