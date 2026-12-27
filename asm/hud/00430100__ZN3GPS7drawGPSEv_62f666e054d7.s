/* _ZN3GPS7drawGPSEv
 * GPS::drawGPS()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 16031
 * Address: 0x00430100  Size: 0x430
 * Instruction mode: ARM
 * Gameplay area: hud
 * Component: unassigned
 * Attribution evidence: symbol scope:GPS; source candidate from embedded path
 * Source file candidate: GPS.cpp
 * Section: .text
 * Alias symbol indices: 16031
 * Status: analysis listing
 */

00430100 <_ZN3GPS7drawGPSEv>:
  430100:	e92d41f0 	push	{r4, r5, r6, r7, r8, lr}
  430104:	e5902050 	ldr	r2, [r0, #80]
  430108:	e590304c 	ldr	r3, [r0, #76]
  43010c:	e24dd028 	sub	sp, sp, #40	; 0x28
  430110:	e1a04000 	mov	r4, r0
  430114:	e0633002 	rsb	r3, r3, r2
  430118:	e1a03143 	asr	r3, r3, #2
  43011c:	e0832103 	add	r2, r3, r3, lsl #2
  430120:	e0822202 	add	r2, r2, r2, lsl #4
  430124:	e0822402 	add	r2, r2, r2, lsl #8
  430128:	e0822802 	add	r2, r2, r2, lsl #16
  43012c:	e0833082 	add	r3, r3, r2, lsl #1
  430130:	e3530001 	cmp	r3, #1	; 0x1
  430134:	9a000002 	bls	430144 <_ZN3GPS7drawGPSEv+0x44>
  430138:	e5d0303a 	ldrb	r3, [r0, #58]
  43013c:	e3530000 	cmp	r3, #0	; 0x0
  430140:	1a000001 	bne	43014c <_ZN3GPS7drawGPSEv+0x4c>
  430144:	e28dd028 	add	sp, sp, #40	; 0x28
  430148:	e8bd81f0 	pop	{r4, r5, r6, r7, r8, pc}
  43014c:	ebfd851d 	bl	3915c8 <_Z14GetVideoDriverv>
  430150:	e5942058 	ldr	r2, [r4, #88]
  430154:	e594105c 	ldr	r1, [r4, #92]
  430158:	e5948040 	ldr	r8, [r4, #64]
  43015c:	e0621001 	rsb	r1, r2, r1
  430160:	e5946074 	ldr	r6, [r4, #116]
  430164:	e59430b8 	ldr	r3, [r4, #184]
  430168:	e1a01141 	asr	r1, r1, #2
  43016c:	e0888088 	add	r8, r8, r8, lsl #1
  430170:	e3530000 	cmp	r3, #0	; 0x0
  430174:	e0815101 	add	r5, r1, r1, lsl #2
  430178:	e0888188 	add	r8, r8, r8, lsl #3
  43017c:	e0855205 	add	r5, r5, r5, lsl #4
  430180:	e0855405 	add	r5, r5, r5, lsl #8
  430184:	e0855805 	add	r5, r5, r5, lsl #16
  430188:	e0815085 	add	r5, r1, r5, lsl #1
  43018c:	e1a07000 	mov	r7, r0
  430190:	e5940070 	ldr	r0, [r4, #112]
  430194:	e0606006 	rsb	r6, r0, r6
  430198:	e1a060c6 	asr	r6, r6, #1
  43019c:	0a000091 	beq	4303e8 <_ZN3GPS7drawGPSEv+0x2e8>
  4301a0:	e0851085 	add	r1, r5, r5, lsl #1
  4301a4:	e1a00003 	mov	r0, r3
  4301a8:	e593c000 	ldr	ip, [r3]
  4301ac:	e3a03000 	mov	r3, #0	; 0x0
  4301b0:	e1a01101 	lsl	r1, r1, #2
  4301b4:	e1a0e00f 	mov	lr, pc
  4301b8:	e59cf00c 	ldr	pc, [ip, #12]
  4301bc:	e59430b8 	ldr	r3, [r4, #184]
  4301c0:	e3530000 	cmp	r3, #0	; 0x0
  4301c4:	0a000092 	beq	430414 <_ZN3GPS7drawGPSEv+0x314>
  4301c8:	e5d32019 	ldrb	r2, [r3, #25]
  4301cc:	e3520004 	cmp	r2, #4	; 0x4
  4301d0:	0a00000a 	beq	430200 <_ZN3GPS7drawGPSEv+0x100>
  4301d4:	e5d3201a 	ldrb	r2, [r3, #26]
  4301d8:	e5931008 	ldr	r1, [r3, #8]
  4301dc:	e3120010 	tst	r2, #16	; 0x10
  4301e0:	13a00000 	movne	r0, #0	; 0x0
  4301e4:	03a00004 	moveq	r0, #4	; 0x4
  4301e8:	e3510000 	cmp	r1, #0	; 0x0
  4301ec:	13822002 	orrne	r2, r2, #2	; 0x2
  4301f0:	01802002 	orreq	r2, r0, r2
  4301f4:	11800002 	orrne	r0, r0, r2
  4301f8:	05c3201a 	strbeq	r2, [r3, #26]
  4301fc:	15c3001a 	strbne	r0, [r3, #26]
  430200:	e59430bc 	ldr	r3, [r4, #188]
  430204:	e3530000 	cmp	r3, #0	; 0x0
  430208:	0a00008b 	beq	43043c <_ZN3GPS7drawGPSEv+0x33c>
  43020c:	e1a00003 	mov	r0, r3
  430210:	e593c000 	ldr	ip, [r3]
  430214:	e1a01105 	lsl	r1, r5, #2
  430218:	e3a03000 	mov	r3, #0	; 0x0
  43021c:	e5942064 	ldr	r2, [r4, #100]
  430220:	e1a0e00f 	mov	lr, pc
  430224:	e59cf00c 	ldr	pc, [ip, #12]
  430228:	e59430bc 	ldr	r3, [r4, #188]
  43022c:	e3530000 	cmp	r3, #0	; 0x0
  430230:	0a00008b 	beq	430464 <_ZN3GPS7drawGPSEv+0x364>
  430234:	e5d32019 	ldrb	r2, [r3, #25]
  430238:	e3520004 	cmp	r2, #4	; 0x4
  43023c:	0a00000a 	beq	43026c <_ZN3GPS7drawGPSEv+0x16c>
  430240:	e5d3201a 	ldrb	r2, [r3, #26]
  430244:	e5931008 	ldr	r1, [r3, #8]
  430248:	e3120010 	tst	r2, #16	; 0x10
  43024c:	13a00000 	movne	r0, #0	; 0x0
  430250:	03a00004 	moveq	r0, #4	; 0x4
  430254:	e3510000 	cmp	r1, #0	; 0x0
  430258:	13822002 	orrne	r2, r2, #2	; 0x2
  43025c:	01802002 	orreq	r2, r0, r2
  430260:	11800002 	orrne	r0, r0, r2
  430264:	05c3201a 	strbeq	r2, [r3, #26]
  430268:	15c3001a 	strbne	r0, [r3, #26]
  43026c:	e59430c0 	ldr	r3, [r4, #192]
  430270:	e3530000 	cmp	r3, #0	; 0x0
  430274:	0a000084 	beq	43048c <_ZN3GPS7drawGPSEv+0x38c>
  430278:	e5942070 	ldr	r2, [r4, #112]
  43027c:	e1a00003 	mov	r0, r3
  430280:	e593c000 	ldr	ip, [r3]
  430284:	e1a01086 	lsl	r1, r6, #1
  430288:	e3a03000 	mov	r3, #0	; 0x0
  43028c:	e0822088 	add	r2, r2, r8, lsl #1
  430290:	e1a0e00f 	mov	lr, pc
  430294:	e59cf00c 	ldr	pc, [ip, #12]
  430298:	e59430c0 	ldr	r3, [r4, #192]
  43029c:	e3530000 	cmp	r3, #0	; 0x0
  4302a0:	0a000083 	beq	4304b4 <_ZN3GPS7drawGPSEv+0x3b4>
  4302a4:	e5d32019 	ldrb	r2, [r3, #25]
  4302a8:	e3520004 	cmp	r2, #4	; 0x4
  4302ac:	0a00000a 	beq	4302dc <_ZN3GPS7drawGPSEv+0x1dc>
  4302b0:	e5d3201a 	ldrb	r2, [r3, #26]
  4302b4:	e5931008 	ldr	r1, [r3, #8]
  4302b8:	e3120010 	tst	r2, #16	; 0x10
  4302bc:	13a00000 	movne	r0, #0	; 0x0
  4302c0:	03a00004 	moveq	r0, #4	; 0x4
  4302c4:	e3510000 	cmp	r1, #0	; 0x0
  4302c8:	13822002 	orrne	r2, r2, #2	; 0x2
  4302cc:	01802002 	orreq	r2, r0, r2
  4302d0:	11800002 	orrne	r0, r0, r2
  4302d4:	05c3201a 	strbeq	r2, [r3, #26]
  4302d8:	15c3001a 	strbne	r0, [r3, #26]
  4302dc:	e59430c4 	ldr	r3, [r4, #196]
  4302e0:	e3530000 	cmp	r3, #0	; 0x0
  4302e4:	0a000035 	beq	4303c0 <_ZN3GPS7drawGPSEv+0x2c0>
  4302e8:	e5835008 	str	r5, [r3, #8]
  4302ec:	e59400c4 	ldr	r0, [r4, #196]
  4302f0:	e3500000 	cmp	r0, #0	; 0x0
  4302f4:	e58d0024 	str	r0, [sp, #36]
  4302f8:	0a000001 	beq	430304 <_ZN3GPS7drawGPSEv+0x204>
  4302fc:	e3a01001 	mov	r1, #1	; 0x1
  430300:	ebfd5a4e 	bl	386c40 <__aeabi_uwrite8+0x610>
  430304:	e59400c0 	ldr	r0, [r4, #192]
  430308:	e3500000 	cmp	r0, #0	; 0x0
  43030c:	e58d0008 	str	r0, [sp, #8]
  430310:	0a000002 	beq	430320 <_ZN3GPS7drawGPSEv+0x220>
  430314:	e2800004 	add	r0, r0, #4	; 0x4
  430318:	e3a01001 	mov	r1, #1	; 0x1
  43031c:	ebfd5a47 	bl	386c40 <__aeabi_uwrite8+0x610>
  430320:	e3a0e000 	mov	lr, #0	; 0x0
  430324:	e58d6010 	str	r6, [sp, #16]
  430328:	e58d5018 	str	r5, [sp, #24]
  43032c:	e3a03001 	mov	r3, #1	; 0x1
  430330:	e58de00c 	str	lr, [sp, #12]
  430334:	e1a00007 	mov	r0, r7
  430338:	e1cd31bc 	strh	r3, [sp, #28]
  43033c:	e3a03006 	mov	r3, #6	; 0x6
  430340:	e58de014 	str	lr, [sp, #20]
  430344:	e28d1024 	add	r1, sp, #36	; 0x24
  430348:	e1cd31be 	strh	r3, [sp, #30]
  43034c:	e28d2008 	add	r2, sp, #8	; 0x8
  430350:	e597c000 	ldr	ip, [r7]
  430354:	e1a0300e 	mov	r3, lr
  430358:	e28d4020 	add	r4, sp, #32	; 0x20
  43035c:	e59cc038 	ldr	ip, [ip, #56]
  430360:	e58d4000 	str	r4, [sp]
  430364:	e58de020 	str	lr, [sp, #32]
  430368:	e12fff3c 	blx	ip
  43036c:	e59d0020 	ldr	r0, [sp, #32]
  430370:	e3500000 	cmp	r0, #0	; 0x0
  430374:	0a000000 	beq	43037c <_ZN3GPS7drawGPSEv+0x27c>
  430378:	ebfd6497 	bl	3895dc <_ZN6glitch21intrusive_ptr_releaseEPKNS_17IReferenceCountedE>
  43037c:	e59d0008 	ldr	r0, [sp, #8]
  430380:	e3500000 	cmp	r0, #0	; 0x0
  430384:	0a000000 	beq	43038c <_ZN3GPS7drawGPSEv+0x28c>
  430388:	ebfd6493 	bl	3895dc <_ZN6glitch21intrusive_ptr_releaseEPKNS_17IReferenceCountedE>
  43038c:	e59d4024 	ldr	r4, [sp, #36]
  430390:	e3540000 	cmp	r4, #0	; 0x0
  430394:	0affff6a 	beq	430144 <_ZN3GPS7drawGPSEv+0x44>
  430398:	e1a00004 	mov	r0, r4
  43039c:	e3a01001 	mov	r1, #1	; 0x1
  4303a0:	ebfd5a34 	bl	386c78 <__aeabi_uwrite8+0x648>
  4303a4:	e3500000 	cmp	r0, #0	; 0x0
  4303a8:	1affff65 	bne	430144 <_ZN3GPS7drawGPSEv+0x44>
  4303ac:	e1a00004 	mov	r0, r4
  4303b0:	eb0c3b18 	bl	73f018 <_ZN6glitch5video14CVertexStreamsD1Ev>
  4303b4:	e1a00004 	mov	r0, r4
  4303b8:	ebfd70a9 	bl	38c664 <_ZdlPv>
  4303bc:	eaffff60 	b	430144 <_ZN3GPS7drawGPSEv+0x44>
  4303c0:	e59f0114 	ldr	r0, [pc, #276]	; 4304dc <_ZN3GPS7drawGPSEv+0x3dc>
  4303c4:	e3a010a6 	mov	r1, #166	; 0xa6
  4303c8:	e59f2110 	ldr	r2, [pc, #272]	; 4304e0 <_ZN3GPS7drawGPSEv+0x3e0>
  4303cc:	e59f3110 	ldr	r3, [pc, #272]	; 4304e4 <_ZN3GPS7drawGPSEv+0x3e4>
  4303d0:	e08f0000 	add	r0, pc, r0
  4303d4:	e08f2002 	add	r2, pc, r2
  4303d8:	e08f3003 	add	r3, pc, r3
  4303dc:	ebfd03e7 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  4303e0:	e59430c4 	ldr	r3, [r4, #196]
  4303e4:	eaffffbf 	b	4302e8 <_ZN3GPS7drawGPSEv+0x1e8>
  4303e8:	e59f00f8 	ldr	r0, [pc, #248]	; 4304e8 <_ZN3GPS7drawGPSEv+0x3e8>
  4303ec:	e3a010a6 	mov	r1, #166	; 0xa6
  4303f0:	e59f20f4 	ldr	r2, [pc, #244]	; 4304ec <_ZN3GPS7drawGPSEv+0x3ec>
  4303f4:	e59f30f4 	ldr	r3, [pc, #244]	; 4304f0 <_ZN3GPS7drawGPSEv+0x3f0>
  4303f8:	e08f0000 	add	r0, pc, r0
  4303fc:	e08f2002 	add	r2, pc, r2
  430400:	e08f3003 	add	r3, pc, r3
  430404:	ebfd03dd 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  430408:	e5942058 	ldr	r2, [r4, #88]
  43040c:	e59430b8 	ldr	r3, [r4, #184]
  430410:	eaffff62 	b	4301a0 <_ZN3GPS7drawGPSEv+0xa0>
  430414:	e59f00d8 	ldr	r0, [pc, #216]	; 4304f4 <_ZN3GPS7drawGPSEv+0x3f4>
  430418:	e3a010a6 	mov	r1, #166	; 0xa6
  43041c:	e59f20d4 	ldr	r2, [pc, #212]	; 4304f8 <_ZN3GPS7drawGPSEv+0x3f8>
  430420:	e59f30d4 	ldr	r3, [pc, #212]	; 4304fc <_ZN3GPS7drawGPSEv+0x3fc>
  430424:	e08f0000 	add	r0, pc, r0
  430428:	e08f2002 	add	r2, pc, r2
  43042c:	e08f3003 	add	r3, pc, r3
  430430:	ebfd03d2 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  430434:	e59430b8 	ldr	r3, [r4, #184]
  430438:	eaffff62 	b	4301c8 <_ZN3GPS7drawGPSEv+0xc8>
  43043c:	e59f00bc 	ldr	r0, [pc, #188]	; 430500 <_ZN3GPS7drawGPSEv+0x400>
  430440:	e3a010a6 	mov	r1, #166	; 0xa6
  430444:	e59f20b8 	ldr	r2, [pc, #184]	; 430504 <_ZN3GPS7drawGPSEv+0x404>
  430448:	e59f30b8 	ldr	r3, [pc, #184]	; 430508 <_ZN3GPS7drawGPSEv+0x408>
  43044c:	e08f0000 	add	r0, pc, r0
  430450:	e08f2002 	add	r2, pc, r2
  430454:	e08f3003 	add	r3, pc, r3
  430458:	ebfd03c8 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  43045c:	e59430bc 	ldr	r3, [r4, #188]
  430460:	eaffff69 	b	43020c <_ZN3GPS7drawGPSEv+0x10c>
  430464:	e59f00a0 	ldr	r0, [pc, #160]	; 43050c <_ZN3GPS7drawGPSEv+0x40c>
  430468:	e3a010a6 	mov	r1, #166	; 0xa6
  43046c:	e59f209c 	ldr	r2, [pc, #156]	; 430510 <_ZN3GPS7drawGPSEv+0x410>
  430470:	e59f309c 	ldr	r3, [pc, #156]	; 430514 <_ZN3GPS7drawGPSEv+0x414>
  430474:	e08f0000 	add	r0, pc, r0
  430478:	e08f2002 	add	r2, pc, r2
  43047c:	e08f3003 	add	r3, pc, r3
  430480:	ebfd03be 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  430484:	e59430bc 	ldr	r3, [r4, #188]
  430488:	eaffff69 	b	430234 <_ZN3GPS7drawGPSEv+0x134>
  43048c:	e59f0084 	ldr	r0, [pc, #132]	; 430518 <_ZN3GPS7drawGPSEv+0x418>
  430490:	e3a010a6 	mov	r1, #166	; 0xa6
  430494:	e59f2080 	ldr	r2, [pc, #128]	; 43051c <_ZN3GPS7drawGPSEv+0x41c>
  430498:	e59f3080 	ldr	r3, [pc, #128]	; 430520 <_ZN3GPS7drawGPSEv+0x420>
  43049c:	e08f0000 	add	r0, pc, r0
  4304a0:	e08f2002 	add	r2, pc, r2
  4304a4:	e08f3003 	add	r3, pc, r3
  4304a8:	ebfd03b4 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  4304ac:	e59430c0 	ldr	r3, [r4, #192]
  4304b0:	eaffff70 	b	430278 <_ZN3GPS7drawGPSEv+0x178>
  4304b4:	e59f0068 	ldr	r0, [pc, #104]	; 430524 <_ZN3GPS7drawGPSEv+0x424>
  4304b8:	e3a010a6 	mov	r1, #166	; 0xa6
  4304bc:	e59f2064 	ldr	r2, [pc, #100]	; 430528 <_ZN3GPS7drawGPSEv+0x428>
  4304c0:	e59f3064 	ldr	r3, [pc, #100]	; 43052c <_ZN3GPS7drawGPSEv+0x42c>
  4304c4:	e08f0000 	add	r0, pc, r0
  4304c8:	e08f2002 	add	r2, pc, r2
  4304cc:	e08f3003 	add	r3, pc, r3
  4304d0:	ebfd03aa 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  4304d4:	e59430c0 	ldr	r3, [r4, #192]
  4304d8:	eaffff71 	b	4302a4 <_ZN3GPS7drawGPSEv+0x1a4>
  4304dc:	008f99c4 	.word	0x008f99c4
  4304e0:	00906e80 	.word	0x00906e80
  4304e4:	008f99f8 	.word	0x008f99f8
  4304e8:	008f999c 	.word	0x008f999c
  4304ec:	00906e04 	.word	0x00906e04
  4304f0:	008f99d0 	.word	0x008f99d0
  4304f4:	008f9970 	.word	0x008f9970
  4304f8:	00906dd8 	.word	0x00906dd8
  4304fc:	008f99a4 	.word	0x008f99a4
  430500:	008f9948 	.word	0x008f9948
  430504:	00906db0 	.word	0x00906db0
  430508:	008f997c 	.word	0x008f997c
  43050c:	008f9920 	.word	0x008f9920
  430510:	00906d88 	.word	0x00906d88
  430514:	008f9954 	.word	0x008f9954
  430518:	008f98f8 	.word	0x008f98f8
  43051c:	00906d60 	.word	0x00906d60
  430520:	008f992c 	.word	0x008f992c
  430524:	008f98d0 	.word	0x008f98d0
  430528:	00906d38 	.word	0x00906d38
  43052c:	008f9904 	.word	0x008f9904
