/* _ZN4Pool6extendEi
 * Pool::extend(int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 12780
 * Address: 0x003e518c  Size: 0x404
 * Instruction mode: ARM
 * Gameplay area: core
 * Component: unassigned
 * Attribution evidence: symbol scope:Pool
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 12780
 * Status: analysis listing
 */

003e518c <_ZN4Pool6extendEi>:
  3e518c:	e92d4ff0 	push	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
  3e5190:	e1a04000 	mov	r4, r0
  3e5194:	e2807024 	add	r7, r0, #36	; 0x24
  3e5198:	e24dd034 	sub	sp, sp, #52	; 0x34
  3e519c:	e1a00007 	mov	r0, r7
  3e51a0:	e1a09001 	mov	r9, r1
  3e51a4:	eb145826 	bl	8fb244 <_ZN3glf5Mutex4LockEv>
  3e51a8:	e5943014 	ldr	r3, [r4, #20]
  3e51ac:	e59f83cc 	ldr	r8, [pc, #972]	; 3e5580 <_ZN4Pool6extendEi+0x3f4>
  3e51b0:	e0633009 	rsb	r3, r3, r9
  3e51b4:	e3530000 	cmp	r3, #0	; 0x0
  3e51b8:	e08f8008 	add	r8, pc, r8
  3e51bc:	da000007 	ble	3e51e0 <_ZN4Pool6extendEi+0x54>
  3e51c0:	e594201c 	ldr	r2, [r4, #28]
  3e51c4:	e5943018 	ldr	r3, [r4, #24]
  3e51c8:	e0633002 	rsb	r3, r3, r2
  3e51cc:	e1a03143 	asr	r3, r3, #2
  3e51d0:	e58d301c 	str	r3, [sp, #28]
  3e51d4:	e1590003 	cmp	r9, r3
  3e51d8:	d5849014 	strle	r9, [r4, #20]
  3e51dc:	ca000003 	bgt	3e51f0 <_ZN4Pool6extendEi+0x64>
  3e51e0:	e1a00007 	mov	r0, r7
  3e51e4:	eb14581e 	bl	8fb264 <_ZN3glf5Mutex6UnlockEv>
  3e51e8:	e28dd034 	add	sp, sp, #52	; 0x34
  3e51ec:	e8bd8ff0 	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
  3e51f0:	e59f138c 	ldr	r1, [pc, #908]	; 3e5584 <_ZN4Pool6extendEi+0x3f8>
  3e51f4:	e2842018 	add	r2, r4, #24	; 0x18
  3e51f8:	e58d2020 	str	r2, [sp, #32]
  3e51fc:	e3073abc 	movw	r3, #31420	; 0x7abc
  3e5200:	e3403001 	movt	r3, #1	; 0x1
  3e5204:	e3a06000 	mov	r6, #0	; 0x0
  3e5208:	e58d1010 	str	r1, [sp, #16]
  3e520c:	e28d102c 	add	r1, sp, #44	; 0x2c
  3e5210:	e58d1014 	str	r1, [sp, #20]
  3e5214:	e1a0a008 	mov	sl, r8
  3e5218:	e59d1010 	ldr	r1, [sp, #16]
  3e521c:	e7982001 	ldr	r2, [r8, r1]
  3e5220:	e5922000 	ldr	r2, [r2]
  3e5224:	e7923003 	ldr	r3, [r2, r3]
  3e5228:	e593301c 	ldr	r3, [r3, #28]
  3e522c:	e1a00003 	mov	r0, r3
  3e5230:	e5933000 	ldr	r3, [r3]
  3e5234:	e1a0e00f 	mov	lr, pc
  3e5238:	e593f00c 	ldr	pc, [r3, #12]
  3e523c:	e59f3344 	ldr	r3, [pc, #836]	; 3e5588 <_ZN4Pool6extendEi+0x3fc>
  3e5240:	e08f3003 	add	r3, pc, r3
  3e5244:	e58d3024 	str	r3, [sp, #36]
  3e5248:	e59f333c 	ldr	r3, [pc, #828]	; 3e558c <_ZN4Pool6extendEi+0x400>
  3e524c:	e08f3003 	add	r3, pc, r3
  3e5250:	e58d3018 	str	r3, [sp, #24]
  3e5254:	e584000c 	str	r0, [r4, #12]
  3e5258:	e5943014 	ldr	r3, [r4, #20]
  3e525c:	e1590003 	cmp	r9, r3
  3e5260:	da00005f 	ble	3e53e4 <_ZN4Pool6extendEi+0x258>
  3e5264:	e1a00007 	mov	r0, r7
  3e5268:	eb1457fd 	bl	8fb264 <_ZN3glf5Mutex6UnlockEv>
  3e526c:	e59d0014 	ldr	r0, [sp, #20]
  3e5270:	e5941000 	ldr	r1, [r4]
  3e5274:	e3a02001 	mov	r2, #1	; 0x1
  3e5278:	e5943004 	ldr	r3, [r4, #4]
  3e527c:	ebfeafbf 	bl	391180 <_Z14ConstructScenePKcbPN6glitch7collada15CColladaFactoryE>
  3e5280:	e59d502c 	ldr	r5, [sp, #44]
  3e5284:	e3550000 	cmp	r5, #0	; 0x0
  3e5288:	0a00000c 	beq	3e52c0 <_ZN4Pool6extendEi+0x134>
  3e528c:	e5953000 	ldr	r3, [r5]
  3e5290:	e3a01001 	mov	r1, #1	; 0x1
  3e5294:	e513000c 	ldr	r0, [r3, #-12]
  3e5298:	e2800004 	add	r0, r0, #4	; 0x4
  3e529c:	e0850000 	add	r0, r5, r0
  3e52a0:	ebfe8666 	bl	386c40 <__aeabi_uwrite8+0x610>
  3e52a4:	e59d302c 	ldr	r3, [sp, #44]
  3e52a8:	e3530000 	cmp	r3, #0	; 0x0
  3e52ac:	0a000003 	beq	3e52c0 <_ZN4Pool6extendEi+0x134>
  3e52b0:	e5932000 	ldr	r2, [r3]
  3e52b4:	e512000c 	ldr	r0, [r2, #-12]
  3e52b8:	e0830000 	add	r0, r3, r0
  3e52bc:	ebfe90c6 	bl	3895dc <_ZN6glitch21intrusive_ptr_releaseEPKNS_17IReferenceCountedE>
  3e52c0:	e1a00007 	mov	r0, r7
  3e52c4:	eb1457de 	bl	8fb244 <_ZN3glf5Mutex4LockEv>
  3e52c8:	e594801c 	ldr	r8, [r4, #28]
  3e52cc:	e5941018 	ldr	r1, [r4, #24]
  3e52d0:	e5942014 	ldr	r2, [r4, #20]
  3e52d4:	e0613008 	rsb	r3, r1, r8
  3e52d8:	e2822001 	add	r2, r2, #1	; 0x1
  3e52dc:	e1a03143 	asr	r3, r3, #2
  3e52e0:	e1520003 	cmp	r2, r3
  3e52e4:	30812102 	addcc	r2, r1, r2, lsl #2
  3e52e8:	3584201c 	strcc	r2, [r4, #28]
  3e52ec:	3a00000e 	bcc	3e532c <_ZN4Pool6extendEi+0x1a0>
  3e52f0:	e0523003 	subs	r3, r2, r3
  3e52f4:	0a00000c 	beq	3e532c <_ZN4Pool6extendEi+0x1a0>
  3e52f8:	e5942020 	ldr	r2, [r4, #32]
  3e52fc:	e0682002 	rsb	r2, r8, r2
  3e5300:	e1530142 	cmp	r3, r2, asr #2
  3e5304:	8a000051 	bhi	3e5450 <_ZN4Pool6extendEi+0x2c4>
  3e5308:	e1a02003 	mov	r2, r3
  3e530c:	e3580000 	cmp	r8, #0	; 0x0
  3e5310:	15886000 	strne	r6, [r8]
  3e5314:	e2522001 	subs	r2, r2, #1	; 0x1
  3e5318:	e2888004 	add	r8, r8, #4	; 0x4
  3e531c:	1afffffa 	bne	3e530c <_ZN4Pool6extendEi+0x180>
  3e5320:	e594201c 	ldr	r2, [r4, #28]
  3e5324:	e0823103 	add	r3, r2, r3, lsl #2
  3e5328:	e584301c 	str	r3, [r4, #28]
  3e532c:	e3002171 	movw	r2, #369	; 0x171
  3e5330:	e3a00018 	mov	r0, #24	; 0x18
  3e5334:	e59d1018 	ldr	r1, [sp, #24]
  3e5338:	e3a03001 	mov	r3, #1	; 0x1
  3e533c:	ebfe9bda 	bl	38c2ac <_Z11CustomAllocjPKcii>
  3e5340:	e3550000 	cmp	r5, #0	; 0x0
  3e5344:	e3a02001 	mov	r2, #1	; 0x1
  3e5348:	e1a08000 	mov	r8, r0
  3e534c:	e5c02000 	strb	r2, [r0]
  3e5350:	e5805004 	str	r5, [r0, #4]
  3e5354:	0a000005 	beq	3e5370 <_ZN4Pool6extendEi+0x1e4>
  3e5358:	e5953000 	ldr	r3, [r5]
  3e535c:	e3a01001 	mov	r1, #1	; 0x1
  3e5360:	e513000c 	ldr	r0, [r3, #-12]
  3e5364:	e2800004 	add	r0, r0, #4	; 0x4
  3e5368:	e0850000 	add	r0, r5, r0
  3e536c:	ebfe8633 	bl	386c40 <__aeabi_uwrite8+0x610>
  3e5370:	e59d1010 	ldr	r1, [sp, #16]
  3e5374:	e3072abc 	movw	r2, #31420	; 0x7abc
  3e5378:	e5886008 	str	r6, [r8, #8]
  3e537c:	e3402001 	movt	r2, #1	; 0x1
  3e5380:	e79a3001 	ldr	r3, [sl, r1]
  3e5384:	e5933000 	ldr	r3, [r3]
  3e5388:	e7933002 	ldr	r3, [r3, r2]
  3e538c:	e593301c 	ldr	r3, [r3, #28]
  3e5390:	e1a00003 	mov	r0, r3
  3e5394:	e5933000 	ldr	r3, [r3]
  3e5398:	e1a0e00f 	mov	lr, pc
  3e539c:	e593f00c 	ldr	pc, [r3, #12]
  3e53a0:	e5c86010 	strb	r6, [r8, #16]
  3e53a4:	e5886014 	str	r6, [r8, #20]
  3e53a8:	e3550000 	cmp	r5, #0	; 0x0
  3e53ac:	e588000c 	str	r0, [r8, #12]
  3e53b0:	e5943014 	ldr	r3, [r4, #20]
  3e53b4:	e5942018 	ldr	r2, [r4, #24]
  3e53b8:	e2831001 	add	r1, r3, #1	; 0x1
  3e53bc:	e5841014 	str	r1, [r4, #20]
  3e53c0:	e7828103 	str	r8, [r2, r3, lsl #2]
  3e53c4:	0affffa3 	beq	3e5258 <_ZN4Pool6extendEi+0xcc>
  3e53c8:	e5953000 	ldr	r3, [r5]
  3e53cc:	e513000c 	ldr	r0, [r3, #-12]
  3e53d0:	e0850000 	add	r0, r5, r0
  3e53d4:	ebfe9080 	bl	3895dc <_ZN6glitch21intrusive_ptr_releaseEPKNS_17IReferenceCountedE>
  3e53d8:	e5943014 	ldr	r3, [r4, #20]
  3e53dc:	e1590003 	cmp	r9, r3
  3e53e0:	caffff9f 	bgt	3e5264 <_ZN4Pool6extendEi+0xd8>
  3e53e4:	e5942010 	ldr	r2, [r4, #16]
  3e53e8:	e3520000 	cmp	r2, #0	; 0x0
  3e53ec:	daffff7b 	ble	3e51e0 <_ZN4Pool6extendEi+0x54>
  3e53f0:	e59d201c 	ldr	r2, [sp, #28]
  3e53f4:	e1a00003 	mov	r0, r3
  3e53f8:	e2421001 	sub	r1, r2, #1	; 0x1
  3e53fc:	e3a02000 	mov	r2, #0	; 0x0
  3e5400:	e1a01101 	lsl	r1, r1, #2
  3e5404:	ea000000 	b	3e540c <_ZN4Pool6extendEi+0x280>
  3e5408:	e5940014 	ldr	r0, [r4, #20]
  3e540c:	e5943018 	ldr	r3, [r4, #24]
  3e5410:	e2400001 	sub	r0, r0, #1	; 0x1
  3e5414:	e0620000 	rsb	r0, r2, r0
  3e5418:	e7930100 	ldr	r0, [r3, r0, lsl #2]
  3e541c:	e793c001 	ldr	ip, [r3, r1]
  3e5420:	e7830001 	str	r0, [r3, r1]
  3e5424:	e2411004 	sub	r1, r1, #4	; 0x4
  3e5428:	e5940014 	ldr	r0, [r4, #20]
  3e542c:	e5943018 	ldr	r3, [r4, #24]
  3e5430:	e2400001 	sub	r0, r0, #1	; 0x1
  3e5434:	e0620000 	rsb	r0, r2, r0
  3e5438:	e2822001 	add	r2, r2, #1	; 0x1
  3e543c:	e783c100 	str	ip, [r3, r0, lsl #2]
  3e5440:	e5943010 	ldr	r3, [r4, #16]
  3e5444:	e1530002 	cmp	r3, r2
  3e5448:	caffffee 	bgt	3e5408 <_ZN4Pool6extendEi+0x27c>
  3e544c:	eaffff63 	b	3e51e0 <_ZN4Pool6extendEi+0x54>
  3e5450:	e1a01003 	mov	r1, r3
  3e5454:	e59d2024 	ldr	r2, [sp, #36]
  3e5458:	e59d0020 	ldr	r0, [sp, #32]
  3e545c:	e58d3004 	str	r3, [sp, #4]
  3e5460:	eb00a3d2 	bl	40e3b0 <_ZNKSt6vectorIP4Node13GameAllocatorIS1_EE12_M_check_lenEjPKc>
  3e5464:	e5941018 	ldr	r1, [r4, #24]
  3e5468:	e59d3004 	ldr	r3, [sp, #4]
  3e546c:	e0611008 	rsb	r1, r1, r8
  3e5470:	e1a01141 	asr	r1, r1, #2
  3e5474:	e2502000 	subs	r2, r0, #0	; 0x0
  3e5478:	01a0b002 	moveq	fp, r2
  3e547c:	1a000034 	bne	3e5554 <_ZN4Pool6extendEi+0x3c8>
  3e5480:	e08b0101 	add	r0, fp, r1, lsl #2
  3e5484:	e1a01003 	mov	r1, r3
  3e5488:	e3500000 	cmp	r0, #0	; 0x0
  3e548c:	15806000 	strne	r6, [r0]
  3e5490:	e2511001 	subs	r1, r1, #1	; 0x1
  3e5494:	e2800004 	add	r0, r0, #4	; 0x4
  3e5498:	1afffffa 	bne	3e5488 <_ZN4Pool6extendEi+0x2fc>
  3e549c:	e5940018 	ldr	r0, [r4, #24]
  3e54a0:	e1500008 	cmp	r0, r8
  3e54a4:	01a0100b 	moveq	r1, fp
  3e54a8:	0a00000c 	beq	3e54e0 <_ZN4Pool6extendEi+0x354>
  3e54ac:	e280c004 	add	ip, r0, #4	; 0x4
  3e54b0:	e06cc008 	rsb	ip, ip, r8
  3e54b4:	e3cce003 	bic	lr, ip, #3	; 0x3
  3e54b8:	e28ee004 	add	lr, lr, #4	; 0x4
  3e54bc:	e08bc001 	add	ip, fp, r1
  3e54c0:	e35c0000 	cmp	ip, #0	; 0x0
  3e54c4:	1790c001 	ldrne	ip, [r0, r1]
  3e54c8:	178bc001 	strne	ip, [fp, r1]
  3e54cc:	e2811004 	add	r1, r1, #4	; 0x4
  3e54d0:	e151000e 	cmp	r1, lr
  3e54d4:	1afffff8 	bne	3e54bc <_ZN4Pool6extendEi+0x330>
  3e54d8:	e0800001 	add	r0, r0, r1
  3e54dc:	e08b1001 	add	r1, fp, r1
  3e54e0:	e594c01c 	ldr	ip, [r4, #28]
  3e54e4:	e0818103 	add	r8, r1, r3, lsl #2
  3e54e8:	e15c0000 	cmp	ip, r0
  3e54ec:	0a00000c 	beq	3e5524 <_ZN4Pool6extendEi+0x398>
  3e54f0:	e2801004 	add	r1, r0, #4	; 0x4
  3e54f4:	e3a03000 	mov	r3, #0	; 0x0
  3e54f8:	e061c00c 	rsb	ip, r1, ip
  3e54fc:	e3ccc003 	bic	ip, ip, #3	; 0x3
  3e5500:	e28cc004 	add	ip, ip, #4	; 0x4
  3e5504:	e0881003 	add	r1, r8, r3
  3e5508:	e3510000 	cmp	r1, #0	; 0x0
  3e550c:	17901003 	ldrne	r1, [r0, r3]
  3e5510:	17881003 	strne	r1, [r8, r3]
  3e5514:	e2833004 	add	r3, r3, #4	; 0x4
  3e5518:	e153000c 	cmp	r3, ip
  3e551c:	1afffff8 	bne	3e5504 <_ZN4Pool6extendEi+0x378>
  3e5520:	e0888003 	add	r8, r8, r3
  3e5524:	e5940018 	ldr	r0, [r4, #24]
  3e5528:	e3500000 	cmp	r0, #0	; 0x0
  3e552c:	0a000003 	beq	3e5540 <_ZN4Pool6extendEi+0x3b4>
  3e5530:	e3a01000 	mov	r1, #0	; 0x0
  3e5534:	e58d2008 	str	r2, [sp, #8]
  3e5538:	ebfe9b90 	bl	38c380 <_Z10CustomFreePvi>
  3e553c:	e59d2008 	ldr	r2, [sp, #8]
  3e5540:	e08b2002 	add	r2, fp, r2
  3e5544:	e584801c 	str	r8, [r4, #28]
  3e5548:	e5842020 	str	r2, [r4, #32]
  3e554c:	e584b018 	str	fp, [r4, #24]
  3e5550:	eaffff75 	b	3e532c <_ZN4Pool6extendEi+0x1a0>
  3e5554:	e1a02102 	lsl	r2, r2, #2
  3e5558:	e58d100c 	str	r1, [sp, #12]
  3e555c:	e1a00002 	mov	r0, r2
  3e5560:	e58d2008 	str	r2, [sp, #8]
  3e5564:	e58d3004 	str	r3, [sp, #4]
  3e5568:	ebfe9b7e 	bl	38c368 <_Z11CustomAllocj>
  3e556c:	e59d3004 	ldr	r3, [sp, #4]
  3e5570:	e59d2008 	ldr	r2, [sp, #8]
  3e5574:	e59d100c 	ldr	r1, [sp, #12]
  3e5578:	e1a0b000 	mov	fp, r0
  3e557c:	eaffffbf 	b	3e5480 <_ZN4Pool6extendEi+0x2f4>
  3e5580:	00aa02ec 	.word	0x00aa02ec
  3e5584:	000047e0 	.word	0x000047e0
  3e5588:	008aa568 	.word	0x008aa568
  3e558c:	00948d44 	.word	0x00948d44
