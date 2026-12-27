/* _ZNK16TrackingLogEntry5debugEv
 * TrackingLogEntry::debug() const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 9602
 * Address: 0x0055e1dc  Size: 0x358
 * Instruction mode: ARM
 * Gameplay area: persistence
 * Component: unassigned
 * Attribution evidence: symbol scope:TrackingLogEntry
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 9602
 * Status: analysis listing
 */

0055e1dc <_ZNK16TrackingLogEntry5debugEv>:
  55e1dc:	e92d4070 	push	{r4, r5, r6, lr}
  55e1e0:	e5903000 	ldr	r3, [r0]
  55e1e4:	e30223dd 	movw	r2, #9181	; 0x23dd
  55e1e8:	e1a04000 	mov	r4, r0
  55e1ec:	e1530002 	cmp	r3, r2
  55e1f0:	0a000083 	beq	55e404 <_ZNK16TrackingLogEntry5debugEv+0x228>
  55e1f4:	da00000f 	ble	55e238 <_ZNK16TrackingLogEntry5debugEv+0x5c>
  55e1f8:	e30521ed 	movw	r2, #20973	; 0x51ed
  55e1fc:	e1530002 	cmp	r3, r2
  55e200:	0a000088 	beq	55e428 <_ZNK16TrackingLogEntry5debugEv+0x24c>
  55e204:	da00005d 	ble	55e380 <_ZNK16TrackingLogEntry5debugEv+0x1a4>
  55e208:	e30521ef 	movw	r2, #20975	; 0x51ef
  55e20c:	e1530002 	cmp	r3, r2
  55e210:	0a000075 	beq	55e3ec <_ZNK16TrackingLogEntry5debugEv+0x210>
  55e214:	ba000071 	blt	55e3e0 <_ZNK16TrackingLogEntry5debugEv+0x204>
  55e218:	e30521f0 	movw	r2, #20976	; 0x51f0
  55e21c:	e1530002 	cmp	r3, r2
  55e220:	0a000098 	beq	55e488 <_ZNK16TrackingLogEntry5debugEv+0x2ac>
  55e224:	e30521f1 	movw	r2, #20977	; 0x51f1
  55e228:	e1530002 	cmp	r3, r2
  55e22c:	059f5284 	ldreq	r5, [pc, #644]	; 55e4b8 <_ZNK16TrackingLogEntry5debugEv+0x2dc>
  55e230:	008f5005 	addeq	r5, pc, r5
  55e234:	ea000009 	b	55e260 <_ZNK16TrackingLogEntry5debugEv+0x84>
  55e238:	e30223d7 	movw	r2, #9175	; 0x23d7
  55e23c:	e1530002 	cmp	r3, r2
  55e240:	0a00006c 	beq	55e3f8 <_ZNK16TrackingLogEntry5debugEv+0x21c>
  55e244:	da000059 	ble	55e3b0 <_ZNK16TrackingLogEntry5debugEv+0x1d4>
  55e248:	e30223d9 	movw	r2, #9177	; 0x23d9
  55e24c:	e1530002 	cmp	r3, r2
  55e250:	0a00006e 	beq	55e410 <_ZNK16TrackingLogEntry5debugEv+0x234>
  55e254:	aa000079 	bge	55e440 <_ZNK16TrackingLogEntry5debugEv+0x264>
  55e258:	e59f525c 	ldr	r5, [pc, #604]	; 55e4bc <_ZNK16TrackingLogEntry5debugEv+0x2e0>
  55e25c:	e08f5005 	add	r5, pc, r5
  55e260:	e59f0258 	ldr	r0, [pc, #600]	; 55e4c0 <_ZNK16TrackingLogEntry5debugEv+0x2e4>
  55e264:	e08f0000 	add	r0, pc, r0
  55e268:	ebf84956 	bl	3707c8 <_ZN3glf11GlobalsBaseD1Ev-0xd80>
  55e26c:	e59f0250 	ldr	r0, [pc, #592]	; 55e4c4 <_ZNK16TrackingLogEntry5debugEv+0x2e8>
  55e270:	e5942000 	ldr	r2, [r4]
  55e274:	e1a01005 	mov	r1, r5
  55e278:	e5943004 	ldr	r3, [r4, #4]
  55e27c:	e08f0000 	add	r0, pc, r0
  55e280:	ebf848c0 	bl	370588 <_ZN3glf11GlobalsBaseD1Ev-0xfc0>
  55e284:	e59f023c 	ldr	r0, [pc, #572]	; 55e4c8 <_ZNK16TrackingLogEntry5debugEv+0x2ec>
  55e288:	e08f0000 	add	r0, pc, r0
  55e28c:	ebf8494d 	bl	3707c8 <_ZN3glf11GlobalsBaseD1Ev-0xd80>
  55e290:	e594200c 	ldr	r2, [r4, #12]
  55e294:	e3520000 	cmp	r2, #0	; 0x0
  55e298:	ba000003 	blt	55e2ac <_ZNK16TrackingLogEntry5debugEv+0xd0>
  55e29c:	e59f0228 	ldr	r0, [pc, #552]	; 55e4cc <_ZNK16TrackingLogEntry5debugEv+0x2f0>
  55e2a0:	e3a01000 	mov	r1, #0	; 0x0
  55e2a4:	e08f0000 	add	r0, pc, r0
  55e2a8:	ebf848b6 	bl	370588 <_ZN3glf11GlobalsBaseD1Ev-0xfc0>
  55e2ac:	e5942010 	ldr	r2, [r4, #16]
  55e2b0:	e3520000 	cmp	r2, #0	; 0x0
  55e2b4:	ba000003 	blt	55e2c8 <_ZNK16TrackingLogEntry5debugEv+0xec>
  55e2b8:	e59f0210 	ldr	r0, [pc, #528]	; 55e4d0 <_ZNK16TrackingLogEntry5debugEv+0x2f4>
  55e2bc:	e3a01001 	mov	r1, #1	; 0x1
  55e2c0:	e08f0000 	add	r0, pc, r0
  55e2c4:	ebf848af 	bl	370588 <_ZN3glf11GlobalsBaseD1Ev-0xfc0>
  55e2c8:	e5942014 	ldr	r2, [r4, #20]
  55e2cc:	e3520000 	cmp	r2, #0	; 0x0
  55e2d0:	ba000003 	blt	55e2e4 <_ZNK16TrackingLogEntry5debugEv+0x108>
  55e2d4:	e59f01f8 	ldr	r0, [pc, #504]	; 55e4d4 <_ZNK16TrackingLogEntry5debugEv+0x2f8>
  55e2d8:	e3a01002 	mov	r1, #2	; 0x2
  55e2dc:	e08f0000 	add	r0, pc, r0
  55e2e0:	ebf848a8 	bl	370588 <_ZN3glf11GlobalsBaseD1Ev-0xfc0>
  55e2e4:	e5942018 	ldr	r2, [r4, #24]
  55e2e8:	e3520000 	cmp	r2, #0	; 0x0
  55e2ec:	ba000003 	blt	55e300 <_ZNK16TrackingLogEntry5debugEv+0x124>
  55e2f0:	e59f01e0 	ldr	r0, [pc, #480]	; 55e4d8 <_ZNK16TrackingLogEntry5debugEv+0x2fc>
  55e2f4:	e3a01003 	mov	r1, #3	; 0x3
  55e2f8:	e08f0000 	add	r0, pc, r0
  55e2fc:	ebf848a1 	bl	370588 <_ZN3glf11GlobalsBaseD1Ev-0xfc0>
  55e300:	e594201c 	ldr	r2, [r4, #28]
  55e304:	e3520000 	cmp	r2, #0	; 0x0
  55e308:	ba000003 	blt	55e31c <_ZNK16TrackingLogEntry5debugEv+0x140>
  55e30c:	e59f01c8 	ldr	r0, [pc, #456]	; 55e4dc <_ZNK16TrackingLogEntry5debugEv+0x300>
  55e310:	e3a01004 	mov	r1, #4	; 0x4
  55e314:	e08f0000 	add	r0, pc, r0
  55e318:	ebf8489a 	bl	370588 <_ZN3glf11GlobalsBaseD1Ev-0xfc0>
  55e31c:	e5942020 	ldr	r2, [r4, #32]
  55e320:	e3520000 	cmp	r2, #0	; 0x0
  55e324:	ba000003 	blt	55e338 <_ZNK16TrackingLogEntry5debugEv+0x15c>
  55e328:	e59f01b0 	ldr	r0, [pc, #432]	; 55e4e0 <_ZNK16TrackingLogEntry5debugEv+0x304>
  55e32c:	e3a01005 	mov	r1, #5	; 0x5
  55e330:	e08f0000 	add	r0, pc, r0
  55e334:	ebf84893 	bl	370588 <_ZN3glf11GlobalsBaseD1Ev-0xfc0>
  55e338:	e5942024 	ldr	r2, [r4, #36]
  55e33c:	e3520000 	cmp	r2, #0	; 0x0
  55e340:	ba000003 	blt	55e354 <_ZNK16TrackingLogEntry5debugEv+0x178>
  55e344:	e59f0198 	ldr	r0, [pc, #408]	; 55e4e4 <_ZNK16TrackingLogEntry5debugEv+0x308>
  55e348:	e3a01006 	mov	r1, #6	; 0x6
  55e34c:	e08f0000 	add	r0, pc, r0
  55e350:	ebf8488c 	bl	370588 <_ZN3glf11GlobalsBaseD1Ev-0xfc0>
  55e354:	e5941030 	ldr	r1, [r4, #48]
  55e358:	e511300c 	ldr	r3, [r1, #-12]
  55e35c:	e3530000 	cmp	r3, #0	; 0x0
  55e360:	0a000002 	beq	55e370 <_ZNK16TrackingLogEntry5debugEv+0x194>
  55e364:	e59f017c 	ldr	r0, [pc, #380]	; 55e4e8 <_ZNK16TrackingLogEntry5debugEv+0x30c>
  55e368:	e08f0000 	add	r0, pc, r0
  55e36c:	ebf84885 	bl	370588 <_ZN3glf11GlobalsBaseD1Ev-0xfc0>
  55e370:	e59f0174 	ldr	r0, [pc, #372]	; 55e4ec <_ZNK16TrackingLogEntry5debugEv+0x310>
  55e374:	e08f0000 	add	r0, pc, r0
  55e378:	e8bd4070 	pop	{r4, r5, r6, lr}
  55e37c:	eaf84911 	b	3707c8 <_ZN3glf11GlobalsBaseD1Ev-0xd80>
  55e380:	e30521e1 	movw	r2, #20961	; 0x51e1
  55e384:	e1530002 	cmp	r3, r2
  55e388:	0a000029 	beq	55e434 <_ZNK16TrackingLogEntry5debugEv+0x258>
  55e38c:	da000038 	ble	55e474 <_ZNK16TrackingLogEntry5debugEv+0x298>
  55e390:	e30521e2 	movw	r2, #20962	; 0x51e2
  55e394:	e1530002 	cmp	r3, r2
  55e398:	0a00003d 	beq	55e494 <_ZNK16TrackingLogEntry5debugEv+0x2b8>
  55e39c:	e30521ec 	movw	r2, #20972	; 0x51ec
  55e3a0:	e1530002 	cmp	r3, r2
  55e3a4:	059f5144 	ldreq	r5, [pc, #324]	; 55e4f0 <_ZNK16TrackingLogEntry5debugEv+0x314>
  55e3a8:	008f5005 	addeq	r5, pc, r5
  55e3ac:	eaffffab 	b	55e260 <_ZNK16TrackingLogEntry5debugEv+0x84>
  55e3b0:	e30223d4 	movw	r2, #9172	; 0x23d4
  55e3b4:	e1530002 	cmp	r3, r2
  55e3b8:	0a000017 	beq	55e41c <_ZNK16TrackingLogEntry5debugEv+0x240>
  55e3bc:	da000027 	ble	55e460 <_ZNK16TrackingLogEntry5debugEv+0x284>
  55e3c0:	e30223d5 	movw	r2, #9173	; 0x23d5
  55e3c4:	e1530002 	cmp	r3, r2
  55e3c8:	0a000037 	beq	55e4ac <_ZNK16TrackingLogEntry5debugEv+0x2d0>
  55e3cc:	e30223d6 	movw	r2, #9174	; 0x23d6
  55e3d0:	e1530002 	cmp	r3, r2
  55e3d4:	059f5118 	ldreq	r5, [pc, #280]	; 55e4f4 <_ZNK16TrackingLogEntry5debugEv+0x318>
  55e3d8:	008f5005 	addeq	r5, pc, r5
  55e3dc:	eaffff9f 	b	55e260 <_ZNK16TrackingLogEntry5debugEv+0x84>
  55e3e0:	e59f5110 	ldr	r5, [pc, #272]	; 55e4f8 <_ZNK16TrackingLogEntry5debugEv+0x31c>
  55e3e4:	e08f5005 	add	r5, pc, r5
  55e3e8:	eaffff9c 	b	55e260 <_ZNK16TrackingLogEntry5debugEv+0x84>
  55e3ec:	e59f5108 	ldr	r5, [pc, #264]	; 55e4fc <_ZNK16TrackingLogEntry5debugEv+0x320>
  55e3f0:	e08f5005 	add	r5, pc, r5
  55e3f4:	eaffff99 	b	55e260 <_ZNK16TrackingLogEntry5debugEv+0x84>
  55e3f8:	e59f5100 	ldr	r5, [pc, #256]	; 55e500 <_ZNK16TrackingLogEntry5debugEv+0x324>
  55e3fc:	e08f5005 	add	r5, pc, r5
  55e400:	eaffff96 	b	55e260 <_ZNK16TrackingLogEntry5debugEv+0x84>
  55e404:	e59f50f8 	ldr	r5, [pc, #248]	; 55e504 <_ZNK16TrackingLogEntry5debugEv+0x328>
  55e408:	e08f5005 	add	r5, pc, r5
  55e40c:	eaffff93 	b	55e260 <_ZNK16TrackingLogEntry5debugEv+0x84>
  55e410:	e59f50f0 	ldr	r5, [pc, #240]	; 55e508 <_ZNK16TrackingLogEntry5debugEv+0x32c>
  55e414:	e08f5005 	add	r5, pc, r5
  55e418:	eaffff90 	b	55e260 <_ZNK16TrackingLogEntry5debugEv+0x84>
  55e41c:	e59f50e8 	ldr	r5, [pc, #232]	; 55e50c <_ZNK16TrackingLogEntry5debugEv+0x330>
  55e420:	e08f5005 	add	r5, pc, r5
  55e424:	eaffff8d 	b	55e260 <_ZNK16TrackingLogEntry5debugEv+0x84>
  55e428:	e59f50e0 	ldr	r5, [pc, #224]	; 55e510 <_ZNK16TrackingLogEntry5debugEv+0x334>
  55e42c:	e08f5005 	add	r5, pc, r5
  55e430:	eaffff8a 	b	55e260 <_ZNK16TrackingLogEntry5debugEv+0x84>
  55e434:	e59f50d8 	ldr	r5, [pc, #216]	; 55e514 <_ZNK16TrackingLogEntry5debugEv+0x338>
  55e438:	e08f5005 	add	r5, pc, r5
  55e43c:	eaffff87 	b	55e260 <_ZNK16TrackingLogEntry5debugEv+0x84>
  55e440:	e30223da 	movw	r2, #9178	; 0x23da
  55e444:	e1530002 	cmp	r3, r2
  55e448:	0a000014 	beq	55e4a0 <_ZNK16TrackingLogEntry5debugEv+0x2c4>
  55e44c:	e30223db 	movw	r2, #9179	; 0x23db
  55e450:	e1530002 	cmp	r3, r2
  55e454:	059f50bc 	ldreq	r5, [pc, #188]	; 55e518 <_ZNK16TrackingLogEntry5debugEv+0x33c>
  55e458:	008f5005 	addeq	r5, pc, r5
  55e45c:	eaffff7f 	b	55e260 <_ZNK16TrackingLogEntry5debugEv+0x84>
  55e460:	e30223d3 	movw	r2, #9171	; 0x23d3
  55e464:	e1530002 	cmp	r3, r2
  55e468:	059f50ac 	ldreq	r5, [pc, #172]	; 55e51c <_ZNK16TrackingLogEntry5debugEv+0x340>
  55e46c:	008f5005 	addeq	r5, pc, r5
  55e470:	eaffff7a 	b	55e260 <_ZNK16TrackingLogEntry5debugEv+0x84>
  55e474:	e30325da 	movw	r2, #13786	; 0x35da
  55e478:	e1530002 	cmp	r3, r2
  55e47c:	059f509c 	ldreq	r5, [pc, #156]	; 55e520 <_ZNK16TrackingLogEntry5debugEv+0x344>
  55e480:	008f5005 	addeq	r5, pc, r5
  55e484:	eaffff75 	b	55e260 <_ZNK16TrackingLogEntry5debugEv+0x84>
  55e488:	e59f5094 	ldr	r5, [pc, #148]	; 55e524 <_ZNK16TrackingLogEntry5debugEv+0x348>
  55e48c:	e08f5005 	add	r5, pc, r5
  55e490:	eaffff72 	b	55e260 <_ZNK16TrackingLogEntry5debugEv+0x84>
  55e494:	e59f508c 	ldr	r5, [pc, #140]	; 55e528 <_ZNK16TrackingLogEntry5debugEv+0x34c>
  55e498:	e08f5005 	add	r5, pc, r5
  55e49c:	eaffff6f 	b	55e260 <_ZNK16TrackingLogEntry5debugEv+0x84>
  55e4a0:	e59f5084 	ldr	r5, [pc, #132]	; 55e52c <_ZNK16TrackingLogEntry5debugEv+0x350>
  55e4a4:	e08f5005 	add	r5, pc, r5
  55e4a8:	eaffff6c 	b	55e260 <_ZNK16TrackingLogEntry5debugEv+0x84>
  55e4ac:	e59f507c 	ldr	r5, [pc, #124]	; 55e530 <_ZNK16TrackingLogEntry5debugEv+0x354>
  55e4b0:	e08f5005 	add	r5, pc, r5
  55e4b4:	eaffff69 	b	55e260 <_ZNK16TrackingLogEntry5debugEv+0x84>
  55e4b8:	007ee1f8 	.word	0x007ee1f8
  55e4bc:	007ee150 	.word	0x007ee150
  55e4c0:	007ee1dc 	.word	0x007ee1dc
  55e4c4:	007ee210 	.word	0x007ee210
  55e4c8:	007ee224 	.word	0x007ee224
  55e4cc:	007ee254 	.word	0x007ee254
  55e4d0:	007ee238 	.word	0x007ee238
  55e4d4:	007ee21c 	.word	0x007ee21c
  55e4d8:	007ee200 	.word	0x007ee200
  55e4dc:	007ee1e4 	.word	0x007ee1e4
  55e4e0:	007ee1c8 	.word	0x007ee1c8
  55e4e4:	007ee1ac 	.word	0x007ee1ac
  55e4e8:	007ee1a0 	.word	0x007ee1a0
  55e4ec:	007ee0cc 	.word	0x007ee0cc
  55e4f0:	007edfe8 	.word	0x007edfe8
  55e4f4:	007edfc8 	.word	0x007edfc8
  55e4f8:	007ee010 	.word	0x007ee010
  55e4fc:	007edf84 	.word	0x007edf84
  55e500:	007edfe0 	.word	0x007edfe0
  55e504:	007edf78 	.word	0x007edf78
  55e508:	007edf50 	.word	0x007edf50
  55e50c:	007edfb0 	.word	0x007edfb0
  55e510:	007edfe4 	.word	0x007edfe4
  55e514:	007edff8 	.word	0x007edff8
  55e518:	007edef4 	.word	0x007edef4
  55e51c:	007edf7c 	.word	0x007edf7c
  55e520:	007edf7c 	.word	0x007edf7c
  55e524:	007edf78 	.word	0x007edf78
  55e528:	007edf24 	.word	0x007edf24
  55e52c:	007edeb0 	.word	0x007edeb0
  55e530:	007edf6c 	.word	0x007edf6c
